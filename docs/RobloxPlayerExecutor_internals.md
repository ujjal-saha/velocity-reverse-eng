# `RobloxPlayerExecutor.so` Deep Internals: Roblox Offsets, Hooks & Execution Pipeline

- **Target:** `Velocity/Bin/RobloxPlayerExecutor.so` (`3,194,368` bytes, x64 PE DLL, `ImageBase = 0x180000000`, `AddressOfEntryPoint = 0x1801c5ba0`)
- **Analysis Script:** `phase6_roblox_offsets.py` (`reports/phase6_so_scan.json`, `7,466` `.pdata` functions)

---

## 1. Base-Address Rebasing Mechanism

`RobloxPlayerExecutor.so` resolves `RobloxPlayerBeta.exe`'s runtime base address in two ways:
1. **39 `.CRT$XCU` Dynamic Initializers (`0x180001080..0x18000155d`) + 21 Leaf Alias Copies (`0x180001560..0x1800016ae`):** Before `DllMain` runs, `_DllMainCRTStartup` executes `.CRT$XCU` initializers that call `GetModuleHandleA(NULL)` (`IAT: 0x18021c500`), add a constant `RobloxPlayerBeta.exe` RVA, and cache the rebased pointer into `.data` globals (`0x1802f7f30..0x1802f8150`).
2. **PEB Base/Module Reader (`0x18000a270..0x18000a387`):** Reads `gs:[0x60]` (`PEB`) directly (`0x18000a28b`); if the module-name argument is `NULL`, returns `PEB->ImageBaseAddress` (`[rax + 0x10]`), otherwise walks `PEB->Ldr->InMemoryOrderModuleList` (`[rax + 0x18] + 0x20`) comparing `BaseDllName` case-insensitively.

---

## 2. Hardcoded `RobloxPlayerBeta.exe` RVA Offsets Table (`38` Unique RVAs)

| `RobloxPlayerBeta.exe` RVA | `.data` Global(s) | Refs | Caller Function(s) in `.so` | Inferred Role / Symbol (Observed Behavior) |
|---|---|---:|---|---|
| `0x0008840` | `0x1802f8020`, `0x1802f8120` | 1 | `0x1801754e0` | `get_or_alloc_extraspace(g_ptr_8920778, 1)` returning `ExtraSpace*` (`[+0x00]=Identity`, `[+0x28]=Capabilities`) |
| `0x0009bb0` | `0x1802f7f60`, `0x1802f7fa8`, `0x1802f80b0` | 4 | `0x180176a50`, `0x1801798d0`, `0x180179980`, `0x18017a4a0` | `SRWLock` / mutex slow-path release (`lock cmpxchg` unlock fallback) |
| `0x082ff90` | `0x1802f7fb0`, `0x1802f80f0` | 2 | `0x18002ad30`, `0x18002c6b0` | Roblox `SharedString` / property lookup helper in Instance/Enum bridge |
| `0x1527330` | `0x1802f7f70`, `0x1802f8150` | 1 | `0x180028b7d` | Roblox Lua/Instance bridge helper |
| `0x1d4f3e0` | `0x1802f8058`, `0x1802f8148` | 0 | *(CRT-initialized)* | Unused / legacy rebased pointer slot in `.data` |
| `0x1d8ceb0` | `0x1802f7fa0`, `0x1802f80e8` | 1 | `0x180176bc0` | `Instance` / `ClassDescriptor` / `Reflection` lookup helper |
| `0x1d8eb40` | `0x1802f7fd8`, `0x1802f80d8` | 1 | `0x1801754e0` | `identity_to_capabilities(&identity)` -> combined with `0x3fffffffffff00` (and `0x8000000000000000` flag) |
| `0x1efbc30` | `0x1802f7ff8` | 1 | `0x18006e300` | **`luau_load(L, chunkname, bytecode, size, env)`** (called by `loadstring` / script loader after bytecode encoding) |
| `0x1f91900` | `0x1802f8030`, `0x1802f8130` | 9 | `0x1800285f1`, `0x180028863`, `0x180032150`, `0x180033ec0`, `0x180034bc3`, `0x180034cd0`, `0x180034ea0` | `RBX::Instance` / Lua userdata push/bridge (`pushInstance` / `lua_pushinstance`) |
| `0x1fa1560` | `0x1802f8028`, `0x1802f8128` | 1 | `0x18016b100` | `LocalScript` / `ModuleScript` bytecode or closure helper (`getscriptclosure`) |
| `0x1fe5540` | `0x1802f7f98`, `0x1802f80d0` | 1 | `0x18016b690` | `ModuleScript` loader / require helper (`expected a ModuleScript`) |
| `0x2044d70` | `0x1802f8000`, `0x1802f80e0` | 1 | `0x180175fe0` | **`RBX::ScriptContext::getGlobalState(ScriptContext + 0x1a0, ...)`** |
| `0x207bfb0` | `0x1802f8040` | 3 | `0x18006c160`, `0x1800745b0`, `0x18015fc20` | **`RBX::ScriptContext::task_defer(ScriptContext + 0xa60, ...)`** (defers/resumes compiled Luau thread) |
| `0x244a3f0` | `0x1802f7f38` | 0 | *(CRT-initialized)* | Unused / legacy rebased pointer slot in `.data` |
| `0x247a490` | `0x1802f7f48` | 0 | *(CRT-initialized)* | Unused / legacy rebased pointer slot in `.data` |
| `0x3080820` | `0x1802f7f88`, `0x1802f80c8` | 1 | `0x180176a50` | Roblox FFlag / FastLog registry singleton getter (fallback when `*0x8975cf8 == NULL`) |
| `0x3080de0` | `0x1802f7fc8`, `0x1802f8100` | 1 | `0x180176a50` | Roblox FFlag / FastLog map lookup (`fflag_map + 8`, `&name`) |
| `0x3523ed0` | `0x1802f7f90` | 1 | `0x180176a50` | `SRWLock` / mutex slow-path acquire (`lock cmpxchg` lock fallback) |
| `0x3524830` | `0x1802f7fb8`, `0x1802f80f8` | 2 | `0x180179980`, `0x18017a4a0` | `TaskScheduler` lock acquire (`TaskScheduler + 0x90`) |
| `0x4ec5090` | `0x1802f7fe0`, `0x1802f8108` | 4 | `0x18002ad30` | Roblox PropertyDescriptor / Reflection setter/getter |
| `0x4ec5610` | `0x1802f8018`, `0x1802f8118` | 3 | `0x18002a8b0`, `0x18017b910`, `0x18017bed0` | Roblox allocator / `RBX::Signals` slot node allocator (`malloc(0x40)`) |
| `0x4ed9070` | `0x1802f8010` | 1 | `0x180067ac0` | **`RBX::StandardOut::print`** (writes output to Roblox Developer Console) |
| `0x4ed9860` | `0x1802f8060` | 2 | `0x18017b910`, `0x18017bed0` | **`RBX::Signals::connect`** (`RunService` signal connection installer, `RunService + 0x2b8`) |
| `0x4eda770` | `0x1802f7fe8` | 1 | `0x18017bed0` | **`RBX::Signals::ensure_signal_list(RunService + 0x2b8)`** |
| `0x4ee59b0` | `0x1802f8050`, `0x1802f8140` | 1 | `0x18002c6b0` | Roblox `Reflection` / `Property` invoke helper |
| `0x4f022c0` | `0x1802f7f80`, `0x1802f80c0` | 1 | `0x18016d170` | FFlag / FastVar write helper |
| `0x4f02dc0` | `0x1802f8008`, `0x1802f8110` | 2 | `0x18016d170`, `0x18016d5b0` | FFlag / FastVar read/set (`*(0x897eb28)`) |
| `0x6ae6e70` | `0x1802f7f30` | 20 | `0x1800f98f0`, `0x1801066f0`, `0x180106b5c`, `0x180106ec0`, ... | **`luaH_dummynode`** (Luau VM shared sentinel hash table node) |
| `0x6ae6fb8` | `0x1802f7f40` | 593 | `0x180011a10`, `0x180011ce0`, `0x180012880`, `0x18016d170`, ... | **`luaO_nilobject`** (Luau VM shared sentinel `TValue` nil object) |
| `0x744fdf0` | `0x1802f7fc0` | 1 | `0x1801a337a` | Roblox global singleton / pointer used during post-attach initialization (`0x1801a3230`) |
| `0x7533430` | `0x1802f7ff0` | 1 | `0x1801a325c` | Roblox global pointer/table check during post-attach initialization (`0x1801a3230`) |
| `0x76a9b20` | `0x1802f7f50` | 5 | `0x180012bbe`, `0x18010e530`, `0x180175480` | Luau/Roblox `TString` or bytecode/type table global |
| `0x76acfa0` | `0x1802f7f58` | 2 | `0x1800f74c0`, `0x18010e530` | Luau/Roblox bytecode version/type descriptor global (`0x18010e530`) |
| `0x8920778` | `0x1802f7f68` | 1 | `0x1801754e0` | Roblox global `ExtraSpace` / thread-context manager pointer |
| `0x8975cf8` | `0x1802f8038` | 1 | `0x180176a50` | Roblox FFlag / FastLog singleton pointer (`*0x8975cf8`) |
| `0x897eb28` | `0x1802f7fd0` | 2 | `0x18016d170`, `0x18016d5b0` | Roblox FFlag / FastVar singleton pointer (`*0x897eb28`) |
| `0x99c3990` | `0x1802f7f78`, `0x1802f80b8` | 1 | `0x1801705b0` (`0x180170d4c`) | Roblox global manager/renderer object whose `[+0x18]+0x10` vtable (`0x1800` bytes) is shadow-hooked on startup |
| `0x9aae938` | `0x1802f8048`, `0x1802f8138` | 1 | `0x180179980` | **`RBX::TaskScheduler::singleton()`** global pointer |

---

## 3. Hardcoded Roblox Engine & Luau Struct Offsets

| Structure | Offset | Type / Meaning | Verified Instruction / Function |
|---|---:|---|---|
| `TaskScheduler` | `+0x90` | TaskScheduler lock (`SRWLock`/mutex passed to `0x3524830` / `0x9bb0`) | `0x180179b1e`, `0x18017a51b` |
| `TaskScheduler` | `+0xc8` | `JobsStart` (`std::vector<std::shared_ptr<Job>>::_Myfirst`, stride `0x10`) | `0x18017a557`, `0x18017a621` |
| `TaskScheduler` | `+0xd0` | `JobsEnd` (`std::vector<std::shared_ptr<Job>>::_Mylast`) | `0x18017a550`, `0x18017a61a` |
| `TaskScheduler::Job` | `+0x00` | `vtable*` (shadow-copied `0x400` bytes; `vtable[1]` = `Step` replaced at `+0x08`) | `0x180179ac2..0x180179b69` |
| `TaskScheduler::Job` | `+0x18` | `std::string Name` (`"WaitingHybridScriptsJob"`, `"RenderJob"`, `"PreRenderJob"`) | `0x180177058`, `0x180177144` |
| `RenderJob` | `+0x1e0` | Pointer to `RenderView` wrapper (`+0x20` -> `RenderView`) | `0x1801770fa`, `0x180176e74` |
| `PreRenderJob` | `+0x1c8` | Alternate pointer to `RenderView` wrapper (`+0x20` -> `RenderView`) | `0x1801771eb`, `0x180176e74` |
| `RenderView` | `+0xaf0` | Pointer to `VisualEngine` | `0x180176eb9` |
| `VisualEngine` | `+0x1f8` | Pointer to `DataModel` | `0x180176ed9` |
| `DataModel` | `+0x5e8` | `uint32_t` Game/Place loaded state (`== 0x1f` checked in `0x18017b8b8`) | `0x18017b8b8` |
| `Instance` | `+0x18` | `ClassDescriptor*` (`+0x08` -> `std::string* ClassName`, e.g. `"DataModel"`, `"ScriptContext"`) | `0x18017609d`, `0x180176ef1` |
| `Instance` | `+0x70` | Pointer to `{ChildrenStart, ChildrenEnd}` (`stride 0x10` `shared_ptr<Instance>`) | `0x180176312..0x180176335` |
| `ScriptContext` | `+0x1a0` | Subobject passed to `GetGlobalState` (`RobloxBase + 0x2044d70`) | `0x180176153` |
| `ScriptContext` | `+0xa60` | `ScriptScheduler` subobject passed to `task_defer` (`RobloxBase + 0x207bfb0`) | `0x18006c194`, `0x1800745e8`, `0x18015fd0b` |
| `ScriptContext` | `+0xbe0` | Subobject initialized via `0x180175fd0` | `0x180176138` |
| `GlobalState` | `+0x210` | **Encrypted `lua_State*`** (`hi32 = (*(u32*)(p+4) - hi32(p)) << 32; lo32 = *(u32*)p - lo32(p)`) | `0x180176169..0x180176187` |
| `RunService` | `+0x2b8` | Signal list hooked via `0x4eda770` + `0x4ed9860` (`0x18017bed0`) | `0x18017bff6..0x18017c0ce` |
| `lua_State` | `+0x18` | `global_State*` (`G(L)`, where `G(L)+0x620` / `+0x630` holds stack/GC fields) | `0x180161408`, `0x18002861e` |
| `lua_State` | `+0x20` / `+0x38` | `L->base` (`+0x20`) and `L->top` (`+0x38`), `TValue` stride `0x10` | `0x18016d1a4..0x18016d1cf` |
| `ExecutorCtx` | `+0x60` | Cached `ScriptContext*` (and in `0x1801754e0`: `[+0x40]=Capabilities`, `[+0x78]=Identity`) | `0x18017559a..0x1801755a5`, `0x180176134` |
| `ExecutorCtx` | `+0x68` | Decrypted `lua_State*` | `0x18017619a` |
| `ExtraSpace` | `+0x00` / `+0x28` | `uint64_t Identity` (`[+0x00]`, clamped `0..9`), `uint64_t Capabilities` (`[+0x28]`) | `0x1801755a9..0x1801755af` |

---

## 4. `DllMain` -> TaskScheduler Hook -> Script Execution Pipeline

```text
1. DllMain (0x180170ff0) [DLL_PROCESS_ATTACH]
   └─ DisableThreadLibraryCalls(hModule) -> spawns init thread via 0x18015f180 -> 0x1801705b0

2. Initialization & Auth (0x1801705b0)
   ├─ Reads HKCU\Software\Velocity\LicenseKey & MachineGuid; authenticates against
   │  https://getvelocity.llc/api/v1/license/auth (0x180006b60).
   ├─ Shadow-hooks vtable[0] (0x1800 bytes) on *(*(RobloxBase + 0x99c3990) + 0x18) + 0x10 (0x180170d4c).
   ├─ Calls hook_waiting_hybrid_scripts_job() (0x180179980):
   │    ├─ Polls *(RobloxBase + 0x9aae938) (TaskScheduler) until non-NULL (Sleep(25)).
   │    ├─ Locks TaskScheduler + 0x90, walks JobsStart (+0xc8)..JobsEnd (+0xd0) for "WaitingHybridScriptsJob".
   │    ├─ VirtualAlloc(0x400), copies original vtable, replaces vtable[1] (Step) with 0x18017a880,
   │    │  VirtualProtect(..., PAGE_READONLY), and swaps job's vtable pointer.
   ├─ Spawns RunService signal hook worker (0x18019eec0 -> 0x18017bed0 -> RunService + 0x2b8).
   └─ Starts Named Pipe IPC server loop (0x180172480 -> 0x1801721c0):
        \\.\pipe\uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_<pid>

3. Engine Attachment & State Machine (0x18017b910, 0x180176f80, 0x180175fe0, 0x180173de0)
   ├─ Finds "RenderJob" (+0x1e0) or "PreRenderJob" (+0x1c8) -> RenderView (+0x20) ->
   │  VisualEngine (+0xaf0) -> DataModel (+0x1f8); verifies DataModel + 0x5e8 == 0x1f.
   ├─ Walks DataModel->Children (+0x70) to locate ClassName == "ScriptContext".
   ├─ Calls (RobloxBase + 0x2044d70)(ScriptContext + 0x1a0, ...) -> GlobalState;
   │  decrypts EncryptedPtr at GlobalState + 0x210 -> lua_State* L.
   ├─ Elevates thread identity (0x1801754e0): sets Identity = 8 and Capabilities via
   │  (RobloxBase + 0x1d8eb40)(&8) | 0x3fffffffffff00 | 0x8000000000000000.
   └─ Registers vel::modules::* globals (getgenv, hookmetamethod, http, websocket, fs, decompile).

4. Named Pipe -> Luau Compilation & Execution (0x1801721c0 -> 0x180171be0 -> 0x18017a880 -> 0x18015fdc0)
   ├─ Pipe handler (0x180171be0) Base64-decodes incoming payload:
   │    ├─ "setworkspacefolder: <path>" -> updates g_workspaceFolder.
   │    └─ Otherwise -> pushes Luau script source onto TaskScheduler task queue (0x180179ed0 / 0x18017a250).
   ├─ Every frame, hooked WaitingHybridScriptsJob::Step (0x18017a880):
   │    ├─ Calls original Step().
   │    └─ Drains queued scripts (0x18017a950) on the Roblox main/scheduler thread.
   └─ Script runner (0x18015fdc0 -> 0x18006e300 / 0x18015fc20):
        ├─ Compiles source via Luau::compile (0x18006a3e0) & compresses/signs bytecode (0x18006b5f0).
        ├─ Loads chunk via Roblox luau_load (RobloxBase + 0x1efbc30).
        └─ Schedules execution via Roblox ScriptContext::task_defer (RobloxBase + 0x207bfb0 on ScriptContext + 0xa60).
```
