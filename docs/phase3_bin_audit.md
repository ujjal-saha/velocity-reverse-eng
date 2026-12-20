# Phase 3 Read-Only Static Inspection (`Velocity/Bin/`)

- **Generated (UTC):** 2026-12-17 11:00:45 UTC
- **Target Folder:** `D:\challange\Velocity\Bin`
- **Files Inspected:** 5

## 0. `Velocity/Bin/` File Inventory & Phase 1 Diff

| File | Size (bytes) | Whole Entropy | SHA-256 | Phase 1 Status |
|---|---:|---:|---|---|
| `current_version.txt` | 5 | 1.9219 | `179f9b723b6508aa1d6ce99991e8cd549ca819ee1b9b6102396c47815beffaaf` | CHANGED (was b4767a7b3482..., 5 bytes) |
| `Decompiler.exe` | 11,264 | 4.4109 | `8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202` | UNCHANGED (exact SHA-256 match) |
| `erto3e4rortoergn.exe` | 11,442,704 | 6.7815 | `6257b2813f0bb97f6ecda07c4576664ff6ba661b7a7020d73a218ed38253632f` | CHANGED (was 156aaadca191..., 11,442,704 bytes) |
| `RobloxPlayerExecutor.so` | 3,194,368 | 6.6960 | `18f3a30892a7264e2a5a95182550fdbbb02da6d120a68789c7f53b64b1bb161a` | NEW (not in Phase 1) |
| `VMProtectSDK64.dll` | 127,824 | 6.2956 | `d43329ee5af52665bc4afc3f7dcbe1d8aa13528f49d7580df15a9c9ced50c0ca` | NEW (not in Phase 1) |

## 1. `RobloxPlayerExecutor.so` Deep Inspection

- **Exact Byte Size:** `3,194,368` bytes
- **SHA-256:** `18f3a30892a7264e2a5a95182550fdbbb02da6d120a68789c7f53b64b1bb161a`
- **Whole-File Shannon Entropy:** `6.6960`
- **First 32 Magic Bytes (Hex):** `4D 5A 90 00 03 00 00 00 04 00 00 00 FF FF 00 00 B8 00 00 00 00 00 00 00 40 00 00 00 00 00 00 00`
- **First 32 Magic Bytes (ASCII):** `MZ......................@.......`
- **File Format Verdict:** **Disguised Windows PE binary (MZ + valid PE\0\0 header)**
- **Architecture:** `x64` (`DLL`)
- **PE TimeDateStamp:** `2026-12-12 13:49:22 UTC`
- **TLS Directory / Callbacks:** `Present`
- **PDB Paths:** None
- **Packer / High-Entropy Flags:** None

### Sections
| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |
|---|---:|---:|---:|---:|---|
| `.text` | `0x1000` | `0x21a740` | 2,205,696 | 6.4799 |  |
| `.rdata` | `0x21c000` | `0xd0b96` | 855,040 | 6.5701 |  |
| `.data` | `0x2ed000` | `0xba04` | 32,256 | 4.2175 |  |
| `.pdata` | `0x2f9000` | `0x15df8` | 89,600 | 6.2767 |  |
| `.fptable` | `0x30f000` | `0x100` | 512 | -0.0000 |  |
| `.rsrc` | `0x310000` | `0xf8` | 512 | 2.5056 |  |
| `.reloc` | `0x311000` | `0x24b0` | 9,728 | 5.3971 |  |

### Exports
- None

### All Imported DLLs & APIs
- **`KERNEL32.dll` (157):** `AllocConsole`, `QueryPerformanceFrequency`, `QueryPerformanceCounter`, `OutputDebugStringA`, `GetLocaleInfoA`, `LoadLibraryA`, `IsDBCSLeadByte`, `FreeLibrary`, `DisableThreadLibraryCalls`, `GetModuleHandleW`, `ReadFile`, `CreateNamedPipeA`, `WaitForMultipleObjects`, `DisconnectNamedPipe`, `CreateEventW`, `SetEvent`, `CancelIoEx`, `GetOverlappedResult`, `ConnectNamedPipe`, `VirtualProtect`, `VirtualFree`, `VirtualAlloc`, `VirtualQuery`, `GetTickCount64`, `SetEndOfFile`, `WriteConsoleW`, `HeapSize`, `SetStdHandle`, `GetProcessHeap`, `SetEnvironmentVariableW`, `FreeEnvironmentStringsW`, `GetEnvironmentStringsW`, `GetCommandLineW`, `GetCommandLineA`, `GetOEMCP`, `GetACP`, `IsValidCodePage`, `HeapReAlloc`, `ReadConsoleW`, `GetConsoleMode`, `GetConsoleOutputCP`, `WriteFile`, `FlushFileBuffers`, `GetFileType`, `SetFilePointerEx`, `GetFileSizeEx`, `EnumSystemLocalesW`, `GetUserDefaultLCID`, `IsValidLocale`, `GetLocaleInfoW`, `LCMapStringW`, `CompareStringW`, `GetTimeFormatW`, `GetDateFormatW`, `FlsFree`, `FlsSetValue`, `FlsGetValue`, `FlsAlloc`, `HeapFree`, `SetConsoleCursorPosition`, `GetConsoleWindow`, `GetTimeZoneInformation`, `GetModuleFileNameW`, `ExitProcess`, `GetModuleHandleExW`, `FreeLibraryAndExitThread`, `ExitThread`, `CreateThread`, `LoadLibraryExW`, `TlsFree`, `TlsSetValue`, `TlsGetValue`, `TlsAlloc`, `InitializeCriticalSectionAndSpinCount`, `SetLastError`, `InterlockedFlushSList`, `RtlUnwindEx`, `InitializeSListHead`, `GetCurrentProcessId`, `FillConsoleOutputAttribute`, `FreeConsole`, `ReadConsoleA`, `WriteConsoleA`, `GetStdHandle`, `SetConsoleTitleA`, `SetConsoleTextAttribute`, `GetConsoleScreenBufferInfo`, `FillConsoleOutputCharacterA`, `GetLastError`, `GetComputerNameA`, `CloseHandle`, `CreateFileA`, `GetVolumeInformationA`, `DeviceIoControl`, `Sleep`, `GlobalUnlock`, `WideCharToMultiByte`, `GlobalLock`, `GlobalFree`, `GlobalAlloc`, `MultiByteToWideChar`, `GetProcAddress`, `GetStartupInfoW`, `IsDebuggerPresent`, `IsProcessorFeaturePresent`, `TerminateProcess`, `SetUnhandledExceptionFilter`, `UnhandledExceptionFilter`, `RtlVirtualUnwind`, `RtlLookupFunctionEntry`, `RtlCaptureContext`, `GetCPInfo`, `GetStringTypeW`, `LCMapStringEx`, `DecodePointer`, `EncodePointer`, `DeleteCriticalSection`, `LeaveCriticalSection`, `EnterCriticalSection`, `HeapAlloc`, `SetConsoleOutputCP`, `RtlUnwind`, `GetSystemTimeAsFileTime`, `InitializeCriticalSectionEx`, `RaiseException`, `RtlPcToFileHeader`, `WakeAllConditionVariable`, `WakeConditionVariable`, `GetLocaleInfoEx`, `LocalFree`, `GetFileInformationByHandleEx`, `CopyFileW`, `GetModuleHandleA`, `GetCurrentProcess`, `GetVolumeInformationW`, `GetSystemFirmwareTable`, `AreFileApisANSI`, `SetFileInformationByHandle`, `GetCurrentThreadId`, `ReleaseSRWLockExclusive`, `AcquireSRWLockExclusive`, `TryAcquireSRWLockExclusive`, `SleepConditionVariableSRW`, `WaitForSingleObjectEx`, `SwitchToThread`, `GetExitCodeThread`, `GetNativeSystemInfo`, `FormatMessageA`, `GetCurrentDirectoryW`, `CreateDirectoryW`, `CreateFileW`, `FindClose`, `FindFirstFileW`, `FindFirstFileExW`, `FindNextFileW`, `GetFileAttributesExW`, `GetFileInformationByHandle`
- **`USER32.dll` (55):** `ReleaseDC`, `SetCursorPos`, `ReleaseCapture`, `IsWindowUnicode`, `GetClientRect`, `SetCursor`, `SetCapture`, `GetForegroundWindow`, `GetKeyboardLayout`, `TrackMouseEvent`, `ClientToScreen`, `GetCapture`, `ScreenToClient`, `LoadCursorA`, `CloseClipboard`, `GetMessageExtraInfo`, `SetClipboardData`, `DefWindowProcW`, `mouse_event`, `GetSystemMetrics`, `keybd_event`, `MapVirtualKeyW`, `GetWindowThreadProcessId`, `GetWindowTextW`, `InvalidateRect`, `KillTimer`, `DrawTextW`, `GetDlgItem`, `GetWindowDC`, `SetPropW`, `SetFocus`, `DialogBoxIndirectParamW`, `OpenClipboard`, `MessageBoxA`, `SetWindowLongPtrW`, `CallWindowProcW`, `GetClipboardData`, `EmptyClipboard`, `wsprintfA`, `GetKeyState`, `RemovePropW`, `GetCursorPos`, `GetWindowRect`, `GetPropW`, `FillRect`, `SendMessageW`, `EndDialog`, `SendDlgItemMessageW`, `GetWindowLongPtrW`, `OffsetRect`, `SetTimer`, `RedrawWindow`, `SetDlgItemTextW`, `FrameRect`, `GetDlgItemTextW`
- **`GDI32.dll` (5):** `DeleteObject`, `CreateSolidBrush`, `SetBkColor`, `SetTextColor`, `SetBkMode`
- **`COMDLG32.dll` (2):** `GetSaveFileNameA`, `GetOpenFileNameA`
- **`ADVAPI32.dll` (11):** `RegCloseKey`, `RegOpenKeyExA`, `RegQueryValueExA`, `RegQueryValueExW`, `RegOpenKeyExW`, `RegCreateKeyExA`, `RegSetValueExA`, `RegDeleteValueA`, `RegGetValueA`, `RegCreateKeyExW`, `RegSetValueExW`
- **`SHELL32.dll` (3):** `SHCreateItemFromParsingName`, `ShellExecuteA`, `ShellExecuteW`
- **`ole32.dll` (4):** `CoInitializeEx`, `CoTaskMemFree`, `CoCreateInstance`, `CoUninitialize`
- **`WININET.dll` (9):** `HttpQueryInfoA`, `HttpOpenRequestA`, `InternetCrackUrlA`, `HttpAddRequestHeadersA`, `InternetOpenA`, `InternetCloseHandle`, `HttpSendRequestA`, `InternetReadFile`, `InternetConnectA`
- **`IPHLPAPI.DLL` (1):** `GetAdaptersInfo`
- **`bcrypt.dll` (8):** `BCryptDestroyKey`, `BCryptDecrypt`, `BCryptOpenAlgorithmProvider`, `BCryptGenRandom`, `BCryptCloseAlgorithmProvider`, `BCryptSetProperty`, `BCryptEncrypt`, `BCryptGenerateSymmetricKey`
- **`WINHTTP.dll` (16):** `WinHttpWebSocketSend`, `WinHttpWebSocketReceive`, `WinHttpWebSocketClose`, `WinHttpSetTimeouts`, `WinHttpWebSocketCompleteUpgrade`, `WinHttpReceiveResponse`, `WinHttpOpen`, `WinHttpQueryHeaders`, `WinHttpReadData`, `WinHttpOpenRequest`, `WinHttpSetOption`, `WinHttpCloseHandle`, `WinHttpSendRequest`, `WinHttpConnect`, `WinHttpCrackUrl`, `WinHttpQueryDataAvailable`
- **`IMM32.dll` (4):** `ImmSetCompositionWindow`, `ImmReleaseContext`, `ImmGetContext`, `ImmSetCandidateWindow`
- **`dwmapi.dll` (1):** `DwmSetWindowAttribute`

### Notable Categorized APIs
- **Networking:** `KERNEL32.dll!DisconnectNamedPipe`, `KERNEL32.dll!ConnectNamedPipe`, `USER32.dll!SendMessageW`, `USER32.dll!SendDlgItemMessageW`, `WININET.dll!HttpQueryInfoA`, `WININET.dll!HttpOpenRequestA`, `WININET.dll!InternetCrackUrlA`, `WININET.dll!HttpAddRequestHeadersA`, `WININET.dll!InternetOpenA`, `WININET.dll!InternetCloseHandle`, `WININET.dll!HttpSendRequestA`, `WININET.dll!InternetReadFile`, `WININET.dll!InternetConnectA`, `WINHTTP.dll!WinHttpWebSocketSend`, `WINHTTP.dll!WinHttpWebSocketReceive`, `WINHTTP.dll!WinHttpWebSocketClose`, `WINHTTP.dll!WinHttpSetTimeouts`, `WINHTTP.dll!WinHttpWebSocketCompleteUpgrade`, `WINHTTP.dll!WinHttpReceiveResponse`, `WINHTTP.dll!WinHttpOpen`, `WINHTTP.dll!WinHttpQueryHeaders`, `WINHTTP.dll!WinHttpReadData`, `WINHTTP.dll!WinHttpOpenRequest`, `WINHTTP.dll!WinHttpSetOption`, `WINHTTP.dll!WinHttpCloseHandle`, `WINHTTP.dll!WinHttpSendRequest`, `WINHTTP.dll!WinHttpConnect`, `WINHTTP.dll!WinHttpCrackUrl`, `WINHTTP.dll!WinHttpQueryDataAvailable`
- **Process/Memory:** `KERNEL32.dll!LoadLibraryA`, `KERNEL32.dll!VirtualProtect`, `KERNEL32.dll!VirtualAlloc`, `KERNEL32.dll!CreateThread`, `KERNEL32.dll!LoadLibraryExW`, `KERNEL32.dll!GetProcAddress`
- **Crypto:** `bcrypt.dll!BCryptDestroyKey`, `bcrypt.dll!BCryptDecrypt`, `bcrypt.dll!BCryptOpenAlgorithmProvider`, `bcrypt.dll!BCryptGenRandom`, `bcrypt.dll!BCryptCloseAlgorithmProvider`, `bcrypt.dll!BCryptSetProperty`, `bcrypt.dll!BCryptEncrypt`, `bcrypt.dll!BCryptGenerateSymmetricKey`
- **File/Registry:** `KERNEL32.dll!ReadFile`, `KERNEL32.dll!WriteFile`, `KERNEL32.dll!CreateFileA`, `KERNEL32.dll!CopyFileW`, `KERNEL32.dll!CreateFileW`, `ADVAPI32.dll!RegOpenKeyExA`, `ADVAPI32.dll!RegQueryValueExA`, `ADVAPI32.dll!RegQueryValueExW`, `ADVAPI32.dll!RegOpenKeyExW`, `ADVAPI32.dll!RegCreateKeyExA`, `ADVAPI32.dll!RegSetValueExA`, `ADVAPI32.dll!RegDeleteValueA`, `ADVAPI32.dll!RegCreateKeyExW`, `ADVAPI32.dll!RegSetValueExW`, `WININET.dll!InternetReadFile`
- **Named Pipes:** `KERNEL32.dll!CreateNamedPipeA`, `KERNEL32.dll!DisconnectNamedPipe`, `KERNEL32.dll!ConnectNamedPipe`

### High-Signal Strings (from 17,321 extracted ASCII/UTF-16LE strings)
- **URLs (7):**
  - `https://www.verisign.com/rpa`
  - `https://github.com/dharma`
  - `https://github.com/ocornut/imgui/blob/master/docs/FAQ.md#qa-usage`
  - `https://realvelocity.xyz/keysystem`
  - `wss://getvelocity.llc/socket/global_announcement`
  - `https://raw.githubusercontent.com/luau/UniversalSynSaveInstance/main/`
  - `https://codeberg.org/phoriah/UniversalSynSaveInstance/raw/branch/main/`
- **Named Pipes / Executor Pipe (1):**
  - `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_`
- **Roblox / Luau Symbols (120):**
  - `8.luau`
  - `roblox`
  - `Roblox/WinInet`
  - `getgenv`
  - `getrenv`
  - `LocalScript`
  - `ModuleScript`
  - `run_on_actor: lua_newthread failed`
  - `Reconstructing bytecode of a C Function is not possible.`
  - `hookfunction`
  - `hookmetamethod`
  - `Roblox/WinInet `
  - `Roblox-Session-Id`
  - `Roblox-Place-Id`
  - `Roblox-Game-Id`
  - `%s: ScriptContext is not open`
  - `rconsolecreate`
  - `rconsoleshow`
  - `rconsoledestroy`
  - `rconsolehide`
  - `rconsolename`
  - `rconsolesettitle`
  - `rconsoleclear`
  - `rconsoleprint`
  - `rconsoleinfo`
  - `rconsolewarn`
  - `rconsoleerr`
  - `rconsoleerror`
  - `rconsoleinput`
  - `LuauTypeLengthLimit`
  - `LuauRecursionLimit`
  - `LuauSolverV2`
  - `LuauParseErrorLimit`
  - `LuauExportValueSyntax`
  - `DebugLuauReportReturnTypeVariadicWithTypeSuffix`
  - `DebugLuauUserDefinedClasses`
  - `LuauNoInline`
  - `LuauExperimentalWhileLocalSyntax`
  - `LuauExperimentalIfLocalSyntax`
  - `LuauTypeGroupInTypeArgumentsLocation`
  - `LuauDeclarationFixCrashOnBadUnicode`
  - `LuauBytecodeLoadbSkip`
  - `LuauInlinerNamecallSelfFromMove`
  - `DebugLuauTimeTracing`
  - `LuauBufferVectorFastcalls`
  - `LuauCompileTableBuiltinsCreateClear`
  - `LuauCompileLoopUnrollThreshold`
  - `LuauCompileInlineThreshold`
  - `LuauCompileLoopUnrollThresholdMaxBoost`
  - `LuauCompileInlineDepth`
  - `LuauCompileInlineThresholdMaxBoost`
  - `LuauExportedTypesParticipateInScc`
  - `LuauOptimizeExportTable`
  - `LuauCompileRequireNoInline`
  - `LuauCompileTableFoldConditionLocals`
  - `LuauCompileConstantRecordFix`
  - `LuauCompileConstantModelIife`
  - `Luau`
  - `LuauBufferVectorLibrary`
  - `LuauCoroWrapFinalizeClear`
  - `LuauCoroResumeSpace`
  - `LuauSkipDebugLocked`
  - `LuauIsYieldableSimplify`
  - `LuauInlineHitsThreshold`
  - `LuauGcTraceUdata`
  - `LuauGcHeapShrinkFix`
  - `LuauRuntimeFeedback`
  - `LuauBufferCage`
  - `LuauSaltedInterningTable`
  - `LuauOptimizeStringSplit`
  - `LuauOptimizeStringGsub`
  - `DebugLuauUserDefinedClassesRuntime`
  - `%s: bytecode type version mismatch (expected [%d..%d], got %d)`
  - `%s: bytecode version mismatch (expected [%d..%d], got %d)`
  - `lua_newthread failed`
  - `RobloxScript`
  - `expected a LocalScript, ModuleScript or Script`
  - `Bytecode was empty`
  - `getscriptclosure: no bytecode`
  - `getscriptbytecode: no bytecode`
  - `expected a ModuleScript`
  - `getscripthash: no bytecode`
  - `getscriptbytecode`
  - `setworkspacefolder:`
  - `        RepoURL = "https://raw.githubusercontent.com/luau/UniversalSynSaveInstance/main/",`
  - `        Extension = ".luau",`
  - `    getgenv().saveinstance = assert(fn, "Failed to load " .. Params.USSI)()`
  - `ScriptContext`
  - `unsupported bytecode version `
  - `bytecode blob is an error message, not a chunk`
  - `unexpected end of bytecode`
  - `LUAUDEC_DIAG`
  - `-- no bytecode supplied`
  - `.?AV<lambda_1>@?1??rbx_openfilesdialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_openfiledialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_savefiledialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1??rbx_openfolderdialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_openfilesdialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_openfolderdialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1??rbx_openfiledialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1??rbx_savefiledialog@filedialog@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1???R<lambda_2>@?1??rbx_request@http@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_2>@?1??rbx_request@http@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1??rbx_httpget@http@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_httppost@http@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_httpget@http@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AV<lambda_1>@?1??rbx_httppost@http@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1??resumeLater@?A0xe96b5f74@signal@modules@vel@@YAX_KPEAUlua_State@@1HH000_N@Z@`
  - `.?AV<lambda_2>@?1??buildHandle@?A0x475e8d34@websocket@modules@vel@@YAHPEAUlua_State@@AEBV?$shared_ptr@VClient@ws@vel@@@std@@_K@Z@`
  - `.?AV<lambda_1>@?1??ws_connect@?A0x475e8d34@websocket@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?4??handle_gc@?A0x475e8d34@websocket@modules@vel@@YAXPEAUlua_State@@PEAX@Z@`
  - `.?AV<lambda_1>@?1???R<lambda_2>@?1??buildHandle@?A0x475e8d34@websocket@modules@vel@@YAHPEAUlua_State@@AEBV?$shared_ptr@VClient@ws@vel@@@std@@_K@Z@QEBA@XZ@`
  - `.?AV<lambda_1>@?1??buildHandle@?A0x475e8d34@websocket@modules@vel@@YAHPEAUlua_State@@AEBV?$shared_ptr@VClient@ws@vel@@@std@@_K@Z@`
  - `.?AV<lambda_1>@?1???R0?1??ws_connect@?A0x475e8d34@websocket@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
  - `.?AVParseError@Luau@@`
  - `.P6A?AV?$vector@U?$pair@ULocation@Luau@@V?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@@std@@V?$allocator@U?$pair@ULocation@Luau@@V?$basic_string@DU?$char_traits@D@std@@V?$allocator@D@2@@std@@@std@@@2@@std@@ULocation@Luau@@AEBU?$AstArray@PEAVAstExpr@Luau@@@3@@Z`
  - `.?AVCompileError@Luau@@`
  - `.?AVlua_exception@@`
  - `.?AV<lambda_1>@?1??rbx_decompile@scripting@modules@vel@@YAHPEAUlua_State@@@Z@`
  - `.?AV<lambda_1>@?1???R0?1??rbx_decompile@scripting@modules@vel@@YAHPEAUlua_State@@@Z@QEBA?AV?$function@$$A6AHPEAUlua_State@@@Z@std@@XZ@`
- **Browser / Discord / Stealer Paths (1):**
  - `Cookies`

## 2. `erto3e4rortoergn.exe` Manifest & Embedded PE Check

- **Exact Byte Size:** `11,442,704` bytes
- **SHA-256:** `6257b2813f0bb97f6ecda07c4576664ff6ba661b7a7020d73a218ed38253632f`
- **Comparison with Phase 1 (`156aaadc...`):** `CHANGED`

### Embedded XML Manifest
```xml
<?xml version='1.0' encoding='UTF-8' standalone='yes'?>
<assembly xmlns='urn:schemas-microsoft-com:asm.v1' manifestVersion='1.0'>
  <trustInfo xmlns="urn:schemas-microsoft-com:asm.v3">
    <security>
      <requestedPrivileges>
        <requestedExecutionLevel level='requireAdministrator' uiAccess='false' />
      </requestedPrivileges>
    </security>
  </trustInfo>
</assembly>
```

### Embedded PE Headers (`MZ` + `PE\0\0`) & `RobloxPlayerExecutor.so` Comparison
- **Exact byte match of `RobloxPlayerExecutor.so` inside `erto3e4rortoergn.exe`:** `False`
- **First 64 bytes of `RobloxPlayerExecutor.so` found in `erto3e4rortoergn.exe`:** `No`
- **PE header slice (`0x80..0x200`) of `RobloxPlayerExecutor.so` found in `erto3e4rortoergn.exe`:** `No`
- **Embedded PE at `0x1cf784`:** arch=`x86`, is_dll=`False`, sections=`['.text', '.rdata', '.data']`, estimated_raw_size=`3,584` bytes (vs `RobloxPlayerExecutor.so` `3,194,368` bytes)
  - First 32 bytes at `0x1cf784`: `4D 5A 90 00 03 00 00 00 04 00 00 00 FF FF 00 00 B8 00 00 00 00 00 00 00 40 00 00 00 00 00 00 00`

### Strings Referencing `RobloxPlayerExecutor` or `.so` in `erto3e4rortoergn.exe`
- None found in readable plaintext strings (expected if packed/obfuscated by VMProtect).

## 3. Diff & Inspection of `current_version.txt`, `Decompiler.exe`, and `VMProtectSDK64.dll`

### `current_version.txt`
- **Size:** `5` bytes | **SHA-256:** `179f9b723b6508aa1d6ce99991e8cd549ca819ee1b9b6102396c47815beffaaf`
- **Content:** `1.7.3`
- **Phase 1 Comparison:** `CHANGED`

### `Decompiler.exe`
- **Size:** `11,264` bytes | **SHA-256:** `8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202` | **Entropy:** `4.4109`
- **Phase 1 Comparison:** `UNCHANGED`

### `VMProtectSDK64.dll`
- **Size:** `127,824` bytes | **SHA-256:** `d43329ee5af52665bc4afc3f7dcbe1d8aa13528f49d7580df15a9c9ced50c0ca` | **Entropy:** `6.2956`
- **Architecture:** `x64` (`DLL`), TimeDateStamp: `2023-03-21 10:39:49 UTC`
- **Sections:** `.text` (68,608 B, ent 6.4331), `.rdata` (39,936 B, ent 5.0820), `.data` (2,560 B, ent 1.8267), `.pdata` (4,096 B, ent 4.8668), `.gfids` (512 B, ent 1.2721), `.rsrc` (512 B, ent 4.7046), `.reloc` (2,048 B, ent 4.7170)
- **Exports (22):** `VMProtectActivateLicense`, `VMProtectBegin`, `VMProtectBeginMutation`, `VMProtectBeginUltra`, `VMProtectBeginUltraLockByKey`, `VMProtectBeginVirtualization`, `VMProtectBeginVirtualizationLockByKey`, `VMProtectDeactivateLicense`, `VMProtectDecryptStringA`, `VMProtectDecryptStringW`, `VMProtectEnd`, `VMProtectFreeString`, `VMProtectGetCurrentHWID`, `VMProtectGetOfflineActivationString`, `VMProtectGetOfflineDeactivationString`, `VMProtectGetSerialNumberData`, `VMProtectGetSerialNumberState`, `VMProtectIsDebuggerPresent`, `VMProtectIsProtected`, `VMProtectIsValidImageCRC`, `VMProtectIsVirtualMachinePresent`, `VMProtectSetSerialNumber`
- **Imported DLLs:** `KERNEL32.dll` (70)
