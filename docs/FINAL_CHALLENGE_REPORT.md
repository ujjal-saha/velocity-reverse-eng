# Velocity Lite Reverse-Engineering & Security Audit (Phases 1–8B)

- **Audit Scope:** Read-only static disassembly (`pefile`, `capstone`, `ilspycmd`, `sqlite3`) across `VelocityLite.exe`, `VelocityLite.dll`, `VelocityApi.dll`, `Decompiler.exe`, and `RobloxPlayerExecutor.so`, paired with authorized live RAM unpacking and disassembly of the VMProtect-packed injector `erto3e4rortoergn.exe` (`Phases 5–8B`).
- **Target Application:** **Velocity Lite** (observed `1.7.3` / `1.7.4`), a .NET 10 WPF Roblox script executor & Luau IDE targeting **`version-70bb79661b974de9`**.

---

## Executive Summary for Developers

### Verdict: Clean Game-Cheating Tooling with Supply-Chain Risk
Across all managed C# assemblies (`28` decompiled `.cs` files), the RAM-unpacked x64 injector (`erto3e4rortoergn.exe`), and the injected native DLL (`RobloxPlayerExecutor.so`), **no credential/browser/Discord stealer, crypto-wallet drainer, keylogger, or persistence backdoor exists**. Antivirus alerts stem from legitimate cheat/injector behaviors: `requireAdministrator` UAC elevation, VMProtect `.vmp` packing, `PoolParty` + Hyperion memory patching, a hidden read-only PowerShell `Get-MpComputerStatus` check, and renaming an x64 Windows DLL to `.so`.

The only actionable developer/security risks are:
1. **Unverified Auto-Updater (`VelocityApi.dll` → `VelAPI.AutoUpdate`):** Downloads and overwrites `Bin\Decompiler.exe` and `Bin\erto3e4rortoergn.exe` from AES-GCM-decrypted `realvelocity.xyz` URLs without Authenticode/Ed25519 signature or SHA-256 verification before launching `erto3e4rortoergn.exe` with Administrator rights.
2. **Unrestored System Hook & Section Remapping (`erto3e4rortoergn.exe`):** Remaps Hyperion-protected `PAGE_EXECUTE_READ` (`"BYF"`) views via `"JUSTMAGIC_"` and leaves a 2-byte `EB E8` patch on `ntdll.dll!NtCreateSection` in the target process after injection.

### End-to-End Architecture
1. **Launcher & UI (`VelocityLite.exe` → `VelocityLite.dll`):** .NET 10 WPF IDE that unpacks an embedded `Monaco_Editor.zip`, checks Defender status read-only, and delegates injection/execution to `VelocityApi.dll`.
2. **License & Inject (`Velocity/Bin/erto3e4rortoergn.exe <pid>`):** Elevated VMProtect binary containing a verbatim embedded copy of `RobloxPlayerExecutor.so` (`3,194,368` bytes at `0x14004f590`). After verifying Roblox (`RobloxPlayerBeta.exe`, target `version-70bb79661b974de9`) and authenticating against `https://getvelocity.llc/api/v1/license/auth` (cached in `HKCU\Software\Velocity\LicenseKey`), it:
   - Unmaps/remaps `"BYF"` Hyperion regions via a `"JUSTMAGIC_"` section (`0x140014900`).
   - Batch-patches **`RobloxPlayerBeta.dll`** in-place (`0x1400134c0`: fixed RVAs, `133` conditional branches `0x52af80..0x52b3a8`, `16` NOP slots `0x504070..0x5040f0`, `2` zero-return slots `0x528f10..0x528f20`).
   - Patches `ntdll.dll!NtCreateSection` (`0xEB 0xE8` at `0x14001c609`), writes `%TEMP%\bin\RobloxPlayerExecutor.so`, plants a 545-byte `LoadLibraryA` stub into a remote `RX` code cave (`0x140011c80`), and fires **PoolParty Variant 7** (`IoCompletion` + `TP_DIRECT` + `ZwSetIoCompletion` at `0x140017100`).
3. **In-Process Engine Bridge (`Velocity/Bin/RobloxPlayerExecutor.so`):** `DllMain` (`0x180170ff0`) launches a background runtime that hooks `WaitingHybridScriptsJob` (`TaskScheduler`), `RunService` (`+0x2b8`), Telemetry (`RobloxBase + 0x99c3990`), RakNet Send/Receive (`0x7533430` / `0x744fdf0`), and `IDXGISwapChain::Present` (`0x1801121e0` for `Drawing.new` ImGui rendering), while serving Base64 Luau scripts over `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>` (`0x1801721c0`) and an in-process **Luau decompiler v1.0.3** (`0x18016afa0`).

### Key Verified Offsets (`RobloxPlayerBeta.exe` & `RobloxPlayerExecutor.so`)
| Subsystem | Address / Offset | Purpose |
|---|---|---|
| `TaskScheduler` / Jobs | `RobloxBase + 0x9aae938` (`+0xc8`/`+0xd0` `JobsStart`/`JobsEnd`) | Hooks `WaitingHybridScriptsJob` (`0x180179980`) |
| Execution Pipeline | `0x2044d70` (`getGlobalState`), `0x1efbc30` (`luau_load`), `0x207bfb0` (`task_defer`) | Compiles (`0x18006a3e0`), maps opcodes `(op * 0xe3) & 0xff`, runs scripts |
| Telemetry & RakNet | `0x99c3990` (Telemetry `vtable[0]`), `0x7533430` / `0x744fdf0` (RakNet) | Teleport/DataModel reset (`0x18019ef90`) + packet hooks |
| Luau Closure / State | `ExtraSpace *(L+0x60)`, `Identity +0x78`, `Caps +0x40`, `WeakRef +0x70->+8` | `checkcaller` (`0x180036a30`), `hookfunction` (`0x1800374f0`), `getgc` (`0x180168780`, 10 `lua_Page` lists) |
| DX11 / ImGui Overlay | `RenderJob +0x1e0 -> +0x20 -> +0xd8 -> +0x80` (`IDXGISwapChain*`) | Shadow vtable Slot 8 `Present` (`0x1801121e0`) & Slot 13 `ResizeBuffers` |

### Cryptography & Licensing Protocol (`velocity-v1`)
- **Client → Server Auth (`getvelocity.llc/api/v1/license/auth`):** Ephemeral **X25519** keypair + `12`-byte `BCryptGenRandom` nonce → **HKDF-SHA256** (`salt="velocity-v1"`, `info="transit-req"` / `"|resp"`) → **AES-256-GCM** (`16`-byte tag, AAD `pubkey_hex|ts|`).
- **HWID Binding:** **HKDF-SHA256** (`info="hwid"`) over `MachineGuid` + `cpuid(0)`/`cpuid(1).edx` + `C:\` volume serial + SMBIOS `'RSMB'` Type 1 System UUID (or `"arm64"` on ARM64; `legacy_hwid` uses first NIC MAC via `GetAdaptersInfo`).
- **EXE String Protection:** `154/154` SplitMix64 bytewise-keystream strings (`0x140001f80`) and `8/8` SSE2 XTEA blocks in `.text` were decrypted and audited; the embedded 3,584-byte x86 PE (`0x1cf784` / `0x140383d84`) has zero code or data references.

---

## 1. Verdict & Application Identity

| Component | Type | Size (bytes) | SHA-256 | Role |
|---|---|---:|---|---|
| `Velocity/VelocityLite.exe` | Native x64 .NET 10 Apphost | 238,080 | `c4c0b8e1593bc5481521cecfce00b953e3ee6d7323b98e7ddf2e8c90a78ce545` | Launches managed `VelocityLite.dll`. |
| `Velocity/VelocityLite.dll` | .NET 10 WPF Assembly (`x86` IL) | 19,463,168 | `3867a2b72d32cf68210086edf0c94305578c3dbadbeb3f2bdabb3f79888bd9f7` | Main IDE UI, Monaco editor extractor (`19.22 MB` embedded PNGs/fonts/`Monaco_Editor.zip`), settings, WebSocket announcements, Defender status check. |
| `Velocity/VelocityApi.dll` | .NET 10 Class Library (`x86` IL) | 22,016 | `9945bf0b137c9f60e4fdd18e8d77b1e7c874936d6993d9e29b70820ba39a607c` | Auto-updater, `Decompiler.exe` launcher, `erto3e4rortoergn.exe` injector launcher, Base64 named-pipe IPC client. |
| `Velocity/Bin/Decompiler.exe` | Native x64 C++ EXE | 11,264 | `8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202` | Dummy placeholder stub (hides its console window and blocks on `std::cin.get()`). |
| `Velocity/Bin/erto3e4rortoergn.exe` | Native x64 EXE (VMProtect `.vmp`) | 11,442,704 | `6257b2813f0bb97f6ecda07c4576664ff6ba661b7a7020d73a218ed38253632f` *(v1.7.3)* / `156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff` *(v1.7.4)* | Elevated (`requireAdministrator`) VMProtect-packed injector invoked as `erto3e4rortoergn.exe <pid>`. Contains an embedded 3,584-byte x86 process-restarter stub at `0x1cf784`. |
| `Velocity/Bin/RobloxPlayerExecutor.so` | Disguised Native x64 PE DLL (`MZ` + `PE\0\0`) | 3,194,368 | `18f3a30892a7264e2a5a95182550fdbbb02da6d120a68789c7f53b64b1bb161a` | Unpacked x64 payload DLL injected into `RobloxPlayerBeta.exe`. Hosts the named-pipe server, HWID/keysystem auth, Luau execution engine, Lua HTTP/WebSocket APIs, and built-in Luau decompiler. |
| `Velocity/Bin/VMProtectSDK64.dll` | Native x64 DLL | 127,824 | `d43329ee5af52665bc4afc3f7dcbe1d8aa13528f49d7580df15a9c9ced50c0ca` | Official VMProtect 64-bit runtime SDK DLL (`22` `VMProtect*` exports). |

**Bottom-Line Verdict:**
- **No info-stealer, credential harvester, browser cookie/token stealer, crypto-wallet drainer, keylogger, or persistence backdoor** was found anywhere in the decompiled .NET code (`28` `.cs` files), WebView2 `History` database, or the unpacked `RobloxPlayerExecutor.so` native x64 payload.
- However, it exhibits **two genuine operational security risks** (plus expected AV false-positive triggers for a game cheat/injector):
  1. **Unverified Auto-Updater (`VelAPI.cs`):** Automatically downloads and overwrites `Bin\Decompiler.exe` and `Bin\erto3e4rortoergn.exe` from AES-GCM-decrypted URLs hosted on `realvelocity.xyz` with **no cryptographic signature or SHA-256 verification**—if `realvelocity.xyz` is ever compromised or hijacked, arbitrary executables will be downloaded and run with administrator privileges.
  2. **VMProtect Black Box (`erto3e4rortoergn.exe`):** `9.6 MB` of `erto3e4rortoergn.exe` is virtualized/encrypted under `.vmp` and runs with `requireAdministrator` UAC elevation. Its inner logic cannot be statically audited without dynamic unpacking or VMProtect devirtualization.

---

## 2. End-to-End Execution Loop

```text
VelocityLite.exe (x64 .NET 10 Apphost)
  └─▶ VelocityLite.dll (WPF UI + embedded Monaco_Editor.zip -> %LOCALAPPDATA%\Velocity Ui\Monaco Editor)
        ├─▶ DefenderControl.CheckAndWarnAsync(): hidden PowerShell Get-MpComputerStatus / Get-MpPreference (read-only)
        └─▶ VelocityApi.dll (VelAPI.StartCommunication())
              ├─▶ AutoUpdate(): fetches realvelocity.xyz/assets/{download_links.json, current_version.txt}
              │     └─▶ AES-256-GCM decrypts L1/L2 URLs -> overwrites Bin\Decompiler.exe & Bin\erto3e4rortoergn.exe
              ├─▶ Spawns Bin\Decompiler.exe (dummy console-hiding std::cin.get() stub)
              └─▶ On Inject / AutoInject targeting RobloxPlayerBeta.exe <pid>:
                    └─▶ Spawns Bin\erto3e4rortoergn.exe <pid> (elevated VMProtect injector)
                          └─▶ Injects RobloxPlayerExecutor.so (disguised unpacked x64 DLL) into RobloxPlayerBeta.exe
                                └─▶ DllMain -> spawns keysystem/HWID check + NamedPipe server:
                                      \\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>
                                      ▲
                                      │ Base64("setworkspacefolder: ...") & Base64(lua_script)
                                      └─ VelAPI.Execute() / CommunicationTimer (100 ms)
```

---

## 3. Proof of Plain-Text Code Recovery

### A. Managed C# (`VelocityApi.dll` & `VelocityLite.dll`)

**1. Auto-Updater & Injector Launch — `decompiled/VelocityApi/VelocityAPI/VelAPI.cs`:**
```csharp
// AutoUpdate() decrypts L1 (Decompiler.exe) & L2 (erto3e4rortoergn.exe) using AES-256-GCM + PBKDF2-SHA256
requestUri  = AESEncryption.Decrypt(downloadUrlData.L1, downloadUrlData.question);
requestUri2 = AESEncryption.Decrypt(downloadUrlData.L2, downloadUrlData.question);
...
if (result2 != text) {
    File.WriteAllBytes("Bin\\erto3e4rortoergn.exe", client.GetAsync(requestUri2).Result.Content.ReadAsByteArrayAsync().Result);
    File.WriteAllBytes("Bin\\Decompiler.exe",     client.GetAsync(requestUri).Result.Content.ReadAsByteArrayAsync().Result);
}

// Attach(int pid) passes ONLY the Roblox PID to erto3e4rortoergn.exe:
Process.Start(new ProcessStartInfo {
    FileName = "Bin\\erto3e4rortoergn.exe",
    Arguments = $"{pid}",
    UseShellExecute = false
}).WaitForExit();
```

**2. Named Pipe IPC — `decompiled/VelocityApi/coms/NamedPipes.cs`:**
```csharp
public static string luapipename = "uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh";
...
using NamedPipeClientStream namedPipeClientStream =
    new NamedPipeClientStream(".", $"{luapipename}_{pid}", PipeDirection.Out);
namedPipeClientStream.Connect();
using (StreamWriter streamWriter = new StreamWriter(namedPipeClientStream, Encoding.Default, 999999)) {
    streamWriter.Write(script); // Base64-encoded Lua script or "setworkspacefolder: ..."
}
```

**3. Read-Only PowerShell Defender Check — `decompiled/VelocityLite/VelocityLite.Controls/DefenderControl.cs`:**
```csharp
FileName = "powershell.exe",
Arguments = "-NoProfile -NonInteractive -WindowStyle Hidden -Command \"Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force; Import-Module ConfigDefender; $status = Get-MpComputerStatus; $prefs = Get-MpPreference; [PSCustomObject]@{ AMServiceEnabled = $status.AMServiceEnabled; AntispywareEnabled = $status.AntispywareEnabled; RealTimeProtectionEnabled = $status.RealTimeProtectionEnabled; NISEnabled = $status.NISEnabled; ExclusionPath = $prefs.ExclusionPath } | ConvertTo-Json -Depth 3\"",
```
*Confirmed read-only:* never invokes `Add-MpPreference` or `Set-MpPreference`.

**4. Developer Easter Egg — `decompiled/VelocityLite/VelocityLite/Velocity_Decrypt.cs`:**
```csharp
namespace VelocityLite;

public static class Velocity_Decrypt
{
	public const string Comment = "Shitty backend for the main window. A lot of the code should be put into separate classes ";

	public const string DecompilerNote = "Also Hello decompiler! (skid) (that's if you manage to deobfuscate this monstrosity of a codebase _without_ losing your mind).";

	public const string Note = "Thank my son for keeping me up during nights giving me time to work on this :P -- Azul 18/02/2026. ";

	public const string NoteLeave = "if you're wondering why I left the roblox exploiting community, check out my rant at:https://gist.github.com/Azulezzz/18ff737f2d33c4fd1e448b082ae58549";

	public const string NoteLeaveA = "I'm getting married this or next year, Lucky me! : ) ";

	public const string NoteSpecial = "and if you're wondering how my son is doing, he's fine and happy, he recently said his first words, he'll also be a big brother in a few months too : )";

	public const string Goodbye = "Oh well its time for you to go, how sad :C Have a good day Mr -- Azul";
}
```

---

### B. Reconstructed Native C/C++ (`Decompiler.exe`, Carved x86 Stub, `RobloxPlayerExecutor.so`)

**1. `Velocity/Bin/Decompiler.exe` (`.text` @ `0x140001000..0x14000102d`):**
```cpp
#include <iostream>
#include <windows.h>

int main() {
    if (HWND hwnd = GetConsoleWindow())
        ShowWindow(hwnd, SW_HIDE);
    std::cin.get();
    return 0;
}
```

**2. Carved Embedded x86 PE (`decompiled/erto3e4r_embedded_x86.bin` @ `erto3e4rortoergn.exe+0x1cf784`, `3,584` B, SHA-256 `86ffd39f8c53924a25935a4e1667487c2a63c7c8313e4d4f6bb13a9ac742db3b`):**
Full disassembly in `decompiled/erto3e4r_embedded_x86.asm`; full C source in `decompiled/erto3e4r_embedded_x86.c`. Summary:
```c
// "<self>" "<target_pid>" "<exe_path>" ["<extra_args>"]
DWORD target_pid = parse_uint(pid_str);
HANDLE hProc = OpenProcess(PROCESS_ALL_ACCESS, FALSE, target_pid);
TerminateProcess(hProc, 0);
if (ds_sel & 4) Sleep(1000);
Sleep(1000);
GetStartupInfoA(&si);
si.cb = sizeof(STARTUPINFOA);
si.dwFlags = STARTF_USESHOWWINDOW;
si.wShowWindow = SW_SHOWNORMAL;
CreateProcessA(extra_args[0] ? NULL : exe_path_or_cmdline,
               extra_args[0] ? exe_path_or_cmdline : NULL,
               NULL, NULL, FALSE, CREATE_NEW_CONSOLE | NORMAL_PRIORITY_CLASS, NULL, NULL, &si, &pi);
ExitProcess(0);
```

**3. `Velocity/Bin/RobloxPlayerExecutor.so` (Full disassembly & pseudocode in `decompiled/RobloxPlayerExecutor_code_analysis.md`):**
- **`DllMain` (`0x180170ff0`):** Calls `DisableThreadLibraryCalls`, spawns initialization/executor thread (`0x18015f180`); on `DLL_PROCESS_DETACH`, signals stop event, cancels pipe I/O (`CancelIoEx`), closes WebSocket (`WinHttpWebSocketClose`), frees console, and unhooks.
- **Named Pipe Server (`0x1801721c0`):** Reads PID from `gs:[0x40]`, creates `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>` via `CreateNamedPipeA(..., PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED, PIPE_REJECT_REMOTE_CLIENTS, ...)`, waits via `ConnectNamedPipe` + `WaitForMultipleObjects`, and dispatches Base64 payloads to the Luau VM.
- **`vel::modules::http::rbx_request` (`0x180061140`, `"Cookies"` xref):** Parses Lua table fields `Url`, `Method`, `Headers`, `Cookies`, and `Body`. Iterates `Cookies` table key/value pairs into `"<key>=<val>; "` and appends a `"Cookie"` HTTP header for `WinINet`/`WinHTTP` requests—**not** browser cookie theft.
- **Registry & Keysystem/HWID Routines:**
  - `0x180005b80`: Reads `HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid` for HWID.
  - `0x180006b60`: Sends `{"key":"...","hwid":"...","legacy_hwid":"...","product":"roblox"}` to `https://getvelocity.llc/api/v1/license/auth` (`transit-req: velocity-v1`).
  - `0x1801705b0` & `0x18016f650`: Reads/deletes/saves `HKCU\Software\Velocity\LicenseKey` (`RegOpenKeyExA`/`RegCreateKeyExA`/`RegSetValueExA`); "Get Key" button invokes `ShellExecuteA("open", "https://realvelocity.xyz/keysystem")`.
  - `0x18001b170`: Writes `HKCU\Software\Roblox\Ambient\SessionCacheId` (`RegCreateKeyExW` / `RegSetValueExW`).

---

## 4. Malware vs. False Positive Analysis

### Why Antivirus / Windows Defender Flags Velocity
1. **Process Injection & Elevated Manifest:** `erto3e4rortoergn.exe` carries `<requestedExecutionLevel level='requireAdministrator' />` and injects a DLL (`RobloxPlayerExecutor.so`) into `RobloxPlayerBeta.exe`—behavior heuristically indistinguishable from malware process injection.
2. **VMProtect Packing & Reputation:** `erto3e4rortoergn.exe` has a `9.6 MB` `.vmp` section (`7.98` max entropy), unnamed high-entropy sections, stripped import table, and ships alongside `VMProtectSDK64.dll`—a packer heavily abused by malware, triggering generic `VMProtect` / `HackTool` / `GameHack` signatures.
3. **Hidden PowerShell Defender Query:** `DefenderControl.cs` invokes `powershell.exe -WindowStyle Hidden -ExecutionPolicy Bypass` to read `Get-MpComputerStatus` and `Get-MpPreference` (`ExclusionPath`), which behavioral sensors flag as Defense Evasion reconnaissance even though it only reads status.
4. **Disguised `.so` Extension:** `RobloxPlayerExecutor.so` is actually a Windows x64 PE DLL renamed `.so` to evade naive extension-based filtering.

### Verified Clean vs. Real Residual Risks
- **Verified Clean (by static audit):**
  - `VelocityLite.dll` (`.NET` UI + `19.22 MB` PNG/font/`Monaco_Editor.zip` resources; WebView2 `History` contains only local `Monaco Editor/index.html`).
  - `VelocityApi.dll` (except the unsigned auto-updater below).
  - `Decompiler.exe` (harmless 5-line dummy console-hiding wait stub).
  - `RobloxPlayerExecutor.so` (unpacked x64 DLL; all HTTP/registry/HWID APIs map strictly to Roblox Luau executor features and `getvelocity.llc`/`realvelocity.xyz` keysystem licensing).
  - `erto3e4r_embedded_x86.bin` (minimal 3,584-byte process-kill/relaunch helper stub).
- **Real Security Risks Remaining:**
  1. **Unauthenticated Auto-Updater (`VelAPI.AutoUpdate`):** Overwrites `Bin\Decompiler.exe` and `Bin\erto3e4rortoergn.exe` from remote `realvelocity.xyz` URLs without signature or hash checks, creating a direct supply-chain / RCE exposure if the server or DNS/TLS path is compromised.
  2. **Opaque `.vmp` Layer (`erto3e4rortoergn.exe`) — RESOLVED IN PHASE 5:** Dynamically unpacked in RAM via `phase5_dump_erto3e4r.py` (see Section 5 below). Its decrypted `.text` (`0x140001000`, `72,231` disassembled instructions) and `.rdata` (`0x140041000`, `3.13 MB`) reveal a self-contained **Velocity Key System** client + **PoolParty (`IoCompletion` / `TP_DIRECT`) + `NtCreateSection`** injector carrying an exact byte-for-byte embedded copy of `RobloxPlayerExecutor.so` (`3,194,368` bytes at `0x14004f590`). No credential stealer, browser/Discord token grabber, or persistence mechanism was found.

---

## 5. Phase 5: Live Dynamic Test & RAM Unpacking (`erto3e4rortoergn.exe`)

### Execution Harness & Runtime Behavior
- **Harness:** `phase5_dump_erto3e4r.py` captured before/after snapshots of `Velocity/Bin/`, `%TEMP%`, `%APPDATA%`, and `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`, copied `C:\Windows\System32\notepad.exe` to a temp directory as `RobloxPlayerBeta.exe`, and launched `Velocity/Bin/erto3e4rortoergn.exe <decoy_pid>` (`CREATE_SUSPENDED` → `ResumeThread` + `10 ms` polling, `10.0 s` observation window).
- **Decoy Observation:** On Windows 11, `C:\Windows\System32\notepad.exe` behaves as an AppX forwarder stub that exits immediately with code `0` when copied outside `System32` (`baseline committed regions=0`, `decoy_still_alive_at_end=false`), so `decoy_new_regions_dumped` was `0`.
- **In-Memory Unpacking:** `erto3e4rortoergn.exe` loaded at `0x140000000` and decrypted its packed Section 0 (`0x140001000`, `262,144` bytes `IMAGE_RX`) and Section 1 (`0x140041000`, `3,284,992` bytes `IMAGE_R`) in RAM at `t ≈ 1,589.6–1,721.6 ms`.
- **Stdout / Stderr / Exit:** `stdout=""`, `stderr=""`; process remained alive waiting on its `"Velocity Key System"` modal dialog (`DialogBoxIndirectParamW`) until terminated at the `10.0 s` timeout (`exit_code=1`).
- **Child Processes:** Only `conhost.exe` (`\??\C:\Windows\system32\conhost.exe 0x4`).
- **Network Activity:** Caught active HTTPS connection `192.168.31.70:33320 -> 104.26.8.138:443 (ESTABLISHED)` (`Cloudflare` edge IP for `getvelocity.llc`) at `t = 1,721.6 ms` during Run 1, with private-heap TLS/HTTP traces (`getvelocity.llc`, `Server: cloudflare`, `Saved key rejected: Key not found`) confirming it performed license authentication against `https://getvelocity.llc/api/v1/license/auth` and halted at the key-entry prompt because no valid key existed in `HKCU\Software\Velocity\LicenseKey`.
- **Filesystem & Registry Diffs:**
  - `Velocity/Bin/`: **0** added, removed, or modified files.
  - `HKCU\Software\Microsoft\Windows\CurrentVersion\Run`: **0** added, removed, or modified entries.
  - `%TEMP%` & `%APPDATA%`: **0** files dropped by `erto3e4rortoergn.exe` (only unrelated background IDE/remotion-tmp artifacts: `language_server.log` / `Antigravity\Cache`, and `297d9bf6-5890-4b9d-a7f4-09944be1fdbb.tmp` in `D:\remotion-tmp`).

### Decrypted RAM Strings & Unpacked Code Findings
- **Artifacts Generated:**
  - `ram_dump/` (`erto_early`, `erto_unpacked`, `erto_late`, `erto_final` memory region dumps).
  - `decompiled/erto3e4r_ram_strings.txt` (`12,034` unique target-image `0x140000000+` & private-heap strings; `273,135` total unique strings across all dumped regions).
  - `decompiled/erto3e4r_ram_disasm.asm` (`86` executable regions; `72,231` Capstone x64 instructions from unpacked Section 0 `0x140001000`).
- **Key Discoveries in Unpacked Memory:**
  1. **Embedded `RobloxPlayerExecutor.so` Payload (`0x14004f590`):** Unpacked `.rdata` (`0x140041000 + 0xe590`) contains a **100% byte-for-byte identical copy** (`3,194,368` bytes / `0x30be00`) of `Velocity/Bin/RobloxPlayerExecutor.so`. At `0x140012e6a..0x140012f04`, the unpacked injector writes `0x30be00` bytes from `0x14004f590` to a temporary file (`temp_directory_path`) and cleans it up afterward.
  2. **Built-In Key System & HWID Auth (`0x140001000..0x14000ebdd`, `0x140365d78..0x140366b8c`):** Uses XTEA/SSE string obfuscation (`0x140001060..0x140001108`), reads `HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid` and `HKCU\Software\Velocity\LicenseKey`, encrypts requests via `bcrypt.dll` (`SHA256`, `ChainingModeGCM`), posts to `https://getvelocity.llc/api/v1/license/auth` (`transit-req: velocity-v1`), and displays the `"Velocity Key System"` dialog (`VcyCtrl` subclass property for UI hover timers) if no valid key is found.
  3. **PoolParty (`IoCompletion`) + `NtCreateSection` Injection (`0x140017100..0x140017438`):** Enumerates target process handles via `NtQueryInformationProcess(..., ProcessHandleInformation = 0x33)`, duplicates handles, checks `NtQueryObject(..., ObjectTypeInformation = 2)` for `L"IoCompletion"`, scans target `PAGE_READWRITE` memory (`VirtualQueryEx` + `ReadProcessMemory`) for `0x48` contiguous zero bytes (`TP_DIRECT`), writes the `TP_DIRECT` callback (`WriteProcessMemory`), and triggers execution via `ZwSetIoCompletion` (alongside `NtCreateSection` references at `0x14035b520`).

### Final Phase 5 Verdict
- **`erto3e4rortoergn.exe` is a dedicated Velocity license-gated PoolParty DLL injector—not info-stealing or backdoor malware.**
- Once unpacked in RAM, every capability in `erto3e4rortoergn.exe` maps directly to: (1) Velocity keysystem authentication (`getvelocity.llc`), (2) extracting its embedded `RobloxPlayerExecutor.so` payload, and (3) injecting it into the target Roblox PID via `IoCompletion` (`PoolParty`) / `NtCreateSection`. No browser/Discord/crypto-wallet harvesting, keylogging, arbitrary command-and-control, or registry/startup persistence was observed either dynamically or in the unpacked code and strings.
- **Remaining Operational Risk:** `VelocityApi.dll`'s unverified `AutoUpdate()` still overwrites `Bin\erto3e4rortoergn.exe` and `Bin\Decompiler.exe` from `realvelocity.xyz` without signature or hash verification and executes `erto3e4rortoergn.exe` elevated (`requireAdministrator`).

---

## 6. Phase 6: Deep Internals — PoolParty Injection & Roblox Engine Offsets

### A. `erto3e4rortoergn.exe` Unpacked Injection Reconstruction (`decompiled/erto3e4r_poolparty_injector.c`)
- **No Hardcoded Roblox/Hyperion RVAs:** `erto3e4rortoergn.exe` carries **zero** hardcoded `RobloxPlayerBeta.exe` RVA offsets. Its only target-specific identifiers are `"RobloxPlayerBeta.exe"` (21-byte XTEA-encrypted string at `0x14001bc40..0x14001bf57`, checked via `CreateToolhelp32Snapshot` at `0x140016e70`) and `"ntdll.dll"` / `"NtCreateSection"` (`0x14004eb98` / `0x14035b520`), which it scans and patches in the remote process (`0x14001c528..0x14001c632`) to bypass Hyperion's user-mode `NtCreateSection` hook before loading the DLL.
- **Payload Writer (`0x140012b60..0x140012f34`):** Does **not** map `RobloxPlayerExecutor.so` directly via `NtCreateSection`/`NtMapViewOfSection`. Instead, it decrypts `"%s%sbin\\RobloxPlayerExecutor.so"` via 32-round SSE XTEA (`key @ 0x14004f510`), writes the `3,194,368`-byte (`0x30be00`) embedded `RobloxPlayerExecutor.so` from `0x14004f590` to `%TEMP%\bin\RobloxPlayerExecutor.so`, and writes that path into the target via `VirtualAllocEx` + `WriteProcessMemory`.
- **Shellcode Cave + PoolParty Variant 7 (`0x140011c80..0x140012b32` → `0x140017040..0x1400174d3`):**
  1. Copies the embedded x64 `LoadLibraryA` stub (`0x140011a50..0x140011c70`, which verifies `"robloxplayerexecutor.so"` in the path string), patches `KERNELBASE.dll!LoadLibraryA` (`0xaabbccddeefa`) and the remote DLL path (`0xaabbccddeefb`), and writes it into an existing remote RX code cave found via `VirtualQueryEx` (`0x1400169a0`).
  2. Enumerates target handles via `NtQueryInformationProcess(ProcessHandleInformation [0x33])`, duplicates each handle (`DuplicateHandle`), queries `NtQueryObject(ObjectTypeInformation [2])` for `L"IoCompletion"`, locates `0x48` contiguous zero bytes in a remote `PAGE_READWRITE` region, writes `TP_DIRECT` (`Callback = remote_cave_va` at `+0x38`), and fires `ZwSetIoCompletion`.

### B. `RobloxPlayerExecutor.so` Engine Offsets & Execution Pipeline (`decompiled/RobloxPlayerExecutor_internals.md`)
- **`38` Unique Rebased `RobloxPlayerBeta.exe` RVAs (`phase6_roblox_offsets.py`):** Initialized in `0x180001080..0x18000155d` via `GetModuleHandleA(NULL) + RVA` (plus `0x18000a28b` PEB `gs:[0x60]` fallback), including:
  - `0x9aae938` (`TaskScheduler` singleton), `0x3524830` / `0x9bb0` (`TaskScheduler` lock/unlock), `0x2044d70` (`ScriptContext::getGlobalState`), `0x1efbc30` (`luau_load`), `0x207bfb0` (`ScriptContext::task_defer`), `0x4ed9070` (`StandardOut::print`), `0x4ed9860` / `0x4eda770` (`RunService` signal hook), `0x1d8eb40` / `0x8840` / `0x8920778` (`Identity` & `Capabilities`), `0x6ae6fb8` (`luaO_nilobject`), `0x6ae6e70` (`luaH_dummynode`), and `0x99c3990` (startup `0x1800`-byte vtable shadow hook).
- **Key Struct Offsets:** `TaskScheduler +0xc8/+0xd0` (`JobsStart`/`JobsEnd`, stride `0x10`), `RenderJob +0x1e0` / `PreRenderJob +0x1c8` → `+0x20` (`RenderView`) → `+0xaf0` (`VisualEngine`) → `+0x1f8` (`DataModel`, `+0x5e8 == 0x1f`), `Instance +0x70` (`Children`), `GlobalState +0x210` (split-32-bit encrypted `lua_State*`), `ScriptContext +0x1a0` / `+0xa60`, `ExtraSpace +0x00` (`Identity`) / `+0x28` (`Capabilities`).
- **Execution Loop:** `DllMain` (`0x180170ff0`) → `0x1801705b0` (keysystem + TaskScheduler `WaitingHybridScriptsJob` vtable shadow hook at `0x180179980` + Named Pipe `0x1801721c0`) → Base64 decode (`0x180171be0`) → frame-step drain (`0x18017a880`) → `Luau::compile` (`0x18006a3e0`) → bytecode compress/sign (`0x18006b5f0`) → `luau_load` (`0x1efbc30`) → `task_defer` (`0x207bfb0`).

### Hook Verification Addendum
1. **`RobloxBase + 0x99c3990` Telemetry Lifecycle Shadow Hook (`0x180170d4c..0x180170dc0` → `0x18019ef90`):**
   - Clones `0x1800` bytes from `*(*(RobloxBase + 0x99c3990) + 0x18) + 0x10` (`[0x1802f7d90]`) into `[0x1802f7d78]`, saves `orig_vtable[0]` to `[0x1802f7d70]`, and overwrites **only `vtable[0]`** with **`0x18019ef90`** (never restored on detach; contains no DirectX/ImGui calls).
   - `0x18019ef90` intercepts Roblox's internal Telemetry/EventIngest callback: extracts key `"eventName"` (`0x18019e890` → `0x18019e770` → `0x18019e600`), checks printable ASCII length `1..0x80`, enqueues a `0x28`-byte task (vtable `0x1802acc08`, run `slot[1]` `0x18019f310` → `0x18019f1e0`) onto Velocity's `ThreadPool` (`0x18015f180`), and calls `orig_vtable[0]`.
   - `0x18019f1e0` matches `"datamodel_init_begin"`, `"TelemetryProtocol"`, and `"replicated_first_finished"` to invoke `0x18019e960` (and `0x18019eec0` on `"replicated_first_finished"`), resetting cached DataModel/ScriptContext state across teleports/server joins and signaling auto-execute readiness.
2. **`RobloxBase + 0x7533430` & `0x744fdf0` RakNet Packet Hooks (`0x1801a3230..0x1801a34e5`):**
   - Called from `0x18017bbb4` to install Velocity's `raknet` Lua API hooks (`raknet_packet_mt`, `raknet.send`, `send_hooked`, `receive_hooked`) via `0x7d0`-byte shadow vtable copies (`0x1801a31d0`):
     - **Outgoing (`ClientReplicator` / `RobloxBase + 0x7533430`):** Traverses `DataModel` → `"NetworkClient"` → `"ClientReplicator"`, verifies `*(*(ClientReplicator)) == RobloxBase + 0x7533430` (`[0x1802f7ff0]`), saves `vtable[0x480]` (`[0x1802f7dd0]`), and hooks it with **`0x1801a2f10`** (captures outgoing `"RAKNET!!"` / `0x52414b4e45542121` packets up to `0x1000` bytes on the TaskScheduler thread before calling `orig`).
     - **Incoming (`"Net PacketReceive"` / `RobloxBase + 0x744fdf0`):** Scans TaskScheduler job `"Net PacketReceive"` (`0..0x400`, sub-objects `0..0x200`) for vtable `RobloxBase + 0x744fdf0` (`[0x1802f7fc0]`), saves `vtable[0xa0]` (`[0x1802f7dc8]`), and hooks it with **`0x1801a2720`** (injects queued synthetic packets from `[0x1802f7db0..0x1802f7dc0]`, drops blocked packet IDs via FNV-1a hash set `0x1802f6c88`, or rewrites byte ranges in-place via hash map `0x1802f6c48` before calling `orig`).
3. **`NtCreateSection` Hook Bypass Patch (`0x14001c528..0x14001c642` in `decompiled/erto3e4r_ram_disasm.asm`):**
   - Resolves target `"ntdll.dll"!"NtCreateSection"` (`0x140016950`), reads 5 bytes via `ReadProcessMemory` (`0x14001c574`), and uses `0x140019c30` to follow any `E9 rel32` or `FF 25` inline hook to its target `rdi` (returning `0` if unhooked).
   - Overwrites **2 bytes** at `rdi` with **`0xE8EB`** (`EB E8` = `jmp short -0x18`) under `VirtualProtectEx(PAGE_EXECUTE_READWRITE [0x40])` → `WriteProcessMemory` (`0x14001c609`) → `VirtualProtectEx(oldProt)` (`0x14001c62c`), then immediately calls the shellcode/PoolParty launcher `0x140011c80`.
   - **Restoration Check:** **Not restored** — `0x14001c642..0x14001c6c2` (`L28954..L28987`) only destructs local buffers and returns `1`, with zero subsequent `WriteProcessMemory` or restore calls anywhere in `erto3e4r_ram_disasm.asm`.

---

## 7. Phase 7: Complete Guardrail-Bypass & Luau Engine Bridge

### A. Exact `erto3e4rortoergn.exe` Guardrail-Bypass & Shellcode Internals (`decompiled/erto3e4r_ram_disasm.asm`)
1. **`ntdll.dll!NtCreateSection` Inline-Hook Patch (`0x14001c528..0x14001c6c2`):**
   - Resolves `NtCreateSection` in remote `ntdll.dll` (`0x140016950`), reads 5 bytes (`ReadProcessMemory`), and calls `0x140019c30` to detect `0xE9` rel32 `JMP` (`target = addr + 5 + rel32`) or `0xFF 0x25` indirect `JMP` (`target = *(uint64*)(buf + 6)`).
   - Writes **`EB E8`** (`0xe8eb` little-endian = `jmp short -0x18`) directly over the resolved hook target `rdi` via `VirtualProtectEx(PAGE_EXECUTE_READWRITE [0x40])` → `WriteProcessMemory` (`0x14001c609`) → `VirtualProtectEx(oldProt)` (`0x14001c62c`).
   - **No Restoration:** After `0x14001c642` (`call 0x140011c80`), neither `0x14001c642..0x14001c6c2` nor `0x14001740a..0x1400174c5` (`ZwSetIoCompletion` + `CloseHandle`) restores the 2 patched bytes, scrubs the remote path allocation, or clears `TP_DIRECT`.
2. **Embedded x64 `LoadLibraryA` Shellcode Stub & Launcher (`0x140011a49..0x140012b32`):**
   - `0x140011c80` copies the 545-byte stub (`0x140011a50..0x140011c70`, delimited by `0xcc 0xcc` at `0x140011c71`), writes `"%s%sbin\\RobloxPlayerExecutor.so"` into a `VirtualAllocEx(..., PAGE_READWRITE)` allocation (`rsi`), XTEA-decrypts `"KERNELBASE.dll"` and `"LoadLibraryA"` (`0x140011d85..0x14001268d`) to resolve the remote `LoadLibraryA` address (`r8`), patches sentinel QWORDs **`0xaabbccddeefa` → `remote_LoadLibraryA`** and **`0xaabbccddeefb` → `remote_dll_path`**, locates an existing remote `RX` code cave via `VirtualQueryEx` (`0x1400169a0`), writes the stub (`PAGE_EXECUTE_WRITECOPY [0x80]` → `WriteProcessMemory` → `PAGE_EXECUTE_READ [0x20]`), and triggers PoolParty Variant 7 (`0x140017040` → `TP_DIRECT.Callback = cave_va` → `ZwSetIoCompletion`).
   - **Stub Execution (`0x140011a50..0x140011c70`):** On worker wakeup, verifies `*[r8] != 0`, ASCII-lowercases (`+0x20`) while sliding across `[r8]` for **`"robloxplayerexecutor.so"`** (`23` bytes), loads `rcx = r8`, and tail-jumps (`jmp rax`) directly into `KERNELBASE.dll!LoadLibraryA` (returning cleanly via `ret` if the check fails).

### B. Verification of Remaining Engine Hooks in `RobloxPlayerExecutor.so`
| Hook Setup | Target Object / Engine Offset | Hook Handler(s) | Verified Role |
|---|---|---|---|
| `0x180170d4c..0x180170dc0` | `*(*(RobloxBase + 0x99c3990) + 0x18) + 0x10` (`0x1800`-byte shadow vtable, `vtable[0]` only) | `0x18019ef90` → `0x18019f1e0` (`ThreadPool`) | **Telemetry / DataModel Lifecycle Hook:** Extracts `"eventName"` from Roblox's EventIngest/Telemetry table (`0x18019e890` → `0x18019e600`). Triggers state reset (`0x18019e960`) & auto-execute readiness (`0x18019eec0`) on `"datamodel_init_begin"`, `"TelemetryProtocol"`, and `"replicated_first_finished"` across teleports. Never unhooked on detach; no DirectX/ImGui calls. |
| `0x1801a3230..0x1801a34e5` | `ClientReplicator` (`RobloxBase + 0x7533430`, `vtable[0x480]`) & `"Net PacketReceive"` (`RobloxBase + 0x744fdf0`, `vtable[0xa0]`) | `0x1801a2f10` (Send) & `0x1801a2720` (Receive) | **Post-Attach `raknet` API Hooks (`0x7d0`-byte shadow vtables):** `0x1801a2f10` captures outgoing `"RAKNET!!"` payloads (`≤ 0x1000` bytes) on the main scheduler thread; `0x1801a2720` injects synthetic incoming packets (`0x1802f7db0`), drops blocked packet IDs (`0x1802f6c88`), and rewrites byte ranges (`0x1802f6c48`). |
| `0x18017bed0..0x18017c139` | `RunService + 0x2b8` (`0x4eda770` + `0x4ed9860`) | `0x18017bdd0` | **Per-Frame Scheduler Heartbeat Hook:** Stamps `[TaskScheduler + 0x38] = gs:[0x48]` (main thread ID check used by `0x1801a2f10`), increments frame counter `[0x1802f7d30]`, checks pacing (`[0x1802f7d58]`), and drives `0x18017b910`. |

### C. Bytecode Encoding/Signing (`0x1801755e0` / `0x180169c80`) & Custom Luau Environment (`0x180173de0`)
1. **Execution Bytecode Pipeline (`0x1801755e0` → `0x180110140` → `0x1801757b0`):**
   - **Compile + Opcode Mapping (`0x1801755e0` → `0x1800d8cc0`):** Compiles Luau source (`optLevel = 1`, `debugLevel = 2`, `Vector3.new` ctor config) using custom `BytecodeEncoder` (`0x1802abe00` / `0x180175480`), which remaps every bytecode instruction opcode byte via **`*(uint8_t*)((*(RobloxBase + 0x76a9b20)) + ((op * 0xe3) & 0xff))`** (`op * 227 mod 256` indexed into Roblox's live opcode table).
   - **Direct Uncompressed Load & Capability Stamp:** Unlike `RSB1`-compressed game scripts, both `loadstring` (`0x18016a410 → 0x18016a140`) and the pipe runner (`0x180175900 → 0x180175ce5`) pass raw compiled+remapped bytecode straight into Velocity's statically-linked `luau_load` (`0x180110140 → 0x18010fb70 → 0x18010e390`, validating bytecode `version ∈ [3, 14]` and `typesVersion ∈ [1, 3]`), recursively stamp `Proto + 0x07 = 0x7f` and obfuscated `Proto->userdata` at `+0x28 = (proto + 0x28) ^ [0x1802f00f0]` across all child protos (`0x1801757b0`), and schedule via `task_defer` (`0x207bfb0`).
   - **`RSB1` + ZSTD Usage (`0x180169c80`):** Used only for **reading/decompiling** existing game scripts (`getscriptbytecode`, `dumpstring`, `decompile`): strips optional `0xe009325b4a107a52` prefix, unmasks bytes with `(RSB1[i % 4] ^ hdr0) - (i * 0x29)`, verifies ZSTD magic `0xfd2fb528` at `+8`, and calls `ZSTD_decompress` (`0x1801a4de0`).
2. **Complete Custom Luau API Surface (`0x180173de0 → 0x180174b30`, 21 Modules at `0x18023fc90..0x18023fd38` + `0x180165880`):**
   - **Actors / Parallel (`0x180031eb0`, `0x180034190`):** `getactors`, `getactorthreads`, `isparallel`, `run_on_actor`, `run_on_thread`, `create_comm_channel`, `get_comm_channel`
   - **Hooking & Closure Forgery (`0x180038850`, `0x180168580`, `0x180165880`):** `hookfunction`, `hookmetamethod`, `restorefunction`, `replaceclosure`, `newcclosure`, `newlclosure`, `clonefunction`, `checkcaller`, `isexecutorclosure`, `isfunctionhooked`, `getfunctionhash`, `comparefunctions`, `setstackhidden`, `getrawmetatable`, `setrawmetatable`, `setreadonly`, `makereadonly`, `makewritable`, `isreadonly`, `getnamecallmethod`, `setnamecallmethod` (plus `game` `__index`/`__namecall` overrides)
   - **Reflection, Signals & Game Interaction (`0x180029180`, `0x18002f0f0`, `0x180071fa0`, `0x1800350d0`):** `getinstances`, `getnilinstances`, `getscripts`, `compareinstances`, `cloneref`, `gethui`, `firetouchinterest`, `fireclickdetector`, `fireproximityprompt`, `getconnections`, `firesignal`, `defersignal`, `replicatesignal`, `cansignalreplicate`, `gethiddenproperty`, `sethiddenproperty`, `isscriptable`, `setscriptable`, `isnetworkowner`, `getcallbackvalue`, `cache` (`invalidate`/`iscached`/`replace`)
   - **GC, Bytecode & Debug (`0x18016c6b0`, `0x1800151f0`, `0x180015da0`):** `getgc`, `filtergc`, `loadstring`, `getloadedmodules`, `getscriptbytecode`, `dumpstring`, `getscripthash`, `getscriptclosure`, `decompile`, `getcallingscript`, `getrunningscripts`, `getsenv`, `getmenv`, `getgenv`, `getrenv`, `getreg`, `debug.{getconstant,setconstant,getproto,getupvalue,setupvalue,getstack,setstack,getinfo,getregistry,getcallstack}`
   - **Identity, Engine & Network (`0x18016daa0`, `0x1801a1b70`, `0x1800625d0`, `0x18008ff90`):** `getidentity`/`setidentity`/`setthreadidentity`, `getfflag`/`setfflag`, `gethwid`, `getfpscap`/`setfpscap`, `queue_on_teleport`, `raknet` (`add_send_hook`, `add_receive_hook`, `send`, `block`, `desync`, `stats`), `http` (`request`, `httpget`, `httppost`, `getobjects`), `WebSocket.connect`
   - **UI, Input, FS & Crypto (`0x18008be60`, `0x18015eb00`, `0x18001dc70`, `0x180025740`, `0x180075380`, `0x1800563f0`):** `Drawing.new`, `mouse1click`/`mouse2click`/`mousemoveabs`/`keypress`, `readfile`/`writefile`/`makefolder`/`listfiles`/`getcustomasset`/`setclipboard`, `openfiledialog`/`savefiledialog`, `rconsole*`/`messagebox`, `crypt` (`encrypt`/`decrypt`/`hash`/`hmac`/`lz4compress`/`base64`)

---

## 8. Phase 8: Deep Subsystems (Decompiler, D3D11/ImGui, Closure Engine, Crypto & VMP Map)

Phase 8 traced six previously untouched subsystems across `Velocity/Bin/RobloxPlayerExecutor.so` and the unpacked RAM image of `Velocity/Bin/erto3e4rortoergn.exe`:

1. **In-Process Luau Decompiler (`0x18016afa0`, `"Velocity decompiler v1.0.3"`):**
   - Registered as `"decompile"` (`0x18016c8c4..0x18016c8ed` -> `0x18016afa0`), reading raw script bytecode via `0x18016ae40` and lifting **100% locally** (`0x180160b20` -> `0x1801982e0` -> `0x180197910`, fallback `-- no bytecode supplied\n` at `0x180198670`) with **zero** network or IPC calls.
   - `0x1801982e0` resolves Roblox's shuffled `0x101`-byte opcode permutation map at `[0x1802f88c0]` (`0x18019d680`/`0x18019d7e0` + fallback solver `0x18019dd70`), rewrites `Proto` instructions in-place (`Proto` stride `0xd0`, `[r9+0x20]..[r9+0x28]`), and runs CFG/IR lifting (`0x1801868c0`) + AST structuring (`0x180197380`).
2. **D3D11 SwapChain Hijack & ImGui Overlay (`0x180112390`, `Drawing.new` at `0x18008b5a0`):**
   - Zero `d3d11.dll`/`dxgi.dll` IAT imports. Locates `"RenderJob"` via `0x18017a6e0`, walks `*(RenderJob + 0x1e0) -> +0x20 -> +0xd8 -> +0x80` to obtain `IDXGISwapChain*`, hooks `GWLP_WNDPROC` (`SetWindowLongPtrW(-4, 0x180112300)`), clones a `0x200`-byte shadow vtable (`[0x1802f7bb8]`), and hooks **Slot 8 `Present`** (`+0x40` -> `0x1801121e0`) and **Slot 13 `ResizeBuffers`** (`+0x68` -> `0x180112270`).
   - `Present` lazily initializes a `0x2af8`-byte `ImGuiContext` (`0x180111b30`), flushes the `[0x1802f6a88]` `Drawing` queue into `'##Background'` (`0x18011bb60`), and renders onto backbuffer RTV `[0x1802f7bb0]` via `ID3D11DeviceContext::OMSetRenderTargets` (`[rax + 0x108]`).
3. **Closure Hooking & `checkcaller` (`0x1800374f0`, `0x180036a30`):**
   - `checkcaller` (`0x180036a30`) reads `ExtraSpace = *(L + 0x60)` and `weak_ref = *(ExtraSpace + 0x70)`, returning `true` when `ExtraSpace == NULL || weak_ref == NULL || *(int32*)(weak_ref + 8) == 0`. `0x1801754e0` sets identity `[0..9]` at `[ExtraSpace + 0x78]` and elevates capabilities at `[ExtraSpace + 0x40]`.
   - `hookfunction` (`0x1800374f0..0x180037d70`) clones hookees (`0x180036c50`), updates active `CallInfo` slots (`L+0x50..L+0x30`, stride `0x30`), tracks hooks in `[0x1802f81d0]`/`[0x1802f8260]`, and patches Luau `Closure` fields (`+0x03` `isC`, `+0x04` `stacksize`, `+0x05` `nupvalues`, `+0x06` `preload`, `+0x10` `env`, `+0x18` `l.p`, `+0x20` rebased `c.f` / `l.upvals`, `+0x28` `c.cont`, `+0x30` `c.upvals[]`). `setstackhidden` (`0x180175730`) marks `Proto + 7 = 0x7f` for `isexecutorclosure` (`0x180035d70`).
4. **GC Traversal, Hidden Properties & Signals:**
   - `getgc` (`0x180168780` -> `0x1801688c0` -> `0x1800fdd50`) walks `global_State` (`*(L + 0x18)`) across **10 `lua_Page*` linked lists** (`[G+0x330]`, `[G+0x608]`, and 8 size-class lists `[G+0x2f00]..[G+0x3830]`, stride `0x150`, `blocksize` at `page + 0x24`, `next` at `page + 8`), returning live GC types `6..10`.
   - `sethiddenproperty` (`0x18002c6b0..0x18002d9f0`) ignores the scriptable bit checked by `0x18002aa90` (`(uint32)*(PropertyDescriptor + 0xb4) >> 4 & 1`), invokes virtual setter `*(*(*(r14 + 0xb8)) + 0x20)`, and returns `!isScriptable`.
   - `firesignal` / `defersignal` (`0x18006e7c0`/`0x18006e7d0` -> `0x18006dac0`) walk `RBX::Signal` connections (`0x180067f20`, dynamic offsets `0x1802f7524..0x1802f752c`, up to `0x2000` nodes).
5. **Licensing Crypto & HWID Formulas (`https://getvelocity.llc/api/v1/license/auth`):**
   - Both `.so` (`0x1800060b0`/`0x180006650`/`0x180006b60`) and `erto3e4rortoergn.exe` use the exact same protocol: `hwid` hashes (`MachineGuid` + `cpuid(0)` + `cpuid(1).edx` [masked `btr 0x1c` if ARM64 via `IsWow64Process2`] + `C:\` volume serial + SMBIOS `'RSMB'` Type 1 System UUID or `"arm64"`) with HKDF-SHA256 (`"hwid"`), while `legacy_hwid` swaps SMBIOS UUID for the first NIC MAC (`GetAdaptersInfo`).
   - Transport uses ephemeral **X25519** (`0x18000b860`) + `12`-byte random nonce + HKDF-SHA256 (`"velocity-v1"`, `"transit-req"` / `"|resp"`) + CNG **AES-256-GCM** (`16`-byte tag, AAD `pubkey_hex|ts|`), with `"TIMESTAMP_SKEW"` retry from the HTTP `Date` header.
6. **`erto3e4rortoergn.exe` VMP Boundary Map, XTEA/SplitMix64 Strings & `0x1cf784` x86 PE:**
   - **VMP map:** `142` native `.pdata` functions in `.text` (`0x140001000..0x140040fff`) call **`163` `.vmp`-resolved IAT wrapper slots** (`0x140370000+`), with only **1** direct application jump into `.vmp` (`0x14001fb30 -> 0x140c6cef1`).
   - **Decrypted string sweep:** Exhaustively decoded all **8/8 SSE2 XTEA clusters** (yielding `"LoadLibraryA"`, `"KERNELBASE.dll"`, `"%s%sbin\\RobloxPlayerExecutor.so"`, `"BYF"`, `"JUSTMAGIC_"`, `"RobloxPlayerBeta.exe"`, `"Velocity"`, `"RobloxPlayerBeta.dll"`, version prompt `"version-70bb79661b974de9"`, `NtCreateSection` patch bytes, and `8` Hyperion/guardrail QWORD constants at `0x140366a60..0x140366b80`) plus **154/154 SplitMix64 (`0x140001f80`) strings** (HTTPS license client, HWID collection, JSON keys, license error codes, `BCrypt*` dynamic imports, HTTP status strings).
   - **Embedded 3,584-byte x86 PE (`0x140383d84` / `0x1cf784`):** Confirmed **zero** RIP-relative, pointer, RVA, or file-offset references anywhere in `.text`, unpacked `.rdata`/`.data`, or `.vmp`—an unused VMProtect container artifact.

See [phase8_deep_internals.md](file:///d:/challange/decompiled/phase8_deep_internals.md) for complete assembly-derived offsets and schema notes.
