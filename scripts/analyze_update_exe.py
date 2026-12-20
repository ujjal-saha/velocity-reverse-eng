from pathlib import Path
import re
import struct

import capstone


ROOT = Path(__file__).resolve().parent
OLD_STRINGS = ROOT / "decompiled" / "erto3e4r_ram_strings.txt"
NEW_STRINGS = ROOT / "decompiled" / "erto3e4r_update_ram_strings.txt"
DISASM = ROOT / "decompiled" / "erto3e4r_update_ram_disasm.asm"
RAM = ROOT / "ram_dump_update" / "erto_unpacked"
SO_PATH = ROOT / "update" / "RobloxPlayerExecutor.so"


def parse_strings(path: Path) -> set[tuple[str, str]]:
    text = path.read_text(encoding="utf-8", errors="ignore")
    out: set[tuple[str, str]] = set()
    for match in re.finditer(r"^\[[^\]]+ \| ([^\]]+)\] (.*)$", text, re.M):
        source, value = match.groups()
        if "0000000140" in source:
            out.add((source, value))
    return out


def main() -> None:
    old_strings = parse_strings(OLD_STRINGS)
    new_strings = parse_strings(NEW_STRINGS)
    old_values = {value for _, value in old_strings}
    new_only = {value for _, value in new_strings if value not in old_values}

    domain_re = re.compile(r"(?:https?|wss?|ftp)://([a-z0-9.-]+\.[a-z]{2,})", re.I)
    registry_re = re.compile(r"((?:HKCU|HKLM|HKEY_)[^ \t\r\n]+|Software\\[^ \t\r\n]+)", re.I)
    file_re = re.compile(r"((?:[A-Za-z]:\\|\\\\\.\\pipe\\|%[A-Za-z_]+%\\)[^ \t\r\n]+)", re.I)

    print("=== NEW UNPACKED TARGETS ===")
    print("domains:", sorted({m for s in new_only for m in domain_re.findall(s)}))
    print("registry:", sorted({m for s in new_only for m in registry_re.findall(s)}))
    print("files:", sorted({m for s in new_only for m in file_re.findall(s)}))

    so = SO_PATH.read_bytes()
    needle = so[:64]
    hits: list[int] = []
    for path in RAM.rglob("*.bin"):
        data = path.read_bytes()
        pos = data.find(needle)
        if pos >= 0:
            base = int(path.stem.split("_")[1], 16)
            if 0x140000000 <= base < 0x150000000:
                hits.append(base + pos)
    print("=== EMBEDDED SO VA ===")
    print([hex(v) for v in sorted(set(hits))])

    lines = DISASM.read_text(encoding="utf-8", errors="ignore").splitlines()
    insns = []
    for line in lines:
        match = re.match(r"0x([0-9a-f]+):\s+([a-z]+)\s+(.*)", line, re.I)
        if match:
            insns.append((int(match.group(1), 16), match.group(2), match.group(3)))

    print("=== LICENSE FUNCTION FIRST 30 ===")
    license_insns = [(a, m, o) for a, m, o in insns if 0x140004770 <= a]
    for addr, mnemonic, op in license_insns[:30]:
        print(f"0x{addr:x}: {mnemonic} {op}")

    print("=== CALLER 30 AROUND 0x140019ed2 ===")
    call_addr = 0x140019ed2
    call_index = next(i for i, (a, _, _) in enumerate(insns) if a == call_addr)
    for addr, mnemonic, op in insns[call_index - 15 : call_index + 15]:
        print(f"0x{addr:x}: {mnemonic} {op}")

    print("=== AUTH STATUS GLOBAL CANDIDATE ===")
    text_file = RAM / "erto_0000000140001000_40000_IMAGE_RX.bin"
    data = text_file.read_bytes()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = True
    for ins in md.disasm(data, 0x140001000):
        if 0x140006ded <= ins.address <= 0x1400074e3:
            if ins.mnemonic == "mov" and ins.operands[0].type == capstone.x86.X86_OP_MEM:
                mem = ins.operands[0].mem
                if mem.base == capstone.x86.X86_REG_RIP:
                    target = ins.address + ins.size + mem.disp
                    if target >= 0x140365000 and target < 0x140366000:
                        print(hex(ins.address), fmt_insn(ins), hex(target))


def fmt_insn(ins: capstone.CsInsn) -> str:
    return f"{ins.mnemonic} {ins.op_str}"


if __name__ == "__main__":
    main()
