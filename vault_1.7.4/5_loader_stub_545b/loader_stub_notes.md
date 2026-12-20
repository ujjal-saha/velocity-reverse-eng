# Item 5: Exact 545-Byte Remote Loader Stub (`Velocity 1.7.4`)

- **VA Range:** `0x140011a50..0x140011c70` inclusive (`0x140011c71` starts `0xcc` `int3` padding)
- **Exact Size:** `545` bytes (`0x221`)
- **Source Binary Slice:** `ram_dump_update/erto_unpacked/erto_0000000140001000_40000_IMAGE_RX.bin` (file offset `0x10a50..0x10c71`)
- **Source Disassembly:** `decompiled/erto3e4r_update_ram_disasm.asm` (stub lines `18087..18255`; patcher lines `18680..18714`)
- **SHA-256 (`loader_stub_545b.bin`):** `1ef7de443e349cbbfd8825e1b30768bfa012f6dd7f6187d87c4ff959c54448a4`

## Sentinel Offsets & Patch Sites
- **Inside Stub (`0x140011a50..0x140011c70`):**
  - `0xaabbccddeefb` (`remote_dll_path` placeholder): stub offset `+0x2` (VA `0x140011a52`, inside `movabs r8, 0xaabbccddeefb` at `0x140011a50`)
  - `0xaabbccddeefa` (`remote_LoadLibraryA` placeholder): stub offset `+0x215` (VA `0x140011c65`, inside `movabs rax, 0xaabbccddeefa` at `0x140011c63`)
- **Injector Patcher Loop (`0x140011c80` function):**
  - `0x1400123c8`: `movabs r9, 0xaabbccddeefa` -> patches `0xaabbccddeefa` with `remote_LoadLibraryA` (`r8`)
  - `0x140012401`: `movabs r9, 0xaabbccddeefb` -> patches `0xaabbccddeefb` with `remote_dll_path` (`rsi`)

## Stub Behavior
1. Checks `byte ptr [r8] != 0`; if zero, returns (`0x140011c70: ret`).
2. Scans `[r8]` case-insensitively (ASCII `A..Z` -> `+0x20`) for the 23-byte substring `"robloxplayerexecutor.so"`.
3. If not found, returns cleanly (`0x140011c5f: ret`).
4. If found, sets `rcx = r8` (`remote_dll_path`), loads `rax = remote_LoadLibraryA`, and tail-jumps (`jmp rax`).
