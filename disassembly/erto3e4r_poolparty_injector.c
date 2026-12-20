/*
 * Reconstructed C Pseudocode from RAM-Unpacked Velocity/Bin/erto3e4rortoergn.exe
 * Source Memory Dump: ram_dump/erto_unpacked/erto_0000000140001000_40000_IMAGE_RX.bin
 *                     ram_dump/erto_unpacked/erto_0000000140041000_322000_IMAGE_R.bin
 * Disassembly Ref:    decompiled/erto3e4r_ram_disasm.asm
 *
 * Architecture:
 *   1. main() (0x14001a0e0..0x14001c6c2) parses <target_pid> from argv[1],
 *      validates/prompts Velocity license via getvelocity.llc/api/v1/license/auth,
 *      checks target module "RobloxPlayerBeta.exe" (0x140016e70), and calls
 *      patch_remote_ntcreatesection() before inject_via_shellcode_and_poolparty().
 *   2. write_embedded_payload_to_temp() (0x140012b60..0x140012f34) decrypts
 *      "%s%sbin\\RobloxPlayerExecutor.so" via 32-round SSE XTEA and writes the
 *      3,194,368-byte (0x30be00) embedded RobloxPlayerExecutor.so from 0x14004f590.
 *   3. inject_via_shellcode_and_poolparty() (0x140011c80..0x140012b32) copies an
 *      x64 LoadLibraryA stub (0x140011a50..0x140011c70), patches the remote DLL
 *      path + target KERNELBASE!LoadLibraryA address, writes it into a remote
 *      RX code cave found via VirtualQueryEx (0x1400169a0), and triggers it via
 *      poolparty_tp_direct_insert() (0x140017040..0x1400174d3).
 *
 * Note on Hardcoded Roblox/Hyperion Offsets in erto3e4rortoergn.exe:
 *   - No hardcoded RobloxPlayerBeta.exe RVAs or Hyperion struct offsets exist in
 *     erto3e4rortoergn.exe's own .text/.rdata.
 *   - Only the target process/module name ("RobloxPlayerBeta.exe", 21 bytes,
 *     XTEA-encrypted at 0x14001bc40..0x14001bf57) and "ntdll.dll"!"NtCreateSection"
 *     (0x14004eb98 / 0x14035b520) are referenced by name for dynamic hook scanning.
 */

#include <windows.h>
#include <tlhelp32.h>
#include <stdint.h>
#include <stddef.h>

/* Embedded payload inside unpacked .rdata (0x140041000 + 0xe590) */
#define EMBEDDED_SO_VA   ((const uint8_t *)0x14004f590ULL)
#define EMBEDDED_SO_SIZE 0x30be00U /* 3,194,368 bytes (exact RobloxPlayerExecutor.so) */

/* Global path buffer in .data (0x1403668a0) populated by write_embedded_payload_to_temp */
static char g_temp_payload_path[MAX_PATH];

typedef struct _TARGET_CTX {
    void   *reserved0;
    void   *reserved8;
    HANDLE  hProcess; /* offset +0x10 */
} TARGET_CTX;

/* Undocumented / Native NT structures used by 0x140017040 */
typedef struct _UNICODE_STRING {
    USHORT Length;
    USHORT MaximumLength;
    PWSTR  Buffer;
} UNICODE_STRING;

typedef struct _OBJECT_TYPE_INFORMATION {
    UNICODE_STRING TypeName;
    /* followed by pool/handle counts inside 0x4000-byte query buffer */
} OBJECT_TYPE_INFORMATION;

typedef struct _PROCESS_HANDLE_TABLE_ENTRY_INFO {
    HANDLE    HandleValue;
    ULONG_PTR HandleCount;
    ULONG_PTR PointerCount;
    ULONG     GrantedAccess;
    ULONG     ObjectTypeIndex;
    ULONG     HandleAttributes;
    ULONG     Reserved;
} PROCESS_HANDLE_TABLE_ENTRY_INFO; /* sizeof == 0x28 (40 bytes: lea rax, [rdi + rdi*4]; rax*8) */

typedef struct _PROCESS_HANDLE_SNAPSHOT_INFORMATION {
    ULONG_PTR NumberOfHandles;
    ULONG_PTR Reserved;
    PROCESS_HANDLE_TABLE_ENTRY_INFO Handles[1];
} PROCESS_HANDLE_SNAPSHOT_INFORMATION;

/* PoolParty Variant 7 (RemoteTpDirectInsertion) TP_DIRECT layout (0x48 bytes zeroed except Callback) */
typedef struct _TP_DIRECT_STUB {
    uint8_t  Reserved0[0x38]; /* +0x00..+0x37: zeroed (must be 0x48 zero bytes in remote RW) */
    uint64_t Callback;        /* +0x38 ([rbp - 0x18] = remote_shellcode_va) */
    uint64_t Reserved40;      /* +0x40..+0x47: zeroed */
} TP_DIRECT_STUB;             /* sizeof == 0x48 (72 bytes) */

/*
 * Helper 0x140016e70: Enumerates modules in target_pid via CreateToolhelp32Snapshot
 * (TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32 = 0x18) and matches module_name via _stricmp.
 */
static BOOL find_remote_module(DWORD pid, const char *module_name, uintptr_t *out_base, SIZE_T *out_size) {
    HANDLE snap = CreateToolhelp32Snapshot(TH32CS_SNAPMODULE | TH32CS_SNAPMODULE32, pid);
    if (snap == INVALID_HANDLE_VALUE) return FALSE;

    MODULEENTRY32 me;
    me.dwSize = sizeof(me);
    BOOL found = FALSE;
    if (Module32First(snap, &me)) {
        do {
            if (_stricmp(me.szModule, module_name) == 0) {
                if (out_base) *out_base = (uintptr_t)me.modBaseAddr;
                if (out_size) *out_size = (SIZE_T)me.modBaseSize;
                found = TRUE;
                break;
            }
        } while (Module32Next(snap, &me));
    }
    CloseHandle(snap);
    return found;
}

/*
 * Helper 0x140016950: Computes remote address of a DLL export by rebasing
 * local GetProcAddress(GetModuleHandleA(dll_name), proc_name) against remote module base.
 */
static uintptr_t resolve_remote_export(DWORD pid, const char *dll_name, const char *proc_name) {
    HMODULE local_mod = GetModuleHandleA(dll_name);
    uintptr_t local_fn = (uintptr_t)GetProcAddress(local_mod, proc_name);
    uintptr_t remote_base = 0;
    if (!find_remote_module(pid, dll_name, &remote_base, NULL)) return 0;
    return remote_base + (local_fn - (uintptr_t)local_mod);
}

/*
 * Routine (a): write_embedded_payload_to_temp (0x140012b60..0x140012f34)
 *   - Calls GetTempPathA(MAX_PATH, temp_dir)
 *   - Decrypts format string "%s%sbin\\RobloxPlayerExecutor.so" via 32-round SSE XTEA
 *     (key @ 0x14004f510, sum=0x876b3d60, delta=0x5c3b59eb)
 *   - Formats g_temp_payload_path = "<TEMP>\\bin\\RobloxPlayerExecutor.so"
 *   - Note: 0x140012ba8..0x140012bb0 ensures parent directory creation prior to CreateFileA
 *   - Writes EMBEDDED_SO_SIZE (0x30be00 = 3,194,368 bytes) from 0x14004f590 via WriteFile
 *   - Note: Does NOT use NtCreateSection/NtMapViewOfSection to map the DLL directly;
 *     it drops the DLL to %TEMP%\bin\RobloxPlayerExecutor.so and triggers LoadLibraryA
 *     from inside the target process via shellcode + PoolParty.
 */
static const char *write_embedded_payload_to_temp(void) {
    char temp_dir[MAX_PATH] = {0};
    DWORD len = GetTempPathA(MAX_PATH, temp_dir);
    if (len == 0 || len > MAX_PATH - 2) return NULL;

    /* ensure_bin_subdir(temp_dir) @ 0x140012ba8 */
    const char *sep = (temp_dir[len - 1] == '\\') ? "" : "\\";
    /* XTEA-decrypted format string @ [rbp+0x50] */
    const char *fmt = "%s%sbin\\RobloxPlayerExecutor.so";
    snprintf(g_temp_payload_path, sizeof(g_temp_payload_path), fmt, temp_dir, sep);

    HANDLE hFile = CreateFileA(
        g_temp_payload_path,
        GENERIC_WRITE, /* 0x40000000 */
        0,
        NULL,
        CREATE_ALWAYS, /* 2 */
        FILE_ATTRIBUTE_NORMAL, /* 0x80 */
        NULL
    );
    if (hFile == INVALID_HANDLE_VALUE) {
        DeleteFileA(g_temp_payload_path);
        return g_temp_payload_path;
    }

    DWORD written = 0;
    BOOL ok = WriteFile(hFile, EMBEDDED_SO_VA, EMBEDDED_SO_SIZE, &written, NULL);
    CloseHandle(hFile);
    if (!ok || written != EMBEDDED_SO_SIZE) {
        DeleteFileA(g_temp_payload_path);
    }
    return g_temp_payload_path;
}

/*
 * Embedded x64 Shellcode Stub (0x140011a50..0x140011c70)
 *   - Placeholders patched prior to WriteProcessMemory:
 *       0xaabbccddeefb -> remote_dll_path_va
 *       0xaabbccddeefa -> remote_LoadLibraryA_va
 *   - Case-insensitively scans remote_dll_path for "robloxplayerexecutor.so".
 *   - If matched, tail-jumps to LoadLibraryA(remote_dll_path); otherwise returns.
 */
static void remote_loader_shellcode_logic(void) {
    const char *path = (const char *)0xaabbccddeefbULL;
    if (*path == '\0') return;
    for (const char *p = path; *p != '\0'; p++) {
        /* Case-insensitive bytewise match for "robloxplayerexecutor.so" (23 bytes) */
        if (_strnicmp(p, "robloxplayerexecutor.so", 23) == 0) {
            typedef HMODULE (WINAPI *fnLoadLibraryA)(LPCSTR);
            fnLoadLibraryA pLoadLibraryA = (fnLoadLibraryA)0xaabbccddeefaULL;
            pLoadLibraryA(path); /* tail-call: mov rcx, r8; jmp rax */
            return;
        }
    }
}

/*
 * Helper 0x1400169a0: Scans target process virtual memory via VirtualQueryEx +
 * ReadProcessMemory for an already-committed executable region (MEM_COMMIT,
 * PAGE_EXECUTE* without PAGE_GUARD/PAGE_NOACCESS) containing >= needed_size
 * contiguous 0x00 or 0xCC padding bytes (a "code cave"), tracking tried caves
 * in an FNV-1a (0xcbf29ce484222325 / 0x100000001b3) hash set.
 */
static uintptr_t find_remote_exec_cave(TARGET_CTX *ctx, SIZE_T needed_size);

/*
 * Routine (b): poolparty_tp_direct_insert (0x140017040..0x1400174d3)
 *   PoolParty Variant 7 (RemoteTpDirectInsertion):
 *   1. Calls NtQueryInformationProcess(hProcess, ProcessHandleInformation [0x33], ...)
 *      growing buffer from 0x20000 while status == STATUS_INFO_LENGTH_MISMATCH (0xC0000004).
 *   2. Iterates all returned handles (stride 0x28 = 40 bytes):
 *      - Calls DuplicateHandle(hProcess, hEntry.HandleValue, GetCurrentProcess(), &hDup,
 *                              0, FALSE, DUPLICATE_SAME_ACCESS [2]).
 *      - Calls NtQueryObject(hDup, ObjectTypeInformation [2], buf, 0x4000, NULL).
 *      - Compares TypeName.Buffer against L"IoCompletion" (0x14035b4a0, 13 wchars).
 *      - Breaks on first matching IoCompletion handle (hIoComp).
 *   3. Walks target process memory with VirtualQueryEx(hProcess, addr, &mbi, 0x30):
 *      - Filters for MEM_COMMIT (0x1000), PAGE_READWRITE (Protect & 4),
 *        and !(Protect & (PAGE_GUARD [0x100] | PAGE_NOACCESS [0x01])).
 *      - Reads pages via ReadProcessMemory and searches for 0x48 (72) contiguous zero bytes.
 *   4. Writes TP_DIRECT_STUB (0x48 bytes with Callback = remote_shellcode_va at +0x38)
 *      into that remote RW cave via WriteProcessMemory.
 *   5. Triggers execution on the target's Worker Factory thread pool by calling
 *      ZwSetIoCompletion(hIoComp, remote_tp_direct_va, 0, 0, 0).
 */
static BOOL poolparty_tp_direct_insert(TARGET_CTX *ctx, uintptr_t remote_shellcode_va) {
    SIZE_T buf_size = 0x20000;
    PROCESS_HANDLE_SNAPSHOT_INFORMATION *snap = NULL;
    NTSTATUS st;
    ULONG ret_len = 0;

    for (;;) {
        snap = (PROCESS_HANDLE_SNAPSHOT_INFORMATION *)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY, buf_size);
        st = NtQueryInformationProcess(ctx->hProcess, 0x33 /* ProcessHandleInformation */, snap, (ULONG)buf_size, &ret_len);
        if (st != (NTSTATUS)0xC0000004L /* STATUS_INFO_LENGTH_MISMATCH */) break;
        HeapFree(GetProcessHeap(), 0, snap);
        buf_size = ret_len ? (ret_len + 0x1000) : (buf_size * 2);
    }
    if (st < 0 || snap->NumberOfHandles == 0) {
        HeapFree(GetProcessHeap(), 0, snap);
        return FALSE;
    }

    HANDLE hIoComp = NULL;
    OBJECT_TYPE_INFORMATION *type_info = (OBJECT_TYPE_INFORMATION *)HeapAlloc(GetProcessHeap(), HEAP_ZERO_MEMORY, 0x4000);
    for (ULONG_PTR i = 0; i < snap->NumberOfHandles; i++) {
        HANDLE hDup = NULL;
        if (DuplicateHandle(ctx->hProcess, snap->Handles[i].HandleValue, GetCurrentProcess(), &hDup, 0, FALSE, DUPLICATE_SAME_ACCESS)) {
            if (NtQueryObject(hDup, 2 /* ObjectTypeInformation */, type_info, 0x4000, NULL) >= 0 && type_info->TypeName.Buffer) {
                if (wcscmp(type_info->TypeName.Buffer, L"IoCompletion") == 0) {
                    hIoComp = hDup;
                    break;
                }
            }
            CloseHandle(hDup);
        }
    }
    HeapFree(GetProcessHeap(), 0, type_info);
    HeapFree(GetProcessHeap(), 0, snap);
    if (!hIoComp) return FALSE;

    /* Locate 0x48-byte zero cave inside a committed PAGE_READWRITE region */
    uintptr_t remote_tp_direct = 0;
    MEMORY_BASIC_INFORMATION mbi;
    uint8_t *addr = NULL;
    while (VirtualQueryEx(ctx->hProcess, addr, &mbi, sizeof(mbi)) == sizeof(mbi)) {
        if (mbi.State == MEM_COMMIT && (mbi.Protect & PAGE_READWRITE) && !(mbi.Protect & (PAGE_GUARD | PAGE_NOACCESS)) && mbi.RegionSize >= 0x48) {
            /* Reads in 0x1000 chunks and scans for 72 consecutive zero bytes */
            remote_tp_direct = scan_remote_zero_bytes(ctx->hProcess, (uintptr_t)mbi.BaseAddress, mbi.RegionSize, 0x48);
            if (remote_tp_direct) break;
        }
        addr = (uint8_t *)mbi.BaseAddress + mbi.RegionSize;
    }
    if (!remote_tp_direct) {
        CloseHandle(hIoComp);
        return FALSE;
    }

    TP_DIRECT_STUB tp_direct = {0};
    tp_direct.Callback = (uint64_t)remote_shellcode_va; /* +0x38 ([rbp - 0x18] in 0x1400173dd) */
    if (!WriteProcessMemory(ctx->hProcess, (LPVOID)remote_tp_direct, &tp_direct, sizeof(tp_direct), NULL)) {
        CloseHandle(hIoComp);
        return FALSE;
    }

    st = ZwSetIoCompletion(hIoComp, (PVOID)remote_tp_direct, NULL, 0, 0);
    CloseHandle(hIoComp);
    return (st >= 0);
}

/*
 * Routine (c): patch_remote_ntcreatesection & inject_via_shellcode_and_poolparty
 * (0x14001c528..0x14001c642 -> 0x140011c80..0x140012b32)
 *   1. Resolves remote ntdll.dll!NtCreateSection and scans/patches Hyperion's inline
 *      hook check using VirtualProtectEx(PAGE_EXECUTE_READWRITE) + WriteProcessMemory
 *      (0x14001c528..0x14001c632).
 *   2. Calls write_embedded_payload_to_temp() -> %TEMP%\bin\RobloxPlayerExecutor.so.
 *   3. VirtualAllocEx + WriteProcessMemory for the DLL path string.
 *   4. XTEA-decrypts "KERNELBASE.dll" and "LoadLibraryA", resolves remote LoadLibraryA,
 *      patches placeholders 0xaabbccddeefa / 0xaabbccddeefb in the stub copy.
 *   5. Finds remote RX code cave via find_remote_exec_cave() (0x1400169a0),
 *      VirtualProtectEx(RWX) -> WriteProcessMemory(stub) -> VirtualProtectEx(RX).
 *   6. Calls write_embedded_payload_to_temp() again and invokes poolparty_tp_direct_insert().
 */
static void inject_via_shellcode_and_poolparty(TARGET_CTX *ctx, DWORD target_pid) {
    const char *dll_path = write_embedded_payload_to_temp();
    SIZE_T path_len = strlen(dll_path) + 1;

    LPVOID remote_path = VirtualAllocEx(ctx->hProcess, NULL, path_len, MEM_COMMIT | MEM_RESERVE, PAGE_READWRITE);
    WriteProcessMemory(ctx->hProcess, remote_path, dll_path, path_len, NULL);

    /* XTEA-decrypted DLL ("KERNELBASE.dll") and API ("LoadLibraryA") */
    uintptr_t remote_loadlib = resolve_remote_export(target_pid, "KERNELBASE.dll", "LoadLibraryA");

    /* Copy stub (0x140011a50..0x140011c70), patch 0xaabbccddeefa and 0xaabbccddeefb */
    uint8_t stub[544];
    SIZE_T stub_len = copy_and_patch_stub(stub, remote_loadlib, (uintptr_t)remote_path);

    uintptr_t remote_cave = find_remote_exec_cave(ctx, stub_len);
    DWORD old_prot = 0;
    VirtualProtectEx(ctx->hProcess, (LPVOID)remote_cave, stub_len, PAGE_EXECUTE_READWRITE /* 0x40 */, &old_prot);
    WriteProcessMemory(ctx->hProcess, (LPVOID)remote_cave, stub, stub_len, NULL);
    VirtualProtectEx(ctx->hProcess, (LPVOID)remote_cave, stub_len, PAGE_EXECUTE_READ /* 0x20 */, &old_prot);

    write_embedded_payload_to_temp();
    poolparty_tp_direct_insert(ctx, remote_cave);
}
