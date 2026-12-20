#!/usr/bin/env python3
"""
Read-only Velocity 1.7.4 (and 1.7.3 comparison) Binary Proof Verifier.
Uses ONLY Python standard library modules (hashlib, pathlib, re, struct, sys).
Does NOT execute or modify any target binary.

Usage:
    python 6_verify_1.7.4_proof.py <path_to_Velocity_folder>
"""

import hashlib
import re
import struct
import sys
from pathlib import Path

KNOWN_HASHES = {
    "current_version.txt": {
        "1.7.4": (5, "b4767a7b3482b4c3053c2543d24af0e9cf2443c21f235eeaf63a220b55006176"),
        "1.7.3": (5, "179f9b723b6508aa1d6ce99991e8cd549ca819ee1b9b6102396c47815beffaaf"),
    },
    "Decompiler.exe": {
        "shared": (11264, "8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202"),
    },
    "erto3e4rortoergn.exe": {
        "1.7.4": (11442704, "156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff"),
        "1.7.3": (11442704, "6257b2813f0bb97f6ecda07c4576664ff6ba661b7a7020d73a218ed38253632f"),
    },
    "RobloxPlayerExecutor.so": {
        "1.7.4": (3194368, "a8135155d6027ba1bd602517778524c9947dcdd1dc02b91a7e3c5080c4592b5b"),
        "1.7.3": (3194368, "18f3a30892a7264e2a5a95182550fdbbb02da6d120a68789c7f53b64b1bb161a"),
    },
    "VMProtectSDK64.dll": {
        "shared": (127824, "d43329ee5af52665bc4afc3f7dcbe1d8aa13528f49d7580df15a9c9ced50c0ca"),
    },
    "VelocityLite.exe": {
        "shared": (238080, "c4c0b8e1593bc5481521cecfce00b953e3ee6d7323b98e7ddf2e8c90a78ce545"),
    },
    "VelocityLite.dll": {
        "shared": (19463168, "3867a2b72d32cf68210086edf0c94305578c3dbadbeb3f2bdabb3f79888bd9f7"),
    },
    "VelocityApi.dll": {
        "shared": (22016, "9945bf0b137c9f60e4fdd18e8d77b1e7c874936d6993d9e29b70820ba39a607c"),
    },
}

EXPECTED_1_7_4_RVAS = {
    0x9c22af8: "TaskScheduler::singleton()",
    0x9b33fb0: "Telemetry lifecycle singleton",
    0x200d0d0: "luau_load (getscriptclosure)",
    0x20ac490: "ScriptContext::getGlobalState",
    0x20e9fd0: "ScriptContext::task_defer",
    0x6c1b2c8: "luaO_nilobject",
    0x6c1b180: "luaH_dummynode",
    0x1f670d0: "replicatesignal Variant marshaler",
    0x4fa7e60: "StandardOut::print",
    0x766deb0: "ClientReplicator vtable",
    0x75b0a90: "Net PacketReceive vtable",
}

EXPECTED_1_7_3_RVAS = {
    0x9aae938: "TaskScheduler::singleton()",
    0x99c3990: "Telemetry lifecycle singleton",
    0x1fa1560: "luau_load (getscriptclosure)",
    0x2044d70: "ScriptContext::getGlobalState",
    0x207bfb0: "ScriptContext::task_defer",
    0x6ae6fb8: "luaO_nilobject",
    0x6ae6e70: "luaH_dummynode",
    0x1efbc30: "replicatesignal Variant marshaler",
    0x4ed9070: "StandardOut::print",
    0x7533430: "ClientReplicator vtable",
    0x744fdf0: "Net PacketReceive vtable",
}


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest().lower()


def parse_pe_summary(data: bytes) -> dict:
    if len(data) < 0x100 or data[:2] != b"MZ":
        return {"valid_pe": False}
    e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
    if e_lfanew + 24 > len(data) or data[e_lfanew : e_lfanew + 4] != b"PE\x00\x00":
        return {"valid_pe": False}
    machine, num_sections, _, _, _, opt_size, characteristics = struct.unpack_from(
        "<HHIIIHH", data, e_lfanew + 4
    )
    opt_off = e_lfanew + 24
    magic = struct.unpack_from("<H", data, opt_off)[0]
    entry_rva, image_base = 0, 0
    if magic == 0x20B:  # PE32+
        entry_rva = struct.unpack_from("<I", data, opt_off + 16)[0]
        image_base = struct.unpack_from("<Q", data, opt_off + 24)[0]

    sec_off = opt_off + opt_size
    sections = []
    for i in range(num_sections):
        off = sec_off + i * 40
        if off + 40 > len(data):
            break
        name = data[off : off + 8].rstrip(b"\x00").decode("ascii", "replace")
        vsize, va, raw_size, raw_ptr = struct.unpack_from("<IIII", data, off + 8)
        sections.append(
            {"name": name, "va": va, "vsize": vsize, "raw_ptr": raw_ptr, "raw_size": raw_size}
        )

    return {
        "valid_pe": True,
        "is_elf": data[:4] == b"\x7fELF",
        "machine": machine,
        "is_x64": machine == 0x8664,
        "is_dll": bool(characteristics & 0x2000),
        "characteristics": characteristics,
        "image_base": image_base,
        "entry_va": image_base + entry_rva,
        "sections": sections,
    }


def scan_crt_xcu_rvas(so_data: bytes, pe_info: dict) -> list[int]:
    text_sec = next((s for s in pe_info["sections"] if s["name"] == ".text"), None)
    if not text_sec:
        return []
    # .CRT$XCU rebase initializers live at 0x180001080..0x18000155d (offset +0x80 inside .text)
    start = text_sec["raw_ptr"] + 0x80
    chunk = so_data[start : start + 0x520]
    rvas = []
    for m in re.finditer(rb"\x33\xc9\xff\x15.{4}\x48\x05(.{4})\x48\x89\x05", chunk, re.S):
        rvas.append(struct.unpack("<I", m.group(1))[0])
    return sorted(set(rvas))


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: python 6_verify_1.7.4_proof.py <path_to_Velocity_folder>")
        return 1

    root = Path(sys.argv[1]).resolve()
    if not root.is_dir():
        print(f"ERROR: Directory not found: {root.name}")
        return 1

    bin_dir = root / "Bin" if (root / "Bin" / "RobloxPlayerExecutor.so").is_file() else root
    if not (bin_dir / "RobloxPlayerExecutor.so").is_file():
        print("ERROR: Could not locate RobloxPlayerExecutor.so in target folder or target/Bin")
        return 1

    print("=" * 76)
    print("VELOCITY 1.7.4 BINARY PROOF VERIFICATION (READ-ONLY)")
    print("=" * 76)

    detected_ver = None
    print("\n[1] SHA-256 & Version Verification")
    for fname, variants in KNOWN_HASHES.items():
        candidate = root / fname
        if not candidate.is_file():
            candidate = bin_dir / fname
        if not candidate.is_file():
            continue
        size = candidate.stat().st_size
        digest = sha256_file(candidate)
        matched = None
        for tag, (exp_sz, exp_hash) in variants.items():
            if digest == exp_hash and size == exp_sz:
                matched = tag
                break
        if matched in ("1.7.4", "1.7.3"):
            detected_ver = matched
        status = f"MATCH ({matched})" if matched else "UNKNOWN / MODIFIED HASH"
        print(f"  {fname:<25s} | {size:>10,d} B | {digest} | {status}")

    if detected_ver == "1.7.3":
        print("\n  [!] NOTICE: This folder matches Velocity 1.7.3 (older build), NOT 1.7.4!")
    elif detected_ver == "1.7.4":
        print("\n  [OK] Confirmed Velocity 1.7.4 binaries.")

    # Check VelocityLite.dll Easter egg if present
    lite_dll = root / "VelocityLite.dll"
    if lite_dll.is_file():
        print("\n[2] Managed Assembly Marker Check (VelocityLite.dll)")
        dll_bytes = lite_dll.read_bytes()
        egg_ascii = b"Hello decompiler! (skid)"
        egg_utf16 = "Hello decompiler! (skid)".encode("utf-16-le")
        found_egg = (egg_ascii in dll_bytes) or (egg_utf16 in dll_bytes)
        print(f"  Azul Easter egg ('Hello decompiler! (skid)'): {'FOUND' if found_egg else 'NOT FOUND'}")

    # Inspect RobloxPlayerExecutor.so
    so_path = bin_dir / "RobloxPlayerExecutor.so"
    so_data = so_path.read_bytes()
    pe_info = parse_pe_summary(so_data)

    print("\n[3] RobloxPlayerExecutor.so PE Format Proof")
    if not pe_info.get("valid_pe"):
        print("  ERROR: Not a valid PE file!")
        return 1
    print(f"  Magic Bytes      : {so_data[:2].decode('ascii', 'replace')} (Windows PE, NOT Linux ELF)")
    print(f"  Machine          : 0x{pe_info['machine']:04x} (x64={pe_info['is_x64']})")
    print(f"  Characteristics  : 0x{pe_info['characteristics']:04x} (IMAGE_FILE_DLL={pe_info['is_dll']})")
    print(f"  ImageBase        : 0x{pe_info['image_base']:x}")
    print(f"  EntryPoint VA    : 0x{pe_info['entry_va']:x}")
    assert pe_info["is_x64"] and pe_info["is_dll"], "Expected Windows x64 PE DLL"

    print("\n[4] Embedded Indicator Strings Inside RobloxPlayerExecutor.so")
    markers = [
        b"uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh_",
        b"-- decompiled by Velocity decompiler v1.0.3",
        b"getvelocity.llc",
        b"Software\\Velocity",
    ]
    for m in markers:
        pos = so_data.find(m)
        status = f"FOUND @ file+0x{pos:x}" if pos >= 0 else "NOT FOUND"
        print(f"  {m.decode('ascii'):<44s} : {status}")

    print("\n[5] Live .CRT$XCU Rebase Initializer RVA Scan (0x180001080..0x18000155d)")
    rvas = scan_crt_xcu_rvas(so_data, pe_info)
    print(f"  Extracted {len(rvas)} unique rebased RobloxPlayerBeta.exe RVAs from raw machine code:")
    print("  " + ", ".join(f"0x{r:x}" for r in rvas))

    expected_map = EXPECTED_1_7_3_RVAS if detected_ver == "1.7.3" else EXPECTED_1_7_4_RVAS
    print(f"\n  Key Symbol Verification ({detected_ver or '1.7.4'}):")
    missing = 0
    for rva, label in expected_map.items():
        present = rva in rvas
        if not present:
            missing += 1
        print(f"    0x{rva:07x} | {'OK' if present else 'MISSING':<7s} | {label}")

    if missing:
        print(f"\n  [!] {missing} expected RVAs did not match target version map.")
    else:
        print(f"\n  [OK] All {len(expected_map)} key RobloxPlayerBeta.exe RVAs verified directly in binary bytes.")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
