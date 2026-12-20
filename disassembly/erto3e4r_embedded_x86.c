/*
 * Reconstructed from: decompiled/erto3e4r_embedded_x86.bin (3,584 bytes)
 * Source offset:      Velocity/Bin/erto3e4rortoergn.exe @ 0x1cf784
 * SHA-256:            86ffd39f8c53924a25935a4e1667487c2a63c7c8313e4d4f6bb13a9ac742db3b
 *
 * Purpose:
 *   Minimal 32-bit process-restart stub. Accepts quoted arguments on its
 *   command line:
 *       "<self>" "<target_pid>" "<exe_path>" ["<extra_args>"]
 *   It opens and terminates <target_pid>, waits 1,000 ms (2,000 ms under WoW64/LDT),
 *   and relaunches <exe_path> with optional <extra_args>.
 */

#include <windows.h>

/* 0x40114d: Copies a double-quoted token from src into dst; returns pointer past closing quote. */
static const char* extract_quoted_arg(char* dst, const char* src) {
    while (*src != '"') {
        src++;
    }
    src++; /* skip opening '"' */
    while (*src != '"') {
        *dst++ = *src++;
    }
    src++; /* skip closing '"' */
    return src;
}

/* 0x4011a9: Minimal ASCII decimal integer parser (atoi). */
static DWORD parse_uint(const char* s) {
    DWORD val = 0;
    int neg = 0;
    if (*s == '-') {
        neg = 1;
        s++;
    }
    while (*s >= '0') {
        val = val * 10 + (DWORD)(*s - '0');
        s++;
    }
    return neg ? (DWORD)(-(int)val) : val;
}

/* 0x4011d7: Minimal strcat. */
static void append_str(char* dst, const char* src) {
    while (*dst != '\0') {
        dst++;
    }
    while (*src != '\0') {
        *dst++ = *src++;
    }
}

/* 0x401000: EntryPoint */
void __stdcall entry_point(void) {
    char exe_path_or_cmdline[256] = {0}; /* 0x403054 */
    char pid_str[10] = {0};              /* 0x403153 */
    char extra_args[256] = {0};          /* 0x403161 */
    const char space_sep[] = " ";        /* 0x403264 */
    STARTUPINFOA si;                     /* 0x403000 */
    PROCESS_INFORMATION pi;              /* 0x403044 */

    /* Skip argv[0] in GetCommandLineA() */
    const char* p = GetCommandLineA();
    if (*p == '"') {
        p++;
        while (*p++ != '"') {}
        if (*p == '\0') ExitProcess(0);
        p++;
        if (*p == '\0') ExitProcess(0);
    } else {
        while (*p != '\0') {
            if (*p == ' ') {
                p++;
                break;
            }
            p++;
        }
        if (*p == '\0') ExitProcess(0);
    }

    /* Parse "<pid>" "<exe_path>" ["<extra_args>"] */
    p = extract_quoted_arg(pid_str, p);
    p = extract_quoted_arg(exe_path_or_cmdline, p);
    if (*p != '\0') {
        extract_quoted_arg(extra_args, p);
        append_str(exe_path_or_cmdline, space_sep);
        append_str(exe_path_or_cmdline, extra_args);
    }

    /* Terminate the target PID */
    DWORD target_pid = parse_uint(pid_str);
    HANDLE hProc = OpenProcess(PROCESS_ALL_ACCESS /* 0x1F0FFF */, FALSE, target_pid);
    TerminateProcess(hProc, 0);

    /* Wait 1s (extra 1s if DS selector LDT bit 0x4 is set, e.g. WoW64 check) */
    WORD ds_sel;
    __asm { mov ds_sel, ds }
    if (ds_sel & 4) {
        Sleep(1000);
    }
    Sleep(1000);

    /* Relaunch target executable */
    GetStartupInfoA(&si);
    si.cb = sizeof(STARTUPINFOA); /* 0x44 */
    si.lpReserved = NULL;
    si.dwFlags = STARTF_USESHOWWINDOW; /* 1 */
    si.wShowWindow = SW_SHOWNORMAL;    /* 1 */

    if (extra_args[0] != '\0') {
        CreateProcessA(NULL, exe_path_or_cmdline, NULL, NULL, FALSE,
                       CREATE_NEW_CONSOLE | NORMAL_PRIORITY_CLASS /* 0x30 */,
                       NULL, NULL, &si, &pi);
    } else {
        CreateProcessA(exe_path_or_cmdline, NULL, NULL, NULL, FALSE,
                       CREATE_NEW_CONSOLE | NORMAL_PRIORITY_CLASS /* 0x30 */,
                       NULL, NULL, &si, &pi);
    }

    ExitProcess(0);
}
