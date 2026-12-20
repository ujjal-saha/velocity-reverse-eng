from pathlib import Path
import re
import struct

import capstone
import pefile


ROOT = Path(__file__).resolve().parent
SO_PATH = ROOT / "update" / "RobloxPlayerExecutor.so"
OLD_SO_PATH = ROOT / "Velocity" / "Bin" / "RobloxPlayerExecutor.so"


def parse_pdata_functions(pe: pefile.PE, image_base: int) -> list[tuple[int, int]]:
    funcs: list[tuple[int, int]] = []
    for sec in pe.sections:
        if sec.Name.rstrip(b"\x00") == b".pdata":
            raw = sec.get_data()
            for off in range(0, len(raw) - 11, 12):
                begin_rva, end_rva, _ = struct.unpack_from("<III", raw, off)
                if begin_rva and end_rva > begin_rva:
                    funcs.append((image_base + begin_rva, image_base + end_rva))
            break
    return sorted(funcs)


def va_to_raw(pe: pefile.PE, va: int) -> int | None:
    for sec in pe.sections:
        start = pe.OPTIONAL_HEADER.ImageBase + sec.VirtualAddress
        if start <= va < start + sec.Misc_VirtualSize:
            return sec.PointerToRawData + va - start
    return None


def extract_strings(data: bytes) -> tuple[dict[int, str], dict[int, str]]:
    ascii_strings: dict[int, str] = {}
    utf16_strings: dict[int, str] = {}
    for match in re.finditer(rb"[\x20-\x7e]{5,}", data):
        ascii_strings[match.start()] = match.group().decode("ascii", "ignore")
    for match in re.finditer(rb"(?:[\x20-\x7e]\x00){5,}", data):
        utf16_strings[match.start()] = match.group().decode("utf-16-le", "ignore")
    return ascii_strings, utf16_strings


def fmt_insn(ins: capstone.CsInsn) -> str:
    return f"{ins.mnemonic} {ins.op_str}"


def main() -> None:
    so_bytes = SO_PATH.read_bytes()
    pe = pefile.PE(data=so_bytes, fast_load=False)
    image_base = pe.OPTIONAL_HEADER.ImageBase
    text_sec = next(s for s in pe.sections if s.Name.rstrip(b"\x00") == b".text")
    text_va = image_base + text_sec.VirtualAddress
    text_data = text_sec.get_data()
    funcs = parse_pdata_functions(pe, image_base)
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = True

    iat: dict[int, str] = {}
    for entry in pe.DIRECTORY_ENTRY_IMPORT:
        dll = entry.dll.decode("ascii", "replace")
        for imp in entry.imports:
            name = imp.name.decode("ascii", "replace") if imp.name else f"ord_{imp.ordinal}"
            iat[imp.address] = f"{dll}!{name}"

    string_hits: dict[int, str] = {}
    for sec in pe.sections:
        if sec.Name.rstrip(b"\x00") not in (b".rdata", b".data"):
            continue
        sec_va = image_base + sec.VirtualAddress
        raw = sec.get_data()
        ascii_strings, utf16_strings = extract_strings(raw)
        for off, value in ascii_strings.items():
            if any(key in value.lower() for key in ("software\\velocity", "licensekey", "velocity key system")):
                string_hits[sec_va + off] = value
        for off, value in utf16_strings.items():
            if any(key in value.lower() for key in ("software\\velocity", "licensekey", "velocity key system")):
                string_hits[sec_va + off] = value

    candidate_funcs: dict[int, list[tuple[int, str]]] = {}
    registry_calls: dict[int, list[tuple[int, str]]] = {}
    for func_start, func_end in funcs:
        if func_start < text_va or func_start >= text_va + len(text_data):
            continue
        insns = list(md.disasm(text_data[func_start - text_va : min(func_end - text_va, len(text_data))], func_start))
        for ins in insns:
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                    target = ins.address + ins.size + op.mem.disp
                    if target in string_hits:
                        candidate_funcs.setdefault(func_start, []).append((ins.address, string_hits[target]))
                    if target in iat and ins.mnemonic in ("call", "jmp"):
                        if iat[target].split("!", 1)[1].startswith("Reg"):
                            registry_calls.setdefault(func_start, []).append((ins.address, iat[target]))

    print("=== UPDATED .SO LICENSE FUNCTION CANDIDATES ===")
    for func_start, hits in sorted(candidate_funcs.items()):
        if func_start not in registry_calls:
            continue
        print(f"VA=0x{func_start:x} raw=0x{va_to_raw(pe, func_start):x}")
        print("  strings:", hits)
        print("  registry:", registry_calls[func_start])

    for func_start in sorted(candidate_funcs):
        if func_start not in registry_calls:
            continue
        callsites: list[tuple[int, int]] = []
        for caller_start, caller_end in funcs:
            if caller_start < text_va or caller_start >= text_va + len(text_data):
                continue
            insns = list(md.disasm(text_data[caller_start - text_va : min(caller_end - text_va, len(text_data))], caller_start))
            for ins in insns:
                if ins.mnemonic == "call" and ins.operands[0].type == capstone.x86.X86_OP_IMM and ins.operands[0].imm == func_start:
                    callsites.append((caller_start, ins.address))
        print(f"CALLSITES FOR 0x{func_start:x}: {[(hex(a), hex(b)) for a,b in callsites]}")

        refs: list[tuple[int, int, str]] = []
        for caller_start, caller_end in funcs:
            if caller_start < text_va or caller_start >= text_va + len(text_data):
                continue
            insns = list(md.disasm(text_data[caller_start - text_va : min(caller_end - text_va, len(text_data))], caller_start))
            for ins in insns:
                for op in ins.operands:
                    target = None
                    if op.type == capstone.x86.X86_OP_IMM:
                        target = op.imm
                    elif op.type == capstone.x86.X86_OP_MEM and op.mem.base == capstone.x86.X86_REG_RIP:
                        target = ins.address + ins.size + op.mem.disp
                    if target == func_start:
                        refs.append((caller_start, ins.address, fmt_insn(ins)))
        print(f"REFERENCES FOR 0x{func_start:x}: {[(hex(a), hex(b), c) for a,b,c in refs]}")
        if refs:
            ref_addr = refs[0][1]
            start = max(func_start, text_va)
            func_insns = list(md.disasm(text_data[start - text_va : min(func_start + 0x400 - text_va, len(text_data))], start))
            print("  function first 25:")
            for ins in func_insns[:25]:
                print(f"    0x{ins.address:x}: {fmt_insn(ins)}")
            call_start = ref_addr - 0x50
            call_end = ref_addr + 0x60
            call_insns = list(md.disasm(text_data[call_start - text_va : call_end - text_va], call_start))
            print("  20 instructions around reference:")
            for ins in call_insns:
                if abs(ins.address - ref_addr) <= 0x50:
                    print(f"    0x{ins.address:x}: {fmt_insn(ins)}")
        call_addr = 0x1801705da
        call_insns = list(md.disasm(text_data[call_addr - text_va - 0x80 : call_addr - text_va + 0x80], call_addr - 0x80))
        print("  20 instructions around auth call:")
        call_index = next(i for i, ins in enumerate(call_insns) if ins.address == call_addr)
        for ins in call_insns[call_index - 10 : call_index + 10]:
            print(f"    0x{ins.address:x}: {fmt_insn(ins)}")

    print("=== UPDATED .SO ENDPOINT STRING AUDIT ===")
    old_ascii, _ = extract_strings(OLD_SO_PATH.read_bytes())
    new_ascii, _ = extract_strings(so_bytes)
    old_set = set(old_ascii.values())
    new_set = set(new_ascii.values())
    endpoint = re.compile(r"(?:https?|wss?|ftp)://|(?:HKCU|HKLM|HKEY_)|Software\\|[/\\]api[/\\]|[A-Za-z]:\\\\|\\\\\\\\")
    print("new-only:", sorted(s for s in new_set - old_set if endpoint.search(s)))
    print("removed:", sorted(s for s in old_set - new_set if endpoint.search(s)))


if __name__ == "__main__":
    main()
