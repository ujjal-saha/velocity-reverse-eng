#!/usr/bin/env python3
"""
Phase 1 Read-Only Static Triage Script
Scans every file recursively inside the target root (excluding reports/, decompiled/, and phase1_triage.py).
NEVER executes or dynamically loads any target file.
"""

from __future__ import annotations

import hashlib
import math
import os
import re
import shutil
import struct
import subprocess
import sys
from collections import Counter
from datetime import datetime, timezone
from pathlib import Path

try:
    import pefile  # type: ignore
    HAS_PEFILE = True
except ImportError:
    pefile = None
    HAS_PEFILE = False


ROOT = Path(__file__).resolve().parent
REPORTS_DIR = ROOT / "reports"
REPORT_PATH = REPORTS_DIR / "phase1_triage.md"
EXCLUDED_TOP_DIRS = {"reports", "decompiled", ".git", "__pycache__"}
EXCLUDED_FILES = {"phase1_triage.py"}

PE_EXTENSIONS = {".exe", ".dll", ".bin"}
TEXT_EXTENSIONS = {
    ".json", ".config", ".txt", ".bat", ".ps1", ".lua", ".xml", ".ini",
    ".yaml", ".yml", ".toml", ".md", ".csv", ".log", ".cmd", ".vbs", ".js",
}

PACKER_SECTION_MARKERS = [
    ".vmp0", ".vmp1", ".vmp2", "vmp", "upx0", "upx1", "upx2", "upx",
    ".themida", "themida", ".enigma", "enigma", ".aspack", "aspack",
    ".petite", ".nsp0", ".nsp1", ".packed", ".boom", ".mpress", ".obsidium",
]

# Standard .NET Core 3.0+ / .NET 5+ apphost BundleSignature (32 bytes);
# preceded by an 8-byte little-endian BundleHeaderOffset (0 if not bundled).
DOTNET_BUNDLE_SIG = bytes.fromhex(
    "8b1202b96a612038727b930214d7a03213f5b9e6efae3318"
)

API_CATEGORIES = {
    "Networking": [
        "internetopen", "internetconnect", "internetopenurl", "internetreadfile",
        "httpopenrequest", "httpsendrequest", "httpqueryinfo",
        "winhttpopen", "winhttpconnect", "winhttpopenrequest", "winhttpsendrequest",
        "winhttpreceivedata", "winhttpqueryheaders",
        "urldownloadtofile", "urldownloadtocachefile",
        "wsastartup", "wsasocket", "wsaconnect", "socket", "connect", "send", "recv",
        "sendto", "recvfrom", "bind", "listen", "accept", "getaddrinfo", "gethostbyname",
        "inet_addr", "inet_pton", "dnsquery", "wininet", "winhttp", "ws2_32",
    ],
    "Process/Memory Injection": [
        "openprocess", "virtualallocex", "virtualalloc", "virtualprotectex", "virtualprotect",
        "writeprocessmemory", "readprocessmemory", "createremotethread", "createremotethreadex",
        "ntunmapviewofsection", "zwunmapviewofsection", "ntwritevirtualmemory",
        "ntallocatevirtualmemory", "ntprotectvirtualmemory", "ntcreatethreadex",
        "ntmapviewofsection", "queueuserapc", "setthreadcontext", "getthreadcontext",
        "resumethread", "suspendthread", "rtlcreateuserthread", "loadlibrary",
        "getprocaddress", "createthread",
    ],
    "Execution/Persistence": [
        "createprocess", "shellexecute", "winexec", "system",
        "regsetvalue", "regcreatekey", "regopenkey", "regdelete",
        "createservice", "openscmanager", "startservice", "changeserviceconfig",
        "copyfile", "movefile", "deletefile", "createfile", "writefile",
        "shgetfolderpath", "shgetknownfolderpath", "gettemppath", "setfileattributes",
        "taskscheduler", "netuseradd",
    ],
    "Anti-Debug/Anti-VM": [
        "isdebuggerpresent", "checkremotedebuggerpresent", "ntqueryinformationprocess",
        "ntsetinformationthread", "outputdebugstring", "gettickcount",
        "queryperformancecounter", "zwqueryinformationprocess", "findwindow",
        "enumwindows", "createtoolhelp32snapshot", "process32first", "process32next",
        "module32first", "getsysteminfo", "globalmemorystatusex", "getadaptersinfo",
        "unhandledexceptionfilter", "setunhandledexceptionfilter", "addvectoredexceptionhandler",
    ],
}

DLL_CATEGORY_HINTS = {
    "wininet.dll": "Networking",
    "winhttp.dll": "Networking",
    "ws2_32.dll": "Networking",
    "wsock32.dll": "Networking",
    "urlmon.dll": "Networking",
    "dnsapi.dll": "Networking",
    "iphlpapi.dll": "Networking",
}

RE_ASCII = re.compile(rb"[\x20-\x7e]{4,}")
RE_UTF16LE = re.compile(rb"(?:[\x20-\x7e]\x00){4,}")

RE_URL = re.compile(r"(?:https?|wss?|ftp)://[^\s\"'<>\]\)`]{3,}", re.IGNORECASE)
RE_IPV4 = re.compile(r"\b(?:(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\.){3}(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\b")
RE_DISCORD_TG = re.compile(
    r"(?:discord(?:app)?\.com/api/webhooks/[^\s\"'<>]+|api\.telegram\.org[^\s\"'<>]*|t\.me/[^\s\"'<>]+|discord\.gg/[^\s\"'<>]+|webhook)",
    re.IGNORECASE,
)
RE_PIPE = re.compile(r"\\\\\.\\pipe\\[^\s\"'<>]+", re.IGNORECASE)
RE_REG = re.compile(
    r"(?:HKEY_(?:LOCAL_MACHINE|CURRENT_USER|CLASSES_ROOT|USERS|CURRENT_CONFIG)|HKLM\\|HKCU\\|HKCR\\|Software\\Microsoft\\Windows\\CurrentVersion\\[^\s\"'<>]*)",
    re.IGNORECASE,
)
RE_PS_CMD = re.compile(
    r"(?:powershell(?:\.exe)?|pwsh(?:\.exe)?|cmd\.exe|/c\s+|EncodedCommand|-enc\s+|Invoke-Expression|Invoke-WebRequest|DownloadString|DownloadFile|-w\s+hidden|-ExecutionPolicy\s+Bypass)",
    re.IGNORECASE,
)
RE_SENSITIVE_PATHS = re.compile(
    r"(?:Login Data|Local State|Local Storage|ROBLOSECURITY|\.ROBLOSECURITY|Cookies|Network\\Cookies|Web Data|User Data|leveldb|discord|Exodus|Electrum|MetaMask|BraveSoftware|Google\\Chrome|Microsoft\\Edge|AppData)",
    re.IGNORECASE,
)


def shannon_entropy(data: bytes) -> float:
    if not data:
        return 0.0
    counts = Counter(data)
    length = len(data)
    entropy = 0.0
    for count in counts.values():
        p = count / length
        entropy -= p * math.log2(p)
    return entropy


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def extract_strings(data: bytes) -> list[str]:
    seen = set()
    out = []
    for m in RE_ASCII.finditer(data):
        s = m.group().decode("ascii", errors="ignore")
        if s not in seen:
            seen.add(s)
            out.append(s)
    for m in RE_UTF16LE.finditer(data):
        s = m.group().decode("utf-16-le", errors="ignore")
        if s not in seen:
            seen.add(s)
            out.append(s)
    return out


def find_embedded_pes(data: bytes) -> list[dict]:
    """Scan for MZ headers beyond offset 0 that point to a valid PE\\0\\0 signature."""
    hits = []
    idx = 1
    n = len(data)
    while idx < n - 64:
        pos = data.find(b"MZ", idx)
        if pos == -1:
            break
        if pos + 0x40 <= n:
            e_lfanew = struct.unpack_from("<I", data, pos + 0x3C)[0]
            if 0x40 <= e_lfanew <= 0x1000 and pos + e_lfanew + 4 <= n:
                if data[pos + e_lfanew : pos + e_lfanew + 4] == b"PE\x00\x00":
                    hits.append({"offset": pos, "e_lfanew": e_lfanew})
        idx = pos + 2
    return hits


def check_tools() -> list[dict]:
    tools = [
        ("python", ["python", "--version"]),
        ("pefile", None),
        ("dotnet", ["dotnet", "--version"]),
        ("ilspycmd", ["ilspycmd", "--version"]),
        ("ghidra", ["ghidra", "--version"]),
        ("diec", ["diec", "--version"]),
        ("objdump", ["objdump", "--version"]),
        ("strings", ["strings", "--version"]),
    ]
    results = []
    for name, ver_cmd in tools:
        if name == "pefile":
            if HAS_PEFILE:
                results.append({
                    "tool": "pefile",
                    "installed": True,
                    "location": getattr(pefile, "__file__", "python module"),
                    "version": getattr(pefile, "__version__", "unknown"),
                })
            else:
                results.append({
                    "tool": "pefile",
                    "installed": False,
                    "location": "NOT FOUND",
                    "version": "-",
                })
            continue

        path = shutil.which(name)
        if not path and name == "ghidra":
            path = shutil.which("ghidraRun")
        if path:
            version = "installed"
            if ver_cmd:
                try:
                    proc = subprocess.run(
                        [path] + ver_cmd[1:],
                        capture_output=True,
                        text=True,
                        timeout=5,
                    )
                    out = (proc.stdout or proc.stderr or "").strip().splitlines()
                    if out:
                        version = out[0][:120]
                except Exception as exc:
                    version = f"found ({exc})"
            results.append({
                "tool": name,
                "installed": True,
                "location": path,
                "version": version,
            })
        else:
            results.append({
                "tool": name,
                "installed": False,
                "location": "NOT FOUND",
                "version": "-",
            })
    return results


def parse_pe_with_struct(data: bytes) -> dict:
    """Fallback PE parser using Python struct if pefile is unavailable or fails."""
    info: dict = {
        "is_pe": False,
        "arch": "Unknown",
        "is_dotnet": False,
        "dotnet_markers": [],
        "is_single_file_bundle": False,
        "sections": [],
        "packer_flags": [],
        "has_tls": False,
        "tls_callbacks": [],
        "imports": {},
        "exports": [],
        "overlay_offset": None,
        "overlay_size": 0,
        "embedded_pes": [],
        "parse_error": None,
    }
    if len(data) < 0x40 or data[:2] != b"MZ":
        return info
    e_lfanew = struct.unpack_from("<I", data, 0x3C)[0]
    if e_lfanew + 24 > len(data) or data[e_lfanew : e_lfanew + 4] != b"PE\x00\x00":
        return info
    info["is_pe"] = True
    machine, num_sections, _, _, _, opt_size, _ = struct.unpack_from("<HHIIIHH", data, e_lfanew + 4)
    arch_map = {0x014C: "x86", 0x8664: "x64", 0xAA64: "ARM64", 0x01C4: "ARM"}
    info["arch"] = arch_map.get(machine, f"0x{machine:04X}")

    opt_offset = e_lfanew + 24
    if opt_offset + 2 <= len(data):
        magic = struct.unpack_from("<H", data, opt_offset)[0]
        dd_offset = opt_offset + (96 if magic == 0x10B else 112 if magic == 0x20B else 0)
        if dd_offset and dd_offset + 16 * 8 <= len(data):
            tls_rva, tls_sz = struct.unpack_from("<II", data, dd_offset + 9 * 8)
            if tls_rva and tls_sz:
                info["has_tls"] = True
            clr_rva, clr_sz = struct.unpack_from("<II", data, dd_offset + 14 * 8)
            if clr_rva and clr_sz:
                info["is_dotnet"] = True
                info["dotnet_markers"].append("CLR_Header")

    sec_offset = opt_offset + opt_size
    max_raw_end = 0
    for i in range(num_sections):
        off = sec_offset + i * 40
        if off + 40 > len(data):
            break
        raw_name = data[off : off + 8].split(b"\x00", 1)[0].decode("ascii", errors="replace")
        vsize, vaddr, rsize, rptr = struct.unpack_from("<IIII", data, off + 8)
        sec_bytes = data[rptr : rptr + rsize] if rptr < len(data) else b""
        ent = shannon_entropy(sec_bytes)
        info["sections"].append({
            "name": raw_name,
            "vaddr": vaddr,
            "vsize": vsize,
            "raw_size": rsize,
            "entropy": ent,
        })
        if rptr + rsize > max_raw_end:
            max_raw_end = rptr + rsize
        lname = raw_name.lower()
        for m in PACKER_SECTION_MARKERS:
            if m in lname:
                info["packer_flags"].append(f"Section '{raw_name}' matches '{m}'")

    if max_raw_end and max_raw_end < len(data):
        info["overlay_offset"] = max_raw_end
        info["overlay_size"] = len(data) - max_raw_end

    if b"BSJB" in data:
        info["is_dotnet"] = True
        info["dotnet_markers"].append("BSJB")
    if b"mscoree.dll" in data.lower():
        info["is_dotnet"] = True
        info["dotnet_markers"].append("mscoree.dll")
    sig_pos = data.find(DOTNET_BUNDLE_SIG)
    if sig_pos >= 8:
        hdr_off = struct.unpack_from("<q", data, sig_pos - 8)[0]
        if 0 < hdr_off < len(data):
            info["is_single_file_bundle"] = True

    info["embedded_pes"] = find_embedded_pes(data)
    return info


def analyze_pe(data: bytes) -> dict:
    if not HAS_PEFILE:
        return parse_pe_with_struct(data)

    info: dict = {
        "is_pe": False,
        "arch": "Unknown",
        "is_dotnet": False,
        "dotnet_markers": [],
        "is_single_file_bundle": False,
        "sections": [],
        "packer_flags": [],
        "has_tls": False,
        "tls_callbacks": [],
        "imports": {},
        "exports": [],
        "overlay_offset": None,
        "overlay_size": 0,
        "embedded_pes": [],
        "parse_error": None,
    }
    if len(data) < 0x40 or data[:2] != b"MZ":
        return info

    try:
        pe = pefile.PE(data=data, fast_load=False)
    except Exception as exc:
        fallback = parse_pe_with_struct(data)
        fallback["parse_error"] = str(exc)
        return fallback

    info["is_pe"] = True
    machine = pe.FILE_HEADER.Machine
    arch_map = {
        0x014C: "x86",
        0x8664: "x64",
        0xAA64: "ARM64",
        0x01C4: "ARM",
    }
    info["arch"] = arch_map.get(machine, f"0x{machine:04X}")

    # Sections
    for sec in pe.sections:
        name = sec.Name.rstrip(b"\x00").decode("ascii", errors="replace")
        sec_data = sec.get_data()
        ent = shannon_entropy(sec_data)
        info["sections"].append({
            "name": name,
            "vaddr": sec.VirtualAddress,
            "vsize": sec.Misc_VirtualSize,
            "raw_size": sec.SizeOfRawData,
            "entropy": ent,
        })
        lname = name.lower()
        for m in PACKER_SECTION_MARKERS:
            if m in lname:
                info["packer_flags"].append(f"Section '{name}' matches '{m}'")

    # Overlay
    ov_off = pe.get_overlay_data_start_offset()
    if ov_off is not None and ov_off < len(data):
        info["overlay_offset"] = ov_off
        info["overlay_size"] = len(data) - ov_off

    # .NET detection
    clr_idx = pefile.DIRECTORY_ENTRY["IMAGE_DIRECTORY_ENTRY_COM_DESCRIPTOR"]
    if len(pe.OPTIONAL_HEADER.DATA_DIRECTORY) > clr_idx:
        clr_dir = pe.OPTIONAL_HEADER.DATA_DIRECTORY[clr_idx]
        if clr_dir.VirtualAddress != 0 and clr_dir.Size != 0:
            info["is_dotnet"] = True
            info["dotnet_markers"].append("COM_DESCRIPTOR")

    if b"BSJB" in data:
        info["is_dotnet"] = True
        info["dotnet_markers"].append("BSJB")

    # Imports
    if hasattr(pe, "DIRECTORY_ENTRY_IMPORT"):
        for entry in pe.DIRECTORY_ENTRY_IMPORT:
            dll_name = entry.dll.decode("ascii", errors="replace")
            if dll_name.lower() == "mscoree.dll":
                info["is_dotnet"] = True
                info["dotnet_markers"].append("mscoree.dll")
            funcs = []
            for imp in entry.imports:
                if imp.name:
                    funcs.append(imp.name.decode("ascii", errors="replace"))
                elif imp.ordinal is not None:
                    funcs.append(f"ord_{imp.ordinal}")
            info["imports"][dll_name] = funcs

    # Exports
    if hasattr(pe, "DIRECTORY_ENTRY_EXPORT"):
        for exp in pe.DIRECTORY_ENTRY_EXPORT.symbols:
            if exp.name:
                info["exports"].append(exp.name.decode("ascii", errors="replace"))
            else:
                info["exports"].append(f"ord_{exp.ordinal}")

    # TLS callbacks
    if hasattr(pe, "DIRECTORY_ENTRY_TLS") and pe.DIRECTORY_ENTRY_TLS:
        info["has_tls"] = True
        tls_struct = pe.DIRECTORY_ENTRY_TLS.struct
        addr_cb = getattr(tls_struct, "AddressOfCallBacks", 0)
        if addr_cb:
            image_base = pe.OPTIONAL_HEADER.ImageBase
            rva = addr_cb - image_base
            ptr_size = 8 if pe.PE_TYPE == pefile.OPTIONAL_HEADER_MAGIC_PE_PLUS else 4
            fmt = "<Q" if ptr_size == 8 else "<I"
            try:
                off = pe.get_offset_from_rva(rva)
                while off + ptr_size <= len(data):
                    cb_va = struct.unpack_from(fmt, data, off)[0]
                    if cb_va == 0:
                        break
                    info["tls_callbacks"].append(f"0x{cb_va:x}")
                    off += ptr_size
                    if len(info["tls_callbacks"]) >= 32:
                        break
            except Exception:
                pass

    # .NET single-file bundle check (non-zero 8-byte offset preceding signature)
    sig_pos = data.find(DOTNET_BUNDLE_SIG)
    if sig_pos >= 8:
        hdr_off = struct.unpack_from("<q", data, sig_pos - 8)[0]
        if 0 < hdr_off < len(data):
            info["is_single_file_bundle"] = True

    # Embedded PE check (beyond offset 0)
    info["embedded_pes"] = find_embedded_pes(data)
    pe.close()
    return info


def categorize_imports(imports: dict[str, list[str]]) -> dict[str, list[str]]:
    grouped: dict[str, list[str]] = {k: [] for k in API_CATEGORIES}
    for dll, funcs in imports.items():
        ldll = dll.lower()
        if ldll in DLL_CATEGORY_HINTS:
            cat = DLL_CATEGORY_HINTS[ldll]
            grouped[cat].append(f"[DLL] {dll}")
        for fn in funcs:
            lfn = fn.lower()
            for cat, needles in API_CATEGORIES.items():
                if any(needle in lfn for needle in needles):
                    entry = f"{dll}!{fn}"
                    if entry not in grouped[cat]:
                        grouped[cat].append(entry)
    return {k: v for k, v in grouped.items() if v}


def extract_high_signal_strings(
    strings_list: list[str],
    known_filenames: list[str],
    self_relpath: str,
) -> dict[str, list[str]]:
    findings: dict[str, list[str]] = {
        "URLs": [],
        "IPv4": [],
        "Discord/Telegram/Webhooks": [],
        "Named Pipes": [],
        "Registry Keys": [],
        "PowerShell/CMD": [],
        "Browser/Cookie/Token/AppData Paths": [],
        "References to Project Filenames": [],
    }
    seen = {k: set() for k in findings}
    self_name = Path(self_relpath).name.lower()

    def add(cat: str, val: str, limit: int = 80) -> None:
        if len(val) > 1000:
            val = val[:997] + "..."
        if val not in seen[cat] and len(findings[cat]) < limit:
            seen[cat].add(val)
            findings[cat].append(val)

    for s in strings_list:
        for m in RE_URL.findall(s):
            add("URLs", m)
        for m in RE_IPV4.findall(s):
            # Keep all IPv4 matches, flagging them clearly
            add("IPv4", m)
        if RE_DISCORD_TG.search(s):
            add("Discord/Telegram/Webhooks", s)
        for m in RE_PIPE.findall(s):
            add("Named Pipes", m)
        if RE_REG.search(s):
            add("Registry Keys", s)
        if RE_PS_CMD.search(s):
            add("PowerShell/CMD", s)
        if RE_SENSITIVE_PATHS.search(s):
            add("Browser/Cookie/Token/AppData Paths", s)
        ls = s.lower()
        for fname in known_filenames:
            lfn = fname.lower()
            if lfn != self_name and len(lfn) >= 5 and lfn in ls:
                add("References to Project Filenames", f"{fname} -> {s}")

    return {k: v for k, v in findings.items() if v}


def classify_file_type(rel_path: str, data: bytes, pe_info: dict | None) -> str:
    ext = Path(rel_path).suffix.lower()
    if pe_info and pe_info.get("is_pe"):
        if pe_info.get("is_dotnet"):
            return f".NET ({pe_info['arch']})"
        return f"Native PE ({pe_info['arch']})"
    if ext == ".7z" or data[:6] == b"7z\xbc\xaf\x27\x1c":
        return "7z Archive"
    if ext == ".pdb" or data[:15] == b"Microsoft C/C++":
        return "PDB Symbols"
    if ext in TEXT_EXTENSIONS:
        return f"Text ({ext.lstrip('.')})"
    # Heuristic for extensionless WebView2/SQLite/LevelDB/JSON files
    if data[:15] == b"SQLite format 3":
        return "SQLite DB"
    sample = data[:1024]
    if sample and all((32 <= b <= 126) or b in (9, 10, 13) for b in sample):
        return "Text"
    return f"Binary ({ext.lstrip('.') or 'noext'})"


def main() -> int:
    REPORTS_DIR.mkdir(parents=True, exist_ok=True)

    all_files: list[Path] = []
    for root, dirs, files in os.walk(ROOT):
        rel_root = Path(root).relative_to(ROOT)
        if rel_root == Path("."):
            dirs[:] = sorted(d for d in dirs if d not in EXCLUDED_TOP_DIRS)
        else:
            dirs.sort()
        for fname in sorted(files):
            fpath = Path(root) / fname
            rel = fpath.relative_to(ROOT).as_posix()
            if rel in EXCLUDED_FILES:
                continue
            all_files.append(fpath)

    known_filenames = sorted({p.name for p in all_files if "VelocityLite.exe.WebView2/" not in p.relative_to(ROOT).as_posix()})

    tools_info = check_tools()
    file_records = []
    pe_records = []
    text_records = []

    for fpath in all_files:
        rel = fpath.relative_to(ROOT).as_posix()
        data = fpath.read_bytes()
        size = len(data)
        digest = sha256_bytes(data)
        whole_entropy = shannon_entropy(data)
        ext = fpath.suffix.lower()

        pe_info = None
        if ext in PE_EXTENSIONS:
            pe_info = analyze_pe(data)

        ftype = classify_file_type(rel, data, pe_info)
        max_ent = whole_entropy
        if pe_info and pe_info["sections"]:
            max_ent = max([whole_entropy] + [s["entropy"] for s in pe_info["sections"]])

        file_records.append({
            "rel": rel,
            "size": size,
            "type": ftype,
            "whole_entropy": whole_entropy,
            "max_entropy": max_ent,
            "sha256": digest,
            "is_webview2": rel.startswith("Velocity/VelocityLite.exe.WebView2/"),
        })

        if ext in PE_EXTENSIONS:
            strs = extract_strings(data)
            grouped_imports = categorize_imports(pe_info["imports"]) if pe_info else {}
            high_strings = extract_high_signal_strings(strs, known_filenames, rel)
            pe_records.append({
                "rel": rel,
                "size": size,
                "sha256": digest,
                "whole_entropy": whole_entropy,
                "max_entropy": max_ent,
                "pe": pe_info,
                "grouped_imports": grouped_imports,
                "high_strings": high_strings,
                "total_strings": len(strs),
            })

        # Inspect text/config/script files (skip huge SDK XML docs full dump, just scan them)
        is_non_wv_text = (not rel.startswith("Velocity/VelocityLite.exe.WebView2/")) and (ext in TEXT_EXTENSIONS)
        if is_non_wv_text:
            try:
                text = data.decode("utf-8", errors="replace")
            except Exception:
                text = data.decode("latin-1", errors="replace")
            urls = sorted(set(RE_URL.findall(text)))
            cmds = sorted(set(RE_PS_CMD.findall(text)))
            text_records.append({
                "rel": rel,
                "size": size,
                "sha256": digest,
                "text": text,
                "urls": urls,
                "cmds": cmds,
            })

    # Write Markdown Report
    lines: list[str] = []
    lines.append("# Phase 1 Read-Only Static Triage Report")
    lines.append("")
    lines.append(f"- **Generated (UTC):** {datetime.now(timezone.utc).strftime('%Y-%m-%d %H:%M:%S UTC')}")
    lines.append(f"- **Target Root:** `{ROOT}`")
    lines.append(f"- **Total Files Scanned:** {len(file_records)}")
    lines.append(f"- **PE Binaries (.exe/.dll/.bin):** {len(pe_records)}")
    lines.append(f"- **Non-WebView2 Files:** {sum(1 for r in file_records if not r['is_webview2'])}")
    lines.append(f"- **WebView2 User Data Files:** {sum(1 for r in file_records if r['is_webview2'])}")
    lines.append(f"- **PE Parser Used:** {'pefile ' + getattr(pefile, '__version__', '') if HAS_PEFILE else 'Python struct fallback'}")
    lines.append("")

    # Section 1: Installed Tools
    lines.append("## 1. Installed Static Analysis & Decompiler Tools")
    lines.append("")
    lines.append("| Tool | Installed | Version / Status | Path |")
    lines.append("|---|---|---|---|")
    for t in tools_info:
        status = "Yes" if t["installed"] else "No"
        lines.append(f"| `{t['tool']}` | {status} | {t['version']} | `{t['location']}` |")
    lines.append("")

    # Section 2: All Files Table
    lines.append("## 2. Complete File Inventory (All Files)")
    lines.append("")
    lines.append("| Path | Size (bytes) | Type | Max Entropy | Packed (>7.0) | SHA-256 |")
    lines.append("|---|---:|---|---:|---|---|")
    for r in file_records:
        packed_flag = "YES" if r["max_entropy"] > 7.0 else "No"
        lines.append(
            f"| `{r['rel']}` | {r['size']:,} | {r['type']} | {r['max_entropy']:.4f} | {packed_flag} | `{r['sha256']}` |"
        )
    lines.append("")

    # Section 3: Non-Binary Config / Script / Text Files
    lines.append("## 3. Non-Binary Config, Script, and Text Files")
    lines.append("")
    for tr in text_records:
        lines.append(f"### `{tr['rel']}` ({tr['size']:,} bytes)")
        lines.append(f"- **SHA-256:** `{tr['sha256']}`")
        if tr["urls"]:
            lines.append(f"- **URLs found ({len(tr['urls'])}):** " + ", ".join(f"`{u}`" for u in tr["urls"][:25]))
        if tr["cmds"]:
            lines.append(f"- **Command/Script keywords:** " + ", ".join(f"`{c}`" for c in tr["cmds"]))
        if tr["size"] <= 16384:
            lang = "json" if tr["rel"].endswith(".json") else "xml" if tr["rel"].endswith(".xml") else "text"
            lines.append(f"```{lang}")
            lines.append(tr["text"].rstrip("\r\n"))
            lines.append("```")
        else:
            lines.append(f"- *(Large text/XML documentation file: {tr['size']:,} bytes — full dump omitted; URLs scanned above.)*")
        lines.append("")

    # Also check Velocity.7z if present
    for r in file_records:
        if r["rel"].endswith(".7z"):
            lines.append(f"### Archive Note: `{r['rel']}`")
            lines.append(f"- **Size:** {r['size']:,} bytes | **Whole Entropy:** {r['whole_entropy']:.4f} | **SHA-256:** `{r['sha256']}`")
            lines.append("")

    # Section 4: Detailed PE Analysis
    lines.append("## 4. Detailed PE Binary Analysis (`.exe`, `.dll`, `.bin`)")
    lines.append("")
    for rec in pe_records:
        pe = rec["pe"]
        lines.append(f"### `{rec['rel']}`")
        lines.append(f"- **Size:** {rec['size']:,} bytes")
        lines.append(f"- **SHA-256:** `{rec['sha256']}`")
        if not pe or not pe["is_pe"]:
            lines.append("- **Status:** Not a valid PE file.")
            lines.append("")
            continue
        if pe.get("parse_error"):
            lines.append(f"- **Parse Warning (fallback used):** `{pe['parse_error']}`")
        lines.append(f"- **Architecture:** `{pe['arch']}`")
        lines.append(f"- **.NET Assembly:** `{'Yes' if pe['is_dotnet'] else 'No'}`" + (f" (markers: {', '.join(pe['dotnet_markers'])})" if pe["dotnet_markers"] else ""))
        lines.append(f"- **.NET Single-File Bundle:** `{'Yes' if pe['is_single_file_bundle'] else 'No'}`")
        lines.append(f"- **Whole-File Entropy:** `{rec['whole_entropy']:.4f}` {'**(FLAGGED > 7.0: potentially packed/encrypted)**' if rec['whole_entropy'] > 7.0 else ''}")
        lines.append(f"- **Max Entropy:** `{rec['max_entropy']:.4f}` {'**(FLAGGED > 7.0)**' if rec['max_entropy'] > 7.0 else ''}")
        if pe["overlay_size"] > 0:
            lines.append(f"- **Overlay:** `{pe['overlay_size']:,}` bytes starting at offset `0x{pe['overlay_offset']:x}`")
        else:
            lines.append("- **Overlay:** None")

        lines.append(f"- **TLS Directory / Callbacks:** `{'Present' if pe['has_tls'] else 'None'}`" + (f" (callbacks: {', '.join(pe['tls_callbacks'])})" if pe["tls_callbacks"] else ""))
        if pe["embedded_pes"]:
            offs = ", ".join(f"0x{e['offset']:x}" for e in pe["embedded_pes"][:20])
            lines.append(f"- **Embedded PE Headers (`MZ` + `PE\\0\\0`):** {len(pe['embedded_pes'])} found at {offs}")
        else:
            lines.append("- **Embedded PE Headers (`MZ` + `PE\\0\\0`):** None")

        if pe["packer_flags"]:
            lines.append("- **Packer Section Flags:** " + "; ".join(pe["packer_flags"]))

        lines.append("")
        lines.append("#### Sections")
        lines.append("| Name | VirtualAddr | VirtualSize | RawSize | Entropy | Flag |")
        lines.append("|---|---:|---:|---:|---:|---|")
        for s in pe["sections"]:
            flag = "HIGH (>7.0)" if s["entropy"] > 7.0 else ""
            lines.append(f"| `{s['name']}` | `0x{s['vaddr']:x}` | `0x{s['vsize']:x}` | {s['raw_size']:,} | {s['entropy']:.4f} | {flag} |")
        lines.append("")

        lines.append("#### Imported DLLs & Notable Categorized APIs")
        if pe["imports"]:
            lines.append("- **All Imported DLLs:** " + ", ".join(f"`{d}` ({len(fs)})" for d, fs in pe["imports"].items()))
            if rec["grouped_imports"]:
                for cat, apis in rec["grouped_imports"].items():
                    lines.append(f"- **{cat}:** " + ", ".join(f"`{a}`" for a in apis))
            else:
                lines.append("- **Notable Security-Relevant APIs:** None matched in Networking/Injection/Persistence/Anti-Debug groups.")
        else:
            lines.append("- **Imported DLLs:** None (or obfuscated/packed/pure .NET metadata).")
        lines.append("")

        lines.append("#### Exports")
        if pe["exports"]:
            lines.append("- " + ", ".join(f"`{e}`" for e in pe["exports"][:100]))
            if len(pe["exports"]) > 100:
                lines.append(f"- *(+{len(pe['exports']) - 100} more exports truncated)*")
        else:
            lines.append("- None")
        lines.append("")

        lines.append(f"#### High-Signal Strings (from {rec['total_strings']:,} extracted ASCII/UTF-16LE strings)")
        if rec["high_strings"]:
            for cat, vals in rec["high_strings"].items():
                lines.append(f"- **{cat} ({len(vals)}):**")
                for v in vals:
                    lines.append(f"  - `{v}`")
        else:
            lines.append("- None matched high-signal patterns.")
        lines.append("")

    REPORT_PATH.write_text("\n".join(lines), encoding="utf-8")
    print(f"Wrote report to {REPORT_PATH} ({len(file_records)} files, {len(pe_records)} PE files).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
