#!/usr/bin/env python3
"""
Phase 6 Static Internals Analyzer for Velocity/Bin/RobloxPlayerExecutor.so.
Extracts:
  1. GetModuleHandleA/W(NULL) & gs:[0x60] PEB base-address rebasing calls and
     every constant RVA offset added to RobloxPlayerBeta.exe's base (including
     all .CRT$XCU dynamic initializers at 0x180001080..0x18000155d and leaf
     alias copies at 0x180001560..0x1800016ae).
  2. RIP-relative string xrefs to Roblox engine, TaskScheduler, Luau, Identity,
     Capabilities, and executor API strings.
  3. Cross-reference table mapping every unique Roblox RVA to its global pointer
     and calling functions inside RobloxPlayerExecutor.so.
"""

from __future__ import annotations

import json
import re
import struct
from pathlib import Path
from typing import Any

import capstone
import pefile

ROOT = Path(__file__).resolve().parent
SO_PATH = ROOT / "Velocity" / "Bin" / "RobloxPlayerExecutor.so"
OUT_JSON = ROOT / "reports" / "phase6_so_scan.json"

TARGET_KEYWORDS = [
    "waitinghybridscriptsjob",
    "scriptcontext",
    "datamodel",
    "taskscheduler",
    "renderjob",
    "prerenderjob",
    "runservice",
    "heartbeat",
    "localscript",
    "modulescript",
    "coregui",
    "robloxplayerbeta",
    "setworkspacefolder",
    "getgenv",
    "hookmetamethod",
    "getscriptbytecode",
    "identity",
    "capabilities",
    "luau",
    "bytecode",
    "uoqcys",
    "spawn",
]


def parse_pdata_functions(pe: pefile.PE, image_base: int) -> list[tuple[int, int]]:
    funcs: list[tuple[int, int]] = []
    for s in pe.sections:
        if s.Name.rstrip(b"\x00") == b".pdata":
            raw = s.get_data()
            for off in range(0, len(raw) - 11, 12):
                begin_rva, end_rva, _ = struct.unpack_from("<III", raw, off)
                if begin_rva == 0 or end_rva <= begin_rva:
                    continue
                funcs.append((image_base + begin_rva, image_base + end_rva))
            break
    funcs.sort()
    return funcs


def fmt_insn(ins: capstone.CsInsn) -> str:
    return f"{ins.mnemonic} {ins.op_str}"


def extract_rebased_globals(
    md: capstone.Cs,
    text_data: bytes,
    text_va: int,
    gmh_a_iat: int,
) -> tuple[dict[int, tuple[int, int]], list[tuple[int, int, int]]]:
    """Extract GetModuleHandleA(0)+RVA initializers and leaf alias copies."""
    direct: dict[int, tuple[int, int]] = {}
    for off in range(0x180001080 - text_va, 0x180001560 - text_va, 0x20):
        insns = list(md.disasm(text_data[off : off + 0x20], text_va + off))
        saw_gmh = False
        rva = 0
        g_va = None
        for ins in insns:
            if ins.mnemonic == "call" and ins.operands[0].type == capstone.x86.X86_OP_MEM:
                if ins.address + ins.size + ins.operands[0].mem.disp == gmh_a_iat:
                    saw_gmh = True
            if (
                saw_gmh
                and ins.mnemonic == "add"
                and ins.operands[0].reg == capstone.x86.X86_REG_RAX
                and ins.operands[1].type == capstone.x86.X86_OP_IMM
            ):
                rva = ins.operands[1].imm
            if (
                saw_gmh
                and ins.mnemonic == "mov"
                and ins.operands[0].type == capstone.x86.X86_OP_MEM
                and ins.operands[0].mem.base == capstone.x86.X86_REG_RIP
            ):
                g_va = ins.address + ins.size + ins.operands[0].mem.disp
        if saw_gmh and g_va is not None:
            direct[g_va] = (rva, text_va + off)

    aliases: list[tuple[int, int, int]] = []
    off = 0x180001560 - text_va
    end_off = 0x1800016B0 - text_va
    cur_src: int | None = None
    while off < end_off:
        insns = list(md.disasm(text_data[off : min(off + 32, end_off)], text_va + off))
        if not insns:
            off += 1
            continue
        for ins in insns:
            if ins.mnemonic == "int3":
                off = (ins.address - text_va) + 1
                cur_src = None
                break
            if ins.mnemonic == "mov":
                if ins.operands[1].type == capstone.x86.X86_OP_MEM and ins.operands[1].mem.base == capstone.x86.X86_REG_RIP:
                    cur_src = ins.address + ins.size + ins.operands[1].mem.disp
                elif (
                    ins.operands[0].type == capstone.x86.X86_OP_MEM
                    and ins.operands[0].mem.base == capstone.x86.X86_REG_RIP
                    and cur_src is not None
                ):
                    dst = ins.address + ins.size + ins.operands[0].mem.disp
                    aliases.append((ins.address, cur_src, dst))
                    cur_src = None
            elif ins.mnemonic == "ret":
                cur_src = None
            off = (ins.address + ins.size) - text_va
    return direct, aliases


def main() -> None:
    so_bytes = SO_PATH.read_bytes()
    pe = pefile.PE(data=so_bytes, fast_load=False)
    image_base = pe.OPTIONAL_HEADER.ImageBase

    gmh_iats: dict[int, str] = {}
    gmh_a_iat = 0
    if hasattr(pe, "DIRECTORY_ENTRY_IMPORT"):
        for entry in pe.DIRECTORY_ENTRY_IMPORT:
            dll = entry.dll.decode("ascii", errors="replace")
            for imp in entry.imports:
                name = imp.name.decode("ascii", errors="replace") if imp.name else f"ord_{imp.ordinal}"
                if name in ("GetModuleHandleA", "GetModuleHandleW", "GetModuleHandleExA", "GetModuleHandleExW"):
                    gmh_iats[imp.address] = f"{dll}!{name}"
                    if name == "GetModuleHandleA":
                        gmh_a_iat = imp.address

    funcs = parse_pdata_functions(pe, image_base)
    text_sec = next(s for s in pe.sections if s.Name.rstrip(b"\x00") == b".text")
    text_va = image_base + text_sec.VirtualAddress
    text_data = text_sec.get_data()

    str_hits: dict[int, str] = {}
    for s in pe.sections:
        sname = s.Name.rstrip(b"\x00").decode("ascii", errors="replace")
        if sname in (".rdata", ".data"):
            s_va = image_base + s.VirtualAddress
            s_raw = s.get_data()
            for m in re.finditer(rb"[\x20-\x7e]{4,}", s_raw):
                txt = m.group().decode("ascii", errors="ignore")
                if any(kw in txt.lower() for kw in TARGET_KEYWORDS):
                    str_hits[s_va + m.start()] = txt
            for m in re.finditer(rb"(?:[\x20-\x7e]\x00){4,}", s_raw):
                txt = m.group().decode("utf-16-le", errors="ignore")
                if any(kw in txt.lower() for kw in TARGET_KEYWORDS):
                    str_hits[s_va + m.start()] = f"[U16] {txt}"

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = True

    direct_globals, aliases = extract_rebased_globals(md, text_data, text_va, gmh_a_iat)
    all_globals: dict[int, int] = {g: rva for g, (rva, _) in direct_globals.items()}
    for _, src, dst in aliases:
        if src in all_globals:
            all_globals[dst] = all_globals[src]

    gmh_callsites: list[dict[str, Any]] = []
    peb_reads: list[dict[str, Any]] = []
    string_xrefs: list[dict[str, Any]] = []
    func_strs: dict[int, list[str]] = {}

    for f_start, f_end in funcs:
        if f_start < text_va or f_start >= text_va + len(text_data):
            continue
        insns = list(md.disasm(text_data[f_start - text_va : min(f_end - text_va, len(text_data))], f_start))
        for ins in insns:
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                    target = ins.address + ins.size + op.mem.disp
                    if target in gmh_iats and ins.mnemonic in ("call", "jmp"):
                        gmh_callsites.append(
                            {
                                "func_start": f"0x{f_start:x}",
                                "call_addr": f"0x{ins.address:x}",
                                "api": gmh_iats[target],
                            }
                        )
                    if target in str_hits:
                        func_strs.setdefault(f_start, []).append(str_hits[target])
                        string_xrefs.append(
                            {
                                "func_start": f"0x{f_start:x}",
                                "insn_addr": f"0x{ins.address:x}",
                                "insn": fmt_insn(ins),
                                "str_va": f"0x{target:x}",
                                "string": str_hits[target],
                            }
                        )
                if op.type == capstone.x86.X86_OP_MEM and op.mem.segment == capstone.x86.X86_REG_GS and op.mem.disp == 0x60:
                    peb_reads.append(
                        {
                            "func_start": f"0x{f_start:x}",
                            "insn_addr": f"0x{ins.address:x}",
                            "insn": fmt_insn(ins),
                        }
                    )

    rva_xrefs: dict[int, list[dict[str, Any]]] = {rva: [] for rva in set(all_globals.values())}
    for f_start, f_end in funcs:
        if f_start < 0x180001800 or f_start >= text_va + len(text_data):
            continue
        insns = list(md.disasm(text_data[f_start - text_va : min(f_end - text_va, len(text_data))], f_start))
        for ins in insns:
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                    t = ins.address + ins.size + op.mem.disp
                    if t in all_globals:
                        rva = all_globals[t]
                        rva_xrefs[rva].append(
                            {
                                "func_start": f"0x{f_start:x}",
                                "insn_addr": f"0x{ins.address:x}",
                                "insn": fmt_insn(ins),
                                "global_va": f"0x{t:x}",
                                "func_strings": func_strs.get(f_start, [])[:4],
                            }
                        )

    rva_table = []
    for rva in sorted(rva_xrefs):
        g_list = sorted(hex(g) for g, v in all_globals.items() if v == rva)
        rva_table.append(
            {
                "rva": f"0x{rva:x}",
                "globals": g_list,
                "xref_count": len(rva_xrefs[rva]),
                "xrefs": rva_xrefs[rva],
            }
        )

    out = {
        "image_base": f"0x{image_base:x}",
        "pdata_functions": len(funcs),
        "gmh_callsites_count": len(gmh_callsites),
        "peb_reads": peb_reads,
        "unique_rvas_count": len(rva_table),
        "rva_table": rva_table,
        "string_xrefs_count": len(string_xrefs),
        "string_xrefs": string_xrefs,
    }
    OUT_JSON.write_text(json.dumps(out, indent=2), encoding="utf-8")

    print(f"[*] Parsed {len(funcs)} .pdata functions | {len(gmh_callsites)} GetModuleHandle callsites | {len(peb_reads)} PEB gs:[0x60] reads")
    print(f"[*] Unique rebased RobloxPlayerBeta.exe RVAs: {len(rva_table)} | String xrefs: {len(string_xrefs)}")
    for row in rva_table:
        sample_funcs = sorted({x["func_start"] for x in row["xrefs"]})[:4]
        print(f"    {row['rva']:>10s} | globals={row['globals']} | refs={row['xref_count']:3d} | funcs={sample_funcs}")


if __name__ == "__main__":
    main()
