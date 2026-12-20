# Curated RAM Dumps (`erto3e4rortoergn.exe` — 1.7.3 & 1.7.4)

This directory contains the **Velocity-specific** virtual memory regions captured via live RAM unpacking of the VMProtect-packed injector `Velocity/Bin/erto3e4rortoergn.exe` (`ImageBase = 0x140000000`).

> **Why curated?** Raw full-process snapshots include ~800 MB of duplicate Windows system DLLs (`ntdll.dll`, `kernel32.dll`, `locale.nls`, `C_*.nls` at `0x7ffd*` and `0x03310000`). Those OS pages were omitted so this repository stays lightweight and GitHub-ready while retaining **100% of Velocity's unpacked code, `.rdata`, `.data`, `.vmp`, and private heap buffers**.

---

## Directory Index

| Folder | Version | Target Roblox Build | Contents |
|---|---|---|---|
| `1.7.3_erto_unpacked_image/` | `1.7.3` | `version-70bb79661b974de9` | All `0x140000000+` unpacked PE sections (`IMAGE_R`, `IMAGE_RX`, `IMAGE_RW`, `IMAGE_RWX`, `IMAGE_XWC`). |
| `1.7.3_erto_private_heap/` | `1.7.3` | `version-70bb79661b974de9` | Runtime `PRIVATE_RW` heap dumps (includes `0x00500000` heap holding the `133 / 16 / 2` decrypted RVA patch vectors). |
| `1.7.4_erto_unpacked_image/` | `1.7.4` | `version-dd5930ab197f4590` | All `0x140000000+` unpacked PE sections for the updated injector. |
| `1.7.4_erto_private_heap/` | `1.7.4` | `version-dd5930ab197f4590` | Runtime `PRIVATE_RW` heap dumps (includes `0x00540000` heap holding the `125 / 16 / 2` decrypted RVA patch vectors). |
| `1.7.4_erto_final_auth_heap/` | `1.7.4` | `version-dd5930ab197f4590` | Final snapshot `PRIVATE_RW` heap (`0x00540000`, `0x609fc8`) containing the live HTTPS auth buffer and ephemeral `server_pub`. |

---

## Notable Regions & Virtual Addresses

| Region File Pattern | Virtual Address | Purpose |
|---|---|---|
| `erto_0000000140001000_40000_IMAGE_RX.bin` | `0x140001000` (`256 KB`) | Unpacked `.text` containing `142` native `.pdata` functions, SplitMix64/XTEA decoders, PoolParty injector, and the `545`-byte remote loader stub (`0x140011a50..0x140011c70`). |
| `erto_0000000140041000_322000_IMAGE_R.bin` | `0x140041000` (`3.13 MB`) | Unpacked `.rdata` containing the verbatim `3,194,368`-byte embedded `RobloxPlayerExecutor.so` at `0x14004f590` (1.7.3) / `0x14004f5a0` (1.7.4). |
| `erto_0000000140363000_4000_IMAGE_RW.bin` | `0x140363000` (`16 KB`) | Unpacked `.data` holding auth flags, masked token buffer, and pointers to the runtime RVA heap vectors (`0x140366a60..0x140366ba0`). |
| `erto_0000000000500000_ff000_PRIVATE_RW.bin` *(1.7.3)* | `0x00500000` | Private RW heap containing the `133` (`0x52af80`), `16` (`0x504070`), and `2` (`0x528f10`) `RobloxPlayerBeta.dll` patch RVAs. |
| `erto_0000000000540000_a9000_PRIVATE_RW.bin` *(1.7.4)* | `0x00540000` | Private RW heap containing the `125` (`0x588ce0`), `16` (`0x54e010`), and `2` (`0x587340`) `RobloxPlayerBeta.dll` patch RVAs. |
