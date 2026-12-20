#!/usr/bin/env python3
"""
Phase 3 Read-Only Static Inspection of Velocity/Bin/
Inspects RobloxPlayerExecutor.so, VMProtectSDK64.dll, erto3e4rortoergn.exe,
Decompiler.exe, and current_version.txt without executing or loading any file.
"""

from __future__ import annotations

import hashlib
import math
import re
import struct
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

import pefile  # type: ignore

ROOT = Path(__file__).resolve().parent
BIN_DIR = ROOT / "Velocity" / "Bin"
REPORT_PATH = ROOT / "reports" / "phase3_bin_audit.md"

PHASE1_BASELINES = {
    "current_version.txt": {
        "size": 5,
        "sha256": "b4767a7b3482b4c3053c2543d24af0e9cf2443c21f235eeaf63a220b55006176",
        "content": "1.7.4",
    },
    "Decompiler.exe": {
        "size": 11264,
        "sha256": "8424366adc15ddc7556b69cde78b32961eb37add186db364623c368fd0ec3202",
    },
    "erto3e4rortoergn.exe": {
        "size": 11442704,
        "sha256": "156aaadca19127d47ace5b91d8e852205254e4a91e3657f66f8e90d47752ecff",
    },
}

PACKER_MARKERS = [".vmp0", ".vmp1", ".vmp", "upx", ".themida", ".enigma", ".aspack"]

API_GROUPS = {
    "Networking": [
        "internet", "http", "winhttp", "wininet", "wsastartup", "wsasocket", "socket",
        "connect", "send", "recv", "getaddrinfo", "gethostbyname", "urldownload", "dns",
    ],
    "Process/Memory": [
        "openprocess", "virtualalloc", "virtualprotect", "writeprocessmemory",
        "readprocessmemory", "createremotethread", "createthread", "ntunmapview",
        "ntwritevirtual", "ntallocatevirtual", "queueuserapc", "setthreadcontext",
        "getthreadcontext", "resumethread", "suspendthread", "createtoolhelp32",
        "process32", "thread32", "module32", "loadlibrary", "getprocaddress",
        "ntqueryinformation", "ntopenprocess", "rtlcreateuserthread",
    ],
    "Crypto": [
        "bcrypt", "crypt", "aes", "sha", "md5", "cert",
    ],
    "File/Registry": [
        "createfile", "readfile", "writefile", "deletefile", "copyfile", "movefile",
        "regopen", "regset", "regcreate", "regquery", "regdelete", "shget", "gettemp",
    ],
    "Named Pipes": [
        "namedpipe", "createnamedpipe", "connectnamedpipe", "waitnamedpipe",
        "callnamedpipe", "peeknamedpipe", "setnamedpipehandlestate",
    ],
}

RE_ASCII = re.compile(rb"[\x20-\x7e]{4,}")
RE_UTF16LE = re.compile(rb"(?:[\x20-\x7e]\x00){4,}")
RE_URL = re.compile(r"(?:https?|wss?|ftp)://[^\s\"'<>\]\)`]{3,}", re.IGNORECASE)
RE_IPV4 = re.compile(r"\b(?:(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\.){3}(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\b")
RE_WEBHOOK = re.compile(r"(?:discord(?:app)?\.com/api/webhooks|api\.telegram\.org|webhook)", re.IGNORECASE)
RE_PIPE = re.compile(r"\\\\\.\\pipe\\[^\s\"'<>]+|uoQcySKXSUxxJNpVQyatpHQwYoGfhcbh", re.IGNORECASE)
RE_ROBLOX_LUAU = re.compile(
    r"(?:roblox|luau|lua_|luaL_|getgenv|getrenv|hookmetamethod|hookfunction|setworkspacefolder|RobloxPlayerBeta|DataModel|ScriptContext|LocalScript|ModuleScript|bytecode|rconsole)",
    re.IGNORECASE,
)
RE_STEALER = re.compile(
    r"(?:Login Data|Cookies|Local Storage|Local State|ROBLOSECURITY|Google\\Chrome|Microsoft\\Edge|BraveSoftware|Discord|leveldb|Exodus|Electrum|MetaMask)",
    re.IGNORECASE,
)


def shannon_entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = Counter(data)
    n = len(data)
    return -sum((c / n) * math.log2(c / n) for c in counts.values())


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def extract_strings(data: bytes) -> list[str]:
    seen = set()
    out = []
    for rx, enc in ((RE_ASCII, "ascii"), (RE_UTF16LE, "utf-16-le")):
        for m in rx.finditer(data):
            s = m.group().decode(enc, errors="ignore")
            if s not in seen:
                seen.add(s)
                out.append(s)
    return out


def identify_magic(data: bytes) -> str:
    head32 = data[:32]
    if head32[:2] == b"MZ":
        if len(data) >= 0x40:
            e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
            if e_lfanew + 4 <= len(data) and data[e_lfanew : e_lfanew + 4] == b"PE\x00\x00":
                return "Disguised Windows PE binary (MZ + valid PE\\0\\0 header)"
        return "MZ header (incomplete/invalid PE pointer)"
    if head32[:4] == b"\x7fELF":
        return "Linux ELF binary (7F 45 4C 46)"
    if head32[:2] == b"PK":
        return "ZIP / PK archive (50 4B)"
    if head32[:6] == b"7z\xbc\xaf\x27\x1c":
        return "7z archive (37 7A BC AF 27 1C)"
    if head32[:2] == b"\x1f\x8b":
        return "GZIP compressed data (1F 8B)"
    return "Unrecognized / raw encrypted / XORed / custom binary"


def arch_name(machine: int) -> str:
    return {0x014C: "x86", 0x8664: "x64", 0xAA64: "ARM64"}.get(machine, f"0x{machine:04X}")


def parse_pdb_paths(pe: pefile.PE, data: bytes) -> list[str]:
    pdbs = []
    if hasattr(pe, "DIRECTORY_ENTRY_DEBUG"):
        for dbg in pe.DIRECTORY_ENTRY_DEBUG:
            entry = getattr(dbg, "entry", None)
            if entry and hasattr(entry, "PdbFileName"):
                val = entry.PdbFileName
                if isinstance(val, bytes):
                    val = val.split(b"\x00", 1)[0].decode("utf-8", errors="replace")
                if val:
                    pdbs.append(val)
    for m in re.finditer(rb"[A-Za-z]:\\[^\x00\r\n\"]{3,200}\.pdb", data):
        s = m.group().decode("utf-8", errors="replace")
        if s not in pdbs:
            pdbs.append(s)
    return pdbs


def extract_manifest_xml(pe: pefile.PE, data: bytes) -> list[str]:
    manifests = []
    if hasattr(pe, "DIRECTORY_ENTRY_RESOURCE"):
        for res_type in pe.DIRECTORY_ENTRY_RESOURCE.entries:
            type_id = res_type.id if res_type.name is None else str(res_type.name)
            if type_id == 24 or str(type_id) == "RT_MANIFEST":
                if hasattr(res_type, "directory"):
                    for res_id in res_type.directory.entries:
                        if hasattr(res_id, "directory"):
                            for res_lang in res_id.directory.entries:
                                data_rva = res_lang.data.struct.OffsetToData
                                size = res_lang.data.struct.Size
                                raw = pe.get_memory_mapped_image()[data_rva : data_rva + size]
                                if not raw:
                                    off = pe.get_offset_from_rva(data_rva)
                                    raw = data[off : off + size]
                                manifests.append(raw.decode("utf-8", errors="replace"))
    if not manifests:
        for m in re.finditer(rb"<assembly\b.*?</assembly>", data, re.DOTALL):
            manifests.append(m.group().decode("utf-8", errors="replace"))
    return manifests


def find_embedded_pes(data: bytes) -> list[dict]:
    hits = []
    idx = 1
    n = len(data)
    while idx < n - 64:
        pos = data.find(b"MZ", idx)
        if pos == -1:
            break
        if pos + 0x40 <= n:
            e_lfanew = struct.unpack_from("<I", data, pos + 0x3C)[0]
            if 0x40 <= e_lfanew <= 0x1000 and pos + e_lfanew + 24 <= n:
                if data[pos + e_lfanew : pos + e_lfanew + 4] == b"PE\x00\x00":
                    machine, num_sec, ts, _, _, opt_sz, chars = struct.unpack_from("<HHIIIHH", data, pos + e_lfanew + 4)
                    # Estimate PE raw span from sections
                    sec_off = pos + e_lfanew + 24 + opt_sz
                    max_end = 0
                    sec_names = []
                    for i in range(min(num_sec, 32)):
                        soff = sec_off + i * 40
                        if soff + 40 <= n:
                            sname = data[soff : soff + 8].split(b"\x00", 1)[0].decode("ascii", errors="replace")
                            _, _, rsz, rptr = struct.unpack_from("<IIII", data, soff + 8)
                            sec_names.append(sname)
                            if rptr + rsz > max_end:
                                max_end = rptr + rsz
                    hits.append({
                        "offset": pos,
                        "e_lfanew": e_lfanew,
                        "arch": arch_name(machine),
                        "characteristics": f"0x{chars:04x}",
                        "is_dll": bool(chars & 0x2000),
                        "timestamp": ts,
                        "num_sections": num_sec,
                        "sections": sec_names,
                        "estimated_raw_size": max_end,
                    })
        idx = pos + 2
    return hits


def inspect_pe_full(fpath: Path) -> dict:
    data = fpath.read_bytes()
    head32 = data[:32]
    hex32 = " ".join(f"{b:02X}" for b in head32)
    ascii32 = "".join(chr(b) if 32 <= b <= 126 else "." for b in head32)
    res: dict = {
        "name": fpath.name,
        "size": len(data),
        "sha256": sha256_bytes(data),
        "entropy": shannon_entropy(data),
        "hex32": hex32,
        "ascii32": ascii32,
        "magic_type": identify_magic(data),
        "is_pe": False,
    }
    try:
        pe = pefile.PE(data=data, fast_load=False)
    except Exception as exc:
        res["pe_error"] = str(exc)
        return res

    res["is_pe"] = True
    res["arch"] = arch_name(pe.FILE_HEADER.Machine)
    res["is_dll"] = bool(pe.FILE_HEADER.Characteristics & 0x2000)
    res["timestamp_utc"] = datetime.fromtimestamp(pe.FILE_HEADER.TimeDateStamp, tz=timezone.utc).strftime("%Y-%m-%d %H:%M:%S UTC")

    sections = []
    packer_flags = []
    for s in pe.sections:
        sname = s.Name.rstrip(b"\x00").decode("ascii", errors="replace")
        ent = shannon_entropy(s.get_data())
        sections.append({
            "name": sname,
            "vaddr": s.VirtualAddress,
            "vsize": s.Misc_VirtualSize,
            "raw_size": s.SizeOfRawData,
            "entropy": ent,
        })
        lname = sname.lower()
        for pm in PACKER_MARKERS:
            if pm in lname:
                packer_flags.append(f"Section '{sname}' matches '{pm}'")
        if ent > 7.0:
            packer_flags.append(f"Section '{sname}' entropy {ent:.4f} > 7.0")
    res["sections"] = sections
    res["packer_flags"] = packer_flags

    # TLS
    tls_cbs = []
    has_tls = hasattr(pe, "DIRECTORY_ENTRY_TLS") and pe.DIRECTORY_ENTRY_TLS is not None
    if has_tls:
        addr_cb = getattr(pe.DIRECTORY_ENTRY_TLS.struct, "AddressOfCallBacks", 0)
        if addr_cb:
            image_base = pe.OPTIONAL_HEADER.ImageBase
            ptr_size = 8 if pe.PE_TYPE == pefile.OPTIONAL_HEADER_MAGIC_PE_PLUS else 4
            fmt = "<Q" if ptr_size == 8 else "<I"
            try:
                off = pe.get_offset_from_rva(addr_cb - image_base)
                while off + ptr_size <= len(data):
                    va = struct.unpack_from(fmt, data, off)[0]
                    if va == 0:
                        break
                    tls_cbs.append(f"0x{va:x}")
                    off += ptr_size
                    if len(tls_cbs) >= 32:
                        break
            except Exception:
                pass
    res["has_tls"] = has_tls
    res["tls_callbacks"] = tls_cbs

    # Exports
    exports = []
    if hasattr(pe, "DIRECTORY_ENTRY_EXPORT"):
        for exp in pe.DIRECTORY_ENTRY_EXPORT.symbols:
            if exp.name:
                exports.append(exp.name.decode("ascii", errors="replace"))
            else:
                exports.append(f"ord_{exp.ordinal}")
    res["exports"] = exports

    # Imports
    imports: dict[str, list[str]] = {}
    if hasattr(pe, "DIRECTORY_ENTRY_IMPORT"):
        for entry in pe.DIRECTORY_ENTRY_IMPORT:
            dll = entry.dll.decode("ascii", errors="replace")
            funcs = []
            for imp in entry.imports:
                if imp.name:
                    funcs.append(imp.name.decode("ascii", errors="replace"))
                elif imp.ordinal is not None:
                    funcs.append(f"ord_{imp.ordinal}")
            imports[dll] = funcs
    res["imports"] = imports

    grouped: dict[str, list[str]] = {k: [] for k in API_GROUPS}
    for dll, funcs in imports.items():
        for fn in funcs:
            lfn = fn.lower()
            for grp, needles in API_GROUPS.items():
                if any(nd in lfn for nd in needles):
                    item = f"{dll}!{fn}"
                    if item not in grouped[grp]:
                        grouped[grp].append(item)
    res["grouped_apis"] = {k: v for k, v in grouped.items() if v}

    # PDB
    res["pdb_paths"] = parse_pdb_paths(pe, data)

    # Manifest & Embedded PEs
    res["manifests"] = extract_manifest_xml(pe, data)
    res["embedded_pes"] = find_embedded_pes(data)

    # Strings
    strs = extract_strings(data)
    res["total_strings"] = len(strs)
    hs: dict[str, list[str]] = {
        "URLs": [],
        "IPv4": [],
        "Webhooks": [],
        "Named Pipes / Executor Pipe": [],
        "Roblox / Luau Symbols": [],
        "Browser / Discord / Stealer Paths": [],
        "RobloxPlayerExecutor / .so References": [],
    }
    seen = {k: set() for k in hs}

    def add_s(cat: str, val: str, limit: int = 120) -> None:
        if len(val) > 300:
            val = val[:297] + "..."
        if val not in seen[cat] and len(hs[cat]) < limit:
            seen[cat].add(val)
            hs[cat].append(val)

    for s in strs:
        for m in RE_URL.findall(s):
            add_s("URLs", m)
        for m in RE_IPV4.findall(s):
            add_s("IPv4", m)
        if RE_WEBHOOK.search(s):
            add_s("Webhooks", s)
        if RE_PIPE.search(s):
            add_s("Named Pipes / Executor Pipe", s)
        if RE_ROBLOX_LUAU.search(s):
            add_s("Roblox / Luau Symbols", s)
        if RE_STEALER.search(s):
            add_s("Browser / Discord / Stealer Paths", s)
        if "robloxplayerexecutor" in s.lower() or re.search(r"\b[\w.-]+\.so\b", s, re.IGNORECASE):
            add_s("RobloxPlayerExecutor / .so References", s)
    res["high_strings"] = {k: v for k, v in hs.items() if v}

    pe.close()
    return res


def main() -> int:
    REPORT_PATH.parent.mkdir(parents=True, exist_ok=True)
    files = sorted(BIN_DIR.iterdir(), key=lambda p: p.name.lower())

    so_data = (BIN_DIR / "RobloxPlayerExecutor.so").read_bytes()
    erto_data = (BIN_DIR / "erto3e4rortoergn.exe").read_bytes()

    so_info = inspect_pe_full(BIN_DIR / "RobloxPlayerExecutor.so")
    erto_info = inspect_pe_full(BIN_DIR / "erto3e4rortoergn.exe")
    dec_info = inspect_pe_full(BIN_DIR / "Decompiler.exe")
    vmp_info = inspect_pe_full(BIN_DIR / "VMProtectSDK64.dll")
    ver_bytes = (BIN_DIR / "current_version.txt").read_bytes()
    ver_text = ver_bytes.decode("utf-8", errors="replace").strip()

    # Cross-check embedded PE inside erto3e4rortoergn.exe vs RobloxPlayerExecutor.so
    so_in_erto_exact = so_data in erto_data
    so_head64_in_erto = erto_data.find(so_data[:64])
    so_pehdr_in_erto = -1
    if len(so_data) >= 0x200:
        so_pehdr_in_erto = erto_data.find(so_data[0x80:0x200])

    lines: list[str] = []
    lines.append("# Phase 3 Read-Only Static Inspection (`Velocity/Bin/`)")
    lines.append("")
    lines.append(f"- **Generated (UTC):** {datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M:%S UTC')}")
    lines.append(f"- **Target Folder:** `{BIN_DIR}`")
    lines.append(f"- **Files Inspected:** {len(files)}")
    lines.append("")

    # Overview table
    lines.append("## 0. `Velocity/Bin/` File Inventory & Phase 1 Diff")
    lines.append("")
    lines.append("| File | Size (bytes) | Whole Entropy | SHA-256 | Phase 1 Status |")
    lines.append("|---|---:|---:|---|---|")
    for name, info in [
        ("current_version.txt", {"size": len(ver_bytes), "entropy": shannon_entropy(ver_bytes), "sha256": sha256_bytes(ver_bytes)}),
        ("Decompiler.exe", dec_info),
        ("erto3e4rortoergn.exe", erto_info),
        ("RobloxPlayerExecutor.so", so_info),
        ("VMProtectSDK64.dll", vmp_info),
    ]:
        base = PHASE1_BASELINES.get(name)
        if not base:
            diff = "NEW (not in Phase 1)"
        elif base["sha256"] == info["sha256"]:
            diff = "UNCHANGED (exact SHA-256 match)"
        else:
            diff = f"CHANGED (was {base['sha256'][:12]}..., {base['size']:,} bytes)"
        lines.append(f"| `{name}` | {info['size']:,} | {info['entropy']:.4f} | `{info['sha256']}` | {diff} |")
    lines.append("")

    # Section 1: RobloxPlayerExecutor.so
    lines.append("## 1. `RobloxPlayerExecutor.so` Deep Inspection")
    lines.append("")
    lines.append(f"- **Exact Byte Size:** `{so_info['size']:,}` bytes")
    lines.append(f"- **SHA-256:** `{so_info['sha256']}`")
    lines.append(f"- **Whole-File Shannon Entropy:** `{so_info['entropy']:.4f}`")
    lines.append(f"- **First 32 Magic Bytes (Hex):** `{so_info['hex32']}`")
    lines.append(f"- **First 32 Magic Bytes (ASCII):** `{so_info['ascii32']}`")
    lines.append(f"- **File Format Verdict:** **{so_info['magic_type']}**")
    if so_info["is_pe"]:
        lines.append(f"- **Architecture:** `{so_info['arch']}` (`{'DLL' if so_info['is_dll'] else 'EXE'}`)")
        lines.append(f"- **PE TimeDateStamp:** `{so_info['timestamp_utc']}`")
        lines.append(f"- **TLS Directory / Callbacks:** `{'Present' if so_info['has_tls'] else 'None'}`" + (f" ({', '.join(so_info['tls_callbacks'])})" if so_info["tls_callbacks"] else ""))
        lines.append(f"- **PDB Paths:** " + (", ".join(f"`{p}`" for p in so_info["pdb_paths"]) if so_info["pdb_paths"] else "None"))
        lines.append(f"- **Packer / High-Entropy Flags:** " + ("; ".join(so_info["packer_flags"]) if so_info["packer_flags"] else "None"))
        lines.append("")
        lines.append("### Sections")
        lines.append("| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |")
        lines.append("|---|---:|---:|---:|---:|---|")
        for s in so_info["sections"]:
            flag = "HIGH (>7.0)" if s["entropy"] > 7.0 else ""
            lines.append(f"| `{s['name']}` | `0x{s['vaddr']:x}` | `0x{s['vsize']:x}` | {s['raw_size']:,} | {s['entropy']:.4f} | {flag} |")
        lines.append("")
        lines.append("### Exports")
        if so_info["exports"]:
            lines.append("- " + ", ".join(f"`{e}`" for e in so_info["exports"]))
        else:
            lines.append("- None")
        lines.append("")
        lines.append("### All Imported DLLs & APIs")
        for dll, funcs in so_info["imports"].items():
            lines.append(f"- **`{dll}` ({len(funcs)}):** " + ", ".join(f"`{f}`" for f in funcs))
        lines.append("")
        lines.append("### Notable Categorized APIs")
        for grp, apis in so_info["grouped_apis"].items():
            lines.append(f"- **{grp}:** " + ", ".join(f"`{a}`" for a in apis))
        lines.append("")
        lines.append(f"### High-Signal Strings (from {so_info['total_strings']:,} extracted ASCII/UTF-16LE strings)")
        if so_info["high_strings"]:
            for cat, vals in so_info["high_strings"].items():
                lines.append(f"- **{cat} ({len(vals)}):**")
                for v in vals:
                    lines.append(f"  - `{v}`")
        else:
            lines.append("- None matched high-signal patterns.")
    lines.append("")

    # Section 2: erto3e4rortoergn.exe
    lines.append("## 2. `erto3e4rortoergn.exe` Manifest & Embedded PE Check")
    lines.append("")
    lines.append(f"- **Exact Byte Size:** `{erto_info['size']:,}` bytes")
    lines.append(f"- **SHA-256:** `{erto_info['sha256']}`")
    same_erto = erto_info["sha256"] == PHASE1_BASELINES["erto3e4rortoergn.exe"]["sha256"]
    lines.append(f"- **Comparison with Phase 1 (`156aaadc...`):** `{'IDENTICAL' if same_erto else 'CHANGED'}`")
    lines.append("")
    lines.append("### Embedded XML Manifest")
    if erto_info["manifests"]:
        for m in erto_info["manifests"]:
            lines.append("```xml")
            lines.append(m.strip())
            lines.append("```")
    else:
        lines.append("- No XML manifest found.")
    lines.append("")
    lines.append("### Embedded PE Headers (`MZ` + `PE\\0\\0`) & `RobloxPlayerExecutor.so` Comparison")
    lines.append(f"- **Exact byte match of `RobloxPlayerExecutor.so` inside `erto3e4rortoergn.exe`:** `{so_in_erto_exact}`")
    lines.append(f"- **First 64 bytes of `RobloxPlayerExecutor.so` found in `erto3e4rortoergn.exe`:** `{f'0x{so_head64_in_erto:x}' if so_head64_in_erto != -1 else 'No'}`")
    lines.append(f"- **PE header slice (`0x80..0x200`) of `RobloxPlayerExecutor.so` found in `erto3e4rortoergn.exe`:** `{f'0x{so_pehdr_in_erto:x}' if so_pehdr_in_erto != -1 else 'No'}`")
    if erto_info.get("embedded_pes"):
        for ep in erto_info["embedded_pes"]:
            lines.append(
                f"- **Embedded PE at `0x{ep['offset']:x}`:** arch=`{ep['arch']}`, "
                f"is_dll=`{ep['is_dll']}`, sections=`{ep['sections']}`, "
                f"estimated_raw_size=`{ep['estimated_raw_size']:,}` bytes (vs `RobloxPlayerExecutor.so` `{so_info['size']:,}` bytes)"
            )
            # Check raw header/bytes around embedded PE
            emb_slice = erto_data[ep["offset"] : ep["offset"] + 32]
            lines.append(f"  - First 32 bytes at `0x{ep['offset']:x}`: `{' '.join(f'{b:02X}' for b in emb_slice)}`")
    else:
        lines.append("- No embedded PE headers found.")
    lines.append("")
    lines.append("### Strings Referencing `RobloxPlayerExecutor` or `.so` in `erto3e4rortoergn.exe`")
    erto_so_refs = erto_info.get("high_strings", {}).get("RobloxPlayerExecutor / .so References", [])
    if erto_so_refs:
        for r in erto_so_refs:
            lines.append(f"- `{r}`")
    else:
        lines.append("- None found in readable plaintext strings (expected if packed/obfuscated by VMProtect).")
    lines.append("")

    # Section 3: Other 3 files
    lines.append("## 3. Diff & Inspection of `current_version.txt`, `Decompiler.exe`, and `VMProtectSDK64.dll`")
    lines.append("")
    lines.append(f"### `current_version.txt`")
    lines.append(f"- **Size:** `{len(ver_bytes)}` bytes | **SHA-256:** `{sha256_bytes(ver_bytes)}`")
    lines.append(f"- **Content:** `{ver_text}`")
    lines.append(f"- **Phase 1 Comparison:** `{'UNCHANGED' if sha256_bytes(ver_bytes) == PHASE1_BASELINES['current_version.txt']['sha256'] else 'CHANGED'}`")
    lines.append("")

    lines.append(f"### `Decompiler.exe`")
    lines.append(f"- **Size:** `{dec_info['size']:,}` bytes | **SHA-256:** `{dec_info['sha256']}` | **Entropy:** `{dec_info['entropy']:.4f}`")
    lines.append(f"- **Phase 1 Comparison:** `{'UNCHANGED' if dec_info['sha256'] == PHASE1_BASELINES['Decompiler.exe']['sha256'] else 'CHANGED'}`")
    lines.append("")

    lines.append(f"### `VMProtectSDK64.dll`")
    lines.append(f"- **Size:** `{vmp_info['size']:,}` bytes | **SHA-256:** `{vmp_info['sha256']}` | **Entropy:** `{vmp_info['entropy']:.4f}`")
    if vmp_info["is_pe"]:
        lines.append(f"- **Architecture:** `{vmp_info['arch']}` (`{'DLL' if vmp_info['is_dll'] else 'EXE'}`), TimeDateStamp: `{vmp_info['timestamp_utc']}`")
        lines.append(f"- **Sections:** " + ", ".join(f"`{s['name']}` ({s['raw_size']:,} B, ent {s['entropy']:.4f})" for s in vmp_info["sections"]))
        lines.append(f"- **Exports ({len(vmp_info['exports'])}):** " + (", ".join(f"`{e}`" for e in vmp_info["exports"]) if vmp_info["exports"] else "None"))
        lines.append(f"- **Imported DLLs:** " + ", ".join(f"`{d}` ({len(fs)})" for d, fs in vmp_info["imports"].items()))
    lines.append("")

    REPORT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote Phase 3 audit report to {REPORT_PATH}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
