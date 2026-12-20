# Item 3: Exact JSON Auth Envelope & Session KDF / Integrity Gate (`Velocity 1.7.4`)

## 1. Inner Plaintext JSON Payload (Exact Field Order)
Verified in `authenticate_license_v1` (`0x140004bd0..0x140004e97`) and `.so` (`0x180006ee1..0x180007023`):
```json
{"key":"<license_key>","hwid":"<hwid_64hex>","legacy_hwid":"<legacy_hwid_64hex>","product":"roblox"}
```
- Note: Both `.so` (`0x180006f56..0x180006fdd`) and `erto3e4r` (`0x140004cb3..0x140004d0e`) omit `"legacy_hwid"` if it is empty or identical to `"hwid"`.

## 2. Request Transit Key Derivation (`HKDF-SHA256`)
Called at `0x140005192 -> 0x14000b930` (`.so`: `0x1800075f0 -> 0x18000c430`):
- **IKM (`0x34` = 52 bytes):** `client_ephem_pub (32B) || timestamp_le64 (8B) || nonce (12B)` (`0x14000504e..0x1400050d4`, `.so` `0x180007529..0x1800075b0`)
- **Salt (11 bytes):** `"velocity-v1"` (`0x140005147`, `.so` `0x18022cd80`)
- **Info (11 bytes):** `"transit-req"` (`0x140005107`, `.so` `0x18022cd70`)
- **Output:** 32-byte AES-256-GCM key (`[rbp + 0x1f0]` in `.exe`; `[rbp + 0x2f8]` in `.so`)

## 3. Request AES-256-GCM & Outer Wire Envelope
- **AAD (`0x1400051ac..0x140005302`, `.so` `0x1800075f8..0x180007720`):** `<client_pubkey_hex>|<ts>|`
- **Ciphertext format:** `nonce (12B) || ciphertext || tag (16B)` hex-encoded into `"payload"`.
- **Outer JSON POSTed to `https://getvelocity.llc/api/v1/license/auth`** (`0x1400054b0..0x140005737`, `.so` `0x180007862..0x180007998`):
```json
{"v":1,"pubkey":"<client_pubkey_hex>","nonce":"<nonce_hex>","ts":<unix_ts>,"payload":"<hex_nonce_ct_tag>"}
```

## 4. Response Decryption & Field Parsing Order
- On HTTP `4xx/5xx` with `"code":"TIMESTAMP_SKEW"`, client reads the HTTP `Date` response header and retries with adjusted timestamp (`0x140005847..0x140005937`, `.so` `0x1800079eb..0x180007a19`).
- On HTTP `200`, outer JSON parses `"server_pub"` (`0x140005f28`, `.so` `0x180007d7d`) and `"payload"` (`0x140005f87`, `.so` `0x180007d98`).
- Response AES-256-GCM decryption (`0x1400062be -> 0x14000c150`, `.so` `0x180007f6a -> 0x180008f10`) uses the **same** 32-byte `transit-req` key with AAD:
  `<client_pubkey_hex>|<ts>|<nonce_hex>|resp`
- Decrypted JSON fields parsed in exact order:
  1. `"ok"` -> if false, parses `"error"` (`KEY_NOT_FOUND`, `KEY_NOT_REDEEMED`, `KEY_REVOKED`, `KEY_EXPIRED`, `WRONG_PRODUCT`, `HWID_MISMATCH`, `RATE_LIMITED`)
  2. `"token"` (`0x140006937`, `.so` `0x1800083da`)
  3. `"product"` (`0x140006988`, `.so` `0x1800083ee`)
  4. `"expires_at"` (`0x140006a87`, `.so` `0x180008491`)
  5. `"hwid_locked"` (`0x140006b87`, `.so` `0x180008534`)

## 5. Clarification on `0x14000b930` & `"integrity"` Gate (`0x140006d86..0x1400074e3`)
- `0x14000b930` (`.so` `0x18000c430`) is **`hkdf_sha256(ikm, ikm_len, salt, salt_len, info, info_len, out_32b)`** (using `BCryptOpenAlgorithmProvider("SHA256", BCRYPT_ALG_HANDLE_HMAC_FLAG)` at `0x14000b840` for Extract + Expand).
- At `0x140006cd8..0x140006d86` (`.so` `0x18000868a..0x1800086c7`), it does **not** verify an HMAC over JSON fields; rather, it computes:
  1. `shared_secret (32B) = X25519(client_priv, hex_decode(server_pub))`
  2. `session_key (32B) = HKDF-SHA256(ikm=shared_secret, salt="velocity-v1", info="session")` -> stored at `0x140365d30` (`.so`: `0x1802f74f0`).
- Subsequently, `[0x140365482] = 1` (`0x140006ded`), token emptiness is checked (`"no token"` at `0x140006e58`), the token is XOR-masked into `0x140365510` (`.so`: `0x1802f67b0`), and three anti-debug checks (`0x1400021e0`, `0x140002200`, `0x140002230`) run at `0x14000721d..0x14000723e`; failure logs `"integrity"` (`0x140007517` / `0x140007df7` / `0x140007e47`, `.so`: `0x180008770`) and wipes the masked token.
