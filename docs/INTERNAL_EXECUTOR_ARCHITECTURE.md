# How Velocity's Internal Executor Works (`RobloxPlayerExecutor.so`)

> **Module:** `Velocity/Bin/RobloxPlayerExecutor.so` (`3,194,368` bytes, unpacked Windows x64 PE DLL disguised with a `.so` extension, `ImageBase = 0x180000000`)  
> **Primary Sources:** [`RobloxPlayerExecutor_internals.md`](RobloxPlayerExecutor_internals.md), [`RobloxPlayerExecutor_code_analysis.md`](RobloxPlayerExecutor_code_analysis.md), [`phase8_deep_internals.md`](phase8_deep_internals.md), [`../text_dumps/5_RobloxPlayerExecutor_1.7.4_CODE.txt`](../text_dumps/5_RobloxPlayerExecutor_1.7.4_CODE.txt)

---

## Overview

Once `erto3e4rortoergn.exe` drops the embedded `RobloxPlayerExecutor.so` to `%TEMP%\bin\RobloxPlayerExecutor.so` and triggers **PoolParty Variant 7** (`ZwSetIoCompletion` on a remote `TP_DIRECT` structure), a Roblox thread-pool worker runs the 545-byte code-cave stub and calls `KERNELBASE.dll!LoadLibraryA`. From that moment on, all script execution, hooking, UI rendering, and decompilation happen **in-process** inside `RobloxPlayerBeta.exe`.

---

## 1. Dynamic Base Rebasing (`.CRT$XCU` + PEB Fallback)

Before `DllMain` is even invoked, `_DllMainCRTStartup` (`0x1801c5ba0` in `1.7.3` / `0x1801c59d0` in `1.7.4`) executes **39 `.CRT$XCU` dynamic initializers** (`0x180001080..0x18000155d`) plus **21 leaf alias copies** (`0x180001560..0x1800016ae`):
1. Calls `GetModuleHandleA(NULL)` to obtain the runtime base of `RobloxPlayerBeta.exe` (handling ASLR).
2. Adds **38 unique hardcoded RVAs** and caches the rebased pointers into `.data` globals (`0x1802f7f30..0x1802f8150`).
3. A secondary PEB reader (`0x18000a270`) reads `gs:[0x60]` directly (`PEB->ImageBaseAddress` at `+0x10` or walks `PEB->Ldr->InMemoryOrderModuleList`).

---

## 2. `DllMain` & Initialization Thread

- **`DllMain`** (`0x180170ff0` in `1.7.3` / `0x180170e60` in `1.7.4`):
  - Calls `DisableThreadLibraryCalls(hModule)` and enqueues the background init routine (`0x1801705b0` / `0x180170420`) onto Velocity's internal thread pool (`0x18015f180`) so `LoadLibraryA` returns promptly.
  - On `DLL_PROCESS_DETACH`, signals `g_hStopEvent`, cancels pending pipe I/O (`CancelIoEx`), closes WebSockets (`WinHttpWebSocketClose`), frees any allocated console, and tears down hooks.
- **In-Process License Gate:** Reads `HKCU\Software\Velocity\LicenseKey` and validates against `https://getvelocity.llc/api/v1/license/auth` using the `velocity-v1` X25519 + HKDF-SHA256 + AES-256-GCM protocol.

---

## 3. Lifecycle, Scheduler & Heartbeat Hooks

Velocity installs three core engine hooks to stay synchronized with Roblox's `DataModel` and main execution thread:

1. **Telemetry Lifecycle Shadow Hook (`RobloxBase + 0x99c3990` / `0x9b33fb0`):**
   - Clones `0x1800` bytes of the Telemetry singleton's vtable (`*(*(singleton) + 0x18) + 0x10`) and replaces **only `vtable[0]`** (`0x18019ef90` in `1.7.3` / `0x18019ede0` in `1.7.4`).
   - Intercepts internal EventIngest events and checks `"eventName"` for `"datamodel_init_begin"`, `"TelemetryProtocol"`, and `"replicated_first_finished"`.
   - When the player teleports or joins a new server, this resets cached `DataModel` / `ScriptContext` state and triggers auto-execute readiness.

2. **`WaitingHybridScriptsJob::Step` Shadow Hook (`0x180179980` / `0x1801797d0`):**
   - Polls `RBX::TaskScheduler::singleton()` (`RobloxBase + 0x9aae938` / `0x9c22af8`), acquires `TaskScheduler + 0x90`, and iterates `[JobsStart (+0xc8), JobsEnd (+0xd0))` (stride `0x10`) for `"WaitingHybridScriptsJob"`.
   - Allocates a `0x400`-byte `PAGE_READONLY` shadow vtable and replaces `vtable[1]` (`Step`) with `0x18017a880` (`1.7.3`) / `0x18017a6d0` (`1.7.4`).
   - On every frame tick, `Step` calls the original `Step()`, then drains the pending Luau script queue on the main scheduler thread.

3. **`RunService + 0x2b8` Heartbeat Hook (`0x18017bed0` / `0x18017bd20`):**
   - Connects a native callback (`0x18017bdd0`) via `RBX::Signals::ensure_signal_list` and `RBX::Signals::connect`.
   - Stamps the main thread ID (`gs:[0x48]`) into `[TaskScheduler + 0x38]` (used by RakNet hooks to confirm main-thread execution) and tracks frame pacing.

---

## 4. Named Pipe IPC & `DataModel -> ScriptContext -> lua_State*`

- **Named Pipe Server (`0x1801721c0` / `0x180172030`):**
  - Reads the process PID from `gs:[0x40]` and opens:
    `\\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>` (`PIPE_ACCESS_INBOUND | FILE_FLAG_OVERLAPPED | PIPE_REJECT_REMOTE_CLIENTS`).
  - Decodes Base64 payloads sent from `VelocityApi.dll`:
    - `setworkspacefolder: <path>` updates the active workspace path.
    - Any other payload is pushed onto the `WaitingHybridScriptsJob` execution queue.

- **Acquiring & Decrypting `lua_State*`:**
  1. Walks `RenderJob` (`+0x1e0`) or `PreRenderJob` (`+0x1c8`) -> `+0x20` (`RenderView`) -> `+0xaf0` (`VisualEngine`) -> `+0x1f8` (`DataModel`).
  2. Verifies `*(uint32_t*)(DataModel + 0x5e8) == 0x1f` (loaded state).
  3. Walks `DataModel->Children` (`+0x70`) to locate `ClassName == "ScriptContext"`.
  4. Calls `ScriptContext::getGlobalState(ScriptContext + 0x1a0, ...)` to get `GlobalState`.
  5. Decrypts the obfuscated `lua_State*` pointer:
     - **1.7.3 (`GlobalState + 0x210`):** split 32-bit subtraction `(hi32 - hi32(p)) << 32 | (lo32 - lo32(p))`.
     - **1.7.4 (`GlobalState + 0x118`):** split 32-bit XOR with pointer address `p`.

- **Thread Identity & Capability Elevation (`0x1801754e0` / `0x180175350`):**
  - Clamps target identity to `[0..9]` (default `8`), sets `ExtraSpace->Identity`, and sets:
    `Capabilities = identity_to_capabilities(&identity) | 0x3fffffffffff00ULL | 0x8000000000000000ULL`.

---

## 5. Luau Compilation, Opcode Permutation, Stamping & Scheduling

1. **Compile:** Calls embedded `Luau::compile` (`optLevel = 1`, `debugLevel = 2`).
2. **Custom `BytecodeEncoder` Opcode Mapping:**
   Roblox shuffles Luau bytecode opcodes per build. Velocity's encoder remaps each opcode byte before loading:
   ```c
   uint8_t* opcode_table = *(uint8_t**)(RobloxBase + OPCODE_TABLE_RVA); // 1.7.3: 0x76a9b20 | 1.7.4: 0x77e8880
   uint8_t  mapped_op    = opcode_table[(op * 0xe3) & 0xff];           // (op * 227) mod 256
   ```
3. **Direct Uncompressed Load:** Passes raw compiled+remapped bytecode directly into `luau_load` (checking bytecode `version ∈ [3, 14]` and `typesVersion ∈ [1, 3]`).
4. **Recursive `Proto` Stamping (`setstackhidden`):**
   Walks every `Proto` and child `Proto` to:
   - Mark `Proto->stackhidden = 0x7f` (`+0x07` in `1.7.3`, `+0x06` in `1.7.4`), which `isexecutorclosure` inspects.
   - XOR-obfuscate `Proto->userdata` with `[0x1802f00f0] ^ (proto + offset)`.
5. **Scheduling:** Defers execution onto Roblox's script scheduler via `RBX::ScriptContext::task_defer(ScriptContext + 0xa60 / +0xa78, ...)`.

---

## 6. Custom Luau Environment & Engine APIs

Velocity registers **21 module namespaces** (including `getgenv`, `getrenv`, `getreg`, `debug.*`, `crypt.*`, `http.*`, `WebSocket`, `Drawing`, `raknet`, `cache`, filesystem, and input):

- **`checkcaller` (`0x180036a30` / `0x180036950`):** Reads `ExtraSpace = *(L + 0x60 / +0x10)` and `weak_ref = *(ExtraSpace + 0x70 / +0x98)`. Returns `true` when `ExtraSpace == NULL || weak_ref == NULL || *(int32_t*)(weak_ref + 8) == 0` (Roblox scripts carry a non-zero live `WeakThreadRef`).
- **`hookfunction` (`0x1800374f0` / `0x180037400`):** Clones the original closure, tracks hook pairs in internal maps, patches active `CallInfo` stack frames on both the current thread and main thread, and handles `LClosure -> LClosure`, `CClosure -> CClosure`, and cross-type C/L trampoline wrappers.
- **`getgc` (`0x180168780` / `0x180168620`):** Walks `global_State* G` across **10 `lua_Page*` linked lists** (`[G + 0x330]`, `[G + 0x608]` in `1.7.3` or `[G + 0x1b8]`, `[G + 0x4b0]` in `1.7.4`, plus 8 size-class lists `[G + 0x2f00]..[G + 0x3830]`), filtering whitebits and returning live GC objects (types `6..10`).
- **`sethiddenproperty` (`0x18002c6b0` / `0x18002c620`):** Bypasses bit 4 (`0x10`) of `PropertyDescriptor + 0xb4` (`isScriptable`), invokes the virtual property setter directly, and returns `!isScriptable`.
- **`firesignal` / `defersignal` (`0x18006e7c0` / `0x18006e6c0`):** Walks `RBX::Signal` connection lists (capped at `0x2000` nodes) and dispatches immediate or deferred callbacks.

---

## 7. In-Process Luau Decompiler (`Velocity decompiler v1.0.3`)

- **100% Local (Zero Network Calls):** Registered at `"decompile"` (`0x18016afa0` in `1.7.3` / `0x18016ae30` in `1.7.4`).
- Reads `RSB1`-masked + ZSTD-compressed (`0xfd2fb528`) game script bytecode (`(RSB1[i % 4] ^ hdr0) - (i * 0x29)` -> `ZSTD_decompress`), solves Roblox's `0x101`-byte shuffled opcode permutation table (`[0x1802f88c0]`), lifts instructions into CFG/IR (`0x1801868c0`), structures the AST (`0x180197380`), and outputs Luau source prefixed with `-- decompiled by Velocity decompiler v1.0.3`.

---

## 8. DX11 SwapChain Hijack & ImGui Overlay (`Drawing.new`)

`RobloxPlayerExecutor.so` has **zero** static IAT imports for `d3d11.dll` or `dxgi.dll`:
1. Locates `"RenderJob"` and walks `*(RenderJob + 0x1e0) -> +0x20 -> +0xd8 -> +0x80` to get `IDXGISwapChain*`.
2. Subclasses the window procedure (`SetWindowLongPtrW(hwnd, GWLP_WNDPROC, ...)`).
3. Clones a `0x200`-byte shadow SwapChain vtable, hooking **Slot 8 (`Present` `+0x40`)** and **Slot 13 (`ResizeBuffers` `+0x68`)**.
4. Inside `Present`, lazily initializes a `0x2af8`-byte `ImGuiContext` (`imgui_impl_win32` + `imgui_impl_dx11`), flushes queued `Drawing.new` shapes (`Line`, `Text`, `Image`, `Circle`, `Square`, `Quad`, `Triangle`) into ImGui's `'##Background'` draw list, and renders onto the backbuffer RTV.

---

## 9. RakNet Packet Hooks (`raknet.*`)

Installed post-attach (`0x1801a3230` in `1.7.3` / `0x1801a308c` & `0x1801a31aa` in `1.7.4`) via `0x7d0`-byte shadow vtables:
- **Outgoing (`ClientReplicator`, `vtable[0x480]`):** Verifies `ClientReplicator` vtable (`0x7533430` / `0x766deb0`) and captures outgoing `"RAKNET!!"` payloads up to `0x1000` bytes on the scheduler thread.
- **Incoming (`"Net PacketReceive"`, `vtable[0xa0]`):** Verifies job vtable (`0x744fdf0` / `0x75b0a90`) and supports injecting synthetic packets, dropping blocked packet IDs via an FNV-1a set, or rewriting byte ranges in-place.
