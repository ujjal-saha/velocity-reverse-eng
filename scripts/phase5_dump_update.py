#!/usr/bin/env python3
"""
Phase 5 Live Dynamic Test & RAM Dump for Velocity/Bin/erto3e4rortoergn.exe.
Runs in an authorized test environment against a decoy notepad.exe copied as
RobloxPlayerBeta.exe, captures filesystem/registry diffs, network/process
activity, and live virtual memory dumps, then extracts newly decrypted strings
and disassembles unpacked code sections with Capstone.
"""

from __future__ import annotations

import ctypes
import ctypes.wintypes as wt
import hashlib
import json
import os
import re
import shutil
import subprocess
import tempfile
import threading
import time
import winreg
from dataclasses import dataclass, asdict
from pathlib import Path
from typing import Any

import capstone
import pefile
import psutil

ROOT = Path(__file__).resolve().parent
BIN_DIR = ROOT / "update"
TARGET_EXE = BIN_DIR / "erto3e4rortoergn.exe"
RAM_DUMP_DIR = ROOT / "ram_dump_update"
DECOMPILED_DIR = ROOT / "decompiled"
STRINGS_OUT = DECOMPILED_DIR / "erto3e4r_update_ram_strings.txt"
DISASM_OUT = DECOMPILED_DIR / "erto3e4r_update_ram_disasm.asm"
JSON_OUT = ROOT / "reports" / "phase5_update_results.json"

RUN_TIMEOUT_SEC = 10.0
POLL_INTERVAL_SEC = 0.010

RE_ASCII_5 = re.compile(rb"[\x20-\x7e]{5,}")
RE_UTF16LE_5 = re.compile(rb"(?:[\x20-\x7e]\x00){5,}")

# Windows API constants
PROCESS_QUERY_INFORMATION = 0x0400
PROCESS_VM_READ = 0x0010
MEM_COMMIT = 0x1000
PAGE_GUARD = 0x100
PAGE_NOACCESS = 0x01
CREATE_SUSPENDED = 0x00000004
CREATE_NO_WINDOW = 0x08000000
STARTF_USESTDHANDLES = 0x00000100
HANDLE_FLAG_INHERIT = 0x00000001
INFINITE = 0xFFFFFFFF

READABLE_PROTECTS = {
    0x02,  # PAGE_READONLY
    0x04,  # PAGE_READWRITE
    0x08,  # PAGE_WRITECOPY
    0x20,  # PAGE_EXECUTE_READ
    0x40,  # PAGE_EXECUTE_READWRITE
    0x80,  # PAGE_EXECUTE_WRITECOPY
}

PROT_NAMES = {
    0x01: "NOACCESS",
    0x02: "R",
    0x04: "RW",
    0x08: "WC",
    0x10: "X",
    0x20: "RX",
    0x40: "RWX",
    0x80: "XWC",
}

TYPE_NAMES = {
    0x20000: "PRIVATE",
    0x40000: "MAPPED",
    0x1000000: "IMAGE",
}


class MEMORY_BASIC_INFORMATION64(ctypes.Structure):
    _fields_ = [
        ("BaseAddress", ctypes.c_uint64),
        ("AllocationBase", ctypes.c_uint64),
        ("AllocationProtect", wt.DWORD),
        ("__alignment1", wt.DWORD),
        ("RegionSize", ctypes.c_uint64),
        ("State", wt.DWORD),
        ("Protect", wt.DWORD),
        ("Type", wt.DWORD),
        ("__alignment2", wt.DWORD),
    ]


class SECURITY_ATTRIBUTES(ctypes.Structure):
    _fields_ = [
        ("nLength", wt.DWORD),
        ("lpSecurityDescriptor", ctypes.c_void_p),
        ("bInheritHandle", wt.BOOL),
    ]


class STARTUPINFOW(ctypes.Structure):
    _fields_ = [
        ("cb", wt.DWORD),
        ("lpReserved", wt.LPWSTR),
        ("lpDesktop", wt.LPWSTR),
        ("lpTitle", wt.LPWSTR),
        ("dwX", wt.DWORD),
        ("dwY", wt.DWORD),
        ("dwXSize", wt.DWORD),
        ("dwYSize", wt.DWORD),
        ("dwXCountChars", wt.DWORD),
        ("dwYCountChars", wt.DWORD),
        ("dwFillAttribute", wt.DWORD),
        ("dwFlags", wt.DWORD),
        ("wShowWindow", wt.WORD),
        ("cbReserved2", wt.WORD),
        ("lpReserved2", ctypes.c_void_p),
        ("hStdInput", wt.HANDLE),
        ("hStdOutput", wt.HANDLE),
        ("hStdError", wt.HANDLE),
    ]


class PROCESS_INFORMATION(ctypes.Structure):
    _fields_ = [
        ("hProcess", wt.HANDLE),
        ("hThread", wt.HANDLE),
        ("dwProcessId", wt.DWORD),
        ("dwThreadId", wt.DWORD),
    ]


kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
kernel32.OpenProcess.argtypes = [wt.DWORD, wt.BOOL, wt.DWORD]
kernel32.OpenProcess.restype = wt.HANDLE
kernel32.CloseHandle.argtypes = [wt.HANDLE]
kernel32.CloseHandle.restype = wt.BOOL
kernel32.VirtualQueryEx.argtypes = [
    wt.HANDLE,
    ctypes.c_uint64,
    ctypes.POINTER(MEMORY_BASIC_INFORMATION64),
    ctypes.c_size_t,
]
kernel32.VirtualQueryEx.restype = ctypes.c_size_t
kernel32.ReadProcessMemory.argtypes = [
    wt.HANDLE,
    ctypes.c_uint64,
    ctypes.c_void_p,
    ctypes.c_size_t,
    ctypes.POINTER(ctypes.c_size_t),
]
kernel32.ReadProcessMemory.restype = wt.BOOL
kernel32.CreatePipe.argtypes = [
    ctypes.POINTER(wt.HANDLE),
    ctypes.POINTER(wt.HANDLE),
    ctypes.POINTER(SECURITY_ATTRIBUTES),
    wt.DWORD,
]
kernel32.CreatePipe.restype = wt.BOOL
kernel32.SetHandleInformation.argtypes = [wt.HANDLE, wt.DWORD, wt.DWORD]
kernel32.SetHandleInformation.restype = wt.BOOL
kernel32.CreateProcessW.argtypes = [
    wt.LPCWSTR,
    wt.LPWSTR,
    ctypes.c_void_p,
    ctypes.c_void_p,
    wt.BOOL,
    wt.DWORD,
    ctypes.c_void_p,
    wt.LPCWSTR,
    ctypes.POINTER(STARTUPINFOW),
    ctypes.POINTER(PROCESS_INFORMATION),
]
kernel32.CreateProcessW.restype = wt.BOOL
kernel32.ResumeThread.argtypes = [wt.HANDLE]
kernel32.ResumeThread.restype = wt.DWORD
kernel32.GetExitCodeProcess.argtypes = [wt.HANDLE, ctypes.POINTER(wt.DWORD)]
kernel32.GetExitCodeProcess.restype = wt.BOOL
kernel32.TerminateProcess.argtypes = [wt.HANDLE, wt.UINT]
kernel32.TerminateProcess.restype = wt.BOOL
kernel32.ReadFile.argtypes = [
    wt.HANDLE,
    ctypes.c_void_p,
    wt.DWORD,
    ctypes.POINTER(wt.DWORD),
    ctypes.c_void_p,
]
kernel32.ReadFile.restype = wt.BOOL


def fmt_prot(p: int) -> str:
    base = PROT_NAMES.get(p & 0xFF, f"0x{p & 0xFF:x}")
    if p & PAGE_GUARD:
        base += "+GUARD"
    return base


def fmt_type(t: int) -> str:
    return TYPE_NAMES.get(t, f"0x{t:x}")


def snapshot_files(directories: dict[str, Path]) -> dict[str, dict[str, tuple[int, int]]]:
    snap: dict[str, dict[str, tuple[int, int]]] = {}
    for label, root in directories.items():
        entries: dict[str, tuple[int, int]] = {}
        if root.exists():
            for dirpath, _, filenames in os.walk(root):
                for fname in filenames:
                    fpath = Path(dirpath) / fname
                    try:
                        st = fpath.stat()
                        entries[str(fpath)] = (st.st_size, st.st_mtime_ns)
                    except OSError:
                        pass
        snap[label] = entries
    return snap


def diff_files(
    before: dict[str, dict[str, tuple[int, int]]],
    after: dict[str, dict[str, tuple[int, int]]],
) -> dict[str, dict[str, list[str]]]:
    diffs: dict[str, dict[str, list[str]]] = {}
    for label in before:
        b = before[label]
        a = after[label]
        added = sorted(set(a) - set(b))
        removed = sorted(set(b) - set(a))
        modified = sorted(k for k in set(a) & set(b) if a[k] != b[k])
        diffs[label] = {"added": added, "removed": removed, "modified": modified}
    return diffs


def snapshot_run_key() -> dict[str, tuple[int, str]]:
    out: dict[str, tuple[int, str]] = {}
    subkey = r"Software\Microsoft\Windows\CurrentVersion\Run"
    try:
        with winreg.OpenKey(winreg.HKEY_CURRENT_USER, subkey, 0, winreg.KEY_READ) as k:
            idx = 0
            while True:
                try:
                    name, val, vtype = winreg.EnumValue(k, idx)
                    out[name] = (vtype, repr(val))
                    idx += 1
                except OSError:
                    break
    except OSError:
        pass
    return out


def diff_run_key(before: dict[str, tuple[int, str]], after: dict[str, tuple[int, str]]) -> dict[str, Any]:
    return {
        "added": {k: after[k] for k in sorted(set(after) - set(before))},
        "removed": {k: before[k] for k in sorted(set(before) - set(after))},
        "modified": {
            k: {"before": before[k], "after": after[k]}
            for k in sorted(set(before) & set(after))
            if before[k] != after[k]
        },
    }


def query_regions(h_proc: int) -> list[dict[str, Any]]:
    regions: list[dict[str, Any]] = []
    addr = 0
    mbi = MEMORY_BASIC_INFORMATION64()
    max_addr = 0x7FFFFFFFFFFF
    while addr < max_addr:
        ret = kernel32.VirtualQueryEx(h_proc, addr, ctypes.byref(mbi), ctypes.sizeof(mbi))
        if ret == 0:
            break
        if mbi.State == MEM_COMMIT:
            regions.append(
                {
                    "base": int(mbi.BaseAddress),
                    "alloc_base": int(mbi.AllocationBase),
                    "size": int(mbi.RegionSize),
                    "protect": int(mbi.Protect),
                    "protect_str": fmt_prot(int(mbi.Protect)),
                    "type": int(mbi.Type),
                    "type_str": fmt_type(int(mbi.Type)),
                }
            )
        nxt = int(mbi.BaseAddress) + int(mbi.RegionSize)
        if nxt <= addr:
            break
        addr = nxt
    return regions


def read_memory(h_proc: int, base: int, size: int) -> bytes | None:
    if size <= 0 or size > 256 * 1024 * 1024:
        return None
    buf = (ctypes.c_ubyte * size)()
    read = ctypes.c_size_t(0)
    ok = kernel32.ReadProcessMemory(h_proc, base, buf, size, ctypes.byref(read))
    if not ok and read.value == 0:
        return None
    return bytes(buf[: read.value])


def is_readable_region(reg: dict[str, Any]) -> bool:
    p = reg["protect"]
    if p & (PAGE_GUARD | PAGE_NOACCESS):
        return False
    return (p & 0xFF) in READABLE_PROTECTS


def dump_process_regions(
    h_proc: int,
    out_dir: Path,
    prefix: str,
    only_bases: set[int] | None = None,
    max_region_bytes: int = 32 * 1024 * 1024,
) -> list[dict[str, Any]]:
    out_dir.mkdir(parents=True, exist_ok=True)
    regions = query_regions(h_proc)
    dumped: list[dict[str, Any]] = []
    for reg in regions:
        if only_bases is not None and reg["base"] not in only_bases:
            continue
        if not is_readable_region(reg):
            continue
        if reg["size"] > max_region_bytes:
            continue
        data = read_memory(h_proc, reg["base"], reg["size"])
        if not data:
            continue
        # Skip purely zero regions to keep ram_dump clean while recording metadata
        nonzero = any(data)
        fname = f"{prefix}_{reg['base']:016x}_{reg['size']:x}_{reg['type_str']}_{reg['protect_str']}.bin"
        fpath = out_dir / fname
        if nonzero:
            fpath.write_bytes(data)
        dumped.append(
            {
                "base": f"0x{reg['base']:016x}",
                "alloc_base": f"0x{reg['alloc_base']:016x}",
                "size": reg["size"],
                "protect": reg["protect_str"],
                "type": reg["type_str"],
                "nonzero": nonzero,
                "sha256": hashlib.sha256(data).hexdigest() if nonzero else None,
                "file": str(fpath.relative_to(ROOT)) if nonzero else None,
            }
        )
    return dumped


def extract_strings_set(data: bytes) -> tuple[set[str], set[str]]:
    ascii_set = {m.group().decode("ascii", errors="ignore") for m in RE_ASCII_5.finditer(data)}
    utf16_set = {m.group().decode("utf-16-le", errors="ignore") for m in RE_UTF16LE_5.finditer(data)}
    return ascii_set, utf16_set


def read_pipe_thread(pipe_handle: int, chunks: list[bytes]) -> None:
    buf = (ctypes.c_ubyte * 4096)()
    nread = wt.DWORD(0)
    while True:
        ok = kernel32.ReadFile(pipe_handle, buf, 4096, ctypes.byref(nread), None)
        if not ok or nread.value == 0:
            break
        chunks.append(bytes(buf[: nread.value]))


def launch_suspended_with_pipes(exe: Path, args: str, cwd: Path) -> tuple[PROCESS_INFORMATION, int, int]:
    sa = SECURITY_ATTRIBUTES()
    sa.nLength = ctypes.sizeof(SECURITY_ATTRIBUTES)
    sa.lpSecurityDescriptor = None
    sa.bInheritHandle = True

    out_r, out_w = wt.HANDLE(), wt.HANDLE()
    err_r, err_w = wt.HANDLE(), wt.HANDLE()
    if not kernel32.CreatePipe(ctypes.byref(out_r), ctypes.byref(out_w), ctypes.byref(sa), 0):
        raise ctypes.WinError(ctypes.get_last_error())
    if not kernel32.CreatePipe(ctypes.byref(err_r), ctypes.byref(err_w), ctypes.byref(sa), 0):
        raise ctypes.WinError(ctypes.get_last_error())

    kernel32.SetHandleInformation(out_r, HANDLE_FLAG_INHERIT, 0)
    kernel32.SetHandleInformation(err_r, HANDLE_FLAG_INHERIT, 0)

    si = STARTUPINFOW()
    si.cb = ctypes.sizeof(STARTUPINFOW)
    si.dwFlags = STARTF_USESTDHANDLES
    si.hStdInput = None
    si.hStdOutput = out_w
    si.hStdError = err_w

    pi = PROCESS_INFORMATION()
    cmdline = f'"{exe}" {args}'
    ok = kernel32.CreateProcessW(
        str(exe),
        cmdline,
        None,
        None,
        True,
        CREATE_SUSPENDED | CREATE_NO_WINDOW,
        None,
        str(cwd),
        ctypes.byref(si),
        ctypes.byref(pi),
    )
    kernel32.CloseHandle(out_w)
    kernel32.CloseHandle(err_w)
    if not ok:
        kernel32.CloseHandle(out_r)
        kernel32.CloseHandle(err_r)
        raise ctypes.WinError(ctypes.get_last_error())
    return pi, out_r.value, err_r.value


def main() -> None:
    if not TARGET_EXE.exists():
        raise FileNotFoundError(f"Missing target: {TARGET_EXE}")

    if RAM_DUMP_DIR.exists():
        shutil.rmtree(RAM_DUMP_DIR)
    RAM_DUMP_DIR.mkdir(parents=True, exist_ok=True)
    DECOMPILED_DIR.mkdir(parents=True, exist_ok=True)
    (ROOT / "reports").mkdir(parents=True, exist_ok=True)

    temp_dir = Path(os.environ.get("TEMP", tempfile.gettempdir()))
    appdata_dir = Path(os.environ.get("APPDATA", ""))
    watch_dirs = {
        "Velocity_Bin": BIN_DIR,
        "TEMP": temp_dir,
        "APPDATA": appdata_dir,
    }

    # 1. Before-snapshot (taken before copying decoy so decoy itself is accounted for)
    print("[1/5] Taking before-snapshot of files and Run registry key...")
    files_before = snapshot_files(watch_dirs)
    run_before = snapshot_run_key()

    # 2. Prepare decoy RobloxPlayerBeta.exe from notepad.exe
    decoy_dir = Path(tempfile.mkdtemp(prefix="vel_decoy_"))
    decoy_exe = decoy_dir / "RobloxPlayerBeta.exe"
    shutil.copy2(r"C:\Windows\System32\notepad.exe", decoy_exe)
    print(f"[2/5] Launching decoy target: {decoy_exe}")
    decoy_proc = subprocess.Popen([str(decoy_exe)], cwd=str(decoy_dir))
    decoy_pid = decoy_proc.pid
    time.sleep(0.5)

    # Baseline memory map of decoy before launching erto3e4rortoergn.exe
    h_decoy = kernel32.OpenProcess(PROCESS_QUERY_INFORMATION | PROCESS_VM_READ, False, decoy_pid)
    decoy_baseline_regions: dict[int, tuple[int, int, int]] = {}
    if h_decoy:
        for r in query_regions(h_decoy):
            decoy_baseline_regions[r["base"]] = (r["size"], r["protect"], r["type"])
    print(f"      Decoy PID={decoy_pid}, baseline committed regions={len(decoy_baseline_regions)}")

    # Parse on-disk PE headers of erto3e4rortoergn.exe to detect unpacked code section in RAM
    disk_bytes = TARGET_EXE.read_bytes()
    disk_pe = pefile.PE(data=disk_bytes, fast_load=False)
    disk_image_base = disk_pe.OPTIONAL_HEADER.ImageBase
    disk_sec0 = disk_pe.sections[0]
    disk_sec0_rva = disk_sec0.VirtualAddress
    disk_sec0_raw = disk_sec0.get_data()[:4096]
    disk_sec0_hash = hashlib.sha256(disk_sec0_raw).hexdigest()

    # 3. Launch erto3e4rortoergn.exe <decoy_pid> with CREATE_SUSPENDED, resume & monitor
    print(f"[3/5] Launching {TARGET_EXE.name} {decoy_pid} (CREATE_SUSPENDED -> Resume + 10ms polling)...")
    pi, out_r, err_r = launch_suspended_with_pipes(TARGET_EXE, str(decoy_pid), BIN_DIR)
    target_pid = pi.dwProcessId
    stdout_chunks: list[bytes] = []
    stderr_chunks: list[bytes] = []
    t_out = threading.Thread(target=read_pipe_thread, args=(out_r, stdout_chunks), daemon=True)
    t_err = threading.Thread(target=read_pipe_thread, args=(err_r, stderr_chunks), daemon=True)
    t_out.start()
    t_err.start()

    # Query image base from suspended process (fallback to disk_image_base if ASLR disabled or scan)
    target_ps = psutil.Process(target_pid)
    child_events: list[dict[str, Any]] = []
    seen_children: set[int] = set()
    net_events: list[dict[str, Any]] = []
    seen_conns: set[tuple[Any, ...]] = set()
    dumped_snapshots: dict[str, list[dict[str, Any]]] = {}
    unpacked_detected = False
    terminated_by_timeout = False

    start_ts = time.perf_counter()
    kernel32.ResumeThread(pi.hThread)

    exit_code_dw = wt.DWORD(0)
    STILL_ACTIVE = 259
    last_dump_ts = 0.0

    # Find actual image base once modules load, or detect Section 0 change
    live_image_base: int | None = None

    while True:
        now = time.perf_counter() - start_ts

        # Check exit status
        kernel32.GetExitCodeProcess(pi.hProcess, ctypes.byref(exit_code_dw))
        alive = exit_code_dw.value == STILL_ACTIVE

        # Track children & network connections via psutil
        if alive:
            try:
                for ch in target_ps.children(recursive=True):
                    if ch.pid not in seen_children:
                        seen_children.add(ch.pid)
                        try:
                            cmd = ch.cmdline()
                        except psutil.Error:
                            cmd = []
                        child_events.append(
                            {"t_ms": round(now * 1000, 1), "pid": ch.pid, "name": ch.name(), "cmdline": cmd}
                        )
            except psutil.Error:
                pass

        # Collect network connections for target, children, and decoy
        watch_pids = {target_pid, decoy_pid} | seen_children
        for pid in watch_pids:
            try:
                p = psutil.Process(pid)
                for c in p.net_connections(kind="all"):
                    key = (
                        pid,
                        c.type,
                        str(c.laddr),
                        str(c.raddr),
                        c.status,
                    )
                    if key not in seen_conns:
                        seen_conns.add(key)
                        net_events.append(
                            {
                                "t_ms": round(now * 1000, 1),
                                "pid": pid,
                                "name": p.name(),
                                "proto": "TCP" if c.type == 1 else "UDP",
                                "laddr": f"{c.laddr.ip}:{c.laddr.port}" if c.laddr else "",
                                "raddr": f"{c.raddr.ip}:{c.raddr.port}" if c.raddr else "",
                                "status": c.status,
                            }
                        )
            except psutil.Error:
                pass

        # Locate live image base if not yet known
        if alive and live_image_base is None:
            for r in query_regions(pi.hProcess):
                if r["type"] == 0x1000000 and is_readable_region(r):
                    hdr = read_memory(pi.hProcess, r["base"], 0x400)
                    if hdr and hdr[:2] == b"MZ":
                        try:
                            lpe = pefile.PE(data=hdr, fast_load=True)
                            if lpe.OPTIONAL_HEADER.AddressOfEntryPoint == disk_pe.OPTIONAL_HEADER.AddressOfEntryPoint:
                                live_image_base = r["base"]
                                break
                        except Exception:
                            pass

        # Detect when VMProtect decrypts section 0 in RAM
        if alive and live_image_base is not None and not unpacked_detected:
            sec0_live = read_memory(pi.hProcess, live_image_base + disk_sec0_rva, 4096)
            if sec0_live and hashlib.sha256(sec0_live).hexdigest() != disk_sec0_hash:
                unpacked_detected = True
                print(f"      [+] Detected in-memory decryption of section 0 at t={now*1000:.1f}ms (base=0x{live_image_base:x})")
                # Wait briefly (150ms) so all sections/strings/imports finish unpacking, then dump
                time.sleep(0.15)
                dumped_snapshots["erto_unpacked"] = dump_process_regions(
                    pi.hProcess, RAM_DUMP_DIR / "erto_unpacked", "erto"
                )
                last_dump_ts = time.perf_counter()

        # Fallback periodic dump if still alive and no unpacked snapshot yet or 1.5s elapsed
        if alive and (not dumped_snapshots or (time.perf_counter() - last_dump_ts > 2.0 and "erto_late" not in dumped_snapshots)):
            tag = "erto_early" if "erto_early" not in dumped_snapshots else "erto_late"
            if unpacked_detected and tag == "erto_early":
                pass
            else:
                dumped_snapshots[tag] = dump_process_regions(pi.hProcess, RAM_DUMP_DIR / tag, "erto")
                last_dump_ts = time.perf_counter()

        if not alive:
            print(f"      Target exited at t={now*1000:.1f}ms with exit_code={exit_code_dw.value} (0x{exit_code_dw.value:x})")
            break

        if now >= RUN_TIMEOUT_SEC:
            terminated_by_timeout = True
            print(f"      Target still running at {RUN_TIMEOUT_SEC}s; taking final RAM snapshot before terminating...")
            dumped_snapshots["erto_final"] = dump_process_regions(
                pi.hProcess, RAM_DUMP_DIR / "erto_final", "erto"
            )
            kernel32.TerminateProcess(pi.hProcess, 1)
            time.sleep(0.2)
            kernel32.GetExitCodeProcess(pi.hProcess, ctypes.byref(exit_code_dw))
            break

        time.sleep(POLL_INTERVAL_SEC)

    # Dump any newly allocated/changed memory in decoy RobloxPlayerBeta.exe
    decoy_dumped: list[dict[str, Any]] = []
    if h_decoy:
        decoy_exit = wt.DWORD(0)
        kernel32.GetExitCodeProcess(h_decoy, ctypes.byref(decoy_exit))
        if decoy_exit.value == STILL_ACTIVE:
            after_regions = query_regions(h_decoy)
            changed_bases: set[int] = set()
            for r in after_regions:
                prev = decoy_baseline_regions.get(r["base"])
                if prev is None or prev != (r["size"], r["protect"], r["type"]):
                    changed_bases.add(r["base"])
            if changed_bases:
                decoy_dumped = dump_process_regions(
                    h_decoy, RAM_DUMP_DIR / "decoy_new", "decoy", only_bases=changed_bases
                )
        kernel32.CloseHandle(h_decoy)

    kernel32.CloseHandle(pi.hThread)
    kernel32.CloseHandle(pi.hProcess)
    t_out.join(timeout=1.0)
    t_err.join(timeout=1.0)
    kernel32.CloseHandle(out_r)
    kernel32.CloseHandle(err_r)

    stdout_text = b"".join(stdout_chunks).decode("utf-8", errors="replace")
    stderr_text = b"".join(stderr_chunks).decode("utf-8", errors="replace")

    # 4. Kill decoy and take after-snapshot
    print("[4/5] Killing decoy RobloxPlayerBeta.exe and diffing filesystem & Run registry...")
    decoy_still_alive = decoy_proc.poll() is None
    if decoy_still_alive:
        decoy_proc.terminate()
        try:
            decoy_proc.wait(timeout=3)
        except subprocess.TimeoutExpired:
            decoy_proc.kill()
    shutil.rmtree(decoy_dir, ignore_errors=True)

    files_after = snapshot_files(watch_dirs)
    run_after = snapshot_run_key()
    file_diffs = diff_files(files_before, files_after)
    run_diffs = diff_run_key(run_before, run_after)

    # 5. Extract newly decrypted strings from ram_dump/ vs packed disk file, and disassemble
    print("[5/5] Extracting newly decrypted RAM strings and disassembling unpacked code sections...")
    disk_ascii, disk_utf16 = extract_strings_set(disk_bytes)
    disk_all = disk_ascii | disk_utf16

    # Separate target image + private heap strings from loaded Windows system DLLs
    target_new_strings: dict[str, tuple[str, str]] = {}
    all_new_strings: dict[str, tuple[str, str]] = {}
    for bin_file in sorted(RAM_DUMP_DIR.rglob("*.bin")):
        blob = bin_file.read_bytes()
        rel = str(bin_file.relative_to(RAM_DUMP_DIR))
        is_target_or_priv = ("0000000140" in bin_file.name) or ("PRIVATE" in bin_file.name)
        for m in RE_ASCII_5.finditer(blob):
            s = m.group().decode("ascii", errors="ignore")
            if s not in disk_all:
                if is_target_or_priv and s not in target_new_strings:
                    target_new_strings[s] = ("ASCII", rel)
                if s not in all_new_strings:
                    all_new_strings[s] = ("ASCII", rel)
        for m in RE_UTF16LE_5.finditer(blob):
            s = m.group().decode("utf-16-le", errors="ignore")
            if s not in disk_all:
                if is_target_or_priv and s not in target_new_strings:
                    target_new_strings[s] = ("UTF-16LE", rel)
                if s not in all_new_strings:
                    all_new_strings[s] = ("UTF-16LE", rel)

    # Save strings report
    with STRINGS_OUT.open("w", encoding="utf-8") as f:
        f.write(f"# Newly Decrypted RAM Strings (len >= 5) absent from disk {TARGET_EXE.name}\n")
        f.write(f"# Target image (0x140000000+) & private heap unique strings: {len(target_new_strings)}\n")
        f.write(f"# Total unique new strings across all dumped regions: {len(all_new_strings)}\n\n")
        f.write("=== SECTION A: TARGET IMAGE (0x140000000+) & PRIVATE HEAP STRINGS ===\n")
        for s, (enc, src) in target_new_strings.items():
            f.write(f"[{enc} | {src}] {s}\n")
        f.write("\n=== SECTION B: REMAINING MAPPED/SYSTEM MODULE STRINGS ===\n")
        for s, (enc, src) in all_new_strings.items():
            if s not in target_new_strings:
                f.write(f"[{enc} | {src}] {s}\n")

    # Disassemble cleanly unpacked code sections using Capstone (scanning across data/padding gaps)
    best_snapshot_dir = (
        RAM_DUMP_DIR / "erto_unpacked"
        if (RAM_DUMP_DIR / "erto_unpacked").exists()
        else (RAM_DUMP_DIR / "erto_final" if (RAM_DUMP_DIR / "erto_final").exists() else RAM_DUMP_DIR / "erto_early")
    )
    disasm_summary: list[dict[str, Any]] = []
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = False

    with DISASM_OUT.open("w", encoding="utf-8") as df:
        df.write(f"; Capstone x64 disassembly of unpacked RAM code regions from {best_snapshot_dir.name}\n\n")
        if best_snapshot_dir.exists():
            for bin_file in sorted(best_snapshot_dir.glob("*.bin")):
                parts = bin_file.stem.split("_")
                if len(parts) < 5:
                    continue
                base_addr = int(parts[1], 16)
                reg_type = parts[3]
                reg_prot = parts[4]
                if "X" not in reg_prot or reg_type not in ("IMAGE", "PRIVATE"):
                    continue
                is_target_image = (
                    live_image_base is not None
                    and abs(base_addr - live_image_base) < disk_pe.OPTIONAL_HEADER.SizeOfImage
                )
                if not is_target_image and reg_type != "PRIVATE":
                    continue
                raw = bin_file.read_bytes()
                is_main_code_sec = (
                    live_image_base is not None and base_addr == live_image_base + disk_sec0_rva
                )
                # For main unpacked code section (0x140001000), disassemble all contiguous code blocks
                total_insns = 0
                first_5: list[str] = []
                df.write(f"; === Region {bin_file.name} (VA 0x{base_addr:x}, {len(raw)} bytes, {reg_type} {reg_prot}) ===\n")
                if is_main_code_sec:
                    off = 0
                    limit = min(len(raw), disk_sec0.Misc_VirtualSize)
                    while off < limit:
                        probe = list(md.disasm(raw[off : min(off + 256, limit)], base_addr + off))
                        if len(probe) >= 6:
                            block = list(md.disasm(raw[off:limit], base_addr + off))
                            df.write(f"; --- Code block 0x{base_addr+off:x} ({len(block)} insns) ---\n")
                            for ins in block:
                                if len(first_5) < 5:
                                    first_5.append(f"0x{ins.address:x}: {ins.mnemonic} {ins.op_str}")
                                df.write(f"0x{ins.address:016x}:  {ins.mnemonic:<10s} {ins.op_str}\n")
                            total_insns += len(block)
                            off = (block[-1].address + block[-1].size) - base_addr
                        else:
                            off += 16
                else:
                    first_nz = next((i for i, b in enumerate(raw) if b not in (0x00, 0xCC, 0x90)), 0)
                    insns = list(md.disasm(raw[first_nz : first_nz + 4096], base_addr + first_nz))
                    for ins in insns[:120]:
                        if len(first_5) < 5:
                            first_5.append(f"0x{ins.address:x}: {ins.mnemonic} {ins.op_str}")
                        df.write(f"0x{ins.address:016x}:  {ins.mnemonic:<10s} {ins.op_str}\n")
                    total_insns = min(len(insns), 120)
                df.write("\n")
                if total_insns > 0:
                    disasm_summary.append(
                        {
                            "file": str(bin_file.relative_to(ROOT)),
                            "va": f"0x{base_addr:016x}",
                            "size": len(raw),
                            "type": reg_type,
                            "protect": reg_prot,
                            "disasm_insn_count": total_insns,
                            "first_5_insns": first_5,
                        }
                    )

    results = {
        "target": str(TARGET_EXE),
        "live_image_base": f"0x{live_image_base:x}" if live_image_base else None,
        "unpacked_detected": unpacked_detected,
        "exit_code": int(exit_code_dw.value),
        "terminated_by_timeout": terminated_by_timeout,
        "decoy_pid": decoy_pid,
        "decoy_still_alive_at_end": decoy_still_alive,
        "stdout": stdout_text,
        "stderr": stderr_text,
        "child_processes": child_events,
        "network_connections": net_events,
        "file_diffs": file_diffs,
        "run_key_diffs": run_diffs,
        "dumped_snapshots": {k: len(v) for k, v in dumped_snapshots.items()},
        "decoy_new_regions_dumped": decoy_dumped,
        "target_and_private_ram_strings_count": len(target_new_strings),
        "new_ram_strings_count": len(all_new_strings),
        "disasm_regions": disasm_summary,
    }
    JSON_OUT.write_text(json.dumps(results, indent=2), encoding="utf-8")

    print("\n=== PHASE 5 SUMMARY ===")
    print(f"Exit code: {results['exit_code']} (timeout_terminated={terminated_by_timeout})")
    print(f"Unpacked section 0 detected in RAM: {unpacked_detected} (live_image_base={results['live_image_base']})")
    print(f"Stdout ({len(stdout_text)} chars): {stdout_text!r}")
    print(f"Stderr ({len(stderr_text)} chars): {stderr_text!r}")
    print(f"Child processes: {child_events}")
    print(f"Network connections: {net_events}")
    print(f"File diffs: {json.dumps(file_diffs, indent=2)}")
    print(f"Run key diffs: {json.dumps(run_diffs, indent=2)}")
    print(f"Decoy new/changed regions dumped: {len(decoy_dumped)}")
    print(f"Target+private decrypted RAM strings: {len(target_new_strings)} | Total across all regions: {len(all_new_strings)} -> {STRINGS_OUT.relative_to(ROOT)}")
    print(f"Disassembled regions: {len(disasm_summary)} -> {DISASM_OUT.relative_to(ROOT)}")


if __name__ == "__main__":
    main()
