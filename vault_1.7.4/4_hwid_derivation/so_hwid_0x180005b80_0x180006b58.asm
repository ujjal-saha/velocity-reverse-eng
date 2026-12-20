; === RobloxPlayerExecutor.so MachineGuid (0x180005b80..0x180005caf) ===
0x0000000180005b80:  mov        qword ptr [rsp + 0x10], rbx
0x0000000180005b85:  push       rdi
0x0000000180005b86:  sub        rsp, 0xa0
0x0000000180005b8d:  mov        rax, qword ptr [rip + 0x2e77ec]
0x0000000180005b94:  xor        rax, rsp
0x0000000180005b97:  mov        qword ptr [rsp + 0x90], rax
0x0000000180005b9f:  mov        rbx, rcx
0x0000000180005ba2:  mov        qword ptr [rsp + 0x38], rcx
0x0000000180005ba7:  xor        edi, edi
0x0000000180005ba9:  mov        dword ptr [rsp + 0x30], edi
0x0000000180005bad:  mov        qword ptr [rsp + 0x40], rdi
0x0000000180005bb2:  lea        rax, [rsp + 0x40]
0x0000000180005bb7:  mov        qword ptr [rsp + 0x20], rax
0x0000000180005bbc:  mov        r9d, 0x20119
0x0000000180005bc2:  xor        r8d, r8d
0x0000000180005bc5:  lea        rdx, [rip + 0x2270b4]
0x0000000180005bcc:  mov        rcx, 0xffffffff80000002
0x0000000180005bd3:  call       qword ptr [rip + 0x21642f]
0x0000000180005bd9:  xorps      xmm0, xmm0
0x0000000180005bdc:  test       eax, eax
0x0000000180005bde:  je         0x180005bf7
0x0000000180005be0:  movups     xmmword ptr [rbx], xmm0
0x0000000180005be3:  mov        qword ptr [rbx + 0x10], rdi
0x0000000180005be7:  mov        qword ptr [rbx + 0x18], 0xf
0x0000000180005bef:  mov        byte ptr [rbx], dil
0x0000000180005bf2:  jmp        0x180005c7e
0x0000000180005bf7:  movups     xmmword ptr [rsp + 0x50], xmm0
0x0000000180005bfc:  movups     xmmword ptr [rsp + 0x60], xmm0
0x0000000180005c01:  movups     xmmword ptr [rsp + 0x70], xmm0
0x0000000180005c06:  movups     xmmword ptr [rsp + 0x80], xmm0
0x0000000180005c0e:  mov        dword ptr [rsp + 0x48], 0x40
0x0000000180005c16:  lea        rax, [rsp + 0x48]
0x0000000180005c1b:  mov        qword ptr [rsp + 0x28], rax
0x0000000180005c20:  lea        rax, [rsp + 0x50]
0x0000000180005c25:  mov        qword ptr [rsp + 0x20], rax
0x0000000180005c2a:  xor        r9d, r9d
0x0000000180005c2d:  xor        r8d, r8d
0x0000000180005c30:  lea        rdx, [rip + 0x227069]
0x0000000180005c37:  mov        rcx, qword ptr [rsp + 0x40]
0x0000000180005c3c:  call       qword ptr [rip + 0x2163ce]
0x0000000180005c42:  mov        rcx, qword ptr [rsp + 0x40]
0x0000000180005c47:  call       qword ptr [rip + 0x2163b3]
0x0000000180005c4d:  xorps      xmm0, xmm0
0x0000000180005c50:  movups     xmmword ptr [rbx], xmm0
0x0000000180005c53:  mov        qword ptr [rbx + 0x10], rdi
0x0000000180005c57:  mov        qword ptr [rbx + 0x18], rdi
0x0000000180005c5b:  lea        rax, [rsp + 0x50]
0x0000000180005c60:  mov        r8, 0xffffffffffffffff
0x0000000180005c67:  inc        r8
0x0000000180005c6a:  cmp        byte ptr [rax + r8], dil
0x0000000180005c6e:  jne        0x180005c67
0x0000000180005c70:  lea        rdx, [rsp + 0x50]
0x0000000180005c75:  mov        rcx, rbx
0x0000000180005c78:  call       0x180009620
0x0000000180005c7d:  nop
0x0000000180005c7e:  mov        dword ptr [rsp + 0x30], 1
0x0000000180005c86:  mov        rax, rbx
0x0000000180005c89:  mov        rcx, qword ptr [rsp + 0x90]
0x0000000180005c91:  xor        rcx, rsp
0x0000000180005c94:  call       0x1801c4e00
0x0000000180005c99:  mov        rbx, qword ptr [rsp + 0xb8]
0x0000000180005ca1:  add        rsp, 0xa0
0x0000000180005ca8:  pop        rdi
0x0000000180005ca9:  ret
0x0000000180005caa:  int3
0x0000000180005cab:  int3
0x0000000180005cac:  int3
0x0000000180005cad:  int3
0x0000000180005cae:  int3
0x0000000180005caf:  int3

; === RobloxPlayerExecutor.so GetAdaptersInfo MAC (0x180005cb0..0x180005e7f) ===
0x0000000180005cb0:  mov        qword ptr [rsp + 0x10], rbx
0x0000000180005cb5:  mov        qword ptr [rsp + 0x18], rsi
0x0000000180005cba:  mov        qword ptr [rsp + 0x20], rdi
0x0000000180005cbf:  push       rbp
0x0000000180005cc0:  push       r14
0x0000000180005cc2:  push       r15
0x0000000180005cc4:  mov        rbp, rsp
0x0000000180005cc7:  sub        rsp, 0x60
0x0000000180005ccb:  mov        rax, qword ptr [rip + 0x2e76ae]
0x0000000180005cd2:  xor        rax, rsp
0x0000000180005cd5:  mov        qword ptr [rbp - 8], rax
0x0000000180005cd9:  mov        rdi, rcx
0x0000000180005cdc:  mov        qword ptr [rbp - 0x30], rcx
0x0000000180005ce0:  xor        esi, esi
0x0000000180005ce2:  mov        dword ptr [rbp - 0x40], esi
0x0000000180005ce5:  mov        dword ptr [rbp - 0x28], esi
0x0000000180005ce8:  lea        rdx, [rbp - 0x28]
0x0000000180005cec:  xor        ecx, ecx
0x0000000180005cee:  call       qword ptr [rip + 0x2163dc]
0x0000000180005cf4:  mov        eax, dword ptr [rbp - 0x28]
0x0000000180005cf7:  xorps      xmm0, xmm0
0x0000000180005cfa:  test       eax, eax
0x0000000180005cfc:  jne        0x180005d1c
0x0000000180005cfe:  movups     xmmword ptr [rdi], xmm0
0x0000000180005d01:  mov        qword ptr [rdi + 0x10], rsi
0x0000000180005d05:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000180005d0d:  mov        byte ptr [rdi], sil
0x0000000180005d10:  mov        dword ptr [rbp - 0x40], 1
0x0000000180005d17:  jmp        0x180005e4b
0x0000000180005d1c:  xor        ecx, ecx
0x0000000180005d1e:  movups     xmmword ptr [rbp - 0x20], xmm0
0x0000000180005d22:  mov        qword ptr [rbp - 0x10], rcx
0x0000000180005d26:  mov        r14, rax
0x0000000180005d29:  movdqu     xmmword ptr [rbp - 0x20], xmm0
0x0000000180005d2e:  mov        qword ptr [rbp - 0x10], rsi
0x0000000180005d32:  test       eax, eax
0x0000000180005d34:  je         0x180005d6f
0x0000000180005d36:  mov        rcx, rax
0x0000000180005d39:  call       0x180009fc0
0x0000000180005d3e:  mov        qword ptr [rbp - 0x20], rax
0x0000000180005d42:  mov        qword ptr [rbp - 0x18], rax
0x0000000180005d46:  add        rax, r14
0x0000000180005d49:  mov        qword ptr [rbp - 0x10], rax
0x0000000180005d4d:  lea        rax, [rbp - 0x20]
0x0000000180005d51:  mov        qword ptr [rbp - 0x38], rax
0x0000000180005d55:  mov        rcx, qword ptr [rbp - 0x20]
0x0000000180005d59:  lea        rbx, [r14 + rcx]
0x0000000180005d5d:  mov        r8, r14
0x0000000180005d60:  xor        edx, edx
0x0000000180005d62:  call       0x1801fea70
0x0000000180005d67:  mov        qword ptr [rbp - 0x18], rbx
0x0000000180005d6b:  mov        qword ptr [rbp - 0x38], rsi
0x0000000180005d6f:  mov        rbx, qword ptr [rbp - 0x20]
0x0000000180005d73:  lea        rdx, [rbp - 0x28]
0x0000000180005d77:  mov        rcx, rbx
0x0000000180005d7a:  call       qword ptr [rip + 0x216350]
0x0000000180005d80:  test       eax, eax
0x0000000180005d82:  je         0x180005da5
0x0000000180005d84:  xorps      xmm0, xmm0
0x0000000180005d87:  movups     xmmword ptr [rdi], xmm0
0x0000000180005d8a:  mov        qword ptr [rdi + 0x10], rsi
0x0000000180005d8e:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000180005d96:  mov        byte ptr [rdi], 0
0x0000000180005d99:  mov        dword ptr [rbp - 0x40], 1
0x0000000180005da0:  jmp        0x180005e42
0x0000000180005da5:  mov        r14d, dword ptr [rbx + 0x194]
0x0000000180005dac:  add        rbx, 0x198
0x0000000180005db3:  xorps      xmm0, xmm0
0x0000000180005db6:  movups     xmmword ptr [rdi], xmm0
0x0000000180005db9:  mov        qword ptr [rdi + 0x10], rsi
0x0000000180005dbd:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000180005dc5:  mov        byte ptr [rdi], 0
0x0000000180005dc8:  mov        r15d, 2
0x0000000180005dce:  mov        dword ptr [rbp - 0x40], r15d
0x0000000180005dd2:  lea        rdx, [r14 + r14]
0x0000000180005dd6:  xor        r8d, r8d
0x0000000180005dd9:  mov        rcx, rdi
0x0000000180005ddc:  call       0x18000d1d0
0x0000000180005de1:  test       r14, r14
0x0000000180005de4:  je         0x180005e32
0x0000000180005de6:  lea        rdx, [rip + 0x22738b]
0x0000000180005ded:  nop        dword ptr [rax]
0x0000000180005df0:  movzx      eax, byte ptr [rbx]
0x0000000180005df3:  shr        rax, 4
0x0000000180005df7:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180005dfb:  mov        rax, rdi
0x0000000180005dfe:  cmp        qword ptr [rdi + 0x18], 0xf
0x0000000180005e03:  jbe        0x180005e08
0x0000000180005e05:  mov        rax, qword ptr [rdi]
0x0000000180005e08:  mov        byte ptr [rsi + rax], cl
0x0000000180005e0b:  movzx      eax, byte ptr [rbx]
0x0000000180005e0e:  and        eax, 0xf
0x0000000180005e11:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180005e15:  mov        rax, rdi
0x0000000180005e18:  cmp        qword ptr [rdi + 0x18], 0xf
0x0000000180005e1d:  jbe        0x180005e22
0x0000000180005e1f:  mov        rax, qword ptr [rdi]
0x0000000180005e22:  mov        byte ptr [rsi + rax + 1], cl
0x0000000180005e26:  inc        rbx
0x0000000180005e29:  add        rsi, r15
0x0000000180005e2c:  sub        r14, 1
0x0000000180005e30:  jne        0x180005df0
0x0000000180005e32:  and        r15d, 0xfffffffd
0x0000000180005e36:  mov        dword ptr [rbp - 0x40], r15d
0x0000000180005e3a:  or         r15d, 1
0x0000000180005e3e:  mov        dword ptr [rbp - 0x40], r15d
0x0000000180005e42:  lea        rcx, [rbp - 0x20]
0x0000000180005e46:  call       0x1800098c0
0x0000000180005e4b:  mov        rax, rdi
0x0000000180005e4e:  mov        rcx, qword ptr [rbp - 8]
0x0000000180005e52:  xor        rcx, rsp
0x0000000180005e55:  call       0x1801c4e00
0x0000000180005e5a:  lea        r11, [rsp + 0x60]
0x0000000180005e5f:  mov        rbx, qword ptr [r11 + 0x28]
0x0000000180005e63:  mov        rsi, qword ptr [r11 + 0x30]
0x0000000180005e67:  mov        rdi, qword ptr [r11 + 0x38]
0x0000000180005e6b:  mov        rsp, r11
0x0000000180005e6e:  pop        r15
0x0000000180005e70:  pop        r14
0x0000000180005e72:  pop        rbp
0x0000000180005e73:  ret
0x0000000180005e74:  int3
0x0000000180005e75:  int3
0x0000000180005e76:  int3
0x0000000180005e77:  int3
0x0000000180005e78:  int3
0x0000000180005e79:  int3
0x0000000180005e7a:  int3
0x0000000180005e7b:  int3
0x0000000180005e7c:  int3
0x0000000180005e7d:  int3
0x0000000180005e7e:  int3
0x0000000180005e7f:  int3

; === RobloxPlayerExecutor.so SMBIOS RSMB UUID (0x180005e80..0x1800060af) ===
0x0000000180005e80:  mov        qword ptr [rsp + 0x10], rbx
0x0000000180005e85:  mov        qword ptr [rsp + 0x18], rsi
0x0000000180005e8a:  mov        qword ptr [rsp + 0x20], rdi
0x0000000180005e8f:  push       rbp
0x0000000180005e90:  push       r14
0x0000000180005e92:  push       r15
0x0000000180005e94:  mov        rbp, rsp
0x0000000180005e97:  sub        rsp, 0x80
0x0000000180005e9e:  mov        rax, qword ptr [rip + 0x2e74db]
0x0000000180005ea5:  xor        rax, rsp
0x0000000180005ea8:  mov        qword ptr [rbp - 8], rax
0x0000000180005eac:  mov        rsi, rcx
0x0000000180005eaf:  mov        qword ptr [rbp - 0x50], rcx
0x0000000180005eb3:  xor        r15d, r15d
0x0000000180005eb6:  mov        dword ptr [rbp - 0x60], r15d
0x0000000180005eba:  xor        r9d, r9d
0x0000000180005ebd:  xor        r8d, r8d
0x0000000180005ec0:  xor        edx, edx
0x0000000180005ec2:  mov        ecx, 0x52534d42
0x0000000180005ec7:  call       qword ptr [rip + 0x21664b]
0x0000000180005ecd:  mov        r14d, eax
0x0000000180005ed0:  xorps      xmm0, xmm0
0x0000000180005ed3:  test       eax, eax
0x0000000180005ed5:  jne        0x180005ef5
0x0000000180005ed7:  movups     xmmword ptr [rsi], xmm0
0x0000000180005eda:  mov        qword ptr [rsi + 0x10], r15
0x0000000180005ede:  mov        qword ptr [rsi + 0x18], 0xf
0x0000000180005ee6:  mov        byte ptr [rsi], r15b
0x0000000180005ee9:  mov        dword ptr [rbp - 0x60], 1
0x0000000180005ef0:  jmp        0x180006017
0x0000000180005ef5:  xor        eax, eax
0x0000000180005ef7:  movups     xmmword ptr [rbp - 0x48], xmm0
0x0000000180005efb:  mov        qword ptr [rbp - 0x38], rax
0x0000000180005eff:  xorps      xmm1, xmm1
0x0000000180005f02:  movdqu     xmmword ptr [rbp - 0x48], xmm1
0x0000000180005f07:  mov        qword ptr [rbp - 0x38], r15
0x0000000180005f0b:  mov        rcx, r14
0x0000000180005f0e:  call       0x180009fc0
0x0000000180005f13:  mov        qword ptr [rbp - 0x48], rax
0x0000000180005f17:  mov        qword ptr [rbp - 0x40], rax
0x0000000180005f1b:  add        rax, r14
0x0000000180005f1e:  mov        qword ptr [rbp - 0x38], rax
0x0000000180005f22:  lea        rax, [rbp - 0x48]
0x0000000180005f26:  mov        qword ptr [rbp - 0x58], rax
0x0000000180005f2a:  mov        rcx, qword ptr [rbp - 0x48]
0x0000000180005f2e:  lea        rbx, [r14 + rcx]
0x0000000180005f32:  mov        r8, r14
0x0000000180005f35:  xor        edx, edx
0x0000000180005f37:  call       0x1801fea70
0x0000000180005f3c:  mov        qword ptr [rbp - 0x40], rbx
0x0000000180005f40:  mov        qword ptr [rbp - 0x58], r15
0x0000000180005f44:  mov        r9d, r14d
0x0000000180005f47:  mov        r8, qword ptr [rbp - 0x48]
0x0000000180005f4b:  xor        edx, edx
0x0000000180005f4d:  mov        ecx, 0x52534d42
0x0000000180005f52:  call       qword ptr [rip + 0x2165c0]
0x0000000180005f58:  cmp        eax, r14d
0x0000000180005f5b:  jne        0x180005ff2
0x0000000180005f61:  mov        rax, qword ptr [rbp - 0x40]
0x0000000180005f65:  mov        rcx, qword ptr [rbp - 0x48]
0x0000000180005f69:  sub        rax, rcx
0x0000000180005f6c:  cmp        rax, 8
0x0000000180005f70:  jb         0x180005ff2
0x0000000180005f76:  lea        r8, [rcx + 8]
0x0000000180005f7a:  lea        rdx, [rax + rcx]
0x0000000180005f7e:  lea        rax, [r8 + 4]
0x0000000180005f82:  cmp        rax, rdx
0x0000000180005f85:  jae        0x180005ff2
0x0000000180005f87:  nop        word ptr [rax + rax]
0x0000000180005f90:  movzx      r10d, byte ptr [r8]
0x0000000180005f94:  movzx      r9d, byte ptr [r8 + 1]
0x0000000180005f99:  cmp        r10b, 0x7f
0x0000000180005f9d:  je         0x180005ff2
0x0000000180005f9f:  cmp        r9b, 4
0x0000000180005fa3:  jb         0x180005ff2
0x0000000180005fa5:  lea        rcx, [r8 + r9]
0x0000000180005fa9:  cmp        rcx, rdx
0x0000000180005fac:  ja         0x180005ff2
0x0000000180005fae:  cmp        r10b, 1
0x0000000180005fb2:  jne        0x180005fc7
0x0000000180005fb4:  cmp        r9b, 0x19
0x0000000180005fb8:  jb         0x180005fc7
0x0000000180005fba:  lea        rax, [r8 + 0x18]
0x0000000180005fbe:  cmp        rax, rdx
0x0000000180005fc1:  jb         0x180006043
0x0000000180005fc7:  lea        rax, [rcx + 1]
0x0000000180005fcb:  cmp        rax, rdx
0x0000000180005fce:  jae        0x180005fe5
0x0000000180005fd0:  cmp        byte ptr [rcx], 0
0x0000000180005fd3:  jne        0x180005fda
0x0000000180005fd5:  cmp        byte ptr [rax], 0
0x0000000180005fd8:  je         0x180005fe5
0x0000000180005fda:  inc        rcx
0x0000000180005fdd:  inc        rax
0x0000000180005fe0:  cmp        rax, rdx
0x0000000180005fe3:  jb         0x180005fd0
0x0000000180005fe5:  lea        r8, [rcx + 2]
0x0000000180005fe9:  lea        rax, [r8 + 4]
0x0000000180005fed:  cmp        rax, rdx
0x0000000180005ff0:  jb         0x180005f90
0x0000000180005ff2:  xorps      xmm0, xmm0
0x0000000180005ff5:  movups     xmmword ptr [rsi], xmm0
0x0000000180005ff8:  mov        qword ptr [rsi + 0x10], r15
0x0000000180005ffc:  mov        qword ptr [rsi + 0x18], 0xf
0x0000000180006004:  mov        byte ptr [rsi], 0
0x0000000180006007:  mov        dword ptr [rbp - 0x60], 1
0x000000018000600e:  lea        rcx, [rbp - 0x48]
0x0000000180006012:  call       0x1800098c0
0x0000000180006017:  mov        rax, rsi
0x000000018000601a:  mov        rcx, qword ptr [rbp - 8]
0x000000018000601e:  xor        rcx, rsp
0x0000000180006021:  call       0x1801c4e00
0x0000000180006026:  lea        r11, [rsp + 0x80]
0x000000018000602e:  mov        rbx, qword ptr [r11 + 0x28]
0x0000000180006032:  mov        rsi, qword ptr [r11 + 0x30]
0x0000000180006036:  mov        rdi, qword ptr [r11 + 0x38]
0x000000018000603a:  mov        rsp, r11
0x000000018000603d:  pop        r15
0x000000018000603f:  pop        r14
0x0000000180006041:  pop        rbp
0x0000000180006042:  ret
0x0000000180006043:  xorps      xmm0, xmm0
0x0000000180006046:  xor        eax, eax
0x0000000180006048:  movups     xmmword ptr [rbp - 0x30], xmm0
0x000000018000604c:  movups     xmmword ptr [rbp - 0x20], xmm0
0x0000000180006050:  mov        byte ptr [rbp - 0x10], al
0x0000000180006053:  lea        rbx, [r8 + 8]
0x0000000180006057:  lea        rdi, [rbp - 0x30]
0x000000018000605b:  mov        r14d, 0x10
0x0000000180006061:  movzx      r8d, byte ptr [rbx]
0x0000000180006065:  lea        rdx, [rip + 0x226c40]
0x000000018000606c:  mov        rcx, rdi
0x000000018000606f:  call       qword ptr [rip + 0x2166ab]
0x0000000180006075:  add        rdi, 2
0x0000000180006079:  lea        rbx, [rbx + 1]
0x000000018000607d:  sub        r14, 1
0x0000000180006081:  jne        0x180006061
0x0000000180006083:  xorps      xmm0, xmm0
0x0000000180006086:  movups     xmmword ptr [rsi], xmm0
0x0000000180006089:  mov        qword ptr [rsi + 0x10], r15
0x000000018000608d:  mov        qword ptr [rsi + 0x18], r15
0x0000000180006091:  mov        r8d, 0x20
0x0000000180006097:  lea        rdx, [rbp - 0x30]
0x000000018000609b:  mov        rcx, rsi
0x000000018000609e:  call       0x180009620
0x00000001800060a3:  jmp        0x180006007
0x00000001800060a8:  int3
0x00000001800060a9:  int3
0x00000001800060aa:  int3
0x00000001800060ab:  int3
0x00000001800060ac:  int3
0x00000001800060ad:  int3
0x00000001800060ae:  int3
0x00000001800060af:  int3

; === RobloxPlayerExecutor.so compute_hwid (0x1800060b0..0x18000664d) ===
0x00000001800060b0:  mov        qword ptr [rsp + 0x10], rbx
0x00000001800060b5:  mov        qword ptr [rsp + 0x18], rsi
0x00000001800060ba:  mov        qword ptr [rsp + 0x20], rdi
0x00000001800060bf:  push       rbp
0x00000001800060c0:  push       r14
0x00000001800060c2:  push       r15
0x00000001800060c4:  lea        rbp, [rsp - 0x47]
0x00000001800060c9:  sub        rsp, 0xd0
0x00000001800060d0:  mov        rax, qword ptr [rip + 0x2e72a9]
0x00000001800060d7:  xor        rax, rsp
0x00000001800060da:  mov        qword ptr [rbp + 0x37], rax
0x00000001800060de:  mov        rsi, rcx
0x00000001800060e1:  mov        qword ptr [rbp - 0x41], rcx
0x00000001800060e5:  xor        edi, edi
0x00000001800060e7:  mov        dword ptr [rbp - 0x49], edi
0x00000001800060ea:  xorps      xmm0, xmm0
0x00000001800060ed:  movups     xmmword ptr [rbp - 0x31], xmm0
0x00000001800060f1:  mov        qword ptr [rbp - 0x21], rdi
0x00000001800060f5:  mov        qword ptr [rbp - 0x19], rdi
0x00000001800060f9:  mov        qword ptr [rbp - 0x21], rdi
0x00000001800060fd:  mov        qword ptr [rbp - 0x19], 0xf
0x0000000180006105:  mov        byte ptr [rbp - 0x31], dil
0x0000000180006109:  lea        rcx, [rip + 0x226b50]
0x0000000180006110:  call       qword ptr [rip + 0x2163ea]
0x0000000180006116:  test       rax, rax
0x0000000180006119:  jne        0x180006120
0x000000018000611b:  xor        r14b, r14b
0x000000018000611e:  jmp        0x18000616e
0x0000000180006120:  lea        rdx, [rip + 0x226b49]
0x0000000180006127:  mov        rcx, rax
0x000000018000612a:  call       qword ptr [rip + 0x2162d8]
0x0000000180006130:  mov        rbx, rax
0x0000000180006133:  test       rax, rax
0x0000000180006136:  jne        0x18000613d
0x0000000180006138:  xor        r14b, r14b
0x000000018000613b:  jmp        0x18000616e
0x000000018000613d:  mov        word ptr [rbp - 0x11], di
0x0000000180006141:  mov        word ptr [rbp - 0x39], di
0x0000000180006145:  call       qword ptr [rip + 0x2163bd]
0x000000018000614b:  mov        rcx, rax
0x000000018000614e:  lea        r8, [rbp - 0x39]
0x0000000180006152:  lea        rdx, [rbp - 0x11]
0x0000000180006156:  call       rbx
0x0000000180006158:  test       eax, eax
0x000000018000615a:  jne        0x180006161
0x000000018000615c:  xor        r14b, r14b
0x000000018000615f:  jmp        0x18000616e
0x0000000180006161:  mov        eax, 0xaa64
0x0000000180006166:  cmp        word ptr [rbp - 0x39], ax
0x000000018000616a:  sete       r14b
0x000000018000616e:  lea        rcx, [rbp - 9]
0x0000000180006172:  call       0x180005b80
0x0000000180006177:  nop
0x0000000180006178:  mov        r8, qword ptr [rax + 0x10]
0x000000018000617c:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000180006181:  jbe        0x180006186
0x0000000180006183:  mov        rax, qword ptr [rax]
0x0000000180006186:  mov        rdx, rax
0x0000000180006189:  lea        rcx, [rbp - 0x31]
0x000000018000618d:  call       0x1800092b0
0x0000000180006192:  nop
0x0000000180006193:  lea        rcx, [rbp - 9]
0x0000000180006197:  call       0x180009930
0x000000018000619c:  xorps      xmm0, xmm0
0x000000018000619f:  movups     xmmword ptr [rbp - 9], xmm0
0x00000001800061a3:  xor        eax, eax
0x00000001800061a5:  xor        ecx, ecx
0x00000001800061a7:  cpuid
0x00000001800061a9:  mov        dword ptr [rbp - 9], eax
0x00000001800061ac:  mov        byte ptr [rbp + 3], 0
0x00000001800061b0:  mov        dword ptr [rbp - 9], ebx
0x00000001800061b3:  mov        dword ptr [rbp - 5], edx
0x00000001800061b6:  mov        dword ptr [rbp - 1], ecx
0x00000001800061b9:  mov        rdx, qword ptr [rbp - 0x21]
0x00000001800061bd:  mov        rbx, qword ptr [rbp - 0x19]
0x00000001800061c1:  mov        rax, rbx
0x00000001800061c4:  sub        rax, rdx
0x00000001800061c7:  cmp        rax, 0xc
0x00000001800061cb:  jb         0x1800061f7
0x00000001800061cd:  lea        rax, [rdx + 0xc]
0x00000001800061d1:  mov        qword ptr [rbp - 0x21], rax
0x00000001800061d5:  lea        rax, [rbp - 0x31]
0x00000001800061d9:  cmp        rbx, 0xf
0x00000001800061dd:  cmova      rax, qword ptr [rbp - 0x31]
0x00000001800061e2:  movsd      xmm0, qword ptr [rbp - 9]
0x00000001800061e7:  movsd      qword ptr [rax + rdx], xmm0
0x00000001800061ec:  mov        dword ptr [rax + rdx + 8], ecx
0x00000001800061f0:  mov        byte ptr [rax + rdx + 0xc], 0
0x00000001800061f5:  jmp        0x180006217
0x00000001800061f7:  mov        qword ptr [rsp + 0x20], 0xc
0x0000000180006200:  lea        r9, [rbp - 9]
0x0000000180006204:  movzx      r8d, byte ptr [rbp - 0x39]
0x0000000180006209:  mov        edx, 0xc
0x000000018000620e:  lea        rcx, [rbp - 0x31]
0x0000000180006212:  call       0x1800096d0
0x0000000180006217:  mov        eax, 1
0x000000018000621c:  xor        ecx, ecx
0x000000018000621e:  cpuid
0x0000000180006220:  mov        dword ptr [rbp - 9], eax
0x0000000180006223:  mov        dword ptr [rbp - 5], ebx
0x0000000180006226:  mov        dword ptr [rbp - 1], ecx
0x0000000180006229:  mov        eax, edx
0x000000018000622b:  btr        eax, 0x1c
0x000000018000622f:  test       r14b, r14b
0x0000000180006232:  cmovne     edx, eax
0x0000000180006235:  mov        r8d, edx
0x0000000180006238:  lea        rdx, [rip + 0x226a75]
0x000000018000623f:  lea        rcx, [rbp + 0x17]
0x0000000180006243:  call       qword ptr [rip + 0x2164d7]
0x0000000180006249:  movsxd     r15, eax
0x000000018000624c:  mov        rcx, qword ptr [rbp - 0x21]
0x0000000180006250:  mov        rdx, qword ptr [rbp - 0x19]
0x0000000180006254:  mov        rax, rdx
0x0000000180006257:  sub        rax, rcx
0x000000018000625a:  cmp        r15, rax
0x000000018000625d:  ja         0x18000628d
0x000000018000625f:  lea        rax, [r15 + rcx]
0x0000000180006263:  mov        qword ptr [rbp - 0x21], rax
0x0000000180006267:  lea        rbx, [rbp - 0x31]
0x000000018000626b:  cmp        rdx, 0xf
0x000000018000626f:  cmova      rbx, qword ptr [rbp - 0x31]
0x0000000180006274:  add        rbx, rcx
0x0000000180006277:  mov        r8, r15
0x000000018000627a:  lea        rdx, [rbp + 0x17]
0x000000018000627e:  mov        rcx, rbx
0x0000000180006281:  call       0x1801fe3d0
0x0000000180006286:  mov        byte ptr [rbx + r15], 0
0x000000018000628b:  jmp        0x1800062a7
0x000000018000628d:  mov        qword ptr [rsp + 0x20], r15
0x0000000180006292:  lea        r9, [rbp + 0x17]
0x0000000180006296:  movzx      r8d, byte ptr [rbp - 0x39]
0x000000018000629b:  mov        rdx, r15
0x000000018000629e:  lea        rcx, [rbp - 0x31]
0x00000001800062a2:  call       0x1800096d0
0x00000001800062a7:  mov        dword ptr [rbp - 0xd], edi
0x00000001800062aa:  mov        dword ptr [rsp + 0x38], edi
0x00000001800062ae:  mov        qword ptr [rsp + 0x30], rdi
0x00000001800062b3:  mov        qword ptr [rsp + 0x28], rdi
0x00000001800062b8:  mov        qword ptr [rsp + 0x20], rdi
0x00000001800062bd:  lea        r9, [rbp - 0xd]
0x00000001800062c1:  xor        r8d, r8d
0x00000001800062c4:  xor        edx, edx
0x00000001800062c6:  lea        rcx, [rip + 0x2269eb]
0x00000001800062cd:  call       qword ptr [rip + 0x21623d]
0x00000001800062d3:  mov        r8d, dword ptr [rbp - 0xd]
0x00000001800062d7:  lea        rdx, [rip + 0x2269e2]
0x00000001800062de:  lea        rcx, [rbp + 0x17]
0x00000001800062e2:  call       qword ptr [rip + 0x216438]
0x00000001800062e8:  movsxd     r15, eax
0x00000001800062eb:  mov        rcx, qword ptr [rbp - 0x21]
0x00000001800062ef:  mov        rdx, qword ptr [rbp - 0x19]
0x00000001800062f3:  mov        rax, rdx
0x00000001800062f6:  sub        rax, rcx
0x00000001800062f9:  cmp        r15, rax
0x00000001800062fc:  ja         0x18000632c
0x00000001800062fe:  lea        rax, [rcx + r15]
0x0000000180006302:  mov        qword ptr [rbp - 0x21], rax
0x0000000180006306:  lea        rbx, [rbp - 0x31]
0x000000018000630a:  cmp        rdx, 0xf
0x000000018000630e:  cmova      rbx, qword ptr [rbp - 0x31]
0x0000000180006313:  add        rbx, rcx
0x0000000180006316:  mov        r8, r15
0x0000000180006319:  lea        rdx, [rbp + 0x17]
0x000000018000631d:  mov        rcx, rbx
0x0000000180006320:  call       0x1801fe3d0
0x0000000180006325:  mov        byte ptr [rbx + r15], 0
0x000000018000632a:  jmp        0x180006346
0x000000018000632c:  mov        qword ptr [rsp + 0x20], r15
0x0000000180006331:  lea        r9, [rbp + 0x17]
0x0000000180006335:  movzx      r8d, byte ptr [rbp - 0x39]
0x000000018000633a:  mov        rdx, r15
0x000000018000633d:  lea        rcx, [rbp - 0x31]
0x0000000180006341:  call       0x1800096d0
0x0000000180006346:  test       r14b, r14b
0x0000000180006349:  je         0x180006363
0x000000018000634b:  mov        r8d, 5
0x0000000180006351:  lea        rdx, [rip + 0x22696c]
0x0000000180006358:  lea        rcx, [rbp - 0x31]
0x000000018000635c:  call       0x1800092b0
0x0000000180006361:  jmp        0x180006391
0x0000000180006363:  lea        rcx, [rbp - 9]
0x0000000180006367:  call       0x180005e80
0x000000018000636c:  nop
0x000000018000636d:  mov        r8, qword ptr [rax + 0x10]
0x0000000180006371:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000180006376:  jbe        0x18000637b
0x0000000180006378:  mov        rax, qword ptr [rax]
0x000000018000637b:  mov        rdx, rax
0x000000018000637e:  lea        rcx, [rbp - 0x31]
0x0000000180006382:  call       0x1800092b0
0x0000000180006387:  nop
0x0000000180006388:  lea        rcx, [rbp - 9]
0x000000018000638c:  call       0x180009930
0x0000000180006391:  lea        rcx, [rbp - 0x31]
0x0000000180006395:  cmp        qword ptr [rbp - 0x19], 0xf
0x000000018000639a:  cmova      rcx, qword ptr [rbp - 0x31]
0x000000018000639f:  lea        rax, [rbp - 9]
0x00000001800063a3:  mov        qword ptr [rsp + 0x30], rax
0x00000001800063a8:  mov        qword ptr [rsp + 0x28], 4
0x00000001800063b1:  lea        rax, [rip + 0x226914]
0x00000001800063b8:  mov        qword ptr [rsp + 0x20], rax
0x00000001800063bd:  xor        r9d, r9d
0x00000001800063c0:  xor        r8d, r8d
0x00000001800063c3:  mov        rdx, qword ptr [rbp - 0x21]
0x00000001800063c7:  call       0x18000c430
0x00000001800063cc:  lea        rax, [rbp - 0x31]
0x00000001800063d0:  cmp        qword ptr [rbp - 0x19], 0xf
0x00000001800063d5:  cmova      rax, qword ptr [rbp - 0x31]
0x00000001800063da:  mov        rcx, qword ptr [rbp - 0x21]
0x00000001800063de:  test       rcx, rcx
0x00000001800063e1:  je         0x1800063f0
0x00000001800063e3:  mov        byte ptr [rax], 0
0x00000001800063e6:  lea        rax, [rax + 1]
0x00000001800063ea:  sub        rcx, 1
0x00000001800063ee:  jne        0x1800063e3
0x00000001800063f0:  xorps      xmm0, xmm0
0x00000001800063f3:  movups     xmmword ptr [rsi], xmm0
0x00000001800063f6:  mov        qword ptr [rsi + 0x10], rdi
0x00000001800063fa:  mov        qword ptr [rsi + 0x18], 0xf
0x0000000180006402:  mov        byte ptr [rsi], 0
0x0000000180006405:  mov        ebx, 2
0x000000018000640a:  mov        dword ptr [rbp - 0x49], ebx
0x000000018000640d:  mov        byte ptr [rsp + 0x20], 0
0x0000000180006412:  mov        r9d, 0x40
0x0000000180006418:  movzx      r8d, byte ptr [rbp - 0x39]
0x000000018000641d:  mov        edx, r9d
0x0000000180006420:  mov        rcx, rsi
0x0000000180006423:  call       0x18000d590
0x0000000180006428:  lea        r8, [rip + 0x226d49]
0x000000018000642f:  nop
0x0000000180006430:  movzx      ecx, byte ptr [rbp + rdi - 9]
0x0000000180006435:  mov        eax, ecx
0x0000000180006437:  shr        rax, 4
0x000000018000643b:  movzx      edx, byte ptr [rax + r8]
0x0000000180006440:  mov        rax, rsi
0x0000000180006443:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006448:  jbe        0x18000644d
0x000000018000644a:  mov        rax, qword ptr [rsi]
0x000000018000644d:  mov        byte ptr [rax + rdi*2], dl
0x0000000180006450:  and        ecx, 0xf
0x0000000180006453:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006458:  mov        rax, rsi
0x000000018000645b:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006460:  jbe        0x180006465
0x0000000180006462:  mov        rax, qword ptr [rsi]
0x0000000180006465:  mov        byte ptr [rax + rdi*2 + 1], dl
0x0000000180006469:  movzx      ecx, byte ptr [rbp + rdi - 8]
0x000000018000646e:  mov        eax, ecx
0x0000000180006470:  shr        rax, 4
0x0000000180006474:  movzx      edx, byte ptr [rax + r8]
0x0000000180006479:  mov        rax, rsi
0x000000018000647c:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006481:  jbe        0x180006486
0x0000000180006483:  mov        rax, qword ptr [rsi]
0x0000000180006486:  mov        byte ptr [rax + rdi*2 + 2], dl
0x000000018000648a:  and        ecx, 0xf
0x000000018000648d:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006492:  mov        rax, rsi
0x0000000180006495:  cmp        qword ptr [rsi + 0x18], 0xf
0x000000018000649a:  jbe        0x18000649f
0x000000018000649c:  mov        rax, qword ptr [rsi]
0x000000018000649f:  mov        byte ptr [rax + rdi*2 + 3], dl
0x00000001800064a3:  movzx      ecx, byte ptr [rbp + rdi - 7]
0x00000001800064a8:  mov        eax, ecx
0x00000001800064aa:  shr        rax, 4
0x00000001800064ae:  movzx      edx, byte ptr [rax + r8]
0x00000001800064b3:  mov        rax, rsi
0x00000001800064b6:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800064bb:  jbe        0x1800064c0
0x00000001800064bd:  mov        rax, qword ptr [rsi]
0x00000001800064c0:  mov        byte ptr [rax + rdi*2 + 4], dl
0x00000001800064c4:  and        ecx, 0xf
0x00000001800064c7:  movzx      edx, byte ptr [rcx + r8]
0x00000001800064cc:  mov        rax, rsi
0x00000001800064cf:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800064d4:  jbe        0x1800064d9
0x00000001800064d6:  mov        rax, qword ptr [rsi]
0x00000001800064d9:  mov        byte ptr [rax + rdi*2 + 5], dl
0x00000001800064dd:  movzx      ecx, byte ptr [rbp + rdi - 6]
0x00000001800064e2:  mov        eax, ecx
0x00000001800064e4:  shr        rax, 4
0x00000001800064e8:  movzx      edx, byte ptr [rax + r8]
0x00000001800064ed:  mov        rax, rsi
0x00000001800064f0:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800064f5:  jbe        0x1800064fa
0x00000001800064f7:  mov        rax, qword ptr [rsi]
0x00000001800064fa:  mov        byte ptr [rax + rdi*2 + 6], dl
0x00000001800064fe:  and        ecx, 0xf
0x0000000180006501:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006506:  mov        rax, rsi
0x0000000180006509:  cmp        qword ptr [rsi + 0x18], 0xf
0x000000018000650e:  jbe        0x180006513
0x0000000180006510:  mov        rax, qword ptr [rsi]
0x0000000180006513:  mov        byte ptr [rax + rdi*2 + 7], dl
0x0000000180006517:  movzx      ecx, byte ptr [rbp + rdi - 5]
0x000000018000651c:  mov        eax, ecx
0x000000018000651e:  shr        rax, 4
0x0000000180006522:  movzx      edx, byte ptr [rax + r8]
0x0000000180006527:  mov        rax, rsi
0x000000018000652a:  cmp        qword ptr [rsi + 0x18], 0xf
0x000000018000652f:  jbe        0x180006534
0x0000000180006531:  mov        rax, qword ptr [rsi]
0x0000000180006534:  mov        byte ptr [rax + rdi*2 + 8], dl
0x0000000180006538:  and        ecx, 0xf
0x000000018000653b:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006540:  mov        rax, rsi
0x0000000180006543:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006548:  jbe        0x18000654d
0x000000018000654a:  mov        rax, qword ptr [rsi]
0x000000018000654d:  mov        byte ptr [rax + rdi*2 + 9], dl
0x0000000180006551:  movzx      ecx, byte ptr [rbp + rdi - 4]
0x0000000180006556:  mov        eax, ecx
0x0000000180006558:  shr        rax, 4
0x000000018000655c:  movzx      edx, byte ptr [rax + r8]
0x0000000180006561:  mov        rax, rsi
0x0000000180006564:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006569:  jbe        0x18000656e
0x000000018000656b:  mov        rax, qword ptr [rsi]
0x000000018000656e:  mov        byte ptr [rax + rdi*2 + 0xa], dl
0x0000000180006572:  and        ecx, 0xf
0x0000000180006575:  movzx      edx, byte ptr [rcx + r8]
0x000000018000657a:  mov        rax, rsi
0x000000018000657d:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006582:  jbe        0x180006587
0x0000000180006584:  mov        rax, qword ptr [rsi]
0x0000000180006587:  mov        byte ptr [rax + rdi*2 + 0xb], dl
0x000000018000658b:  movzx      ecx, byte ptr [rbp + rdi - 3]
0x0000000180006590:  mov        eax, ecx
0x0000000180006592:  shr        rax, 4
0x0000000180006596:  movzx      edx, byte ptr [rax + r8]
0x000000018000659b:  mov        rax, rsi
0x000000018000659e:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800065a3:  jbe        0x1800065a8
0x00000001800065a5:  mov        rax, qword ptr [rsi]
0x00000001800065a8:  mov        byte ptr [rax + rdi*2 + 0xc], dl
0x00000001800065ac:  and        ecx, 0xf
0x00000001800065af:  movzx      edx, byte ptr [rcx + r8]
0x00000001800065b4:  mov        rax, rsi
0x00000001800065b7:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800065bc:  jbe        0x1800065c1
0x00000001800065be:  mov        rax, qword ptr [rsi]
0x00000001800065c1:  mov        byte ptr [rax + rdi*2 + 0xd], dl
0x00000001800065c5:  movzx      ecx, byte ptr [rbp + rdi - 2]
0x00000001800065ca:  mov        eax, ecx
0x00000001800065cc:  shr        rax, 4
0x00000001800065d0:  movzx      edx, byte ptr [rax + r8]
0x00000001800065d5:  mov        rax, rsi
0x00000001800065d8:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800065dd:  jbe        0x1800065e2
0x00000001800065df:  mov        rax, qword ptr [rsi]
0x00000001800065e2:  mov        byte ptr [rax + rdi*2 + 0xe], dl
0x00000001800065e6:  and        ecx, 0xf
0x00000001800065e9:  movzx      edx, byte ptr [rcx + r8]
0x00000001800065ee:  mov        rax, rsi
0x00000001800065f1:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800065f6:  jbe        0x1800065fb
0x00000001800065f8:  mov        rax, qword ptr [rsi]
0x00000001800065fb:  mov        byte ptr [rax + rdi*2 + 0xf], dl
0x00000001800065ff:  add        rdi, 8
0x0000000180006603:  cmp        rdi, 0x20
0x0000000180006607:  jb         0x180006430
0x000000018000660d:  and        ebx, 0xfffffffd
0x0000000180006610:  mov        dword ptr [rbp - 0x49], ebx
0x0000000180006613:  or         ebx, 1
0x0000000180006616:  mov        dword ptr [rbp - 0x49], ebx
0x0000000180006619:  lea        rcx, [rbp - 0x31]
0x000000018000661d:  call       0x180009930
0x0000000180006622:  mov        rax, rsi
0x0000000180006625:  mov        rcx, qword ptr [rbp + 0x37]
0x0000000180006629:  xor        rcx, rsp
0x000000018000662c:  call       0x1801c4e00
0x0000000180006631:  lea        r11, [rsp + 0xd0]
0x0000000180006639:  mov        rbx, qword ptr [r11 + 0x28]
0x000000018000663d:  mov        rsi, qword ptr [r11 + 0x30]
0x0000000180006641:  mov        rdi, qword ptr [r11 + 0x38]
0x0000000180006645:  mov        rsp, r11
0x0000000180006648:  pop        r15
0x000000018000664a:  pop        r14
0x000000018000664c:  pop        rbp
0x000000018000664d:  ret

; === RobloxPlayerExecutor.so compute_legacy_hwid (0x180006650..0x180006b58) ===
0x0000000180006650:  mov        qword ptr [rsp + 0x10], rbx
0x0000000180006655:  mov        qword ptr [rsp + 0x18], rsi
0x000000018000665a:  push       rbp
0x000000018000665b:  push       rdi
0x000000018000665c:  push       r14
0x000000018000665e:  lea        rbp, [rsp - 0x47]
0x0000000180006663:  sub        rsp, 0xc0
0x000000018000666a:  mov        rax, qword ptr [rip + 0x2e6d0f]
0x0000000180006671:  xor        rax, rsp
0x0000000180006674:  mov        qword ptr [rbp + 0x3f], rax
0x0000000180006678:  mov        rsi, rcx
0x000000018000667b:  mov        qword ptr [rbp - 0x31], rcx
0x000000018000667f:  xor        edi, edi
0x0000000180006681:  mov        dword ptr [rbp - 0x35], edi
0x0000000180006684:  xorps      xmm0, xmm0
0x0000000180006687:  movups     xmmword ptr [rbp - 0x29], xmm0
0x000000018000668b:  mov        qword ptr [rbp - 0x19], rdi
0x000000018000668f:  mov        qword ptr [rbp - 0x11], rdi
0x0000000180006693:  mov        qword ptr [rbp - 0x19], rdi
0x0000000180006697:  mov        qword ptr [rbp - 0x11], 0xf
0x000000018000669f:  mov        byte ptr [rbp - 0x29], dil
0x00000001800066a3:  lea        rcx, [rbp - 1]
0x00000001800066a7:  call       0x180005b80
0x00000001800066ac:  nop
0x00000001800066ad:  mov        r8, qword ptr [rax + 0x10]
0x00000001800066b1:  cmp        qword ptr [rax + 0x18], 0xf
0x00000001800066b6:  jbe        0x1800066bb
0x00000001800066b8:  mov        rax, qword ptr [rax]
0x00000001800066bb:  mov        rdx, rax
0x00000001800066be:  lea        rcx, [rbp - 0x29]
0x00000001800066c2:  call       0x1800092b0
0x00000001800066c7:  nop
0x00000001800066c8:  lea        rcx, [rbp - 1]
0x00000001800066cc:  call       0x180009930
0x00000001800066d1:  xorps      xmm0, xmm0
0x00000001800066d4:  movups     xmmword ptr [rbp - 1], xmm0
0x00000001800066d8:  xor        eax, eax
0x00000001800066da:  xor        ecx, ecx
0x00000001800066dc:  cpuid
0x00000001800066de:  mov        dword ptr [rbp - 1], eax
0x00000001800066e1:  mov        byte ptr [rbp + 0xb], 0
0x00000001800066e5:  mov        dword ptr [rbp - 1], ebx
0x00000001800066e8:  mov        dword ptr [rbp + 3], edx
0x00000001800066eb:  mov        dword ptr [rbp + 7], ecx
0x00000001800066ee:  mov        rdx, qword ptr [rbp - 0x19]
0x00000001800066f2:  mov        rbx, qword ptr [rbp - 0x11]
0x00000001800066f6:  mov        rax, rbx
0x00000001800066f9:  sub        rax, rdx
0x00000001800066fc:  cmp        rax, 0xc
0x0000000180006700:  jb         0x18000672c
0x0000000180006702:  lea        rax, [rdx + 0xc]
0x0000000180006706:  mov        qword ptr [rbp - 0x19], rax
0x000000018000670a:  lea        rax, [rbp - 0x29]
0x000000018000670e:  cmp        rbx, 0xf
0x0000000180006712:  cmova      rax, qword ptr [rbp - 0x29]
0x0000000180006717:  movsd      xmm0, qword ptr [rbp - 1]
0x000000018000671c:  movsd      qword ptr [rax + rdx], xmm0
0x0000000180006721:  mov        dword ptr [rax + rdx + 8], ecx
0x0000000180006725:  mov        byte ptr [rax + rdx + 0xc], 0
0x000000018000672a:  jmp        0x18000674c
0x000000018000672c:  mov        qword ptr [rsp + 0x20], 0xc
0x0000000180006735:  lea        r9, [rbp - 1]
0x0000000180006739:  movzx      r8d, byte ptr [rbp - 0x39]
0x000000018000673e:  mov        edx, 0xc
0x0000000180006743:  lea        rcx, [rbp - 0x29]
0x0000000180006747:  call       0x1800096d0
0x000000018000674c:  mov        eax, 1
0x0000000180006751:  xor        ecx, ecx
0x0000000180006753:  cpuid
0x0000000180006755:  mov        dword ptr [rbp - 1], eax
0x0000000180006758:  mov        dword ptr [rbp + 3], ebx
0x000000018000675b:  mov        dword ptr [rbp + 7], ecx
0x000000018000675e:  mov        r8d, edx
0x0000000180006761:  lea        rdx, [rip + 0x22654c]
0x0000000180006768:  lea        rcx, [rbp + 0x1f]
0x000000018000676c:  call       qword ptr [rip + 0x215fae]
0x0000000180006772:  movsxd     r14, eax
0x0000000180006775:  mov        rcx, qword ptr [rbp - 0x19]
0x0000000180006779:  mov        rdx, qword ptr [rbp - 0x11]
0x000000018000677d:  mov        rax, rdx
0x0000000180006780:  sub        rax, rcx
0x0000000180006783:  cmp        r14, rax
0x0000000180006786:  ja         0x1800067b6
0x0000000180006788:  lea        rax, [rcx + r14]
0x000000018000678c:  mov        qword ptr [rbp - 0x19], rax
0x0000000180006790:  lea        rbx, [rbp - 0x29]
0x0000000180006794:  cmp        rdx, 0xf
0x0000000180006798:  cmova      rbx, qword ptr [rbp - 0x29]
0x000000018000679d:  add        rbx, rcx
0x00000001800067a0:  mov        r8, r14
0x00000001800067a3:  lea        rdx, [rbp + 0x1f]
0x00000001800067a7:  mov        rcx, rbx
0x00000001800067aa:  call       0x1801fe3d0
0x00000001800067af:  mov        byte ptr [rbx + r14], 0
0x00000001800067b4:  jmp        0x1800067d0
0x00000001800067b6:  mov        qword ptr [rsp + 0x20], r14
0x00000001800067bb:  lea        r9, [rbp + 0x1f]
0x00000001800067bf:  movzx      r8d, byte ptr [rbp - 0x39]
0x00000001800067c4:  mov        rdx, r14
0x00000001800067c7:  lea        rcx, [rbp - 0x29]
0x00000001800067cb:  call       0x1800096d0
0x00000001800067d0:  mov        dword ptr [rbp - 9], edi
0x00000001800067d3:  mov        dword ptr [rsp + 0x38], edi
0x00000001800067d7:  mov        qword ptr [rsp + 0x30], rdi
0x00000001800067dc:  mov        qword ptr [rsp + 0x28], rdi
0x00000001800067e1:  mov        qword ptr [rsp + 0x20], rdi
0x00000001800067e6:  lea        r9, [rbp - 9]
0x00000001800067ea:  xor        r8d, r8d
0x00000001800067ed:  xor        edx, edx
0x00000001800067ef:  lea        rcx, [rip + 0x2264c2]
0x00000001800067f6:  call       qword ptr [rip + 0x215d14]
0x00000001800067fc:  mov        r8d, dword ptr [rbp - 9]
0x0000000180006800:  lea        rdx, [rip + 0x2264b9]
0x0000000180006807:  lea        rcx, [rbp + 0x1f]
0x000000018000680b:  call       qword ptr [rip + 0x215f0f]
0x0000000180006811:  movsxd     r14, eax
0x0000000180006814:  mov        rcx, qword ptr [rbp - 0x19]
0x0000000180006818:  mov        rdx, qword ptr [rbp - 0x11]
0x000000018000681c:  mov        rax, rdx
0x000000018000681f:  sub        rax, rcx
0x0000000180006822:  cmp        r14, rax
0x0000000180006825:  ja         0x180006855
0x0000000180006827:  lea        rax, [rcx + r14]
0x000000018000682b:  mov        qword ptr [rbp - 0x19], rax
0x000000018000682f:  lea        rbx, [rbp - 0x29]
0x0000000180006833:  cmp        rdx, 0xf
0x0000000180006837:  cmova      rbx, qword ptr [rbp - 0x29]
0x000000018000683c:  add        rbx, rcx
0x000000018000683f:  mov        r8, r14
0x0000000180006842:  lea        rdx, [rbp + 0x1f]
0x0000000180006846:  mov        rcx, rbx
0x0000000180006849:  call       0x1801fe3d0
0x000000018000684e:  mov        byte ptr [rbx + r14], 0
0x0000000180006853:  jmp        0x18000686f
0x0000000180006855:  mov        qword ptr [rsp + 0x20], r14
0x000000018000685a:  lea        r9, [rbp + 0x1f]
0x000000018000685e:  movzx      r8d, byte ptr [rbp - 0x39]
0x0000000180006863:  mov        rdx, r14
0x0000000180006866:  lea        rcx, [rbp - 0x29]
0x000000018000686a:  call       0x1800096d0
0x000000018000686f:  lea        rcx, [rbp - 1]
0x0000000180006873:  call       0x180005cb0
0x0000000180006878:  nop
0x0000000180006879:  mov        r8, qword ptr [rax + 0x10]
0x000000018000687d:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000180006882:  jbe        0x180006887
0x0000000180006884:  mov        rax, qword ptr [rax]
0x0000000180006887:  mov        rdx, rax
0x000000018000688a:  lea        rcx, [rbp - 0x29]
0x000000018000688e:  call       0x1800092b0
0x0000000180006893:  nop
0x0000000180006894:  lea        rcx, [rbp - 1]
0x0000000180006898:  call       0x180009930
0x000000018000689d:  lea        rcx, [rbp - 0x29]
0x00000001800068a1:  cmp        qword ptr [rbp - 0x11], 0xf
0x00000001800068a6:  cmova      rcx, qword ptr [rbp - 0x29]
0x00000001800068ab:  lea        rax, [rbp - 1]
0x00000001800068af:  mov        qword ptr [rsp + 0x30], rax
0x00000001800068b4:  mov        qword ptr [rsp + 0x28], 4
0x00000001800068bd:  lea        rax, [rip + 0x226408]
0x00000001800068c4:  mov        qword ptr [rsp + 0x20], rax
0x00000001800068c9:  xor        r9d, r9d
0x00000001800068cc:  xor        r8d, r8d
0x00000001800068cf:  mov        rdx, qword ptr [rbp - 0x19]
0x00000001800068d3:  call       0x18000c430
0x00000001800068d8:  lea        rax, [rbp - 0x29]
0x00000001800068dc:  cmp        qword ptr [rbp - 0x11], 0xf
0x00000001800068e1:  cmova      rax, qword ptr [rbp - 0x29]
0x00000001800068e6:  mov        rcx, qword ptr [rbp - 0x19]
0x00000001800068ea:  test       rcx, rcx
0x00000001800068ed:  je         0x1800068fd
0x00000001800068ef:  nop
0x00000001800068f0:  mov        byte ptr [rax], 0
0x00000001800068f3:  lea        rax, [rax + 1]
0x00000001800068f7:  sub        rcx, 1
0x00000001800068fb:  jne        0x1800068f0
0x00000001800068fd:  xorps      xmm0, xmm0
0x0000000180006900:  movups     xmmword ptr [rsi], xmm0
0x0000000180006903:  mov        qword ptr [rsi + 0x10], rdi
0x0000000180006907:  mov        qword ptr [rsi + 0x18], 0xf
0x000000018000690f:  mov        byte ptr [rsi], 0
0x0000000180006912:  mov        ebx, 2
0x0000000180006917:  mov        dword ptr [rbp - 0x35], ebx
0x000000018000691a:  mov        byte ptr [rsp + 0x20], 0
0x000000018000691f:  mov        r9d, 0x40
0x0000000180006925:  movzx      r8d, byte ptr [rbp - 0x39]
0x000000018000692a:  mov        edx, r9d
0x000000018000692d:  mov        rcx, rsi
0x0000000180006930:  call       0x18000d590
0x0000000180006935:  lea        r8, [rip + 0x22683c]
0x000000018000693c:  nop        dword ptr [rax]
0x0000000180006940:  movzx      ecx, byte ptr [rbp + rdi - 1]
0x0000000180006945:  mov        eax, ecx
0x0000000180006947:  shr        rax, 4
0x000000018000694b:  movzx      edx, byte ptr [rax + r8]
0x0000000180006950:  mov        rax, rsi
0x0000000180006953:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006958:  jbe        0x18000695d
0x000000018000695a:  mov        rax, qword ptr [rsi]
0x000000018000695d:  mov        byte ptr [rax + rdi*2], dl
0x0000000180006960:  and        ecx, 0xf
0x0000000180006963:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006968:  mov        rax, rsi
0x000000018000696b:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006970:  jbe        0x180006975
0x0000000180006972:  mov        rax, qword ptr [rsi]
0x0000000180006975:  mov        byte ptr [rax + rdi*2 + 1], dl
0x0000000180006979:  movzx      ecx, byte ptr [rbp + rdi]
0x000000018000697e:  mov        eax, ecx
0x0000000180006980:  shr        rax, 4
0x0000000180006984:  movzx      edx, byte ptr [rax + r8]
0x0000000180006989:  mov        rax, rsi
0x000000018000698c:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006991:  jbe        0x180006996
0x0000000180006993:  mov        rax, qword ptr [rsi]
0x0000000180006996:  mov        byte ptr [rax + rdi*2 + 2], dl
0x000000018000699a:  and        ecx, 0xf
0x000000018000699d:  movzx      edx, byte ptr [rcx + r8]
0x00000001800069a2:  mov        rax, rsi
0x00000001800069a5:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800069aa:  jbe        0x1800069af
0x00000001800069ac:  mov        rax, qword ptr [rsi]
0x00000001800069af:  mov        byte ptr [rax + rdi*2 + 3], dl
0x00000001800069b3:  movzx      ecx, byte ptr [rbp + rdi + 1]
0x00000001800069b8:  mov        eax, ecx
0x00000001800069ba:  shr        rax, 4
0x00000001800069be:  movzx      edx, byte ptr [rax + r8]
0x00000001800069c3:  mov        rax, rsi
0x00000001800069c6:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800069cb:  jbe        0x1800069d0
0x00000001800069cd:  mov        rax, qword ptr [rsi]
0x00000001800069d0:  mov        byte ptr [rax + rdi*2 + 4], dl
0x00000001800069d4:  and        ecx, 0xf
0x00000001800069d7:  movzx      edx, byte ptr [rcx + r8]
0x00000001800069dc:  mov        rax, rsi
0x00000001800069df:  cmp        qword ptr [rsi + 0x18], 0xf
0x00000001800069e4:  jbe        0x1800069e9
0x00000001800069e6:  mov        rax, qword ptr [rsi]
0x00000001800069e9:  mov        byte ptr [rax + rdi*2 + 5], dl
0x00000001800069ed:  movzx      ecx, byte ptr [rbp + rdi + 2]
0x00000001800069f2:  mov        eax, ecx
0x00000001800069f4:  shr        rax, 4
0x00000001800069f8:  movzx      edx, byte ptr [rax + r8]
0x00000001800069fd:  mov        rax, rsi
0x0000000180006a00:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a05:  jbe        0x180006a0a
0x0000000180006a07:  mov        rax, qword ptr [rsi]
0x0000000180006a0a:  mov        byte ptr [rax + rdi*2 + 6], dl
0x0000000180006a0e:  and        ecx, 0xf
0x0000000180006a11:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006a16:  mov        rax, rsi
0x0000000180006a19:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a1e:  jbe        0x180006a23
0x0000000180006a20:  mov        rax, qword ptr [rsi]
0x0000000180006a23:  mov        byte ptr [rax + rdi*2 + 7], dl
0x0000000180006a27:  movzx      ecx, byte ptr [rbp + rdi + 3]
0x0000000180006a2c:  mov        eax, ecx
0x0000000180006a2e:  shr        rax, 4
0x0000000180006a32:  movzx      edx, byte ptr [rax + r8]
0x0000000180006a37:  mov        rax, rsi
0x0000000180006a3a:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a3f:  jbe        0x180006a44
0x0000000180006a41:  mov        rax, qword ptr [rsi]
0x0000000180006a44:  mov        byte ptr [rax + rdi*2 + 8], dl
0x0000000180006a48:  and        ecx, 0xf
0x0000000180006a4b:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006a50:  mov        rax, rsi
0x0000000180006a53:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a58:  jbe        0x180006a5d
0x0000000180006a5a:  mov        rax, qword ptr [rsi]
0x0000000180006a5d:  mov        byte ptr [rax + rdi*2 + 9], dl
0x0000000180006a61:  movzx      ecx, byte ptr [rbp + rdi + 4]
0x0000000180006a66:  mov        eax, ecx
0x0000000180006a68:  shr        rax, 4
0x0000000180006a6c:  movzx      edx, byte ptr [rax + r8]
0x0000000180006a71:  mov        rax, rsi
0x0000000180006a74:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a79:  jbe        0x180006a7e
0x0000000180006a7b:  mov        rax, qword ptr [rsi]
0x0000000180006a7e:  mov        byte ptr [rax + rdi*2 + 0xa], dl
0x0000000180006a82:  and        ecx, 0xf
0x0000000180006a85:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006a8a:  mov        rax, rsi
0x0000000180006a8d:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006a92:  jbe        0x180006a97
0x0000000180006a94:  mov        rax, qword ptr [rsi]
0x0000000180006a97:  mov        byte ptr [rax + rdi*2 + 0xb], dl
0x0000000180006a9b:  movzx      ecx, byte ptr [rbp + rdi + 5]
0x0000000180006aa0:  mov        eax, ecx
0x0000000180006aa2:  shr        rax, 4
0x0000000180006aa6:  movzx      edx, byte ptr [rax + r8]
0x0000000180006aab:  mov        rax, rsi
0x0000000180006aae:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006ab3:  jbe        0x180006ab8
0x0000000180006ab5:  mov        rax, qword ptr [rsi]
0x0000000180006ab8:  mov        byte ptr [rax + rdi*2 + 0xc], dl
0x0000000180006abc:  and        ecx, 0xf
0x0000000180006abf:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006ac4:  mov        rax, rsi
0x0000000180006ac7:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006acc:  jbe        0x180006ad1
0x0000000180006ace:  mov        rax, qword ptr [rsi]
0x0000000180006ad1:  mov        byte ptr [rax + rdi*2 + 0xd], dl
0x0000000180006ad5:  movzx      ecx, byte ptr [rbp + rdi + 6]
0x0000000180006ada:  mov        eax, ecx
0x0000000180006adc:  shr        rax, 4
0x0000000180006ae0:  movzx      edx, byte ptr [rax + r8]
0x0000000180006ae5:  mov        rax, rsi
0x0000000180006ae8:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006aed:  jbe        0x180006af2
0x0000000180006aef:  mov        rax, qword ptr [rsi]
0x0000000180006af2:  mov        byte ptr [rax + rdi*2 + 0xe], dl
0x0000000180006af6:  and        ecx, 0xf
0x0000000180006af9:  movzx      edx, byte ptr [rcx + r8]
0x0000000180006afe:  mov        rax, rsi
0x0000000180006b01:  cmp        qword ptr [rsi + 0x18], 0xf
0x0000000180006b06:  jbe        0x180006b0b
0x0000000180006b08:  mov        rax, qword ptr [rsi]
0x0000000180006b0b:  mov        byte ptr [rax + rdi*2 + 0xf], dl
0x0000000180006b0f:  add        rdi, 8
0x0000000180006b13:  cmp        rdi, 0x20
0x0000000180006b17:  jb         0x180006940
0x0000000180006b1d:  and        ebx, 0xfffffffd
0x0000000180006b20:  mov        dword ptr [rbp - 0x35], ebx
0x0000000180006b23:  or         ebx, 1
0x0000000180006b26:  mov        dword ptr [rbp - 0x35], ebx
0x0000000180006b29:  lea        rcx, [rbp - 0x29]
0x0000000180006b2d:  call       0x180009930
0x0000000180006b32:  mov        rax, rsi
0x0000000180006b35:  mov        rcx, qword ptr [rbp + 0x3f]
0x0000000180006b39:  xor        rcx, rsp
0x0000000180006b3c:  call       0x1801c4e00
0x0000000180006b41:  lea        r11, [rsp + 0xc0]
0x0000000180006b49:  mov        rbx, qword ptr [r11 + 0x28]
0x0000000180006b4d:  mov        rsi, qword ptr [r11 + 0x30]
0x0000000180006b51:  mov        rsp, r11
0x0000000180006b54:  pop        r14
0x0000000180006b56:  pop        rdi
0x0000000180006b57:  pop        rbp
0x0000000180006b58:  ret
