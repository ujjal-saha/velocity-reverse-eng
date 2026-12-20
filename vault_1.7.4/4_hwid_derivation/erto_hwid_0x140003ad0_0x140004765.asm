0x0000000140003ad0:  push       rbx
0x0000000140003ad2:  push       rbp
0x0000000140003ad3:  push       rsi
0x0000000140003ad4:  push       rdi
0x0000000140003ad5:  push       r14
0x0000000140003ad7:  push       r15
0x0000000140003ad9:  sub        rsp, 0xa8
0x0000000140003ae0:  mov        rax, qword ptr [rip + 0x35f5d9]
0x0000000140003ae7:  xor        rax, rsp
0x0000000140003aea:  mov        qword ptr [rsp + 0x90], rax
0x0000000140003af2:  xor        ebp, ebp
0x0000000140003af4:  mov        qword ptr [rsp + 0x38], rcx
0x0000000140003af9:  mov        qword ptr [rsp + 0x38], rbp
0x0000000140003afe:  lea        rsi, [rip - 0x3b05]
0x0000000140003b05:  mov        ebx, ebp
0x0000000140003b07:  lea        r14, [rip + 0x36251a]
0x0000000140003b0e:  mov        rdi, rcx
0x0000000140003b11:  movabs     r15, 0x82ff615ea4edda13
0x0000000140003b1b:  nop        dword ptr [rax + rax]
0x0000000140003b20:  movzx      eax, byte ptr [rsi + rbx + 0x4e958]
0x0000000140003b28:  mov        r8, rbx
0x0000000140003b2b:  mov        byte ptr [rsp + 0x30], al
0x0000000140003b2f:  mov        rdx, r15
0x0000000140003b32:  movzx      ecx, byte ptr [rsp + 0x30]
0x0000000140003b37:  call       0x140001f80
0x0000000140003b3c:  mov        byte ptr [r14 + rbx], al
0x0000000140003b40:  inc        rbx
0x0000000140003b43:  cmp        rbx, 0x20
0x0000000140003b47:  jb         0x140003b20
0x0000000140003b49:  lea        rax, [rsp + 0x38]
0x0000000140003b4e:  mov        r9d, 0x20119
0x0000000140003b54:  xor        r8d, r8d
0x0000000140003b57:  mov        qword ptr [rsp + 0x20], rax
0x0000000140003b5c:  mov        rdx, r14
0x0000000140003b5f:  mov        rcx, 0xffffffff80000002
0x0000000140003b66:  call       qword ptr [rip + 0x3d4bc]
0x0000000140003b6c:  xorps      xmm0, xmm0
0x0000000140003b6f:  test       eax, eax
0x0000000140003b71:  je         0x140003b8a
0x0000000140003b73:  movups     xmmword ptr [rdi], xmm0
0x0000000140003b76:  mov        qword ptr [rdi + 0x10], rbp
0x0000000140003b7a:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000140003b82:  mov        byte ptr [rdi], bpl
0x0000000140003b85:  jmp        0x140003c44
0x0000000140003b8a:  movups     xmmword ptr [rsp + 0x50], xmm0
0x0000000140003b8f:  mov        dword ptr [rsp + 0x40], 0x40
0x0000000140003b97:  mov        rbx, rbp
0x0000000140003b9a:  movups     xmmword ptr [rsp + 0x60], xmm0
0x0000000140003b9f:  movabs     r15, 0xea7c25e50ba9c89b
0x0000000140003ba9:  lea        r14, [rip + 0x362288]
0x0000000140003bb0:  movups     xmmword ptr [rsp + 0x70], xmm0
0x0000000140003bb5:  movups     xmmword ptr [rsp + 0x80], xmm0
0x0000000140003bbd:  nop        dword ptr [rax]
0x0000000140003bc0:  movzx      eax, byte ptr [rsi + rbx + 0x4e7a8]
0x0000000140003bc8:  mov        r8, rbx
0x0000000140003bcb:  mov        byte ptr [rsp + 0x30], al
0x0000000140003bcf:  mov        rdx, r15
0x0000000140003bd2:  movzx      ecx, byte ptr [rsp + 0x30]
0x0000000140003bd7:  call       0x140001f80
0x0000000140003bdc:  mov        byte ptr [r14 + rbx], al
0x0000000140003be0:  inc        rbx
0x0000000140003be3:  cmp        rbx, 0xc
0x0000000140003be7:  jb         0x140003bc0
0x0000000140003be9:  mov        rcx, qword ptr [rsp + 0x38]
0x0000000140003bee:  lea        rax, [rsp + 0x40]
0x0000000140003bf3:  mov        qword ptr [rsp + 0x28], rax
0x0000000140003bf8:  xor        r9d, r9d
0x0000000140003bfb:  lea        rax, [rsp + 0x50]
0x0000000140003c00:  xor        r8d, r8d
0x0000000140003c03:  mov        rdx, r14
0x0000000140003c06:  mov        qword ptr [rsp + 0x20], rax
0x0000000140003c0b:  call       qword ptr [rip + 0x3d3ef]
0x0000000140003c11:  mov        rcx, qword ptr [rsp + 0x38]
0x0000000140003c16:  call       qword ptr [rip + 0x3d404]
0x0000000140003c1c:  xorps      xmm0, xmm0
0x0000000140003c1f:  lea        rcx, [rsp + 0x50]
0x0000000140003c24:  movups     xmmword ptr [rdi], xmm0
0x0000000140003c27:  mov        qword ptr [rdi + 0x10], rbp
0x0000000140003c2b:  mov        qword ptr [rdi + 0x18], rbp
0x0000000140003c2f:  call       0x14003f010
0x0000000140003c34:  mov        r8, rax
0x0000000140003c37:  lea        rdx, [rsp + 0x50]
0x0000000140003c3c:  mov        rcx, rdi
0x0000000140003c3f:  call       0x140008730
0x0000000140003c44:  mov        rax, rdi
0x0000000140003c47:  mov        rcx, qword ptr [rsp + 0x90]
0x0000000140003c4f:  xor        rcx, rsp
0x0000000140003c52:  call       0x14001ea10
0x0000000140003c57:  add        rsp, 0xa8
0x0000000140003c5e:  pop        r15
0x0000000140003c60:  pop        r14
0x0000000140003c62:  pop        rdi
0x0000000140003c63:  pop        rsi
0x0000000140003c64:  pop        rbp
0x0000000140003c65:  pop        rbx
0x0000000140003c66:  ret        
0x0000000140003c67:  int3       
0x0000000140003c68:  int3       
0x0000000140003c69:  int3       
0x0000000140003c6a:  int3       
0x0000000140003c6b:  int3       
0x0000000140003c6c:  int3       
0x0000000140003c6d:  int3       
0x0000000140003c6e:  int3       
0x0000000140003c6f:  int3       
0x0000000140003c70:  push       rbx
0x0000000140003c72:  push       rbp
0x0000000140003c73:  push       rsi
0x0000000140003c74:  push       rdi
0x0000000140003c75:  sub        rsp, 0x48
0x0000000140003c79:  mov        rsi, rcx
0x0000000140003c7c:  mov        dword ptr [rsp + 0x78], 0
0x0000000140003c84:  lea        rdx, [rsp + 0x78]
0x0000000140003c89:  xor        ecx, ecx
0x0000000140003c8b:  call       qword ptr [rip + 0x3d3d7]
0x0000000140003c91:  mov        eax, dword ptr [rsp + 0x78]
0x0000000140003c95:  xorps      xmm0, xmm0
0x0000000140003c98:  test       eax, eax
0x0000000140003c9a:  jne        0x140003cbd
0x0000000140003c9c:  movups     xmmword ptr [rsi], xmm0
0x0000000140003c9f:  mov        qword ptr [rsi + 0x10], 0
0x0000000140003ca7:  mov        qword ptr [rsi + 0x18], 0xf
0x0000000140003caf:  mov        byte ptr [rsi], al
0x0000000140003cb1:  mov        rax, rsi
0x0000000140003cb4:  add        rsp, 0x48
0x0000000140003cb8:  pop        rdi
0x0000000140003cb9:  pop        rsi
0x0000000140003cba:  pop        rbp
0x0000000140003cbb:  pop        rbx
0x0000000140003cbc:  ret        
0x0000000140003cbd:  mov        rbp, rax
0x0000000140003cc0:  movdqu     xmmword ptr [rsp + 0x20], xmm0
0x0000000140003cc6:  xor        edi, edi
0x0000000140003cc8:  mov        qword ptr [rsp + 0x30], rdi
0x0000000140003ccd:  xor        ebx, ebx
0x0000000140003ccf:  test       eax, eax
0x0000000140003cd1:  je         0x140003d00
0x0000000140003cd3:  mov        rdx, rax
0x0000000140003cd6:  lea        rcx, [rsp + 0x20]
0x0000000140003cdb:  call       0x140009370
0x0000000140003ce0:  mov        rbx, qword ptr [rsp + 0x20]
0x0000000140003ce5:  mov        r8, rbp
0x0000000140003ce8:  xor        edx, edx
0x0000000140003cea:  mov        rcx, rbx
0x0000000140003ced:  call       0x14003ebe0
0x0000000140003cf2:  lea        rax, [rbx + rbp]
0x0000000140003cf6:  mov        qword ptr [rsp + 0x28], rax
0x0000000140003cfb:  mov        rdi, qword ptr [rsp + 0x30]
0x0000000140003d00:  lea        rdx, [rsp + 0x78]
0x0000000140003d05:  mov        rcx, rbx
0x0000000140003d08:  call       qword ptr [rip + 0x3d35a]
0x0000000140003d0e:  test       eax, eax
0x0000000140003d10:  je         0x140003d2d
0x0000000140003d12:  xorps      xmm0, xmm0
0x0000000140003d15:  movups     xmmword ptr [rsi], xmm0
0x0000000140003d18:  mov        qword ptr [rsi + 0x10], 0
0x0000000140003d20:  mov        qword ptr [rsi + 0x18], 0xf
0x0000000140003d28:  mov        byte ptr [rsi], 0
0x0000000140003d2b:  jmp        0x140003d44
0x0000000140003d2d:  mov        r8d, dword ptr [rbx + 0x194]
0x0000000140003d34:  lea        rdx, [rbx + 0x198]
0x0000000140003d3b:  mov        rcx, rsi
0x0000000140003d3e:  call       0x14000c480
0x0000000140003d43:  nop        
0x0000000140003d44:  test       rbx, rbx
0x0000000140003d47:  je         0x140003d77
0x0000000140003d49:  sub        rdi, rbx
0x0000000140003d4c:  cmp        rdi, 0x1000
0x0000000140003d53:  jb         0x140003d6c
0x0000000140003d55:  mov        rcx, qword ptr [rbx - 8]
0x0000000140003d59:  sub        rbx, rcx
0x0000000140003d5c:  lea        rax, [rbx - 8]
0x0000000140003d60:  cmp        rax, 0x1f
0x0000000140003d64:  ja         0x140003d83
0x0000000140003d66:  add        rdi, 0x27
0x0000000140003d6a:  jmp        0x140003d6f
0x0000000140003d6c:  mov        rcx, rbx
0x0000000140003d6f:  mov        rdx, rdi
0x0000000140003d72:  call       0x14001ed10
0x0000000140003d77:  mov        rax, rsi
0x0000000140003d7a:  add        rsp, 0x48
0x0000000140003d7e:  pop        rdi
0x0000000140003d7f:  pop        rsi
0x0000000140003d80:  pop        rbp
0x0000000140003d81:  pop        rbx
0x0000000140003d82:  ret        
0x0000000140003d83:  mov        ecx, 5
0x0000000140003d88:  int        0x29
0x0000000140003d8a:  int3       
0x0000000140003d8b:  int3       
0x0000000140003d8c:  int3       
0x0000000140003d8d:  int3       
0x0000000140003d8e:  int3       
0x0000000140003d8f:  int3       
0x0000000140003d90:  push       rbx
0x0000000140003d92:  push       rbp
0x0000000140003d93:  push       rsi
0x0000000140003d94:  push       rdi
0x0000000140003d95:  push       r12
0x0000000140003d97:  push       r13
0x0000000140003d99:  push       r14
0x0000000140003d9b:  push       r15
0x0000000140003d9d:  sub        rsp, 0x88
0x0000000140003da4:  mov        rax, qword ptr [rip + 0x35f315]
0x0000000140003dab:  xor        rax, rsp
0x0000000140003dae:  mov        qword ptr [rsp + 0x78], rax
0x0000000140003db3:  mov        r15, rcx
0x0000000140003db6:  mov        qword ptr [rsp + 0x40], rcx
0x0000000140003dbb:  mov        qword ptr [rsp + 0x48], rcx
0x0000000140003dc0:  xor        r9d, r9d
0x0000000140003dc3:  xor        r8d, r8d
0x0000000140003dc6:  xor        edx, edx
0x0000000140003dc8:  mov        ecx, 0x52534d42
0x0000000140003dcd:  call       qword ptr [rip + 0x3d445]
0x0000000140003dd3:  mov        ebp, eax
0x0000000140003dd5:  xorps      xmm0, xmm0
0x0000000140003dd8:  test       eax, eax
0x0000000140003dda:  jne        0x140003df8
0x0000000140003ddc:  movups     xmmword ptr [r15], xmm0
0x0000000140003de0:  mov        qword ptr [r15 + 0x10], 0
0x0000000140003de8:  mov        qword ptr [r15 + 0x18], 0xf
0x0000000140003df0:  mov        byte ptr [r15], al
0x0000000140003df3:  jmp        0x140003fcd
0x0000000140003df8:  movdqu     xmmword ptr [rsp + 0x28], xmm0
0x0000000140003dfe:  xor        r12d, r12d
0x0000000140003e01:  mov        qword ptr [rsp + 0x38], r12
0x0000000140003e06:  mov        rdx, rbp
0x0000000140003e09:  lea        rcx, [rsp + 0x28]
0x0000000140003e0e:  call       0x140009370
0x0000000140003e13:  mov        rsi, qword ptr [rsp + 0x28]
0x0000000140003e18:  lea        rdi, [rsi + rbp]
0x0000000140003e1c:  mov        r8, rbp
0x0000000140003e1f:  xor        edx, edx
0x0000000140003e21:  mov        rcx, rsi
0x0000000140003e24:  call       0x14003ebe0
0x0000000140003e29:  mov        qword ptr [rsp + 0x30], rdi
0x0000000140003e2e:  mov        r9d, ebp
0x0000000140003e31:  mov        r8, rsi
0x0000000140003e34:  xor        edx, edx
0x0000000140003e36:  mov        ecx, 0x52534d42
0x0000000140003e3b:  call       qword ptr [rip + 0x3d3d7]
0x0000000140003e41:  cmp        eax, ebp
0x0000000140003e43:  jne        0x140003eba
0x0000000140003e45:  cmp        ebp, 8
0x0000000140003e48:  jb         0x140003eba
0x0000000140003e4a:  lea        r14, [rsi + 8]
0x0000000140003e4e:  lea        rax, [rsi + 0xc]
0x0000000140003e52:  cmp        rax, rdi
0x0000000140003e55:  jae        0x140003eba
0x0000000140003e57:  movzx      edx, byte ptr [r14]
0x0000000140003e5b:  cmp        dl, 0x7f
0x0000000140003e5e:  je         0x140003eba
0x0000000140003e60:  movzx      ecx, byte ptr [r14 + 1]
0x0000000140003e65:  cmp        cl, 4
0x0000000140003e68:  jb         0x140003eba
0x0000000140003e6a:  lea        rax, [r14 + rcx]
0x0000000140003e6e:  cmp        rax, rdi
0x0000000140003e71:  ja         0x140003eba
0x0000000140003e73:  cmp        dl, 1
0x0000000140003e76:  jne        0x140003e8a
0x0000000140003e78:  cmp        cl, 0x19
0x0000000140003e7b:  jb         0x140003e8a
0x0000000140003e7d:  lea        rcx, [r14 + 0x18]
0x0000000140003e81:  cmp        rcx, rdi
0x0000000140003e84:  jb         0x140003f0d
0x0000000140003e8a:  lea        rcx, [rax + 1]
0x0000000140003e8e:  cmp        rcx, rdi
0x0000000140003e91:  jae        0x140003ead
0x0000000140003e93:  cmp        byte ptr [rax], 0
0x0000000140003e96:  jne        0x140003e9e
0x0000000140003e98:  cmp        byte ptr [rax + 1], 0
0x0000000140003e9c:  je         0x140003ead
0x0000000140003e9e:  mov        rcx, rax
0x0000000140003ea1:  inc        rax
0x0000000140003ea4:  add        rcx, 2
0x0000000140003ea8:  cmp        rcx, rdi
0x0000000140003eab:  jb         0x140003e93
0x0000000140003ead:  lea        r14, [rax + 2]
0x0000000140003eb1:  add        rax, 6
0x0000000140003eb5:  cmp        rax, rdi
0x0000000140003eb8:  jb         0x140003e57
0x0000000140003eba:  xorps      xmm0, xmm0
0x0000000140003ebd:  movups     xmmword ptr [r15], xmm0
0x0000000140003ec1:  mov        qword ptr [r15 + 0x10], r12
0x0000000140003ec5:  mov        qword ptr [r15 + 0x18], 0xf
0x0000000140003ecd:  mov        byte ptr [r15], 0
0x0000000140003ed1:  test       rsi, rsi
0x0000000140003ed4:  je         0x140003fcd
0x0000000140003eda:  mov        rdx, qword ptr [rsp + 0x38]
0x0000000140003edf:  sub        rdx, rsi
0x0000000140003ee2:  cmp        rdx, 0x1000
0x0000000140003ee9:  jb         0x140003fc5
0x0000000140003eef:  mov        rcx, qword ptr [rsi - 8]
0x0000000140003ef3:  sub        rsi, rcx
0x0000000140003ef6:  lea        rax, [rsi - 8]
0x0000000140003efa:  cmp        rax, 0x1f
0x0000000140003efe:  ja         0x140003ff1
0x0000000140003f04:  add        rdx, 0x27
0x0000000140003f08:  jmp        0x140003fc8
0x0000000140003f0d:  xorps      xmm0, xmm0
0x0000000140003f10:  xor        eax, eax
0x0000000140003f12:  movups     xmmword ptr [rsp + 0x50], xmm0
0x0000000140003f17:  movups     xmmword ptr [rsp + 0x60], xmm0
0x0000000140003f1c:  mov        byte ptr [rsp + 0x70], al
0x0000000140003f20:  mov        edi, r12d
0x0000000140003f23:  lea        r15, [rip + 0x4a8de]
0x0000000140003f2a:  movabs     r13, 0x57285ce3cda169c2
0x0000000140003f34:  lea        r12, [rip + 0x361e4d]
0x0000000140003f3b:  nop        dword ptr [rax + rax]
0x0000000140003f40:  mov        eax, edi
0x0000000140003f42:  movzx      ebp, byte ptr [rax + r14 + 8]
0x0000000140003f48:  xor        ebx, ebx
0x0000000140003f4a:  nop        word ptr [rax + rax]
0x0000000140003f50:  movzx      eax, byte ptr [r15 + rbx]
0x0000000140003f55:  mov        byte ptr [rsp + 0x20], al
0x0000000140003f59:  mov        r8, rbx
0x0000000140003f5c:  mov        rdx, r13
0x0000000140003f5f:  movzx      ecx, byte ptr [rsp + 0x20]
0x0000000140003f64:  call       0x140001f80
0x0000000140003f69:  mov        byte ptr [r12 + rbx], al
0x0000000140003f6d:  inc        rbx
0x0000000140003f70:  cmp        rbx, 5
0x0000000140003f74:  jb         0x140003f50
0x0000000140003f76:  lea        eax, [rdi + rdi]
0x0000000140003f79:  movsxd     rcx, eax
0x0000000140003f7c:  lea        rax, [rsp + 0x50]
0x0000000140003f81:  add        rcx, rax
0x0000000140003f84:  mov        r8d, ebp
0x0000000140003f87:  mov        rdx, r12
0x0000000140003f8a:  call       qword ptr [rip + 0x3d490]
0x0000000140003f90:  inc        edi
0x0000000140003f92:  cmp        edi, 0x10
0x0000000140003f95:  jl         0x140003f40
0x0000000140003f97:  xorps      xmm0, xmm0
0x0000000140003f9a:  mov        r15, qword ptr [rsp + 0x40]
0x0000000140003f9f:  movups     xmmword ptr [r15], xmm0
0x0000000140003fa3:  xor        eax, eax
0x0000000140003fa5:  mov        qword ptr [r15 + 0x10], rax
0x0000000140003fa9:  mov        qword ptr [r15 + 0x18], rax
0x0000000140003fad:  mov        r8d, 0x20
0x0000000140003fb3:  lea        rdx, [rsp + 0x50]
0x0000000140003fb8:  mov        rcx, r15
0x0000000140003fbb:  call       0x140008730
0x0000000140003fc0:  jmp        0x140003ed1
0x0000000140003fc5:  mov        rcx, rsi
0x0000000140003fc8:  call       0x14001ed10
0x0000000140003fcd:  mov        rax, r15
0x0000000140003fd0:  mov        rcx, qword ptr [rsp + 0x78]
0x0000000140003fd5:  xor        rcx, rsp
0x0000000140003fd8:  call       0x14001ea10
0x0000000140003fdd:  add        rsp, 0x88
0x0000000140003fe4:  pop        r15
0x0000000140003fe6:  pop        r14
0x0000000140003fe8:  pop        r13
0x0000000140003fea:  pop        r12
0x0000000140003fec:  pop        rdi
0x0000000140003fed:  pop        rsi
0x0000000140003fee:  pop        rbp
0x0000000140003fef:  pop        rbx
0x0000000140003ff0:  ret        
0x0000000140003ff1:  mov        ecx, 5
0x0000000140003ff6:  int        0x29
0x0000000140003ff8:  int3       
0x0000000140003ff9:  int3       
0x0000000140003ffa:  int3       
0x0000000140003ffb:  int3       
0x0000000140003ffc:  int3       
0x0000000140003ffd:  int3       
0x0000000140003ffe:  int3       
0x0000000140003fff:  int3       
0x0000000140004000:  push       rbp
0x0000000140004002:  push       rbx
0x0000000140004003:  push       rsi
0x0000000140004004:  push       rdi
0x0000000140004005:  push       r12
0x0000000140004007:  push       r13
0x0000000140004009:  push       r14
0x000000014000400b:  push       r15
0x000000014000400d:  lea        rbp, [rsp - 0x1f]
0x0000000140004012:  sub        rsp, 0xd8
0x0000000140004019:  mov        rax, qword ptr [rip + 0x35f0a0]
0x0000000140004020:  xor        rax, rsp
0x0000000140004023:  mov        qword ptr [rbp + 7], rax
0x0000000140004027:  mov        qword ptr [rbp - 0x61], rcx
0x000000014000402b:  mov        qword ptr [rbp - 0x69], rcx
0x000000014000402f:  xorps      xmm0, xmm0
0x0000000140004032:  movups     xmmword ptr [rbp - 0x59], xmm0
0x0000000140004036:  xor        r13d, r13d
0x0000000140004039:  mov        qword ptr [rbp - 0x49], r13
0x000000014000403d:  mov        qword ptr [rbp - 0x41], 0xf
0x0000000140004045:  mov        byte ptr [rbp - 0x59], r13b
0x0000000140004049:  mov        ebx, r13d
0x000000014000404c:  lea        r12, [rip - 0x4053]
0x0000000140004053:  movabs     r14, 0x38fda3b4479f5494
0x000000014000405d:  lea        rdi, [rip + 0x361f7c]
0x0000000140004064:  nop        dword ptr [rax]
0x0000000140004068:  nop        dword ptr [rax + rax]
0x0000000140004070:  movzx      eax, byte ptr [r12 + rbx + 0x4ea78]
0x0000000140004079:  mov        byte ptr [rbp - 0x79], al
0x000000014000407c:  mov        r8, rbx
0x000000014000407f:  mov        rdx, r14
0x0000000140004082:  movzx      ecx, byte ptr [rbp - 0x79]
0x0000000140004086:  call       0x140001f80
0x000000014000408b:  mov        byte ptr [rdi + rbx], al
0x000000014000408e:  inc        rbx
0x0000000140004091:  cmp        rbx, 0xd
0x0000000140004095:  jb         0x140004070
0x0000000140004097:  mov        rcx, rdi
0x000000014000409a:  call       qword ptr [rip + 0x3d160]
0x00000001400040a0:  mov        rdi, rax
0x00000001400040a3:  test       rax, rax
0x00000001400040a6:  je         0x140004134
0x00000001400040ac:  mov        rbx, r13
0x00000001400040af:  movabs     r15, 0x3ef56cfa5bd16b73
0x00000001400040b9:  lea        r14, [rip + 0x361ed0]
0x00000001400040c0:  movzx      eax, byte ptr [r12 + rbx + 0x4eaf8]
0x00000001400040c9:  mov        byte ptr [rbp - 0x79], al
0x00000001400040cc:  mov        r8, rbx
0x00000001400040cf:  mov        rdx, r15
0x00000001400040d2:  movzx      ecx, byte ptr [rbp - 0x79]
0x00000001400040d6:  call       0x140001f80
0x00000001400040db:  mov        byte ptr [r14 + rbx], al
0x00000001400040df:  inc        rbx
0x00000001400040e2:  cmp        rbx, 0x10
0x00000001400040e6:  jb         0x1400040c0
0x00000001400040e8:  mov        rdx, r14
0x00000001400040eb:  mov        rcx, rdi
0x00000001400040ee:  call       qword ptr [rip + 0x3d07c]
0x00000001400040f4:  mov        rbx, rax
0x00000001400040f7:  test       rax, rax
0x00000001400040fa:  jne        0x140004101
0x00000001400040fc:  xor        dil, dil
0x00000001400040ff:  jmp        0x140004134
0x0000000140004101:  mov        word ptr [rbp - 0x71], r13w
0x0000000140004106:  mov        word ptr [rbp - 0x75], r13w
0x000000014000410b:  call       qword ptr [rip + 0x3d0f7]
0x0000000140004111:  mov        rcx, rax
0x0000000140004114:  lea        r8, [rbp - 0x75]
0x0000000140004118:  lea        rdx, [rbp - 0x71]
0x000000014000411c:  call       rbx
0x000000014000411e:  test       eax, eax
0x0000000140004120:  jne        0x140004127
0x0000000140004122:  xor        dil, dil
0x0000000140004125:  jmp        0x140004134
0x0000000140004127:  mov        eax, 0xaa64
0x000000014000412c:  cmp        word ptr [rbp - 0x75], ax
0x0000000140004130:  sete       dil
0x0000000140004134:  lea        rcx, [rbp - 0x39]
0x0000000140004138:  call       0x140003ad0
0x000000014000413d:  nop        
0x000000014000413e:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000140004143:  jbe        0x14000414a
0x0000000140004145:  mov        rdx, qword ptr [rax]
0x0000000140004148:  jmp        0x14000414d
0x000000014000414a:  mov        rdx, rax
0x000000014000414d:  mov        r8, qword ptr [rax + 0x10]
0x0000000140004151:  lea        rcx, [rbp - 0x59]
0x0000000140004155:  call       0x140008830
0x000000014000415a:  nop        
0x000000014000415b:  lea        rcx, [rbp - 0x39]
0x000000014000415f:  call       0x1400088c0
0x0000000140004164:  xorps      xmm0, xmm0
0x0000000140004167:  movups     xmmword ptr [rbp - 0x39], xmm0
0x000000014000416b:  xor        eax, eax
0x000000014000416d:  xor        ecx, ecx
0x000000014000416f:  cpuid      
0x0000000140004171:  mov        dword ptr [rbp - 0x39], eax
0x0000000140004174:  mov        byte ptr [rbp - 0x2d], 0
0x0000000140004178:  mov        dword ptr [rbp - 0x39], ebx
0x000000014000417b:  mov        dword ptr [rbp - 0x35], edx
0x000000014000417e:  mov        dword ptr [rbp - 0x31], ecx
0x0000000140004181:  mov        r8d, 0xc
0x0000000140004187:  lea        rdx, [rbp - 0x39]
0x000000014000418b:  lea        rcx, [rbp - 0x59]
0x000000014000418f:  call       0x140008830
0x0000000140004194:  mov        eax, 1
0x0000000140004199:  xor        ecx, ecx
0x000000014000419b:  cpuid      
0x000000014000419d:  mov        dword ptr [rbp - 0x39], eax
0x00000001400041a0:  mov        dword ptr [rbp - 0x35], ebx
0x00000001400041a3:  mov        dword ptr [rbp - 0x31], ecx
0x00000001400041a6:  mov        r14d, edx
0x00000001400041a9:  btr        r14d, 0x1c
0x00000001400041ae:  test       dil, dil
0x00000001400041b1:  cmove      r14d, edx
0x00000001400041b5:  mov        rbx, r13
0x00000001400041b8:  movabs     r15, 0x939387f9974221f5
0x00000001400041c2:  lea        r13, [rip + 0x361c33]
0x00000001400041c9:  nop        dword ptr [rax]
0x00000001400041d0:  movzx      eax, byte ptr [r12 + rbx + 0x4e7dc]
0x00000001400041d9:  mov        byte ptr [rbp - 0x79], al
0x00000001400041dc:  mov        r8, rbx
0x00000001400041df:  mov        rdx, r15
0x00000001400041e2:  movzx      ecx, byte ptr [rbp - 0x79]
0x00000001400041e6:  call       0x140001f80
0x00000001400041eb:  mov        byte ptr [rbx + r13], al
0x00000001400041ef:  inc        rbx
0x00000001400041f2:  cmp        rbx, 3
0x00000001400041f6:  jb         0x1400041d0
0x00000001400041f8:  mov        r8d, r14d
0x00000001400041fb:  mov        rdx, r13
0x00000001400041fe:  lea        rcx, [rbp - 0x19]
0x0000000140004202:  call       qword ptr [rip + 0x3d218]
0x0000000140004208:  movsxd     r8, eax
0x000000014000420b:  lea        rdx, [rbp - 0x19]
0x000000014000420f:  lea        rcx, [rbp - 0x59]
0x0000000140004213:  call       0x140008830
0x0000000140004218:  xor        r13d, r13d
0x000000014000421b:  mov        dword ptr [rbp - 0x69], r13d
0x000000014000421f:  mov        dword ptr [rsp + 0x38], r13d
0x0000000140004224:  mov        qword ptr [rsp + 0x30], r13
0x0000000140004229:  mov        qword ptr [rsp + 0x28], r13
0x000000014000422e:  mov        qword ptr [rsp + 0x20], r13
0x0000000140004233:  lea        r9, [rbp - 0x69]
0x0000000140004237:  xor        r8d, r8d
0x000000014000423a:  xor        edx, edx
0x000000014000423c:  lea        rcx, [rip + 0x4a415]
0x0000000140004243:  call       qword ptr [rip + 0x3cfc7]
0x0000000140004249:  mov        r14d, dword ptr [rbp - 0x69]
0x000000014000424d:  mov        ebx, r13d
0x0000000140004250:  movabs     rsi, 0xb90c7fec75eefbcb
0x000000014000425a:  mov        r15d, 1
0x0000000140004260:  lea        r13, [rip + 0x361d39]
0x0000000140004267:  nop        word ptr [rax + rax]
0x0000000140004270:  movzx      eax, byte ptr [r12 + rbx + 0x4e7c8]
0x0000000140004279:  mov        byte ptr [rbp - 0x79], al
0x000000014000427c:  mov        r8, rbx
0x000000014000427f:  mov        rdx, rsi
0x0000000140004282:  movzx      ecx, byte ptr [rbp - 0x79]
0x0000000140004286:  call       0x140001f80
0x000000014000428b:  mov        byte ptr [rbx + r13], al
0x000000014000428f:  inc        rbx
0x0000000140004292:  cmp        rbx, 4
0x0000000140004296:  jb         0x140004270
0x0000000140004298:  mov        r8d, r14d
0x000000014000429b:  mov        rdx, r13
0x000000014000429e:  lea        rcx, [rbp - 0x19]
0x00000001400042a2:  call       qword ptr [rip + 0x3d178]
0x00000001400042a8:  movsxd     r8, eax
0x00000001400042ab:  lea        rdx, [rbp - 0x19]
0x00000001400042af:  lea        rcx, [rbp - 0x59]
0x00000001400042b3:  call       0x140008830
0x00000001400042b8:  test       dil, dil
0x00000001400042bb:  mov        r13d, 0
0x00000001400042c1:  je         0x140004320
0x00000001400042c3:  mov        ebx, r13d
0x00000001400042c6:  movabs     r14, 0x6176ae3953f9f0ae
0x00000001400042d0:  lea        rdi, [rip + 0x361c35]
0x00000001400042d7:  nop        word ptr [rax + rax]
0x00000001400042e0:  movzx      eax, byte ptr [r12 + rbx + 0x4e6ac]
0x00000001400042e9:  mov        byte ptr [rbp - 0x79], al
0x00000001400042ec:  mov        r8, rbx
0x00000001400042ef:  mov        rdx, r14
0x00000001400042f2:  movzx      ecx, byte ptr [rbp - 0x79]
0x00000001400042f6:  call       0x140001f80
0x00000001400042fb:  mov        byte ptr [rdi + rbx], al
0x00000001400042fe:  inc        rbx
0x0000000140004301:  cmp        rbx, 6
0x0000000140004305:  jb         0x1400042e0
0x0000000140004307:  mov        rcx, rdi
0x000000014000430a:  call       0x14003f010
0x000000014000430f:  mov        r8, rax
0x0000000140004312:  mov        rdx, rdi
0x0000000140004315:  lea        rcx, [rbp - 0x59]
0x0000000140004319:  call       0x140008830
0x000000014000431e:  jmp        0x140004350
0x0000000140004320:  lea        rcx, [rbp - 0x39]
0x0000000140004324:  call       0x140003d90
0x0000000140004329:  nop        
0x000000014000432a:  cmp        qword ptr [rax + 0x18], 0xf
0x000000014000432f:  jbe        0x140004336
0x0000000140004331:  mov        rdx, qword ptr [rax]
0x0000000140004334:  jmp        0x140004339
0x0000000140004336:  mov        rdx, rax
0x0000000140004339:  mov        r8, qword ptr [rax + 0x10]
0x000000014000433d:  lea        rcx, [rbp - 0x59]
0x0000000140004341:  call       0x140008830
0x0000000140004346:  nop        
0x0000000140004347:  lea        rcx, [rbp - 0x39]
0x000000014000434b:  call       0x1400088c0
0x0000000140004350:  mov        rbx, r13
0x0000000140004353:  movabs     r14, 0x3193de24397035a6
0x000000014000435d:  lea        rdi, [rip + 0x361cb8]
0x0000000140004364:  mov        rsi, qword ptr [rbp - 0x61]
0x0000000140004368:  nop        dword ptr [rax + rax]
0x0000000140004370:  movzx      eax, byte ptr [r12 + rbx + 0x4e914]
0x0000000140004379:  mov        byte ptr [rbp - 0x79], al
0x000000014000437c:  mov        r8, rbx
0x000000014000437f:  mov        rdx, r14
0x0000000140004382:  movzx      ecx, byte ptr [rbp - 0x79]
0x0000000140004386:  call       0x140001f80
0x000000014000438b:  mov        byte ptr [rdi + rbx], al
0x000000014000438e:  inc        rbx
0x0000000140004391:  cmp        rbx, 5
0x0000000140004395:  jb         0x140004370
0x0000000140004397:  lea        rcx, [rbp - 0x59]
0x000000014000439b:  cmp        qword ptr [rbp - 0x41], 0xf
0x00000001400043a0:  cmova      rcx, qword ptr [rbp - 0x59]
0x00000001400043a5:  lea        rax, [rbp - 0x39]
0x00000001400043a9:  mov        qword ptr [rsp + 0x30], rax
0x00000001400043ae:  mov        qword ptr [rsp + 0x28], 4
0x00000001400043b7:  mov        qword ptr [rsp + 0x20], rdi
0x00000001400043bc:  xor        r9d, r9d
0x00000001400043bf:  xor        r8d, r8d
0x00000001400043c2:  mov        rdx, qword ptr [rbp - 0x49]
0x00000001400043c6:  call       0x14000b930
0x00000001400043cb:  mov        rcx, qword ptr [rbp - 0x49]
0x00000001400043cf:  lea        rax, [rbp - 0x59]
0x00000001400043d3:  cmp        qword ptr [rbp - 0x41], 0xf
0x00000001400043d8:  cmova      rax, qword ptr [rbp - 0x59]
0x00000001400043dd:  test       rcx, rcx
0x00000001400043e0:  je         0x1400043ef
0x00000001400043e2:  mov        byte ptr [rax], 0
0x00000001400043e5:  lea        rax, [rax + 1]
0x00000001400043e9:  sub        rcx, 1
0x00000001400043ed:  jne        0x1400043e2
0x00000001400043ef:  mov        r8d, 0x20
0x00000001400043f5:  lea        rdx, [rbp - 0x39]
0x00000001400043f9:  mov        rcx, rsi
0x00000001400043fc:  call       0x14000c480
0x0000000140004401:  nop        
0x0000000140004402:  mov        rdx, qword ptr [rbp - 0x41]
0x0000000140004406:  cmp        rdx, 0xf
0x000000014000440a:  jbe        0x140004443
0x000000014000440c:  mov        rcx, qword ptr [rbp - 0x59]
0x0000000140004410:  lea        rax, [rdx + 1]
0x0000000140004414:  cmp        rax, 0x1000
0x000000014000441a:  jb         0x140004435
0x000000014000441c:  mov        rbx, qword ptr [rcx - 8]
0x0000000140004420:  sub        rcx, rbx
0x0000000140004423:  lea        rax, [rcx - 8]
0x0000000140004427:  cmp        rax, 0x1f
0x000000014000442b:  ja         0x140004466
0x000000014000442d:  mov        r15d, 0x28
0x0000000140004433:  jmp        0x140004438
0x0000000140004435:  mov        rbx, rcx
0x0000000140004438:  add        rdx, r15
0x000000014000443b:  mov        rcx, rbx
0x000000014000443e:  call       0x14001ed10
0x0000000140004443:  mov        rax, rsi
0x0000000140004446:  mov        rcx, qword ptr [rbp + 7]
0x000000014000444a:  xor        rcx, rsp
0x000000014000444d:  call       0x14001ea10
0x0000000140004452:  add        rsp, 0xd8
0x0000000140004459:  pop        r15
0x000000014000445b:  pop        r14
0x000000014000445d:  pop        r13
0x000000014000445f:  pop        r12
0x0000000140004461:  pop        rdi
0x0000000140004462:  pop        rsi
0x0000000140004463:  pop        rbx
0x0000000140004464:  pop        rbp
0x0000000140004465:  ret        
0x0000000140004466:  mov        ecx, 5
0x000000014000446b:  int        0x29
0x000000014000446d:  int3       
0x000000014000446e:  int3       
0x000000014000446f:  int3       
0x0000000140004470:  push       rbp
0x0000000140004472:  push       rbx
0x0000000140004473:  push       rsi
0x0000000140004474:  push       rdi
0x0000000140004475:  push       r12
0x0000000140004477:  push       r13
0x0000000140004479:  push       r14
0x000000014000447b:  push       r15
0x000000014000447d:  lea        rbp, [rsp - 0x1f]
0x0000000140004482:  sub        rsp, 0xc8
0x0000000140004489:  mov        rax, qword ptr [rip + 0x35ec30]
0x0000000140004490:  xor        rax, rsp
0x0000000140004493:  mov        qword ptr [rbp + 7], rax
0x0000000140004497:  mov        rdi, rcx
0x000000014000449a:  mov        qword ptr [rbp - 0x61], rcx
0x000000014000449e:  xorps      xmm0, xmm0
0x00000001400044a1:  movups     xmmword ptr [rbp - 0x59], xmm0
0x00000001400044a5:  xor        r12d, r12d
0x00000001400044a8:  mov        qword ptr [rbp - 0x49], r12
0x00000001400044ac:  mov        qword ptr [rbp - 0x41], 0xf
0x00000001400044b4:  mov        byte ptr [rbp - 0x59], r12b
0x00000001400044b8:  lea        rcx, [rbp - 0x39]
0x00000001400044bc:  call       0x140003ad0
0x00000001400044c1:  nop        
0x00000001400044c2:  cmp        qword ptr [rax + 0x18], 0xf
0x00000001400044c7:  jbe        0x1400044ce
0x00000001400044c9:  mov        rdx, qword ptr [rax]
0x00000001400044cc:  jmp        0x1400044d1
0x00000001400044ce:  mov        rdx, rax
0x00000001400044d1:  mov        r8, qword ptr [rax + 0x10]
0x00000001400044d5:  lea        rcx, [rbp - 0x59]
0x00000001400044d9:  call       0x140008830
0x00000001400044de:  nop        
0x00000001400044df:  lea        rcx, [rbp - 0x39]
0x00000001400044e3:  call       0x1400088c0
0x00000001400044e8:  xorps      xmm0, xmm0
0x00000001400044eb:  movups     xmmword ptr [rbp - 0x39], xmm0
0x00000001400044ef:  xor        eax, eax
0x00000001400044f1:  xor        ecx, ecx
0x00000001400044f3:  cpuid      
0x00000001400044f5:  mov        dword ptr [rbp - 0x39], eax
0x00000001400044f8:  mov        byte ptr [rbp - 0x2d], 0
0x00000001400044fc:  mov        dword ptr [rbp - 0x39], ebx
0x00000001400044ff:  mov        dword ptr [rbp - 0x35], edx
0x0000000140004502:  mov        dword ptr [rbp - 0x31], ecx
0x0000000140004505:  mov        r8d, 0xc
0x000000014000450b:  lea        rdx, [rbp - 0x39]
0x000000014000450f:  lea        rcx, [rbp - 0x59]
0x0000000140004513:  call       0x140008830
0x0000000140004518:  mov        esi, 1
0x000000014000451d:  mov        eax, esi
0x000000014000451f:  xor        ecx, ecx
0x0000000140004521:  cpuid      
0x0000000140004523:  mov        r14d, edx
0x0000000140004526:  mov        dword ptr [rbp - 0x39], eax
0x0000000140004529:  mov        dword ptr [rbp - 0x35], ebx
0x000000014000452c:  mov        dword ptr [rbp - 0x31], ecx
0x000000014000452f:  mov        rbx, r12
0x0000000140004532:  lea        r15, [rip - 0x4539]
0x0000000140004539:  movabs     r12, 0x4489f97a23e4b43d
0x0000000140004543:  lea        r13, [rip + 0x361bf2]
0x000000014000454a:  nop        word ptr [rax + rax]
0x0000000140004550:  movzx      eax, byte ptr [r15 + rbx + 0x4e72c]
0x0000000140004559:  mov        byte ptr [rbp - 0x69], al
0x000000014000455c:  mov        r8, rbx
0x000000014000455f:  mov        rdx, r12
0x0000000140004562:  movzx      ecx, byte ptr [rbp - 0x69]
0x0000000140004566:  call       0x140001f80
0x000000014000456b:  mov        byte ptr [rbx + r13], al
0x000000014000456f:  inc        rbx
0x0000000140004572:  cmp        rbx, 3
0x0000000140004576:  jb         0x140004550
0x0000000140004578:  mov        r8d, r14d
0x000000014000457b:  mov        rdx, r13
0x000000014000457e:  lea        rcx, [rbp - 0x19]
0x0000000140004582:  call       qword ptr [rip + 0x3ce98]
0x0000000140004588:  movsxd     r8, eax
0x000000014000458b:  lea        rdx, [rbp - 0x19]
0x000000014000458f:  lea        rcx, [rbp - 0x59]
0x0000000140004593:  call       0x140008830
0x0000000140004598:  xor        r12d, r12d
0x000000014000459b:  mov        dword ptr [rbp - 0x61], r12d
0x000000014000459f:  mov        dword ptr [rsp + 0x38], r12d
0x00000001400045a4:  mov        qword ptr [rsp + 0x30], r12
0x00000001400045a9:  mov        qword ptr [rsp + 0x28], r12
0x00000001400045ae:  mov        qword ptr [rsp + 0x20], r12
0x00000001400045b3:  lea        r9, [rbp - 0x61]
0x00000001400045b7:  xor        r8d, r8d
0x00000001400045ba:  xor        edx, edx
0x00000001400045bc:  lea        rcx, [rip + 0x4a095]
0x00000001400045c3:  call       qword ptr [rip + 0x3cc47]
0x00000001400045c9:  mov        r14d, dword ptr [rbp - 0x61]
0x00000001400045cd:  mov        ebx, r12d
0x00000001400045d0:  movabs     r12, 0xecf48185c574e64b
0x00000001400045da:  lea        r13, [rip + 0x361ad7]
0x00000001400045e1:  movzx      eax, byte ptr [r15 + rbx + 0x4e7b4]
0x00000001400045ea:  mov        byte ptr [rbp - 0x69], al
0x00000001400045ed:  mov        r8, rbx
0x00000001400045f0:  mov        rdx, r12
0x00000001400045f3:  movzx      ecx, byte ptr [rbp - 0x69]
0x00000001400045f7:  call       0x140001f80
0x00000001400045fc:  mov        byte ptr [rbx + r13], al
0x0000000140004600:  inc        rbx
0x0000000140004603:  cmp        rbx, 4
0x0000000140004607:  jb         0x1400045e1
0x0000000140004609:  mov        r8d, r14d
0x000000014000460c:  mov        rdx, r13
0x000000014000460f:  lea        rcx, [rbp - 0x19]
0x0000000140004613:  call       qword ptr [rip + 0x3ce07]
0x0000000140004619:  movsxd     r8, eax
0x000000014000461c:  lea        rdx, [rbp - 0x19]
0x0000000140004620:  lea        rcx, [rbp - 0x59]
0x0000000140004624:  call       0x140008830
0x0000000140004629:  lea        rcx, [rbp - 0x39]
0x000000014000462d:  call       0x140003c70
0x0000000140004632:  nop        
0x0000000140004633:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000140004638:  jbe        0x14000463f
0x000000014000463a:  mov        rdx, qword ptr [rax]
0x000000014000463d:  jmp        0x140004642
0x000000014000463f:  mov        rdx, rax
0x0000000140004642:  mov        r8, qword ptr [rax + 0x10]
0x0000000140004646:  lea        rcx, [rbp - 0x59]
0x000000014000464a:  call       0x140008830
0x000000014000464f:  nop        
0x0000000140004650:  lea        rcx, [rbp - 0x39]
0x0000000140004654:  call       0x1400088c0
0x0000000140004659:  xor        r12d, r12d
0x000000014000465c:  mov        ebx, r12d
0x000000014000465f:  movabs     r12, 0xda689d3cc0072dba
0x0000000140004669:  lea        r14, [rip + 0x361ac4]
0x0000000140004670:  movzx      eax, byte ptr [r15 + rbx + 0x4e79c]
0x0000000140004679:  mov        byte ptr [rbp - 0x69], al
0x000000014000467c:  mov        r8, rbx
0x000000014000467f:  mov        rdx, r12
0x0000000140004682:  movzx      ecx, byte ptr [rbp - 0x69]
0x0000000140004686:  call       0x140001f80
0x000000014000468b:  mov        byte ptr [r14 + rbx], al
0x000000014000468f:  inc        rbx
0x0000000140004692:  cmp        rbx, 5
0x0000000140004696:  jb         0x140004670
0x0000000140004698:  lea        rcx, [rbp - 0x59]
0x000000014000469c:  cmp        qword ptr [rbp - 0x41], 0xf
0x00000001400046a1:  cmova      rcx, qword ptr [rbp - 0x59]
0x00000001400046a6:  lea        rax, [rbp - 0x39]
0x00000001400046aa:  mov        qword ptr [rsp + 0x30], rax
0x00000001400046af:  mov        qword ptr [rsp + 0x28], 4
0x00000001400046b8:  mov        qword ptr [rsp + 0x20], r14
0x00000001400046bd:  xor        r9d, r9d
0x00000001400046c0:  xor        r8d, r8d
0x00000001400046c3:  mov        rdx, qword ptr [rbp - 0x49]
0x00000001400046c7:  call       0x14000b930
0x00000001400046cc:  mov        rcx, qword ptr [rbp - 0x49]
0x00000001400046d0:  lea        rax, [rbp - 0x59]
0x00000001400046d4:  cmp        qword ptr [rbp - 0x41], 0xf
0x00000001400046d9:  cmova      rax, qword ptr [rbp - 0x59]
0x00000001400046de:  test       rcx, rcx
0x00000001400046e1:  je         0x1400046f0
0x00000001400046e3:  mov        byte ptr [rax], 0
0x00000001400046e6:  lea        rax, [rax + 1]
0x00000001400046ea:  sub        rcx, 1
0x00000001400046ee:  jne        0x1400046e3
0x00000001400046f0:  mov        r8d, 0x20
0x00000001400046f6:  lea        rdx, [rbp - 0x39]
0x00000001400046fa:  mov        rcx, rdi
0x00000001400046fd:  call       0x14000c480
0x0000000140004702:  nop        
0x0000000140004703:  mov        rdx, qword ptr [rbp - 0x41]
0x0000000140004707:  cmp        rdx, 0xf
0x000000014000470b:  jbe        0x140004743
0x000000014000470d:  mov        rcx, qword ptr [rbp - 0x59]
0x0000000140004711:  lea        rax, [rdx + 1]
0x0000000140004715:  cmp        rax, 0x1000
0x000000014000471b:  jb         0x140004735
0x000000014000471d:  mov        rbx, qword ptr [rcx - 8]
0x0000000140004721:  sub        rcx, rbx
0x0000000140004724:  lea        rax, [rcx - 8]
0x0000000140004728:  cmp        rax, 0x1f
0x000000014000472c:  ja         0x140004766
0x000000014000472e:  mov        esi, 0x28
0x0000000140004733:  jmp        0x140004738
0x0000000140004735:  mov        rbx, rcx
0x0000000140004738:  add        rdx, rsi
0x000000014000473b:  mov        rcx, rbx
0x000000014000473e:  call       0x14001ed10
0x0000000140004743:  mov        rax, rdi
0x0000000140004746:  mov        rcx, qword ptr [rbp + 7]
0x000000014000474a:  xor        rcx, rsp
0x000000014000474d:  call       0x14001ea10
0x0000000140004752:  add        rsp, 0xc8
0x0000000140004759:  pop        r15
0x000000014000475b:  pop        r14
0x000000014000475d:  pop        r13
0x000000014000475f:  pop        r12
0x0000000140004761:  pop        rdi
0x0000000140004762:  pop        rsi
0x0000000140004763:  pop        rbx
0x0000000140004764:  pop        rbp
0x0000000140004765:  ret        
