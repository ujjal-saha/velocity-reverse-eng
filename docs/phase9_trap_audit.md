# Phase 9 — Adversarial Trap, Blind-Spot & Self-Verification Audit

**Target Directory:** `d:\challange`  
**Audit Mode:** Strictly read-only static inspection (`pefile`, `capstone`, `tar -tvf`, regex) over existing artifacts (`Velocity/`, `Velocity.7z`, `decompiled/`, `ram_dump/erto_unpacked/`). Zero binaries executed or dynamically loaded.

---

## 1. Exhaustive Sensitive-Import Caller Audit (`Velocity/Bin/RobloxPlayerExecutor.so`)

Scanned all `7,466` `.pdata` functions across the `2,205,696`-byte `.text` section (`0x180001000..0x18021b740`). Zero indirect IAT thunks were missed (`0` IAT thunks).

| Import API | Call Sites | Unique Caller Funcs | Exact Caller Addresses & Verified Purpose |
|---|---:|---:|---|
| `ShellExecuteA` | 1 | 1 | `0x18016f650` — opens `"https://realvelocity.xyz/keysystem"` (`"open"`). |
| `ShellExecuteW` | 1 | 1 | `0x180132090` (called by `0x1801198c0`) — ImGui internal debug/help URL opener. |
| `CopyFileW` | 2 | 1 | `0x1801c3240` (called by `0x18001cdd0`) — Lua `getcustomasset` copying user workspace asset into `ExtraContent` (`rbxasset://`). |
| `CreateFileA` | 1 | 1 | `0x180065d70` (called by `0x180066070`) — opens `\\.\PhysicalDrive` for local HWID drive telemetry; zero write/delete flags. |
| `CreateFileW` | 8 | 5 | `0x1801c3240`, `0x1801c3990` (filesystem), `0x1801f243c` (CRT), `0x1801f3560` & `0x1801f35d0` (`L"CONOUT$"` rconsole/CRT). |
| `WriteFile` | 6 | 5 | `0x1801e395c`, `0x1801e3ec0`, `0x1801e3fcc`, `0x1801e40ec`, `0x1801e443c` — MSVC UCRT `_write` implementation. |
| `RegCreateKeyExA` | 1 | 1 | `0x1801705b0` — `HKCU\Software\Velocity` (`LicenseKey`). |
| `RegSetValueExA` | 1 | 1 | `0x1801705b0` — caches `LicenseKey`. |
| `RegDeleteValueA` | 2 | 1 | `0x1801705b0` — clears rejected `LicenseKey`. |
| `RegCreateKeyExW` | 1 | 1 | `0x18001b170` — `HKCU\Software\Roblox\Ambient\SessionCacheId`. |
| `RegSetValueExW` | 1 | 1 | `0x18001b170` — writes `SessionCacheId`. |
| `OpenClipboard` | 3 | 3 | `0x18001da88` (Lua `setclipboard`), `0x180131e70` & `0x180131fc0` (ImGui clipboard). |
| `GetClipboardData` | 1 | 1 | `0x180131ea0` — ImGui paste handler only (**read-only inside UI**, no background clipboard monitor). |
| `WinHttpOpen` | 2 | 2 | `0x1800670d0` (Lua `request` / HTTP module), `0x180091770` (Lua `WebSocket` + `wss://getvelocity.llc/socket/global_announcement`). |
| `WinHttpConnect` | 2 | 2 | `0x1800670d0`, `0x180091770`. |
| `WinHttpSendRequest` | 2 | 2 | `0x1800670d0`, `0x180091770`. |
| `InternetOpenA` | 1 | 1 | `0x18000f170` (called by `0x180004a80`, `getvelocity.llc` license client). |
| `InternetConnectA` | 1 | 1 | `0x18000f170` (same). |
| `HttpOpenRequestA` | 1 | 1 | `0x18000f170` (same). |
| `GetProcAddress` | 8 | 6 | `0x1800060b0` (`IsWow64Process2`), `0x18015c510` (`XInputGetCapabilities`/`XInputGetState`), `0x1801c4bd4` (`GetSystemTimePreciseAsFileTime`/`GetTempPath2W`), `0x1801cac2c` (`api-ms-`), `0x1801dbdf4` (`CorExitProcess`), `0x1801e2554` (`api-ms-`/`ext-ms-`). |
| `LoadLibraryA` | 1 | 1 | `0x18015c510` (XInput gamepad DLL for ImGui). |
| `LoadLibraryExW` | 4 | 2 | `0x1801cac2c`, `0x1801e2554` (MSVC CRT API-set loader). |
| `CreateThread` | 1 | 1 | `0x1801cb990` (MSVC `_beginthreadex` wrapper). |

**Result:** 100% of audited import call sites resolve strictly to documented executor modules, ImGui, or MSVC UCRT internals. Zero calls touch browsers, Discord, crypto wallets, Run keys, or unexpected hosts.

---

## 2. Hidden Obfuscation, Rolling Entropy & Pre-Main Checks (`RobloxPlayerExecutor.so`)

- **TLS Callback Table (`AddressOfCallBacks = 0x18021d1e0`):**
  - Raw bytes (`0x18021d1e0..0x18021d1ff`): `0000000000000000 0000000000000000 f40e1e8001000000 b4351f8001000000` (with `.reloc` entries at `0x18021d1f0` and `0x18021d1f8`).
  - Because slot `[0]` is `0x0000000000000000`, the Windows PE loader executes **0** TLS callbacks (`0x1801e0ef4` and `0x1801f35b4` at `+0x10`/`+0x18` are CRT TLS helpers positioned after the NULL terminator).
- **`.CRT$XCU` Static Initializers (`0x18021c9e0`):**
  - Exactly **120** constructors (`0x18021c9e0..0x18021cd98`), NULL-terminated at index `120` (`0x18021cda0`).
  - **All 120** fall strictly within `0x180001000..0x180004000` (standard static C++ globals) or `0x1801c0000..0x180210000` (CRT init). Zero unexpected pre-`DllMain` callbacks (`non_early = []`).
- **PEB / `gs:` Scans in `.text`:**
  - `0x18000a28b` (`mov rax, qword ptr gs:[0x60]` inside `0x18000a270` — local `PEB` anti-debug/process-heap read, not hidden `GetProcAddress`/module-walking payload), `gs:[0x48]` (TEB thread ID inside RakNet hooks `0x1801a2cb0`, `0x1801a2fb5`), `gs:[0x58]` (TLS), `gs:[0x30]`/`gs:[0x10]` (CRT/TEB).
- **Stack Strings & Short XOR Loops:**
  - **0** printable ASCII stack-string sequences (`>= 5` consecutive `mov byte ptr`).
  - **27** short XOR loops (`< 64B`): `0x180006b60` (auth token XOR), `0x18005d5a0` / `0x18005dab0` (`crypt` module), `0x1801127e0` (ImGui constant byte scan at `0x180238360` against `0xee`), `0x180169c80` (`RSB1` Luau bytecode key), and CRT register-zeroing loops.
- **Rolling 4 KB Shannon Entropy (`> 7.2`):**
  - `.data`: **0** chunks above `7.2`.
  - `.rdata`: **5** chunks above `7.2`:
    - `0x18022c000` (`7.2003`) — floating-point / math lookup tables directly preceding `getvelocity.llc` constants.
    - `0x180258000` (`7.3518`), `0x18027f000` (`7.2485`), `0x18029c000` (`7.7696`), `0x1802b4000` (`7.5802`) — VeriSign certificate / ImGui embedded compressed TTF font data.

---

## 3. Closing Unchecked Gates in `erto3e4rortoergn.exe` (`ram_dump/erto_unpacked`)

### A. Post-Auth `"integrity"` Branch (`0x140006d86..0x1400074ba`)
- Why `grep "integrity"` on `erto3e4r_ram_disasm.asm` missed it: all auth strings are SplitMix64-encoded via `0x140001f80` and decoded onto stack buffers at runtime.
- Tracing `0x140004770` around `0x140006d86..0x1400074ba` proves:
  1. `0x140006d86` calls `0x14000b930` to verify the server response's integrity/HMAC binding over `{token, product, expires_at, hwid_locked, session}`.
  2. On verification failure, `0x140006e58` decodes `"integrity"` (length `9`) and jumps (`0x14000711b -> 0x140007e7d`) to return an authorization failure code.
  3. On success (`0x140006dfe: jne 0x140007120`), `0x140007120..0x1400074ba` ONLY:
     - Generates a 32-byte random XOR key via `0x140009e70` (`BCryptGenRandom` / `rdtsc`), masks the session token (up to `0x800` bytes) into global `.data` buffer `0x140365510`, and wipes plaintext `std::string` buffers (`0x1400071e0`, `0x140007210`).
     - Runs three local anti-debug checks: `0x1400021e0` (`PEB.BeingDebugged`), `0x140002200` (`ProcessHeap.Flags & 0x40000060` / `ForceFlags`), and `0x140002230` (`rdtsc` 1,000-iteration latency check). If any debugger check hits (`jne 0x1400074c0`), it wipes the auth cache.
     - Otherwise sets `[0x140365481] = 1`, frees heap temporaries (`0x14001f460`, `0x1400088c0`), and exits via `0x1400074ba -> 0x140007e7d`.
  - **No dynamic URLs, shellcode, or remote binary patches** are parsed or executed from the HTTP 200 JSON payload.

### B. Pre-Main, `.vmp` Transitions & Top Unanalyzed `.pdata` Functions
- **TLS Directory (`RVA 0x36e018`):** `Start=0x14036e000`, `End=0x14036e008`, `Idx=0x14036e008`, `AddressOfCallBacks=0x0` (**zero** TLS callbacks).
- **Direct/Indirect Branches in `.text` (`0x140001000..0x140040fff`):**
  - Only **1** unreferenced stub in application `.text` directly jumps to `.vmp` (`0x14001fb30: jmp 0x140c6cef1`); `0` direct `E8` calls and `0` `.rdata` pointers reference `0x14001fb30`. (CRT startup also has `0x14000ed89`/`0x14000ed94` stubs.)
  - **4** indirect `jmp` instructions (`0x140009e96` global pointer check before `rdtsc`, `0x14000d277` C++ vtable call, `0x14000d78d` MSVC switch-table jump inside `0x14000d740`, `0x14000df32` switch tail); **0** indirect `jmp`s jump into `.vmp`.
- **Top Largest `.pdata` Functions Accounted For:**
  - `0x140004770` (14,280 B): WinINet HTTPS license auth (`getvelocity.llc`)
  - `0x14001a0e0` (9,770 B): `main` injector & version check (`version-70bb79661b974de9`)
  - `0x14000d740` (5,859 B): HTTP status-code table (`"Continue"` .. `"Unknown"`)
  - `0x14003a398` (4,759 B): MSVC CRT float/double formatting (`1#IND`, `1#QNAN`, `1#INF`)
  - `0x140014900` (4,171 B): Hyperion / shared-memory guard (`"BYF"`, `"JUSTMAGIC_"`)
  - `0x14000eeb0` (4,138 B): MSVC `std::ostream` (`ios_base::badbit/failbit/eofbit`)
  - `0x140011c80` (3,796 B): PoolParty remote helper (`"LoadLibraryA"`, `"KERNELBASE.dll"`)
  - `0x14000adb0` (2,700 B) & `0x1400097cc` (1,694 B): X25519 / HKDF / dynamic `bcrypt.dll` & `ntdll.dll` (`LdrLoadDll`) crypto helpers
  - `0x140002280` (2,463 B): HTTPS request / header builder (`User-Agent`, `application/json`)
  - `0x140018d20` (2,171 B): Win32 `WndProc` (`WM_COMMAND` `0x111`, `WM_CLOSE` `0x10`, `WM_ERASEBKGND` `0x14`) for `"Velocity Key System"` dialog
  - `0x140028490` (2,152 B), `0x140009ee0` (2,091 B), `0x14003eb90` (1,661 B): MSVC CRT internal helpers / `memcpy`.

### C. Correction of Phase 8B Raw Bytes (`erto_0000000000500000_ff000_PRIVATE_RW.bin`)
- **Critical Correction:** Phase 8B previously queried `0x52af80..0x52b3a8`, `0x504070..0x5040f0`, and `0x528f10..0x528f20` as *RVAs* (`IMAGE_BASE + offset = 0x14052af80`, landing inside VMProtect `.vmp` bytecode).
- Inspection of `erto_unpacked` proves those three addresses are **runtime `std::vector<uint64_t>` heap buffers** inside `erto_0000000000500000_ff000_PRIVATE_RW.bin` (heap base `0x0000000000500000`), pointed to by decrypted `.data` globals (`0x140366aa8=0x52af80`, `0x140366ab0=0x52b3a8`, `0x140366b98=0x504070`, `0x140366a68=0x528f10`):
  - `0x52af80..0x52b3a8`: **133** 8-byte `RobloxPlayerBeta.exe` RVAs (`0x31e970..0x1168d42`), iterated by `0x14001cbb0` (scans `0x0f`/`0x70` conditional branches to patch to `0xe990`/`0xeb`).
  - `0x504070..0x5040f0`: **16** 8-byte `RobloxPlayerBeta.exe` RVAs (`0x3b30f2..0x104ad0f`).
  - `0x528f10..0x528f20`: **2** 8-byte `RobloxPlayerBeta.exe` RVAs (`0xbc2c28`, `0x47da1c`), patched to `0xc031` (`xor eax, eax`) at `0x14001c2da`.
- **Verified `+0x69e490` Patch Bytes (`0x14001c0d1..0x14001c108`):**
  - `0x14001c0d1`: `mov word ptr [rsp + 0x30], 0x1b1` (`b1 01` -> `mov cl, 1`)
  - `0x14001c0d8`: `mov byte ptr [rsp + 0x32], 0xc3` (`c3` -> `ret`)
  - `0x14001c0fc`: `mov rdx, qword ptr [rip + 0x34aa7d]` (`[0x140366b80] = 0x69e490`)
  - `0x14001c108`: `call 0x14001c860` (STL helper staging `{RobloxBase + RVA, std::vector<uint8_t>}` into the patch queue later committed by `0x1400134c0` via `VirtualProtectEx` -> `WriteProcessMemory` -> `VirtualProtectEx`).

---

## 4. Version Drift (`1.7.4` vs `1.7.3`) & `.NET` Edge Cases

- **`Velocity.7z` (`20,613,294` bytes) Read-Only `tar -tvf` Listing:** Contains **20** UI/WebView2/.NET distribution files (`VelocityLite.exe`, `VelocityLite.dll`, `VelocityApi.dll`, `Microsoft.Windows.SDK.NET.dll`, `WebView2Loader.dll`, `WinRT.Runtime.dll`, `XamlAnimatedGif.dll`, PDBs, XMLs). **`Bin/` is NOT inside `Velocity.7z`** — `VelocityLite.exe` bootstraps `Bin/` files separately.
- **Phase 1 `1.7.4` Sample Availability:** The original Phase 1 `erto3e4rortoergn.exe` (`11,442,704` B, SHA-256 `156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff`) is no longer present anywhere in `d:\challange` (replaced in-place in Phase 3 by `1.7.3`, SHA-256 `6257b2813f0bb97f6ecda07c4576664ff6ba661b7a7020d73a218ed38253632f`). From `reports/phase1_triage.md`, `1.7.4` shared the exact same `11,442,704`-byte file size, `.vmp` wrapper layout (`0x370000..0xc9e000`), and embedded `.x86` artifact (`0x1e5f94` vs `1.7.3`'s `0x1cf784`), differing only in internal VMProtect/encrypted constants.
- **`VelocityLite.exe` TLS Check:** Standard `.NET` apphost (`Start=0x1400232e8`, `End=0x1400232f8`, `CallBacks=0x14001a518`, `cb[0] = 0x0` — **0** TLS callbacks).
- **Re-scan of All 28 `.cs` Files in `decompiled/`:**
  - `cscript`, `.vbs`, `CurrentVersion\Run`, `RegistryKey`: **0** matches.
  - `wscript`: **3** false substring matches inside identifier `"Sho**wScript**sHost"` / `"Ne**wScript**"` in `MainWindow.xaml.cs` — **0** Windows Script Host references.
  - `Environment.SpecialFolder`: strictly `%AppData%\Velocity...` (`MainWindow.xaml.cs`, `Logger.cs`, `TabSessionManager.cs`) and `%LocalAppData%\Velocity Ui\...` (`MainWindow.xaml.cs`).
  - `Process.Start`: **8** total call sites across all 28 `.cs` files — `VelAPI.cs:278` (`Bin\Decompiler.exe`), `VelAPI.cs:358` (`Bin\erto3e4rortoergn.exe {pid}`), `DefenderControl.cs:42` (hidden PowerShell `Get-MpComputerStatus` / `Get-MpPreference`), `MainWindow.xaml.cs:1194,2029,2050,2997` (browser URLs / Discord invite), and `NotificationControl.xaml.cs:101` (`UseShellExecute = true` hyperlink click).
