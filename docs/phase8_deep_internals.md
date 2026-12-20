# Phase 8: Deep-Layer Internals Audit (`RobloxPlayerExecutor.so` & `erto3e4rortoergn.exe`)

> **Scope:** Read-only static analysis of unpacked memory (`ram_dump/erto_unpacked`), disassembly (`decompiled/erto3e4r_ram_disasm.asm`), and `Velocity/Bin/RobloxPlayerExecutor.so`.

---

## 1. Embedded Local Luau Decompiler (`RobloxPlayerExecutor.so`)

**Verdict:** Velocity implements a **100% local in-process Luau bytecode-to-source decompiler** (`Velocity decompiler v1.0.3`). There is **no** HTTP POST, localhost daemon, named-pipe RPC, or external tool (`Medal`/`Konstant`/`Oracle`/`luau-lifter`) invocation for `decompile`.

- **Lua Registration (`0x18016c8c4..0x18016c8ed`):** Registers `"decompile"` (`0x1802ab380`) pointing to `0x18016afa0` (`vel::modules::scripting::rbx_decompile`), alongside `"getcallingscript"` (`0x18016c030`).
- **Pipeline:**
  1. `0x18016afa0` calls bytecode extractor `0x18016ae40`; on missing bytecode, falls back to `-- no bytecode supplied\n` (`0x180198670`).
  2. Forwards bytecode through worker wrapper `0x180160b20` → `0x1801982e0`.
  3. `0x1801982e0` deserializes Luau bytecode (`0x180182810`), resolves Roblox's shuffled `0x101`-byte opcode permutation map at `[0x1802f88c0]` (`0x18019d680`, `0x18019d7e0`, and dynamic solver fallback `0x18019dd70`), and rewrites every `Proto` instruction array in-place (`Proto` stride `0xd0`, code slice `[r9 + 0x20]..[r9 + 0x28]`, 4-byte instructions, double-width instruction table `[0x1802ac4d9]`, `0x5d` opcodes).
  4. `0x180197910` executes CFG/IR lifting (`0x1801868c0`) followed by AST/control-flow structuring (`0x180197380`), emitting source prefixed with:
     `"-- decompiled by Velocity decompiler v1.0.3\n\n"`.

---

## 2. DX11 SwapChain Hijack & ImGui Overlay (`Drawing.new`)

**Verdict:** `RobloxPlayerExecutor.so` has **zero** static IAT imports from `d3d11.dll` or `dxgi.dll`. Instead, it discovers Roblox's live `IDXGISwapChain*` from the `RenderJob` instance at runtime, replaces its vtable with a `0x200`-byte shadow copy, subclasses `GWLP_WNDPROC`, and renders `Drawing.new` primitives into ImGui's background draw list inside `Present`.

- **SwapChain Discovery (`0x180112390..0x180112675`):**
  - Resolves `"RenderJob"` via `0x18017a6e0`.
  - Walks `*(RenderJob + 0x1e0) -> +0x20 -> +0xd8 -> +0x80` to obtain `IDXGISwapChain*`.
  - Retrieves `ID3D11Device` via `SwapChain::GetDevice` (`vtable + 0x38`), `ID3D11DeviceContext` via `Device::GetImmediateContext` (`vtable + 0x140`), and HWND (`OutputWindow`) via `SwapChain::GetDesc` (`vtable + 0x60`).
- **WndProc & Shadow VTable Hooks:**
  - `SetWindowLongPtrW(hwnd, GWLP_WNDPROC [-4], 0x180112300)` (original saved at `[0x1802f7bd0]`; routes input to ImGui handler `0x18015d860`, then delegates to `CallWindowProcW`).
  - Allocates `0x200`-byte shadow SwapChain vtable at `[0x1802f7bb8]`, saving originals and overwriting:
    - Slot 8 (`+0x40`, `Present`): saved `[0x1802f7bc8]`, hooked with **`0x1801121e0`**
    - Slot 13 (`+0x68`, `ResizeBuffers`): saved `[0x1802f7bd8]`, hooked with **`0x180112270`**
  - Replaces `*SwapChain` with the shadow vtable pointer.
- **Render Loop (`0x1801121e0`):**
  - Lazy init (`0x180111b30`): allocates `0x2af8`-byte `ImGuiContext` (`[0x1802f6670]`), initializes `imgui_impl_win32` (`0x18015c510`) and `imgui_impl_dx11` (`0x18015c2f0`), builds 4 fonts (`0x1801412c0` / `0x1801417f0`), sets `[0x1802f668c] = 1`.
  - Per-frame: calls `0x180112010` which drains `[0x1802f6a88]` (`Drawing` draw queue / `0x180088780` into `'##Background'` draw list `0x18011bb60`), runs `imgui_impl_dx11::NewFrame` (`0x18015be80`), `imgui_impl_win32::NewFrame` (`0x18015cf70`), `ImGui::NewFrame` (`0x18011c770`), `ImGui::Render` (`0x18011e670`), `ImGui::GetDrawData` (`0x18011eb70`), binds the backbuffer RTV `[0x1802f7bb0]` via `ID3D11DeviceContext::OMSetRenderTargets` (`[rax + 0x108]`), and renders draw data (`0x18015b110`).
  - `ResizeBuffers` (`0x180112270`) releases RTV `[0x1802f7bb0]` before calling the original method and recreates it via `0x180111ab0`.
- **`Drawing.new` (`0x18008b5a0`):** Lowercases shape type, computes FNV-1a (`0x811c9dc5`, prime `0x1000193`) mapping into shape IDs `1..7`, inserts object into `[0x1802f6908]`, and returns userdata tagged `"vel.drawing.object"`.

---

## 3. Closure Hooking, Wrapping & `checkcaller` Internals

### `checkcaller` (`0x180036a30`) & Thread Identity (`0x1801754e0`)
- **`checkcaller` (`0x180036a30`):**
  ```c
  uintptr_t extra = *(uintptr_t *)(L + 0x60);
  if (!extra) return true;
  uintptr_t weak_ref = *(uintptr_t *)(extra + 0x70);
  if (!weak_ref) return true;
  return (*(int32_t *)(weak_ref + 8) == 0);
  ```
  Roblox-spawned game scripts carry a non-zero live thread reference counter at `*(L + 0x60) -> +0x70 -> +8`, whereas Velocity executor threads lack a live `WeakThreadRef`.
- **`setidentity` / thread elevation (`0x1801754e0`):**
  - Clamps identity to `[0..9]`.
  - Sets `*(int64_t *)(ExtraSpace + 0x78) = identity`.
  - Sets `*(uint64_t *)(ExtraSpace + 0x40) = identity_caps(identity) | 0x3fffffffffff00ULL | (preserve ? (*(uint64_t *)(ExtraSpace + 0x40) & 0x8000000000000000ULL) : 0)`.
  - Updates script thread descriptor (`+0x00 = identity`, `+0x18 = L`, `+0x28 = caps`, `+0x30 = 0`).

### `hookfunction` (`0x1800374f0..0x180037d70`) & Luau `Closure` / `Proto` Offsets
- **Observed Luau `Closure` offsets:**
  - `+0x03`: `isC` (`uint8_t`)
  - `+0x04`: `stacksize` (`uint8_t`)
  - `+0x05`: `nupvalues` (`uint8_t`)
  - `+0x06`: `preload` (`uint8_t`)
  - `+0x10`: `env` (`LuaTable*`)
  - `+0x18`: `l.p` (`Proto*` for LClosure) / debugname or implementation slot for CClosure
  - `+0x20`: rebased relative `c.f` pointer for CClosure (`sub rcx, rax; add rcx, r12`) / LClosure `upvals[0]` (`0x10`-byte `TValue` stride)
  - `+0x28`: `c.cont` continuation pointer for CClosure (e.g., `0x1800109f0`)
  - `+0x30`: `c.upvals[]` (`0x10`-byte `TValue` array for CClosure)
- **Mechanism:**
  - Clones original hookee (`0x180036c50`), stores hook pairing in maps `[0x1802f81d0]` / `[0x1802f8260]`, and patches active `CallInfo` frames (`L + 0x50..L + 0x30`, stride `0x30`, `[ci + 0x10]`) on both the current thread and main thread `[G + 0xa8]`.
  - **LClosure → LClosure (`0x180037be3..0x180037cc7`):** copies `*(l.p + 0xb0)`, rebases relative `Proto` fields `+0x08` and `+0x48`, copies `env`, `stacksize`, `preload`, `upvals[0..nupvalues-1]`, `nupvalues`, `l.p`, and marks GC barrier (`0x1800f88b0` / gray bit).
  - **CClosure → CClosure (`0x1800373b0`):** copies `env`, `stacksize`, `preload`, `c.upvals` (`+0x30..`), `nupvalues`, rebases `c.f` (`+0x20`), and copies `c.cont` (`+0x28`).
  - **Cross-type wrapping (`0x180036fb0`, `0x180036480`, `0x180036300`):** `0x180036fb0` compiles `"return lwrap(...)"` for L-wrappers; `0x180036480` acts as the C trampoline resolving wrapped closures from `[0x1802f81d0]` with yield/pcall continuation `0x180036300`.
- **Stack Hiding (`setstackhidden` `0x180175730` & `isexecutorclosure` `0x180035d70`):** Recursively (`Proto + 0x90` sub-protos, count `Proto + 0x9c`) XOR-encodes `Proto + 0x28` with `[0x1802f00f0]` and marks `*(uint8_t *)(Proto + 7) = 0x7f`, which `isexecutorclosure` inspects directly.

---

## 4. GC Walking, Hidden Properties & Signal Firing

### `getgc` (`0x180168780` → `0x1801688c0` → `0x1800fdd50` → `0x1800fdcb0`)
- Reads `global_State* G = *(L + 0x18)` and iterates **10 `lua_Page*` linked lists** (`next = *(page + 8)`):
  - `[G + 0x330]`
  - `[G + 0x608]`
  - **8** size-class page lists `[G + 0x2f00] .. [G + 0x3830]` (stride `0x150`)
- `0x1800fdcb0` iterates slots inside each `lua_Page` (`blocksize = *(page + 0x24)`, bounds/indirect flags at `+0x20`, `+0x30`, `+0x34`, `+0x38 == 1`), skipping dead/free slots (`[obj + 1] == 0`).
- `0x1801688c0` filters out dead GC whitebits (`(~*(G + 0x2a) & 3) ^ (*(obj + 2) & 0xb)`) and pushes live collectable types `6..10` (`tt == 6` Tables only included when `includeTables` `[rsi + 0xc] != 0`).

### `sethiddenproperty` (`0x18002c6b0..0x18002d9f0`, helpers `0x18002aa90` / `0x18002abe0`)
- Resolves `Instance` and `PropertyDescriptor* r14`.
- Helper `0x18002aa90(r14, *(uint32_t *)(r14 + 0xb4))` evaluates `isScriptable` using **bit 4 (`0x10`) of `PropertyDescriptor + 0xb4`** (`(flags >> 4) & 1`, overridden by custom map `[0x1802f6718]`).
- `sethiddenproperty` bypasses scriptability enforcement entirely, switches on `TypeID = *(*(r14 + 0x70) + 0x30)` (`1..0x5c`), calls the property's virtual setter `*(*(*(r14 + 0xb8)) + 0x20)`, and returns `!isScriptable` (`was_hidden`).

### `firesignal` / `defersignal` (`0x18006e7c0` / `0x18006e7d0` → `0x18006dac0`)
- Unwraps `RBXScriptSignal` (`0x180069980`).
- `0x180067f20` walks the `RBX::Signal` → connection linked list using dynamically resolved offset tables at `0x1802f7524`, `0x1802f7528`, and `0x1802f752c` (capped at `0x2000` connections).
- `0x180067fe0` checks active connection state; `0x18006cce0` dispatches via deferred (`0x18006c200`) or immediate (`0x18006c160`) invocation, disconnecting once-connections via `0x180067ac0` (`[0x1802f753c]`).

---

## 5. License Protocol, Cryptography & HWID Formulas

Both `RobloxPlayerExecutor.so` and `erto3e4rortoergn.exe` share the exact same `velocity-v1` licensing client (`0x180005b80..0x18000cb20` in `.so`; `0x1400022e0..0x140008000` in `.exe`):

- **Primary `hwid` (`0x1800060b0`):**
  1. Checks `IsWow64Process2` (`0xaa64` ARM64 detection).
  2. Concatenates:
     - `HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid` (`0x180005b80`)
     - `cpuid(0)` 12-byte vendor string (`ebx + edx + ecx`)
     - `cpuid(1).edx` formatted `"%d"` (with bit `0x1c` cleared via `btr 0x1c` if ARM64)
     - `GetVolumeInformationW(L"C:\\")` volume serial formatted `"%lu"`
     - Literal `"arm64"` if ARM64, else raw SMBIOS `'RSMB'` (`GetSystemFirmwareTable`) Type 1 System UUID (`16` bytes at `entry + 8`, 32 lowercase hex chars, `0x180005e80`)
  3. Passes concatenated plaintext through **HKDF-SHA256** (`0x18000c430`, `BCryptOpenAlgorithmProvider(L"SHA256", BCRYPT_ALG_HANDLE_HMAC_FLAG)`, info = `"hwid"`) → 64-char lowercase hex digest; zeroes plaintext on stack.
- **`legacy_hwid` (`0x180006650`):**
  - Concatenates `MachineGuid` + `cpuid(0)` + unmasked `cpuid(1).edx` (`"%d"`) + `C:\` volume serial + **first NIC MAC address** from `IPHLPAPI.DLL!GetAdaptersInfo` (`0x180005cb0`: length `rbx + 0x194`, bytes `rbx + 0x198` formatted lowercase hex) → HKDF-SHA256 (`"hwid"`).
- **Transport Encryption (`0x180006b60..0x180008300`, `0x18000c740`):**
  - Endpoint: `POST https://getvelocity.llc/api/v1/license/auth` (`User-Agent: Mozilla/5.0 ...`).
  - Generates ephemeral **X25519** keypair (`0x18000b860`, basepoint `9`) + `12`-byte `BCryptGenRandom` nonce (`0x18000a8e0`) + timestamp.
  - Derives 256-bit **AES-GCM** request key via HKDF-SHA256 (`0x18000c430`) over `pubkey || ts || nonce` (`0x34` bytes) with salt `"velocity-v1"` and info `"transit-req"`.
  - Encrypts JSON `{"key":"...","hwid":"...","legacy_hwid":"...","product":"roblox"}` using CNG **`AES-GCM`** (`L"AES"`, `L"ChainingModeGCM"`, `12`-byte nonce, `16`-byte tag, AAD `pubkey_hex|ts|`), Base64-encodes `nonce || tag || ciphertext`, and sends `{"v":1,"pubkey":"...","nonce":"...","ts":...,"payload":"..."}`.
  - On `"TIMESTAMP_SKEW"`, re-syncs from the HTTP `Date` header and retries. Decrypts responses (`0x18000cb20`) using server ephemeral `server_pub` with key derivation suffix `"|resp"`.

---

## 6. Deep Sweep of `erto3e4rortoergn.exe`

### A. VMProtect Boundary Map (`0x140001000..0x140040fff`)
- **`.pdata` functions analyzed:** `142` non-virtualized native functions reside in `.text`.
- **IAT Indirection into `.vmp`:** Almost all protection transitions occur indirectly through **`163` `.vmp`-resolved IAT wrapper stubs** (`0x140370000+`), called across the 142 `.pdata` functions.
- **Direct `.text` → `.vmp` Control Transfers:** Only **one** application `.pdata` function performs a direct branch into `.vmp`: `0x14001fb30: jmp 0x140c6cef1` (with two remaining direct jumps in CRT startup `0x14000ed89`/`0x14000ed94`).

### B. Embedded 3,584-Byte x86 PE (`0x140383d84` / File Offset `0x1cf784`)
- Present verbatim inside `.vmp` at `0x140383d84` (`MZ...`).
- Exhaustive RIP-relative, absolute pointer, RVA, and raw file-offset scans across both `.text`, unpacked `.rdata`/`.data`, and `.vmp` returned **zero** code or data references to `0x140383d84` / `0x383d84` / `0x1cf784`. It is an unreferenced VMProtect container artifact.

### C. Exhaustive Sweep of Encrypted Strings & Constants

Two independent obfuscation schemes protect strings/constants inside `.text`:

#### Scheme 1: Unrolled SSE2 XTEA (`pslld xmm*, 4` Clusters — 8/8 Clusters Accounted For)
| VA Range | Target / Context | Decrypted Plaintext / Artifact |
|---|---|---|
| `0x1400010a8..0x1400017b9` | CRT Static Init (`8` decryptors → `0x140366a60..0x140366b80`) + table | `8` decrypted 64-bit values (`0x28531c52`, `0xb69d53`, `0xffffffffffbc5b0b`, `0x69e490`, `0x31b150`, `0xd45f9d`, `0xffffffffe96a3a19`, `0x137280ae`) referenced only at `0x14001c047..0x14001c277` (Hyperion/`NtCreateSection` routine) |
| `0x140011ec3..0x1400125f7` | Injector helper `0x140011c80` | `"LoadLibraryA"` (`0x140011d85`), `"KERNELBASE.dll"` (`0x140012202`) |
| `0x140012d97..0x140012dd4` | Payload writer `0x140012b60` | `"%s%sbin\\RobloxPlayerExecutor.so"` (`0x140012bb5`) |
| `0x140014a34..0x140014c68` | Guard check `0x140014900` (`0x140014978`) | `"BYF"` (4-byte tag `[rsp+0x50..0x53]` = `"BYF\x00"`) |
| `0x140015172..0x140015420` | Guard check `0x140014900` (`0x14001504e`) | `"JUSTMAGIC_"` |
| `0x14001a8e3..0x14001b081` | Main injector `0x14001a0e0` | `"RobloxPlayerBeta.exe"`, `"Velocity"`, `"You're running an older / incorrect Roblox version, please upgrade / update your Roblox to use Velocity.\n\nVelocity currently supports version-70bb79661b974de9"` |
| `0x14001b832..0x14001bea4` | Main injector `0x14001a0e0` | `"RobloxPlayerBeta.dll"` |
| `0x14001c34c..0x14001c4c8` | Guardrail bypass (`0x14001c31b..0x14001c520`) | Decrypted `NtCreateSection` prologue/restore patch bytes (`\xbe\x7f\xb0...`, `0d468565ad1c4c13`) |

#### Scheme 2: SplitMix64 Bytewise Keystream Decoder (`0x140001f80` — 154/154 Callers Decoded)
Using a 64-bit SplitMix64-derived per-byte rotation/mask (`0x9e3779b97f4a7c15`, `0xbf58476d1ce4e5b9`, `0x94d049bb133111eb`, `0x61c8864680b583eb`), `.text` decrypts **154** strings cleanly (0 misses):
- **HTTPS / Auth Client (`0x140002328..0x140002908`):** `"https://"`, `"getvelocity.llc"`, `"Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"`, `"User-Agent"`, `"application/json"`, `"Content-Type"`, `"Accept"`, `"identity"`, `"Accept-Encoding"`.
- **HWID Fingerprinting (`0x140003b37..0x140004686`):** `"SOFTWARE\\Microsoft\\Cryptography"`, `"MachineGuid"`, `"%02x"`, `"kernel32.dll"`, `"IsWow64Process2"`, `"%d"`, `"%lu"`, `"arm64"`, `"hwid"`.
- **License Exchange & Error Codes (`0x140004847..0x140007ff4`):** `"bad key format"`, `"crypto init"`, `"hwid failed"`, `'{"key":"'`, `'","hwid":"'`, `'","legacy_hwid":"'`, `'","product":"'`, `"roblox"`, `'"}"'`, `"transit-req"`, `"velocity-v1"`, `'{"v":1,"pubkey":"'`, `'","nonce":"'`, `'","ts":'`, `',"payload":"'`, `"/api/v1/license/auth"`, `"payload"`, `"code"`, `"TIMESTAMP_SKEW"`, `"Date"`, `"bad response: "`, `"..."`, `"server_pub"`, `"|resp"`, `"response decrypt failed"`, `"error"`, `"KEY_NOT_FOUND"`, `"KEY_NOT_REDEEMED"`, `"KEY_REVOKED"`, `"KEY_EXPIRED"`, `"WRONG_PRODUCT"`, `"token"`, `"product"`, `"expires_at"`, `"hwid_locked"`, `"session"`, `"no token"`, `"integrity"`, `"bad server pub"`, `"no response"`, `"empty response"`, `"encrypt failed"`, `"HWID_MISMATCH"`, `"RATE_LIMITED"`.
- **Dynamic CNG / NTDLL Resolution (`0x140009827..0x14000c51a`):** `"bcrypt.dll"`, `"ntdll.dll"`, `"LdrLoadDll"`, `"BCryptOpenAlgorithmProvider"`, `"BCryptCloseAlgorithmProvider"`, `"BCryptGetProperty"`, `"BCryptSetProperty"`, `"BCryptCreateHash"`, `"BCryptHashData"`, `"BCryptFinishHash"`, `"BCryptDestroyHash"`, `"BCryptGenerateSymmetricKey"`, `"BCryptEncrypt"`, `"BCryptDecrypt"`, `"BCryptDestroyKey"`, `"BCryptGenRandom"`, `"0123456789abcdef"`.
- **HTTP Status Table (`0x14000d7c7..0x14000eb97`):** `"Continue"` through `"Network Authentication Required"` and `"Unknown"`.
