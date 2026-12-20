# `RobloxPlayerExecutor.so` Disassembly & Code Analysis

- **Binary:** `Velocity/Bin/RobloxPlayerExecutor.so` (`3,194,368` bytes, SHA-256 `18f3a30892a7264e2a5a95182550fdbbb02da6d120a68789c7f53b64b1bb161a`)
- **Format:** Unpacked Windows x64 PE DLL (`ImageBase = 0x180000000`, `AddressOfEntryPoint = 0x1801c5ba0`)
- **Disassembler:** `capstone` (`CS_ARCH_X86`, `CS_MODE_64`) + `.pdata` `RUNTIME_FUNCTION` boundaries (`7,466` functions)

---

## 1. Entry Point & `DllMain` (`0x1801c5ba0` -> `0x180170ff0`)

### Disassembly Summary
- `_DllMainCRTStartup` (`0x1801c5ba0..0x1801c5bdd`) initializes `/GS` security cookie on `DLL_PROCESS_ATTACH` (`edx == 1`) and tail-calls `__DllMainCRTStartup` (`0x1801c5a78`), which invokes user `DllMain` at `0x180170ff0..0x1801712e2`.

```asm
; User DllMain (0x180170ff0..0x1801712e2)
0x180170ffa: mov  rbx, rcx                  ; rbx = hModule
0x180171003: test edx, edx                  ; fdwReason == DLL_PROCESS_DETACH?
0x180171005: je   0x180171084
0x180171007: cmp  edx, 1                    ; fdwReason == DLL_PROCESS_ATTACH?
0x18017100a: jne  0x180171074
0x18017100c: call [KERNEL32.dll!DisableThreadLibraryCalls]
0x180171012: mov  [0x1802f7bf8], rbx        ; save g_hModule
...
0x18017106a: lea  rdx, [rsp+0x30]           ; init task descriptor
0x18017106f: call 0x18015f180               ; spawn main initialization/worker thread
0x180171074: mov  eax, 1
0x180171083: ret
; DLL_PROCESS_DETACH path (0x180171084..0x1801712b4):
;   SetEvent(g_hStopEvent), CancelIoEx(g_hPipe, NULL), poll worker exit via Sleep(10),
;   CloseHandle, WinHttpWebSocketClose(..., 1000), FreeConsole(), unhook & return TRUE.
```

### C Pseudocode Reconstruction
```c
BOOL WINAPI DllMain(HMODULE hModule, DWORD fdwReason, LPVOID lpReserved) {
    if (fdwReason == DLL_PROCESS_ATTACH) {
        DisableThreadLibraryCalls(hModule);
        g_hModule = hModule;
        spawn_worker_thread(init_executor_routine, /*...*/);
    } else if (fdwReason == DLL_PROCESS_DETACH) {
        if (g_hStopEvent) SetEvent(g_hStopEvent);
        if (g_hPipe != INVALID_HANDLE_VALUE) CancelIoEx(g_hPipe, NULL);
        for (int i = 0; i < 100 && g_pipeThreadRunning; i++) Sleep(10);
        if (g_hWebSocket) WinHttpWebSocketClose(g_hWebSocket, WINHTTP_WEB_SOCKET_SUCCESS_CLOSE_STATUS, NULL, 0);
        if (g_hasConsole && GetConsoleWindow()) FreeConsole();
        cleanup_hooks_and_subsystems();
    }
    return TRUE;
}
```

---

## 2. Named Pipe IPC Server (`0x1801721c0..0x180172478`)

### Disassembly Excerpt (`\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_`)
```asm
0x1801721f5: mov  rdx, qword ptr gs:[0x40]  ; TEB.ClientId.UniqueProcess (current PID)
0x180172202: call 0x180065a20               ; std::to_string(pid)
0x18017221f: lea  rdx, [rip + 0x1395e2]     ; "\\\\.\\pipe\\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_"
0x18017223b: call 0x180009b00               ; pipeName = prefix + pid_str
...
0x180172298: mov  dword ptr [rsp+0x28], 0x10000    ; nInBufferSize = 65536
0x1801722a0: mov  dword ptr [rsp+0x20], 0x1000     ; nOutBufferSize = 4096
0x1801722a8: mov  edx, 0x40000001                  ; PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED
0x1801722ad: mov  r9d, 1                           ; nMaxInstances = 1
0x1801722b3: mov  r8d, 8                           ; PIPE_REJECT_REMOTE_CLIENTS
0x1801722b9: call [KERNEL32.dll!CreateNamedPipeA]
...
0x1801722fe: call [KERNEL32.dll!CreateEventW]
0x180172318: call [KERNEL32.dll!ConnectNamedPipe]
0x18017235e: call [KERNEL32.dll!WaitForMultipleObjects] ; wait on hEvent or g_hStopEvent
...
0x180172450: call 0x180171f90               ; read Base64 command/script & dispatch to Luau VM
0x180172458: call [KERNEL32.dll!DisconnectNamedPipe]
0x180172461: call [KERNEL32.dll!CloseHandle]
```

### C Pseudocode Reconstruction
```c
void named_pipe_server_loop(void) {
    DWORD pid = GetCurrentProcessId(); // read from gs:[0x40]
    std::string pipeName = "\\\\.\\pipe\\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_" + std::to_string(pid);

    while (g_pipeServerActive) {
        HANDLE hPipe = CreateNamedPipeA(
            pipeName.c_str(),
            PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED,
            PIPE_TYPE_BYTE | PIPE_READMODE_BYTE | PIPE_REJECT_REMOTE_CLIENTS,
            1, 4096, 65536, 0, NULL);
        if (hPipe == INVALID_HANDLE_VALUE) { Sleep(1000); continue; }

        OVERLAPPED ov = {0};
        ov.hEvent = CreateEventW(NULL, TRUE, FALSE, NULL);
        BOOL connected = ConnectNamedPipe(hPipe, &ov);
        if (!connected && GetLastError() == ERROR_IO_PENDING) {
            HANDLE waits[2] = { ov.hEvent, g_hStopEvent };
            if (WaitForMultipleObjects(2, waits, FALSE, INFINITE) == WAIT_OBJECT_0) {
                DWORD dummy;
                connected = GetOverlappedResult(hPipe, &ov, &dummy, TRUE);
            } else {
                CancelIoEx(hPipe, &ov);
            }
        }
        CloseHandle(ov.hEvent);
        if (connected) {
            handle_pipe_client_message(hPipe); // Base64 decode -> setworkspacefolder / Luau execute
            DisconnectNamedPipe(hPipe);
        }
        CloseHandle(hPipe);
    }
}
```
This matches `VelocityApi.dll`'s `NamedPipes.LuaPipe()` byte-for-byte.

---

## 3. Lua HTTP `request()` `"Cookies"` Handler (`0x180061140..0x180061db3`)

### Disassembly Summary
Inside `vel::modules::http::rbx_request`:
```asm
0x1800611a0: lea  r8, [rip+0x1e0f89]        ; "Url"
0x180061248: lea  r8, [rip+0x1e0ef8]        ; "Method" (default "GET", validated against GET/HEAD/POST/PUT/DELETE/OPTIONS/PATCH)
0x18006170c: lea  r8, [rip+0x1e0a15]        ; "Headers" (copied into request header vector)
0x180061918: lea  r8, [rip+0x1e0899]        ; "Cookies"
0x180061927: call 0x1800e8d20               ; lua_getfield(L, 1, "Cookies")
; Iterates Lua table with lua_next (0x180106490):
0x180061a48: call 0x1800092b0               ; cookieStr.append(key)
0x180061a4d: mov  dl, 0x3d                  ; '='
0x180061a86: call 0x1800092b0               ; cookieStr.append(val)
0x180061a9f: call 0x1800092b0               ; cookieStr.append("; ")
...
0x180061aed: lea  rdx, [rip+0x1e06cc]       ; "Cookie"
; Inserts ("Cookie", cookieStr) into HTTP headers vector, then reads "Body" and dispatches request.
```

### C Pseudocode Reconstruction
```c
// Implements Lua exploit API: request({ Url = ..., Method = ..., Headers = {...}, Cookies = {...}, Body = ... })
int rbx_request(lua_State* L) {
    luaL_checktype(L, 1, LUA_TTABLE);
    std::string url = get_required_string_field(L, "Url");
    std::string method = to_upper(get_optional_string_field(L, "Method", "GET"));
    validate_http_method(method); // GET, HEAD, POST, PUT, DELETE, OPTIONS, PATCH

    HeaderList headers = parse_table_pairs(L, "Headers");
    if (lua_getfield(L, 1, "Cookies") == LUA_TTABLE) {
        std::string cookie_header;
        while (lua_next(L, -2)) {
            cookie_header += lua_tostring(L, -2) + std::string("=") + lua_tostring(L, -1) + "; ";
            lua_pop(L, 1);
        }
        if (!cookie_header.empty())
            headers.emplace_back("Cookie", cookie_header);
    }
    std::string body = get_optional_string_field(L, "Body", "");
    return dispatch_async_http_request(L, method, url, headers, body);
}
```
**Conclusion:** `"Cookies"` is strictly the HTTP `Cookie:` header builder for Lua scripts calling `request()`; it never touches browser folders or files.

---

## 4. Registry Writers (`RegCreateKeyEx` / `RegSetValueEx`) & Key System / HWID Routines

### A. `RegCreateKeyExW` / `RegSetValueExW` (`0x18001b170..0x18001b555`)
```asm
0x18001b411: lea  rdx, [rip+0x2127d0]       ; L"Software\\Roblox\\Ambient"
0x18001b418: mov  rcx, 0xffffffff80000001   ; HKEY_CURRENT_USER
0x18001b41f: call [ADVAPI32.dll!RegCreateKeyExW]
0x18001b457: call [KERNEL32.dll!MultiByteToWideChar] ; CP_UTF8 (0xfde9)
0x18001b4ef: lea  rdx, [rip+0x2126d2]       ; L"SessionCacheId"
0x18001b4fa: call [ADVAPI32.dll!RegSetValueExW]
0x18001b504: call [ADVAPI32.dll!RegCloseKey]
```
- **Purpose:** Writes an alphanumeric cache/session identifier (`SessionCacheId`, `REG_SZ`) to `HKCU\Software\Roblox\Ambient`.

### B. `KeySystem_Registry_SaveLoad` (`0x1801705b0..0x180170fa0`) & `KeySystem_UI_Button` (`0x18016f650..0x18016fc9e`)
```asm
; Load saved key from HKCU\Software\Velocity\LicenseKey:
0x180170656: lea  rdx, [rip+0x13b083]       ; "Software\\Velocity"
0x18017065d: mov  rcx, 0xffffffff80000001   ; HKEY_CURRENT_USER
0x180170664: call [ADVAPI32.dll!RegOpenKeyExA]
0x1801706ad: lea  rdx, [rip+0x13b044]       ; "LicenseKey"
0x1801706b8: call [ADVAPI32.dll!RegQueryValueExA]
; Validate saved key via LicenseAuth_API (0x180006b60); if rejected, RegDeleteValueA("LicenseKey")
; Prompt user in Win32 dialog (0x18016f650); clicking control 0x66 ("Get Key") runs:
0x18016fb91: lea  r8,  [rip+0x13bb80]       ; "https://realvelocity.xyz/keysystem"
0x18016fb98: lea  rdx, [rip+0xd55ad]        ; "open"
0x18016fb9f: call [SHELL32.dll!ShellExecuteA]
; When LicenseAuth_API succeeds, save valid key:
0x180170afa: lea  rdx, [rip+0x13abdf]       ; "Software\\Velocity"
0x180170b08: call [ADVAPI32.dll!RegCreateKeyExA]
0x180170b34: lea  rdx, [rip+0x13abbd]       ; "LicenseKey"
0x180170b3f: call [ADVAPI32.dll!RegSetValueExA]
```

### C. HWID & License Auth (`0x180005b80..0x180005cab` & `0x180006b60..0x180008dcf`)
```asm
; 0x180005b80: Read MachineGuid for HWID
0x180005bc5: lea  rdx, [rip+0x2270b4]       ; "SOFTWARE\\Microsoft\\Cryptography"
0x180005bcc: mov  rcx, 0xffffffff80000002   ; HKEY_LOCAL_MACHINE
0x180005bd3: call [ADVAPI32.dll!RegOpenKeyExA]
0x180005c30: lea  rdx, [rip+0x227069]       ; "MachineGuid"
0x180005c3c: call [ADVAPI32.dll!RegQueryValueExA]
```
- `LicenseAuth_API` (`0x180006b60`) gathers the `MachineGuid`-derived HWID (plus legacy HWID from firmware/volume/BIOS/CPU identifiers), performs an encrypted handshake (`transit-req: velocity-v1`), and POSTs `{"key":"<key>","hwid":"<hwid>","legacy_hwid":"<legacy>","product":"roblox"}` to `https://getvelocity.llc/api/v1/license/auth`. It handles `KEY_NOT_FOUND`, `KEY_NOT_REDEEMED`, `KEY_REVOKED`, `KEY_EXPIRED`, `WRONG_PRODUCT`, `HWID_MISMATCH`, and `RATE_LIMITED`, extracting `token`, `product`, `expires_at`, and `hwid_locked`.
