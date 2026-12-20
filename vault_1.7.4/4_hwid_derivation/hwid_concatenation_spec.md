# Item 4: HWID & Legacy HWID Concatenation Order (`Velocity 1.7.4`)

Both `erto3e4rortoergn.exe` (`0x140004000`, `0x140004470`) and `update/RobloxPlayerExecutor.so` (`0x1800060b0`, `0x180006650`) construct `hwid` and `legacy_hwid` identically by concatenating fields directly with **no delimiter** and passing the resulting ASCII string into `HKDF-SHA256(ikm, salt=NULL, info="hwid", out_len=32)`, then lowercase-hex-encoding the 32-byte output to 64 hex characters.

## Function VA Mapping
| Function | `erto3e4rortoergn.exe` (1.7.4) | `RobloxPlayerExecutor.so` (1.7.4) |
|---|---|---|
| Read `MachineGuid` | `0x140003ad0` | `0x180005b80` |
| Read first NIC MAC (`GetAdaptersInfo`) | `0x140003c70` | `0x180005cb0` |
| Read SMBIOS `'RSMB'` Type 1 System UUID | `0x140003d90` | `0x180005e80` |
| Compute `hwid` | `0x140004000` | `0x1800060b0` |
| Compute `legacy_hwid` | `0x140004470` | `0x180006650` |
| `HKDF-SHA256` (`info="hwid"`, `salt=NULL`) | `0x1400043c6 -> 0x14000b930` | `0x1800063c7 -> 0x18000c430` |

## 1. `hwid` Concatenation Order (5 Fields, No Separator)
1. **`MachineGuid`**: `HKLM\SOFTWARE\Microsoft\Cryptography\MachineGuid` (ANSI string)
2. **`cpuid(0)` Vendor String** (12 bytes): `EBX || EDX || ECX` (e.g., `GenuineIntel` / `AuthenticAMD`)
3. **`cpuid(1).EDX`** formatted with `"%d"` (`snprintf`):
   - Checks `kernel32.dll!IsWow64Process2` for native machine `0xaa64` (ARM64).
   - If ARM64, clears bit 28 (`btr reg, 0x1c`) before formatting `"%d"`.
4. **`C:\` Volume Serial Number**: `GetVolumeInformationW(L"C:\\")` `lpVolumeSerialNumber` formatted with `"%lu"` (`snprintf`)
5. **SMBIOS UUID or `"arm64"`**:
   - If ARM64 (`IsWow64Process2 == 0xaa64`): appends literal `"arm64"` (5 bytes).
   - Otherwise: calls `GetSystemFirmwareTable('RSMB', 0, ...)` (`0x52534d42`), scans SMBIOS structures for Type `1` (`System Information`, `len >= 0x19`), and formats the 16-byte UUID at `+0x08..+0x17` as 32 lowercase hex characters (`"%02x"` per byte, no dashes).

`hwid = hex(HKDF_SHA256(ikm = field1 + field2 + field3 + field4 + field5, salt = None, info = b"hwid", length = 32))`

## 2. `legacy_hwid` Concatenation Order (5 Fields, No Separator)
1. **`MachineGuid`** (same registry value)
2. **`cpuid(0)` Vendor String** (12 bytes: `EBX || EDX || ECX`)
3. **`cpuid(1).EDX`** (unmasked raw `EDX` in `0x140004523` / `0x18000675e`) formatted with `"%d"`
4. **`C:\` Volume Serial Number** formatted with `"%lu"`
5. **First NIC Physical Address (MAC)** via `GetAdaptersInfo`: hex-encoded bytes (`Address[0..AddressLength-1]` at `IP_ADAPTER_INFO + 0x198`, length `DWORD` at `+0x194`)

`legacy_hwid = hex(HKDF_SHA256(ikm = field1 + field2 + field3 + field4 + field5, salt = None, info = b"hwid", length = 32))`
