# Item 2: Server X25519 Public Key Audit (`Velocity 1.7.4`)

## Key Architectural Finding
Static inspection of `decompiled/erto3e4r_update_ram_disasm.asm`, `ram_dump_update/erto_unpacked/*`, and `update/RobloxPlayerExecutor.so` confirms that **no static 32-byte server X25519 public key is hardcoded** in `.rdata` (`0x140041000`), SplitMix64 (`0x140001f80`), or `RobloxPlayerExecutor.so` (`0x180006b60`).

Instead, `velocity-v1` works as follows (verified across every X25519 callsite in both binaries):
1. **Request Side (`0x140004b14..0x140005192` in `.exe`; `0x180006e2d..0x1800075f0` in `.so`):**
   - Client generates a 32-byte random ephemeral X25519 private key (`BCryptGenRandom` + clamping), computes `client_pub = X25519(client_priv, basepoint=9)` (`0x140004b6e -> 0x14000adb0` in `.exe`; `0x180006e88 -> 0x18000b860` in `.so`).
   - Request AES-256-GCM key is derived **without** a server public key via `HKDF-SHA256(ikm = client_pub (32B) || ts_le64 (8B) || nonce (12B), salt="velocity-v1", info="transit-req")`.
2. **Response Side (`0x140005f00..0x140006d86` in `.exe`; `0x180007d7d..0x1800086c7` in `.so`):**
   - The server returns `"server_pub"` dynamically in the HTTP 200 JSON envelope (`{"ok":true,"server_pub":"<64-hex>","payload":"<hex>"}`).
   - The client parses `"server_pub"` (SplitMix64-decoded at `0x140005f28` from `0x14004e920`; plain `.rdata` `0x18022ce48` in `.so`), hex-decodes the 32 bytes (`0x140006c00..0x140006cc1` / `0x1800085b0..0x180008673`), computes `shared_secret = X25519(client_priv, server_pub)` (`0x140006cd8` / `0x18000868a`), and derives the 32-byte session key via `HKDF-SHA256(ikm=shared_secret, salt="velocity-v1", info="session")` (`0x140006d86` / `0x1800086c7`).

## Exact Static String Constants & Callsites
| Artifact | Binary | Exact VA | Purpose |
|---|---|---|---|
| Encrypted `"server_pub"` (11B) | `erto3e4r` `.rdata` | `0x14004e920` (decoded @ `0x140005f28`, seed `0x85b7401a2f64db10`) | JSON key name parsed from server response |
| Encrypted `"bad server pub"` (15B) | `erto3e4r` `.rdata` | `0x14004eb60` (decoded @ `0x140007828`, seed `0x95b2bc60994efb3c`) | Error string if hex decode != 32 bytes |
| Plain `"server_pub"` | `.so` `.rdata` | `0x18022ce48` (xref @ `0x180007d7d`) | JSON key name parsed from server response |
| Plain `"bad server pub"` | `.so` `.rdata` | `0x18022cf18` | Error string if hex decode != 32 bytes |
| `X25519(client_priv, server_pub)` | `erto3e4r` `.text` | `0x140006cd8` (`call 0x14000adb0`) | ECDH shared secret with server's `server_pub` |
| `X25519(client_priv, server_pub)` | `.so` `.text` | `0x18000868a` (`call 0x18000b860`) | ECDH shared secret with server's `server_pub` |

## Captured Runtime `server_pub` From Live Dump
- **Source File:** `ram_dump_update/erto_final/erto_0000000000540000_d9000_PRIVATE_RW.bin` (also logged in `decompiled/erto3e4r_update_ram_strings.txt:848`)
- **Heap VA:** `0x609fd6` (file offset `0xc9fd6`)
- **Value (64 hex chars / 32 bytes):** `db9e80a4a66640fb8a24445c3e0bfa1985d53a9509f9fea8a91a579bd0f6be33`
- **SHA-256 of 32-byte raw key (`captured_server_pub_32b.bin`):** `9937189453928b45fcff09b788aa9b484dfe69ed1d0d0f93a8a11bc384cc70a2`
