#!/usr/bin/env python3
"""
Phase 4 Read-Only Extraction & String Context Audit
NEVER executes or dynamically loads any binary.
"""

from __future__ import annotations

import hashlib
import re
import struct
from pathlib import Path

import pefile  # type: ignore

ROOT = Path(__file__).resolve().parent
ERTO_PATH = ROOT / "Velocity" / "Bin" / "erto3e4rortoergn.exe"
SO_PATH = ROOT / "Velocity" / "Bin" / "RobloxPlayerExecutor.so"
DECRYPT_CS_PATH = ROOT / "decompiled" / "VelocityLite" / "VelocityLite" / "Velocity_Decrypt.cs"

CARVED_BIN_PATH = ROOT / "decompiled" / "erto3e4r_embedded_x86.bin"
SO_STRINGS_REPORT = ROOT / "decompiled" / "RobloxPlayerExecutor_strings.txt"

EMBEDDED_OFFSET = 0x1CF784

RE_ASCII = re.compile(rb"[\x20-\x7e]{4,}")
RE_UTF16LE = re.compile(rb"(?:[\x20-\x7e]\x00){4,}")


def extract_ordered_strings(data: bytes) -> list[tuple[int, str, str]]:
    """Return list of (offset, encoding, text) ordered by byte offset."""
    items: list[tuple[int, str, str]] = []
    for m in RE_ASCII.finditer(data):
        items.append((m.start(), "ASCII", m.group().decode("ascii", errors="ignore")))
    for m in RE_UTF16LE.finditer(data):
        items.append((m.start(), "UTF-16LE", m.group().decode("utf-16-le", errors="ignore")))
    items.sort(key=lambda x: x[0])
    return items


def carve_embedded_pe() -> None:
    erto_data = ERTO_PATH.read_bytes()
    if erto_data[EMBEDDED_OFFSET : EMBEDDED_OFFSET + 2] != b"MZ":
        raise RuntimeError(f"Expected MZ at 0x{EMBEDDED_OFFSET:x}")

    # Parse headers from slice starting at EMBEDDED_OFFSET
    pe_slice = erto_data[EMBEDDED_OFFSET:]
    pe = pefile.PE(data=pe_slice, fast_load=False)
    max_end = 0
    sec_rows = []
    for s in pe.sections:
        sname = s.Name.rstrip(b"\x00").decode("ascii", errors="replace")
        end = s.PointerToRawData + s.SizeOfRawData
        if end > max_end:
            max_end = end
        sec_rows.append((sname, s.VirtualAddress, s.Misc_VirtualSize, s.PointerToRawData, s.SizeOfRawData))

    carved = erto_data[EMBEDDED_OFFSET : EMBEDDED_OFFSET + max_end]
    CARVED_BIN_PATH.parent.mkdir(parents=True, exist_ok=True)
    CARVED_BIN_PATH.write_bytes(carved)
    digest = hashlib.sha256(carved).hexdigest()

    # Re-parse carved exact bytes
    pe.close()
    pe_carved = pefile.PE(data=carved, fast_load=False)

    print("=== 1. CARVED EMBEDDED x86 PE ===")
    print(f"Source: {ERTO_PATH.relative_to(ROOT)} @ 0x{EMBEDDED_OFFSET:x}")
    print(f"Saved to: {CARVED_BIN_PATH.relative_to(ROOT)}")
    print(f"Exact carved size (end of last raw section): {len(carved):,} bytes (0x{len(carved):x})")
    print(f"SHA-256: {digest}")
    print(f"Machine: 0x{pe_carved.FILE_HEADER.Machine:04x} | EntryPoint RVA: 0x{pe_carved.OPTIONAL_HEADER.AddressOfEntryPoint:x}")
    print("Sections:")
    for sname, va, vsz, rptr, rsz in sec_rows:
        print(f"  {sname:8s} VA=0x{va:x} VSize=0x{vsz:x} RawPtr=0x{rptr:x} RawSize={rsz}")

    print("Imports:")
    if hasattr(pe_carved, "DIRECTORY_ENTRY_IMPORT"):
        for entry in pe_carved.DIRECTORY_ENTRY_IMPORT:
            dll = entry.dll.decode("ascii", errors="replace")
            funcs = [
                (imp.name.decode("ascii", errors="replace") if imp.name else f"ord_{imp.ordinal}")
                for imp in entry.imports
            ]
            print(f"  {dll}: {', '.join(funcs)}")
    else:
        print("  None")

    print("All readable ASCII/UTF-16LE strings (len >= 4):")
    for off, enc, text in extract_ordered_strings(carved):
        print(f"  [0x{off:04x} | {enc}] {text}")

    # Also print a quick disassembly check of .text bytes hex/constants if small
    pe_carved.close()


def inspect_so_strings() -> None:
    so_data = SO_PATH.read_bytes()
    ordered = extract_ordered_strings(so_data)

    lines: list[str] = []
    lines.append("=== RobloxPlayerExecutor.so High-Interest Strings Report ===")
    lines.append(f"Total ordered strings (len >= 4): {len(ordered)}")
    lines.append("")

    # A. 20 strings immediately before and after "Cookies"
    lines.append("--- A. Context Window Around 'Cookies' (20 before / 20 after) ---")
    cookie_indices = [i for i, (_, _, s) in enumerate(ordered) if "cookies" in s.lower()]
    if not cookie_indices:
        lines.append("No 'Cookies' string found.")
    for idx in cookie_indices:
        start = max(0, idx - 20)
        end = min(len(ordered), idx + 21)
        lines.append(f"[Match at index {idx}, offset 0x{ordered[idx][0]:x}]: {ordered[idx][2]!r}")
        for j in range(start, end):
            marker = ">>>" if j == idx else "   "
            off, enc, s = ordered[j]
            lines.append(f"  {marker} [{j:5d} | 0x{off:06x} | {enc}] {s}")
        lines.append("")

    # B. Registry paths
    lines.append("--- B. Registry Paths & Registry-Related Strings ---")
    rx_reg = re.compile(r"(?:Software\\|HKEY_|HKLM|HKCU|HKCR|CurrentVersion|SOFTWARE\\)", re.IGNORECASE)
    reg_hits = [(off, enc, s) for off, enc, s in ordered if rx_reg.search(s)]
    if reg_hits:
        for off, enc, s in reg_hits:
            lines.append(f"  [0x{off:06x} | {enc}] {s}")
    else:
        lines.append("  None matched Software\\ / HKEY_ / CurrentVersion.")
    lines.append("")

    # Also check strings around Reg* or Registry mentions if any
    rx_reg_ctx = re.compile(r"(?:RegSetValue|RegCreateKey|RegOpenKey|RegQueryValue|Registry)", re.IGNORECASE)
    for i, (off, enc, s) in enumerate(ordered):
        if rx_reg_ctx.search(s):
            lines.append(f"  [Reg symbol @ 0x{off:06x} | {enc}] {s}")
    lines.append("")

    # C. URLs, Domains, WebSockets, and HWID/Keysystem Strings
    lines.append("--- C. URLs, Domains, WebSockets & HWID/Keysystem Strings ---")
    rx_url_dom = re.compile(
        r"(?:https?://[^\s\"'<>]+|wss?://[^\s\"'<>]+|\b[a-z0-9.-]+\.(?:xyz|llc|gg|com|org|net|io|ru)\b)",
        re.IGNORECASE,
    )
    rx_hwid_key = re.compile(
        r"(?:keysystem|key_system|hwid|hardware|firmware|volume|getvelocity|realvelocity|license|serial|GetSystemFirmwareTable|GetVolumeInformation|GetComputerName|GetAdaptersInfo|SMBIOS)",
        re.IGNORECASE,
    )

    lines.append("[URLs / Domains / WebSockets]")
    seen_u = set()
    for off, enc, s in ordered:
        if rx_url_dom.search(s) and s not in seen_u:
            seen_u.add(s)
            lines.append(f"  [0x{off:06x} | {enc}] {s}")
    lines.append("")

    lines.append("[HWID / Keysystem / Fingerprinting Strings]")
    seen_h = set()
    for i, (off, enc, s) in enumerate(ordered):
        if rx_hwid_key.search(s) and s not in seen_h:
            seen_h.add(s)
            lines.append(f"  [0x{off:06x} | {enc}] {s}")
            # If it's keysystem / getvelocity / realvelocity, also show +/-5 neighbors for context
            if re.search(r"keysystem|getvelocity|realvelocity|hwid", s, re.IGNORECASE):
                for j in range(max(0, i - 5), min(len(ordered), i + 6)):
                    if j != i:
                        noff, nenc, ns = ordered[j]
                        lines.append(f"      neighbor [0x{noff:06x} | {nenc}] {ns}")

    SO_STRINGS_REPORT.write_text("\n".join(lines), encoding="utf-8")
    print(f"\n=== 2. SAVED {SO_STRINGS_REPORT.relative_to(ROOT)} ({len(lines)} lines) ===")


def main() -> int:
    carve_embedded_pe()
    inspect_so_strings()
    print("\n=== 3. Velocity_Decrypt.cs ===")
    print(DECRYPT_CS_PATH.read_text(encoding="utf-8"))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
