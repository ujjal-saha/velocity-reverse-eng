# Complete Offsets, RVAs, Struct Layouts & Patch Vectors (`1.7.3` & `1.7.4`)

All offsets below were statically and dynamically verified from `Velocity/Bin/RobloxPlayerExecutor.so`, `update/RobloxPlayerExecutor.so`, and RAM-unpacked snapshots of `erto3e4rortoergn.exe`.

- **1.7.3 Target:** `RobloxPlayerBeta.exe` (`version-70bb79661b974de9`)
- **1.7.4 Target:** `RobloxPlayerBeta.exe` (`version-dd5930ab197f4590`)

---

## 1. All 38 Rebased `RobloxPlayerBeta.exe` RVAs (`.CRT$XCU` Table)

Initialized before `DllMain` via `GetModuleHandleA(NULL) + RVA` (`0x180001080..0x18000155d`, stored in `.data` `0x1802f7f30..0x1802f8150`).

| # | `1.7.3` RVA | `1.7.4` RVA | `.so` Xrefs | Verified Role / Symbol |
|---:|---|---|---:|---|
| 0 | `0x0008840` | `0x0008840` | 1 | `get_or_alloc_extraspace` |
| 1 | `0x0009bb0` | `0x0009a70` | 4 | `SRWLock` / mutex slow-path release |
| 2 | `0x082ff90` | `0x08302f0` | 2 | `SharedString` / property lookup helper |
| 3 | `0x1527330` | `0x155f4d0` | 1 | `Instance` / Lua bridge helper |
| 4 | `0x1d4f3e0` | `0x1da75d0` | 0 | Unused / legacy CRT-initialized slot |
| 5 | `0x1d8ceb0` | `0x1dead50` | 1 | `Instance` / `ClassDescriptor` helper |
| 6 | `0x1d8eb40` | `0x1dec9e0` | 1 | `identity_to_capabilities(&identity)` |
| 7 | `0x1efbc30` | `0x1f670d0` | 1 | `replicatesignal` Lua-stack-to-Variant marshaler *(1.7.3 `loadstring` path also mapped `luau_load` at `0x1fa1560`)* |
| 8 | `0x1f91900` | `0x1ffd4c0` | 9 | `RBX::Instance` `lua_pushinstance` bridge |
| 9 | `0x1fa1560` | `0x200d0d0` | 1 | `luau_load` (called by `getscriptclosure`) |
| 10 | `0x1fe5540` | `0x2053200` | 1 | `ModuleScript` require / loader helper |
| 11 | `0x2044d70` | `0x20ac490` | 1 | `RBX::ScriptContext::getGlobalState` |
| 12 | `0x207bfb0` | `0x20e9fd0` | 3 | `RBX::ScriptContext::task_defer` |
| 13 | `0x244a3f0` | `0x24c6e90` | 0 | Unused / legacy CRT-initialized slot |
| 14 | `0x247a490` | `0x24f7560` | 0 | Unused / legacy CRT-initialized slot |
| 15 | `0x3080820` | `0x34f4ea0` | 1 | FFlag / FastLog registry singleton getter |
| 16 | `0x3080de0` | `0x34f5460` | 1 | FFlag / FastLog map lookup |
| 17 | `0x3523ed0` | `0x394e4b0` | 1 | `SRWLock` / mutex slow-path acquire |
| 18 | `0x3524830` | `0x394ee20` | 2 | `TaskScheduler` lock acquire (`+0x90`) |
| 19 | `0x4ec5090` | `0x4f93fa0` | 4 | `PropertyDescriptor` / Reflection helper |
| 20 | `0x4ec5610` | `0x4f94520` | 3 | `RBX::Signals` node allocator (`malloc(0x40)`) |
| 21 | `0x4ed9070` | `0x4fa7e60` | 1 | `RBX::StandardOut::print` |
| 22 | `0x4ed9860` | `0x4fa8650` | 2 | `RBX::Signals::connect` (`RunService + 0x2b8`) |
| 23 | `0x4eda770` | `0x4fa9560` | 1 | `RBX::Signals::ensure_signal_list` |
| 24 | `0x4ee59b0` | `0x4fb47a0` | 1 | `Reflection` / `Property` invoke helper |
| 25 | `0x4f022c0` | `0x4fd1110` | 1 | FFlag / FastVar write helper |
| 26 | `0x4f02dc0` | `0x4fd1c10` | 2 | FFlag / FastVar read/set |
| 27 | `0x6ae6e70` | `0x6c1b180` | 20 | `luaH_dummynode` |
| 28 | `0x6ae6fb8` | `0x6c1b2c8` | 593 | `luaO_nilobject` |
| 29 | `0x744fdf0` | `0x75b0a90` | 1 | RakNet `Net PacketReceive` vtable |
| 30 | `0x7533430` | `0x766deb0` | 1 | RakNet `ClientReplicator` vtable |
| 31 | `0x76a9b20` | `0x77e8880` | 5 | Luau bytecode opcode permutation table pointer (`(op * 0xe3) & 0xff`) |
| 32 | `0x76acfa0` | `0x77ebdf0` | 2 | Luau bytecode / type descriptor global |
| 33 | `0x8920778` | `0x8a92788` | 1 | `ExtraSpace` / thread-context manager pointer |
| 34 | `0x8975cf8` | `0x8afb488` | 1 | FFlag / FastLog singleton pointer |
| 35 | `0x897eb28` | `0x8b03b58` | 2 | FFlag / FastVar singleton pointer |
| 36 | `0x99c3990` | `0x9b33fb0` | 1 | Telemetry lifecycle singleton (`vtable[0]` shadow-hooked) |
| 37 | `0x9aae938` | `0x9c22af8` | 1 | `RBX::TaskScheduler::singleton()` |

---

## 2. Engine & Luau Struct Offsets (`1.7.3` vs `1.7.4`)

| Structure | Field | `1.7.3` | `1.7.4` | Notes |
|---|---|---:|---:|---|
| `TaskScheduler` | `Lock` | `+0x90` | `+0x90` | Passed to `TaskScheduler` lock acquire/release |
| `TaskScheduler` | `JobsStart` / `JobsEnd` | `+0xc8` / `+0xd0` | `+0xc8` / `+0xd0` | `std::vector<shared_ptr<Job>>`, stride `0x10` |
| `Job` | `vtable*` / `Name` | `+0x00` / `+0x18` | `+0x00` / `+0x18` | `Step` is `vtable[1]` (`+0x08`) |
| `RenderJob` | `RenderViewWrapper` | `+0x1e0` | `+0x1e0` | `-> +0x20` (`RenderView`) `-> +0xd8 -> +0x80` (`IDXGISwapChain*`) |
| `PreRenderJob` | `RenderViewWrapper` | `+0x1c8` | `+0x1c8` | Alternate `RenderView` wrapper path |
| `RenderView` | `VisualEngine` | `+0xaf0` | `+0xaf0` | — |
| `VisualEngine` | `DataModel` | `+0x1f8` | `+0x1f8` | — |
| `DataModel` | `GameLoadedState` | `+0x5e8` | `+0x5e8` | Checked `== 0x1f` |
| `Instance` | `ClassDescriptor*` / `Children` | `+0x18` / `+0x70` | `+0x18` / `+0x70` | `ClassDescriptor + 0x08 -> ClassName` |
| `ScriptContext` | `GlobalStateArg` | `+0x1a0` | `+0x1a0` | Passed to `getGlobalState` |
| `ScriptContext` | `ScriptScheduler` (`task_defer`) | `+0xa60` | `+0xa78` | Passed to `task_defer` |
| `GlobalState` | `Encrypted lua_State*` | `+0x210` | `+0x118` | `1.7.3`: split-32 subtraction; `1.7.4`: split-32 XOR with `p` |
| `RunService` | `Heartbeat/SignalList` | `+0x2b8` | `+0x2b8` | Hooked via `ensure_signal_list` + `connect` |
| `lua_State` | `ExtraSpace*` | `+0x60` | `+0x10` | Shifted in `1.7.4` |
| `lua_State` | `L->global` | `+0x18` | `+0x20` | `global_State*` |
| `lua_State` | `L->base` / `L->top` | `+0x20` / `+0x38` | `+0x30` / `+0x18` | `TValue` stride `0x10`; `L->ci` at `+0x40` (`1.7.4`) |
| `ExtraSpace` | `Identity` | `+0x78` | `+0x58` | Clamped `[0..9]` |
| `ExtraSpace` | `Capabilities` | `+0x40` | `+0x80` | OR'd with `0x3fffffffffff00ULL` |
| `ExtraSpace` | `WeakThreadRef*` | `+0x70` | `+0x98` | `checkcaller` checks `*(weak_ref + 8) == 0` |
| `Closure` | `isC` / `nupvalues` | `+0x03` / `+0x05` | `+0x05` / `+0x06` | Header byte fields |
| `Closure` | `stacksize` / `preload` | `+0x04` / `+0x06` | `+0x03` / `+0x04` | Verified in `hookfunction` |
| `Closure` | `env` / `l.p` / `c.f` / `c.cont` / `c.upvals` | `+0x10 / +0x18 / +0x20 / +0x28 / +0x30` | `+0x10 / +0x18 / +0x20 / +0x28 / +0x30` | `LClosure` / `CClosure` layout |
| `Proto` | `stackhidden` marker (`0x7f`) | `+0x07` | `+0x06` | Checked by `isexecutorclosure` |
| `Proto` | `userdata` (XOR-obfuscated) | `+0x28` | `+0x70` | XOR'd with `[0x1802f00f0] ^ (proto + offset)` |
| `Proto` | `child protos` / `sizep` | `+0x90` / `+0x9c` | `+0x18` / `+0xb4` | Recursive child `Proto` walk |
| `PropertyDescriptor` | `Flags` (`isScriptable`) | `+0xb4` | `+0xb4` | Bit `4` (`0x10`) = `isScriptable` |

---

## 3. `RobloxPlayerExecutor.so` Internal Function Map (`1.7.3` -> `1.7.4`)

| Subsystem / Function | `1.7.3` VA | `1.7.4` VA |
|---|---:|---:|
| `_DllMainCRTStartup` | `0x1801c5ba0` | `0x1801c59d0` |
| `DllMain` | `0x180170ff0` | `0x180170e60` |
| `init_executor_thread` | `0x1801705b0` | `0x180170420` |
| `named_pipe_server_loop` | `0x1801721c0` | `0x180172030` |
| `hook_waiting_hybrid_scripts_job` | `0x180179980` | `0x1801797d0` |
| `WaitingHybridScriptsJob::Step` hook | `0x18017a880` | `0x18017a6d0` |
| `install_runservice_tick_hook` | `0x18017bed0` | `0x18017bd20` |
| `Telemetry` `vtable[0]` hook | `0x18019ef90` | `0x18019ede0` |
| `setidentity` / thread elevation | `0x1801754e0` | `0x180175350` |
| `setstackhidden` (`stamp_proto_capabilities`) | `0x180175730` | `0x180175630` |
| `checkcaller` | `0x180036a30` | `0x180036950` |
| `hookfunction` | `0x1800374f0` | `0x180037400` (`0x180037ae0` L→L) |
| `getgc` | `0x180168780` | `0x180168620` (`0x1800fdc50`) |
| `rbx_decompile` (`v1.0.3`) | `0x18016afa0` | `0x18016ae30` |
| `DX11 SwapChain` hijack init | `0x180112390` | `0x180112200` |
| `IDXGISwapChain::Present` hook | `0x1801121e0` | `0x180112050` |
| `IDXGISwapChain::ResizeBuffers` hook | `0x180112270` | `0x1801120e0` |
| `RakNet` install (`Send` / `Recv`) | `0x1801a3230` | `0x1801a308c` / `0x1801a31aa` (`0x1801a2d40` / `0x1801a2550`) |
| `velocity-v1` license auth | `0x180006b60` | `0x180006b60` |
| `hwid` / `legacy_hwid` | `0x1800060b0` / `0x180006650` | `0x1800060b0` / `0x180006650` |

---

## 4. Injector (`erto3e4rortoergn.exe`) Patch Vectors & Constants

### Unpacked Image Constants
- **Embedded `RobloxPlayerExecutor.so` (`3,194,368` B / `0x30be00`):** `0x14004f590` (`1.7.3`) / `0x14004f5a0` (`1.7.4`)
- **545-byte Remote Loader Stub:** `0x140011a50..0x140011c70` (sentinels `0xaabbccddeefa` -> `LoadLibraryA`, `0xaabbccddeefb` -> remote DLL path)
- **SplitMix64 Keystream Decoder:** `0x140001f80` (`154` calls in `1.7.3`, `181` calls in `1.7.4`)

### `RobloxPlayerBeta.dll` Patch Vectors
- **1.7.3 Heap Vectors (`ram_dump/erto_unpacked/erto_0000000000500000_ff000_PRIVATE_RW.bin`):**
  - `133` `Jcc` RVAs (`0x52af80..0x52b3a8`): `0x0F` -> `0x90 0xE9`, `0x7x` -> `0xEB`
  - `16` NOP RVAs (`0x504070..0x5040f0`): 6-byte NOP (`90 90 90 90 90 90`)
  - `2` zero-return RVAs (`0x528f10..0x528f20`): `0xbc2c28`, `0x47da1c` -> `31 c0` (`xor eax, eax`)
  - Plus `10` fixed `.data` RVAs (`0x140366a60..0x140366b80`, including `+0x69e490 -> b1 01 c3`)
- **1.7.4 Heap Vectors (`vault_1.7.4/1_rva_vectors/rva_vectors_143.json`):**
  - `125` `Jcc` RVAs (`0x588ce0..0x5890c8`)
  - `16` NOP RVAs (`0x54e010..0x54e090`)
  - `2` zero-return RVAs (`0x587340..0x587350`): `0x7ede0e`, `0x9267d8` -> `31 c0` (`xor eax, eax`)
  - Plus `10` fixed `.data` RVAs (`0x7a9114`, `0x9663d0`, `0x8ceeaf`, `0x36b630`, `0x24ce30`, `0x7c1e02`, `0x0e31cc`, `0xc6a45d`, `0xad3454`, `0xd4ac88`)
