<div align="center">

<img src="assets/banner.jpg" alt="Velocity Lite Reverse Engineering Banner" width="100%" />

# Velocity Lite (1.7.3 & 1.7.4) — Full Reverse Engineering & Security Audit

**Complete static disassembly, live RAM unpacking, PoolParty injection reconstruction, internal Luau executor architecture, and verified Roblox offset database.**

![Versions](https://img.shields.io/badge/Velocity-1.7.3%20%2F%201.7.4-38BDF8?style=for-the-badge)
![Targets](https://img.shields.io/badge/Targets-70bb7966%20%2F%20dd5930ab-10B981?style=for-the-badge)
![Arch](https://img.shields.io/badge/Arch-x64%20PE%20%2B%20.NET%2010-A78BFA?style=for-the-badge)
![Audit](https://img.shields.io/badge/Malware%20Audit-Clean%20(2%20Ops%20Risks)-F59E0B?style=for-the-badge)

</div>

---

> [!NOTE]
> **Research & Defensive Analysis Disclaimer:** This repository documents a read-only reverse-engineering and security audit of **Velocity Lite (`1.7.3` & `1.7.4`)** across its managed `.NET 10` launcher (`VelocityLite.exe` / `VelocityLite.dll` / `VelocityApi.dll`), its RAM-unpacked VMProtect injector (`erto3e4rortoergn.exe`), and its injected native payload (`RobloxPlayerExecutor.so`). All findings are provided strictly for binary analysis, anti-tamper research, and malware triage education.

---

## Table of Contents
1. [Executive Security Verdict](#1-executive-security-verdict)
2. [End-to-End Architecture](#2-end-to-end-architecture)
3. [How the Injector & Hyperion Bypass Work (`erto3e4rortoergn.exe`)](#3-how-the-injector--hyperion-bypass-work-erto3e4rortoergnexe)
4. [How the Internal Executor Works (`RobloxPlayerExecutor.so`)](#4-how-the-internal-executor-works-robloxplayerexecutorso)
5. [Cryptography & Licensing Protocol (`velocity-v1`)](#5-cryptography--licensing-protocol-velocity-v1)
6. [Found Roblox Offsets & 1.7.3 → 1.7.4 Delta](#6-found-roblox-offsets--173--174-delta)
7. [Repository Map (Reports, RAM Dumps, Disassembly, Text & Vault)](#7-repository-map)

---

## 1. Executive Security Verdict

Across all **28 decompiled C# files**, the dummy `Decompiler.exe` stub, the **RAM-unpacked `erto3e4rortoergn.exe` binaries** (`1.7.3` & `1.7.4`), and both **`RobloxPlayerExecutor.so`** native x64 DLLs:

- **Zero Infostealer / Backdoor Behavior:** No browser cookie/credential theft, Discord token harvesting, crypto-wallet drainer, keylogger, or startup persistence (`HKCU\...\Run`, scheduled tasks, WSH) exists.
- **Why AV Flags It:** `requireAdministrator` UAC manifest, VMProtect `.vmp` packing (`7.98` entropy), hidden read-only PowerShell `Get-MpComputerStatus` / `Get-MpPreference` status check (`DefenderControl.cs`), renaming an x64 Windows PE DLL to `.so`, and `PoolParty` + Hyperion memory patching.
- **Two Real Operational Risks Found:**
  1. **Unverified Auto-Updater (`VelocityApi.dll` → `VelAPI.AutoUpdate`):** Downloads and overwrites `Bin\Decompiler.exe` and `Bin\erto3e4rortoergn.exe` from AES-256-GCM-decrypted `realvelocity.xyz` URLs with **no Authenticode/Ed25519 signature or SHA-256 verification** before launching `erto3e4rortoergn.exe` with Administrator privileges.
  2. **Unrestored Target Hooks & Remapping:** Leaves the 2-byte `EB E8` patch on `ntdll.dll!NtCreateSection`'s detour target, `"JUSTMAGIC_"` section remapping, `TP_DIRECT` allocation, and Telemetry `vtable[0]` hook active inside `RobloxPlayerBeta.exe`.

---

## 2. End-to-End Architecture

<div align="center">
  <img src="assets/architecture_pipeline.png" alt="Velocity End-to-End Architecture" width="100%" />
</div>

| Component | Format & Size | Role |
|---|---|---|
| `VelocityLite.exe` / `VelocityLite.dll` | `.NET 10` WPF (`238 KB` / `19.46 MB`) | IDE UI, extracts embedded `Monaco_Editor.zip`, runs read-only Defender check, auto-inject watcher (`2000 ms`). |
| `VelocityApi.dll` | `.NET 10` Library (`22 KB`) | Auto-updater (`realvelocity.xyz`), spawns `Bin\Decompiler.exe`, launches `Bin\erto3e4rortoergn.exe <pid>`, streams Base64 Luau scripts over Named Pipe (`100 ms` timer). |
| `Bin\Decompiler.exe` | Native x64 C++ (`11,264 B`) | Placeholder wait stub (`ShowWindow(SW_HIDE)` + `std::cin.get()`). Real decompiling runs **in-process** inside `RobloxPlayerExecutor.so`. |
| `Bin\erto3e4rortoergn.exe` | Native x64 VMProtect (`11.44 MB`) | Elevated injector. Authenticates license (`getvelocity.llc`), neutralizes Hyperion protections, drops embedded `RobloxPlayerExecutor.so`, and injects via **PoolParty Variant 7**. |
| `Bin\RobloxPlayerExecutor.so` | Disguised x64 PE DLL (`3,194,368 B`) | Unpacked native executor DLL (`ImageBase 0x180000000`). Hooks `TaskScheduler`, `Telemetry`, `RunService`, `DX11 Present`, `RakNet`, and hosts the Luau VM bridge + local decompiler. |

---

## 3. How the Injector & Hyperion Bypass Work (`erto3e4rortoergn.exe`)

<div align="center">
  <img src="assets/injection_poolparty_flow.png" alt="Hyperion Bypass and PoolParty Injection Pipeline" width="100%" />
</div>

When `VelAPI.Attach(pid)` spawns `Bin\erto3e4rortoergn.exe <pid>`, the RAM-unpacked injector executes a 6-stage out-of-process pipeline (full C reconstruction in [`disassembly/erto3e4r_poolparty_injector.c`](disassembly/erto3e4r_poolparty_injector.c) and step-by-step breakdown in [`text_dumps/velocity_injection_details.txt`](text_dumps/velocity_injection_details.txt)):

1. **License Gate & Build Check (`0x14001a0e0`):** Hides its console, validates `HKCU\Software\Velocity\LicenseKey` against `https://getvelocity.llc/api/v1/license/auth` (popping a Win32 key modal if invalid), opens `RobloxPlayerBeta.exe`, and verifies `VS_FIXEDFILEINFO` matches the supported build (`version-70bb79661b974de9` in `1.7.3` / `version-dd5930ab197f4590` in `1.7.4`).
2. **Atomic Job Freeze (`0x140016f70`):** Creates a Windows Job Object (`NtCreateJobObject`), assigns `RobloxPlayerBeta.exe`, and freezes all target threads via `NtSetInformationJobObject(..., JobObjectFreezeInformation [0x12], ...)`.
3. **Zero-Tail & `"BYF"` → `"JUSTMAGIC_"` Section Remapping (`0x140013030`, `0x140014900`):**
   - Neutralizes mapped `PAGE_EXECUTE_READ` views with zero-filled trailing pages across processes (`0xC3` fill).
   - Walks target virtual memory (`VirtualQueryEx` + `K32GetMappedFileNameA`) for the Hyperion-protected `PAGE_EXECUTE_READ` `"BYF"` view, reads it into memory, writes it to a `"JUSTMAGIC_"` backing file, calls `NtUnmapViewOfSection`, creates a `SEC_COMMIT | PAGE_EXECUTE_WRITECOPY` section via `NtCreateSection`, and remaps it at the **exact original base address** (`NtMapViewOfSection` + `VirtualProtectEx(PAGE_EXECUTE_READ)`), unlocking writeability for patching.
4. **Batch Patching `RobloxPlayerBeta.dll` & `NtCreateSection` Hook Bypass (`0x1400134c0`, `0x14001c528`):**
   - Commits **10 fixed RVAs** plus **3 runtime heap `std::vector<uint64_t>` patch lists** (`133 Jcc` + `16 NOP` + `2 xor eax,eax` in `1.7.3`; `125 Jcc` + `16 NOP` + `2 xor eax,eax` in `1.7.4`), rewriting `0x0F` near conditional jumps to `0x90 0xE9` (`nop; jmp rel32`) and `0x7x` short conditional jumps to `0xEB` (`jmp short`).
   - Resolves `ntdll.dll!NtCreateSection` in the remote process, follows any `0xE9 rel32` or `0xFF 0x25` inline hook detour, and overwrites **2 bytes** at the detour target with **`EB E8`** (`jmp short -0x18`) without restoring them afterward.
5. **Unfreeze, Payload Drop & 545-Byte Code Cave Stub (`0x140011c80`, `0x140012b60`):**
   - Unfreezes the target Job Object so worker threads can run.
   - Writes the verbatim `3,194,368`-byte embedded `RobloxPlayerExecutor.so` (from `0x14004f590` in `1.7.3` / `0x14004f5a0` in `1.7.4`) to `%TEMP%\bin\RobloxPlayerExecutor.so` and writes that path into the target process.
   - Resolves remote `KERNELBASE.dll!LoadLibraryA`, patches sentinel QWORDs `0xaabbccddeefa` (`LoadLibraryA`) and `0xaabbccddeefb` (`remote_dll_path`) inside a **545-byte loader stub** ([`vault_1.7.4/5_loader_stub_545b/`](vault_1.7.4/5_loader_stub_545b)), and plants it into an existing remote `PAGE_EXECUTE*` `0x00`/`0xCC` code cave (`0x1400169a0`).
6. **PoolParty Variant 7 (`0x140017040`):**
   - Enumerates target handles (`NtQueryInformationProcess(0x33)`), duplicates handles, queries `NtQueryObject(ObjectTypeInformation)` for `L"IoCompletion"`, locates `0x48` contiguous zero bytes in a remote `PAGE_READWRITE` page, writes a `TP_DIRECT` struct (`Callback = cave_va` at `+0x38`), and fires **`ZwSetIoCompletion`**.
   - A Roblox Worker Factory thread executes the 545-byte stub, verifies the path contains `"robloxplayerexecutor.so"`, and tail-jumps (`jmp rax`) directly into `LoadLibraryA`.

> **Note on the embedded 3,584-byte x86 PE (`0x1cf784`):** Exhaustive RIP-relative, pointer, RVA, and file-offset scans confirmed **zero references** to [`disassembly/erto3e4r_embedded_x86.bin`](disassembly/erto3e4r_embedded_x86.bin) in `.text`, `.rdata`, `.data`, or `.vmp`—it is an unused container artifact.

---

## 4. How the Internal Executor Works (`RobloxPlayerExecutor.so`)

<div align="center">
  <img src="assets/internal_executor_pipeline.png" alt="How Velocity Internal Executor Works" width="100%" />
</div>

Once loaded inside `RobloxPlayerBeta.exe`, `RobloxPlayerExecutor.so` operates across nine tightly integrated subsystems (see full deep-dive in [`docs/INTERNAL_EXECUTOR_ARCHITECTURE.md`](docs/INTERNAL_EXECUTOR_ARCHITECTURE.md)):

1. **Pre-`DllMain` RVA Rebasing:** `39` `.CRT$XCU` initializers (`0x180001080..0x18000155d`) + `21` leaf alias copies call `GetModuleHandleA(NULL)` (with a direct `gs:[0x60]` PEB walker fallback at `0x18000a270`) to rebase **38 `RobloxPlayerBeta.exe` RVAs** into `.data` globals.
2. **Async Init & Telemetry Lifecycle Hook:** `DllMain` (`0x180170ff0` / `0x180170e60`) spawns the init thread, validates `HKCU\Software\Velocity\LicenseKey`, and shadow-clones `0x1800` bytes of the Telemetry singleton vtable (`0x99c3990` / `0x9b33fb0`), hooking `vtable[0]` to catch `"datamodel_init_begin"` and `"replicated_first_finished"` so cached `DataModel` / `ScriptContext` state resets cleanly across teleports.
3. **`TaskScheduler` & `RunService` Hijack:** Polls `RBX::TaskScheduler::singleton()`, locates `"WaitingHybridScriptsJob"`, clones a `0x400`-byte `PAGE_READONLY` shadow vtable, and replaces `vtable[1]` (`Step`) to drain queued Luau scripts on the main scheduler thread each frame. A `RunService + 0x2b8` signal hook tracks the main thread ID (`gs:[0x48]`).
4. **Named Pipe IPC:** Listens on `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>` (`gs:[0x40]` PID), Base64-decoding `setworkspacefolder: <path>` commands and Luau scripts sent by `VelocityApi.dll`.
5. **State Extraction, Decryption & Elevation:** Walks `RenderJob` (`+0x1e0`) / `PreRenderJob` (`+0x1c8`) → `RenderView` (`+0x20`) → `VisualEngine` (`+0xaf0`) → `DataModel` (`+0x1f8`, `+0x5e8 == 0x1f`) → `ScriptContext` → `getGlobalState`, then decrypts the obfuscated `lua_State*` pointer (`GlobalState + 0x210` split-32 subtraction in `1.7.3`; `+0x118` split-32 XOR in `1.7.4`). Elevates thread `Identity` (`8`) and `Capabilities` (`| 0x3fffffffffff00ULL | 0x8000000000000000ULL`).
6. **Luau Compilation, Opcode Permutation & `task_defer`:**
   - Compiles scripts with `Luau::compile` (`opt=1`, `debug=2`) and a custom `BytecodeEncoder` that remaps every opcode byte through Roblox's live table:
     `mapped_op = *(RobloxBase + 0x76a9b20 /* 1.7.4: 0x77e8880 */)[(op * 0xe3) & 0xff]`.
   - Loads uncompressed bytecode via `luau_load`, recursively stamps every `Proto` (`stackhidden = 0x7f`, XOR-obfuscated `Proto->userdata`), and schedules execution via `ScriptContext::task_defer`.
7. **21 Custom Luau API Modules:** Implements `checkcaller` (checks `ExtraSpace -> WeakThreadRef + 8 == 0`), `hookfunction` (clones closures, updates active `CallInfo` frames, wraps L↔C closures), `getgc` (walks **10 `lua_Page*` linked lists** inside `global_State`), `sethiddenproperty` (bypasses `PropertyDescriptor + 0xb4` bit 4), `firesignal`/`defersignal`/`replicatesignal`, `http.request`, `WebSocket`, `crypt.*`, and filesystem/input APIs.
8. **100% Local In-Process Decompiler (`Velocity decompiler v1.0.3`):** Unmasks `RSB1` + `ZSTD` (`0xfd2fb528`) game script bytecode locally, solves Roblox's `0x101`-byte shuffled opcode permutation table, and runs CFG/IR lifting + AST structuring with zero network calls.
9. **DX11 SwapChain Hijack (`ImGui` + `Drawing.new`) & RakNet Hooks:** Walks `RenderJob -> RenderView -> +0xd8 -> +0x80` to locate `IDXGISwapChain*` with **zero `d3d11`/`dxgi` IAT imports**, swaps a `0x200`-byte shadow vtable hooking **Slot 8 `Present`** and **Slot 13 `ResizeBuffers`** + `GWLP_WNDPROC` to render `Drawing.new` primitives in ImGui, and hooks `ClientReplicator` (`vtable[0x480]`) and `"Net PacketReceive"` (`vtable[0xa0]`) for `raknet.*`.

---

## 5. Cryptography & Licensing Protocol (`velocity-v1`)

Both `erto3e4rortoergn.exe` and `RobloxPlayerExecutor.so` share the exact same CNG (`bcrypt.dll`) licensing client targeting `POST https://getvelocity.llc/api/v1/license/auth`:

- **HWID (`hwid` & `legacy_hwid`):** Concatenates `MachineGuid` + `cpuid(0)` 12-byte vendor + `cpuid(1).edx` (bit `0x1c` cleared on ARM64) + `C:\` volume serial + SMBIOS `'RSMB'` Type 1 System UUID (or `"arm64"`, or first NIC MAC via `GetAdaptersInfo` for `legacy_hwid`) with **no delimiter**, then hashes via `HKDF-SHA256(ikm, salt=NULL, info="hwid", len=32)` → 64 lowercase hex chars.
- **Transport Encryption:** Ephemeral **X25519** keypair + `12`-byte `BCryptGenRandom` nonce + Unix timestamp → `HKDF-SHA256(ikm = pubkey || ts || nonce, salt="velocity-v1", info="transit-req")` → **AES-256-GCM** (`16`-byte tag, AAD `pubkey_hex|ts|`), with `"TIMESTAMP_SKEW"` retry from the HTTP `Date` header and response `server_pub` ECDH (`info="session"`).

Full wire specs & extracted assembly: [`vault_1.7.4/3_auth_wire_and_hmac/`](vault_1.7.4/3_auth_wire_and_hmac) and [`vault_1.7.4/4_hwid_derivation/`](vault_1.7.4/4_hwid_derivation).

---

## 6. Found Roblox Offsets & 1.7.3 → 1.7.4 Delta

> Complete 38-RVA table, struct layouts, and injector patch vectors: [`docs/OFFSETS_AND_SIGNATURES.md`](docs/OFFSETS_AND_SIGNATURES.md)

### Key Engine RVAs (`RobloxPlayerBeta.exe`)

| Symbol / Role | `1.7.3` (`70bb7966...`) | `1.7.4` (`dd5930ab...`) |
|---|---:|---:|
| `RBX::TaskScheduler::singleton()` | `0x9aae938` | `0x9c22af8` |
| `TaskScheduler` lock acquire / release | `0x3524830` / `0x0009bb0` | `0x394ee20` / `0x0009a70` |
| `Telemetry` lifecycle singleton | `0x99c3990` | `0x9b33fb0` |
| `RBX::ScriptContext::getGlobalState` | `0x2044d70` | `0x20ac490` |
| `RBX::ScriptContext::task_defer` | `0x207bfb0` | `0x20e9fd0` |
| `luau_load` (`getscriptclosure`) | `0x1fa1560` | `0x200d0d0` |
| `replicatesignal` Variant marshaler | `0x1efbc30` | `0x1f670d0` |
| `Luau` opcode permutation table ptr | `0x76a9b20` | `0x77e8880` |
| `RBX::StandardOut::print` | `0x4ed9070` | `0x4fa7e60` |
| `RBX::Signals::connect` / `ensure_signal_list` | `0x4ed9860` / `0x4eda770` | `0x4fa8650` / `0x4fa9560` |
| `identity_to_capabilities` / `get_or_alloc_extraspace` | `0x1d8eb40` / `0x0008840` | `0x1dec9e0` / `0x0008840` |
| `luaO_nilobject` / `luaH_dummynode` | `0x6ae6fb8` / `0x6ae6e70` | `0x6c1b2c8` / `0x6c1b180` |
| `RakNet` `ClientReplicator` / `Net PacketReceive` | `0x7533430` / `0x744fdf0` | `0x766deb0` / `0x75b0a90` |

### Key Struct Offsets (`1.7.3` → `1.7.4`)

| Struct & Field | `1.7.3` | `1.7.4` |
|---|---:|---:|
| `TaskScheduler`: `Lock` / `JobsStart` / `JobsEnd` | `+0x90` / `+0xc8` / `+0xd0` | `+0x90` / `+0xc8` / `+0xd0` |
| `RenderJob` → `RenderView` → `VisualEngine` → `DataModel` | `+0x1e0 → +0x20 → +0xaf0 → +0x1f8` | `+0x1e0 → +0x20 → +0xaf0 → +0x1f8` |
| `ScriptContext`: `GlobalStateArg` / `ScriptScheduler` | `+0x1a0` / `+0xa60` | `+0x1a0` / `+0xa78` |
| `GlobalState`: `Encrypted lua_State*` | `+0x210` *(split-32 sub)* | `+0x118` *(split-32 XOR)* |
| `lua_State`: `ExtraSpace` / `Global` / `Base` / `Top` | `+0x60 / +0x18 / +0x20 / +0x38` | `+0x10 / +0x20 / +0x30 / +0x18` |
| `ExtraSpace`: `Identity` / `Capabilities` / `WeakThreadRef` | `+0x78 / +0x40 / +0x70` | `+0x58 / +0x80 / +0x98` |
| `Closure`: `isC` / `nupvalues` / `stacksize` / `preload` | `+0x03 / +0x05 / +0x04 / +0x06` | `+0x05 / +0x06 / +0x03 / +0x04` |
| `Proto`: `stackhidden (0x7f)` / `userdata` / `children` / `sizep` | `+0x07 / +0x28 / +0x90 / +0x9c` | `+0x06 / +0x70 / +0x18 / +0xb4` |

---

## 7. Repository Map

| Folder | Contents |
|---|---|
| [`docs/`](docs) | [`FINAL_CHALLENGE_REPORT.md`](docs/FINAL_CHALLENGE_REPORT.md), [`INTERNAL_EXECUTOR_ARCHITECTURE.md`](docs/INTERNAL_EXECUTOR_ARCHITECTURE.md), [`OFFSETS_AND_SIGNATURES.md`](docs/OFFSETS_AND_SIGNATURES.md), Phase 1–9 audit reports, and `.so` internals. |
| [`text_dumps/`](text_dumps) | [`velocity_injection_details.txt`](text_dumps/velocity_injection_details.txt), [`0_MASTER_REPORT_1.7.4.txt`](text_dumps/0_MASTER_REPORT_1.7.4.txt), [`RobloxPlayerExecutor_strings.txt`](text_dumps/RobloxPlayerExecutor_strings.txt), full reconstructed code `.txt` files (`1_VelocityApi`..`5_RobloxPlayerExecutor`), and full RAM string dumps (`1.7.3` & `1.7.4`). |
| [`disassembly/`](disassembly) | RAM-unpacked x64 disassembly (`erto3e4r_1.7.3_ram_disasm.asm`, `erto3e4r_1.7.4_ram_disasm.asm`), reconstructed [`erto3e4r_poolparty_injector.c`](disassembly/erto3e4r_poolparty_injector.c), and carved unused x86 PE (`erto3e4r_embedded_x86.*`). |
| [`ram_dumps/`](ram_dumps) | Curated unpacked `0x140000000+` PE regions & runtime `PRIVATE_RW` heap dumps (1.7.3 `133/16/2` & 1.7.4 `125/16/2` RVA vectors + live auth heap). See [`ram_dumps/README.md`](ram_dumps/README.md). |
| [`decompiled_cs/`](decompiled_cs) | Decompiled `.NET 10` C# / XAML source for [`VelocityApi`](decompiled_cs/VelocityApi) and [`VelocityLite`](decompiled_cs/VelocityLite). |
| [`vault_1.7.4/`](vault_1.7.4) | Extracted `1.7.4` RVA vectors (`1_rva_vectors/`), server X25519 key audit (`2_server_x25519_key/`), auth/HKDF wire specs & ASM (`3_auth_wire_and_hmac/`), HWID concatenation specs & ASM (`4_hwid_derivation/`), and the 545-byte loader stub (`5_loader_stub_545b/`). |
| [`scans/`](scans) | Machine-readable JSON outputs from Phase 5 dynamic unpacking and Phase 6 `.so` / RVA scans (`1.7.3` & `1.7.4`). |
| [`scripts/`](scripts) | Python static triage, RAM unpacker, RVA scanner, and verification scripts used during the audit. |
| [`assets/`](assets) | Repository hero banner and high-DPI dark-mode architecture diagrams. |
