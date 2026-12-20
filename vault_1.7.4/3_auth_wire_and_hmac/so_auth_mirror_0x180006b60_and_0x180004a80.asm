; === RobloxPlayerExecutor.so WinINet POST helper (0x180004a80..0x180005200) ===
0x0000000180004a80:  mov        qword ptr [rsp + 0x20], rbx
0x0000000180004a85:  push       rbp
0x0000000180004a86:  push       rsi
0x0000000180004a87:  push       rdi
0x0000000180004a88:  push       r14
0x0000000180004a8a:  push       r15
0x0000000180004a8c:  lea        rbp, [rsp - 0x110]
0x0000000180004a94:  sub        rsp, 0x210
0x0000000180004a9b:  mov        rax, qword ptr [rip + 0x2e88de]
0x0000000180004aa2:  xor        rax, rsp
0x0000000180004aa5:  mov        qword ptr [rbp + 0x100], rax
0x0000000180004aac:  mov        r14, r8
0x0000000180004aaf:  mov        rdi, rdx
0x0000000180004ab2:  mov        rsi, rcx
0x0000000180004ab5:  mov        qword ptr [rbp + 0x50], rcx
0x0000000180004ab9:  xor        r15d, r15d
0x0000000180004abc:  mov        dword ptr [rsp + 0x30], r15d
0x0000000180004ac1:  xorps      xmm0, xmm0
0x0000000180004ac4:  movups     xmmword ptr [rbp + 0x78], xmm0
0x0000000180004ac8:  xorps      xmm1, xmm1
0x0000000180004acb:  movdqu     xmmword ptr [rbp + 0x88], xmm1
0x0000000180004ad3:  movdqa     xmm0, xmmword ptr [rip + 0x2a8cb5]
0x0000000180004adb:  movdqu     xmmword ptr [rbp + 0x88], xmm0
0x0000000180004ae3:  mov        byte ptr [rbp + 0x78], r15b
0x0000000180004ae7:  mov        rbx, 0xffffffffffffffff
0x0000000180004aee:  mov        rdx, rbx
0x0000000180004af1:  inc        rdx
0x0000000180004af4:  cmp        byte ptr [rdi + rdx], 0
0x0000000180004af8:  jne        0x180004af1
0x0000000180004afa:  add        rdx, 0x40
0x0000000180004afe:  lea        rcx, [rbp + 0x78]
0x0000000180004b02:  call       0x180009170
0x0000000180004b07:  mov        r8d, 8
0x0000000180004b0d:  lea        rdx, [rip + 0x228084]
0x0000000180004b14:  lea        rcx, [rbp + 0x78]
0x0000000180004b18:  call       0x1800092b0
0x0000000180004b1d:  mov        r8d, 0xf
0x0000000180004b23:  lea        rdx, [rip + 0x22807e]
0x0000000180004b2a:  lea        rcx, [rbp + 0x78]
0x0000000180004b2e:  call       0x1800092b0
0x0000000180004b33:  inc        rbx
0x0000000180004b36:  cmp        byte ptr [rdi + rbx], 0
0x0000000180004b3a:  jne        0x180004b33
0x0000000180004b3c:  mov        r8, rbx
0x0000000180004b3f:  mov        rdx, rdi
0x0000000180004b42:  lea        rcx, [rbp + 0x78]
0x0000000180004b46:  call       0x1800092b0
0x0000000180004b4b:  xorps      xmm0, xmm0
0x0000000180004b4e:  xor        eax, eax
0x0000000180004b50:  movups     xmmword ptr [rbp + 0x60], xmm0
0x0000000180004b54:  mov        qword ptr [rbp + 0x70], rax
0x0000000180004b58:  xorps      xmm1, xmm1
0x0000000180004b5b:  movdqu     xmmword ptr [rbp + 0x60], xmm1
0x0000000180004b60:  mov        qword ptr [rbp + 0x70], r15
0x0000000180004b64:  movups     xmmword ptr [rsp + 0x70], xmm0
0x0000000180004b69:  movdqu     xmmword ptr [rbp - 0x80], xmm1
0x0000000180004b6e:  mov        r8d, 0x3c
0x0000000180004b74:  lea        rdx, [rip + 0x22803d]
0x0000000180004b7b:  lea        rcx, [rsp + 0x70]
0x0000000180004b80:  call       0x180009620
0x0000000180004b85:  nop
0x0000000180004b86:  xorps      xmm0, xmm0
0x0000000180004b89:  movups     xmmword ptr [rsp + 0x50], xmm0
0x0000000180004b8e:  xorps      xmm1, xmm1
0x0000000180004b91:  movdqu     xmmword ptr [rsp + 0x60], xmm1
0x0000000180004b97:  mov        r8d, 0xa
0x0000000180004b9d:  lea        rdx, [rip + 0x228054]
0x0000000180004ba4:  lea        rcx, [rsp + 0x50]
0x0000000180004ba9:  call       0x180009620
0x0000000180004bae:  nop
0x0000000180004baf:  lea        r8, [rsp + 0x70]
0x0000000180004bb4:  lea        rdx, [rsp + 0x50]
0x0000000180004bb9:  lea        rcx, [rbp + 0x60]
0x0000000180004bbd:  call       0x180004810
0x0000000180004bc2:  nop
0x0000000180004bc3:  lea        rcx, [rsp + 0x50]
0x0000000180004bc8:  call       0x180009930
0x0000000180004bcd:  nop
0x0000000180004bce:  lea        rcx, [rsp + 0x70]
0x0000000180004bd3:  call       0x180009930
0x0000000180004bd8:  xorps      xmm0, xmm0
0x0000000180004bdb:  movups     xmmword ptr [rbp - 0x50], xmm0
0x0000000180004bdf:  xorps      xmm1, xmm1
0x0000000180004be2:  movdqu     xmmword ptr [rbp - 0x40], xmm1
0x0000000180004be7:  mov        r8d, 0x10
0x0000000180004bed:  lea        rdx, [rip + 0x228014]
0x0000000180004bf4:  lea        rcx, [rbp - 0x50]
0x0000000180004bf8:  call       0x180009620
0x0000000180004bfd:  nop
0x0000000180004bfe:  xorps      xmm0, xmm0
0x0000000180004c01:  movups     xmmword ptr [rbp - 0x70], xmm0
0x0000000180004c05:  xorps      xmm1, xmm1
0x0000000180004c08:  movdqu     xmmword ptr [rbp - 0x60], xmm1
0x0000000180004c0d:  mov        r8d, 0xc
0x0000000180004c13:  lea        rdx, [rip + 0x228006]
0x0000000180004c1a:  lea        rcx, [rbp - 0x70]
0x0000000180004c1e:  call       0x180009620
0x0000000180004c23:  nop
0x0000000180004c24:  lea        r8, [rbp - 0x50]
0x0000000180004c28:  lea        rdx, [rbp - 0x70]
0x0000000180004c2c:  lea        rcx, [rbp + 0x60]
0x0000000180004c30:  call       0x180004810
0x0000000180004c35:  nop
0x0000000180004c36:  lea        rcx, [rbp - 0x70]
0x0000000180004c3a:  call       0x180009930
0x0000000180004c3f:  nop
0x0000000180004c40:  lea        rcx, [rbp - 0x50]
0x0000000180004c44:  call       0x180009930
0x0000000180004c49:  xorps      xmm0, xmm0
0x0000000180004c4c:  movups     xmmword ptr [rbp - 0x10], xmm0
0x0000000180004c50:  xorps      xmm1, xmm1
0x0000000180004c53:  movdqu     xmmword ptr [rbp], xmm1
0x0000000180004c58:  mov        r8d, 0x10
0x0000000180004c5e:  lea        rdx, [rip + 0x227fa3]
0x0000000180004c65:  lea        rcx, [rbp - 0x10]
0x0000000180004c69:  call       0x180009620
0x0000000180004c6e:  nop
0x0000000180004c6f:  xorps      xmm0, xmm0
0x0000000180004c72:  movups     xmmword ptr [rbp - 0x30], xmm0
0x0000000180004c76:  xorps      xmm1, xmm1
0x0000000180004c79:  movdqu     xmmword ptr [rbp - 0x20], xmm1
0x0000000180004c7e:  mov        r8d, 6
0x0000000180004c84:  lea        rdx, [rip + 0x227fa5]
0x0000000180004c8b:  lea        rcx, [rbp - 0x30]
0x0000000180004c8f:  call       0x180009620
0x0000000180004c94:  nop
0x0000000180004c95:  lea        r8, [rbp - 0x10]
0x0000000180004c99:  lea        rdx, [rbp - 0x30]
0x0000000180004c9d:  lea        rcx, [rbp + 0x60]
0x0000000180004ca1:  call       0x180004810
0x0000000180004ca6:  nop
0x0000000180004ca7:  lea        rcx, [rbp - 0x30]
0x0000000180004cab:  call       0x180009930
0x0000000180004cb0:  nop
0x0000000180004cb1:  lea        rcx, [rbp - 0x10]
0x0000000180004cb5:  call       0x180009930
0x0000000180004cba:  xorps      xmm0, xmm0
0x0000000180004cbd:  movups     xmmword ptr [rbp + 0x30], xmm0
0x0000000180004cc1:  xorps      xmm1, xmm1
0x0000000180004cc4:  movdqu     xmmword ptr [rbp + 0x40], xmm1
0x0000000180004cc9:  mov        r8d, 8
0x0000000180004ccf:  lea        rdx, [rip + 0x227f62]
0x0000000180004cd6:  lea        rcx, [rbp + 0x30]
0x0000000180004cda:  call       0x180009620
0x0000000180004cdf:  nop
0x0000000180004ce0:  xorps      xmm0, xmm0
0x0000000180004ce3:  movups     xmmword ptr [rbp + 0x10], xmm0
0x0000000180004ce7:  xorps      xmm1, xmm1
0x0000000180004cea:  movdqu     xmmword ptr [rbp + 0x20], xmm1
0x0000000180004cef:  mov        r8d, 0xf
0x0000000180004cf5:  lea        rdx, [rip + 0x227f4c]
0x0000000180004cfc:  lea        rcx, [rbp + 0x10]
0x0000000180004d00:  call       0x180009620
0x0000000180004d05:  nop
0x0000000180004d06:  lea        r8, [rbp + 0x30]
0x0000000180004d0a:  lea        rdx, [rbp + 0x10]
0x0000000180004d0e:  lea        rcx, [rbp + 0x60]
0x0000000180004d12:  call       0x180004810
0x0000000180004d17:  nop
0x0000000180004d18:  lea        rcx, [rbp + 0x10]
0x0000000180004d1c:  call       0x180009930
0x0000000180004d21:  nop
0x0000000180004d22:  lea        rcx, [rbp + 0x30]
0x0000000180004d26:  call       0x180009930
0x0000000180004d2b:  xorps      xmm0, xmm0
0x0000000180004d2e:  movups     xmmword ptr [rbp + 0xa0], xmm0
0x0000000180004d35:  movups     xmmword ptr [rbp + 0xb0], xmm0
0x0000000180004d3c:  movups     xmmword ptr [rbp + 0xc0], xmm0
0x0000000180004d43:  movups     xmmword ptr [rbp + 0xd0], xmm0
0x0000000180004d4a:  movups     xmmword ptr [rbp + 0xe0], xmm0
0x0000000180004d51:  movups     xmmword ptr [rbp + 0xf0], xmm0
0x0000000180004d58:  xor        eax, eax
0x0000000180004d5a:  movups     xmmword ptr [rsp + 0x38], xmm0
0x0000000180004d5f:  mov        qword ptr [rsp + 0x48], rax
0x0000000180004d64:  xorps      xmm1, xmm1
0x0000000180004d67:  movdqu     xmmword ptr [rsp + 0x38], xmm1
0x0000000180004d6d:  mov        qword ptr [rsp + 0x48], r15
0x0000000180004d72:  mov        r9, qword ptr [r14 + 0x10]
0x0000000180004d76:  cmp        qword ptr [r14 + 0x18], 0xf
0x0000000180004d7b:  jbe        0x180004d80
0x0000000180004d7d:  mov        r14, qword ptr [r14]
0x0000000180004d80:  lea        rax, [rbp + 0x60]
0x0000000180004d84:  mov        qword ptr [rsp + 0x28], rax
0x0000000180004d89:  lea        rax, [rsp + 0x38]
0x0000000180004d8e:  mov        qword ptr [rsp + 0x20], rax
0x0000000180004d93:  mov        r8, r14
0x0000000180004d96:  lea        rdx, [rbp + 0x78]
0x0000000180004d9a:  lea        rcx, [rbp + 0xa0]
0x0000000180004da1:  call       0x18000f170
0x0000000180004da6:  nop
0x0000000180004da7:  lea        rcx, [rsp + 0x38]
0x0000000180004dac:  call       0x180009820
0x0000000180004db1:  mov        eax, dword ptr [rbp + 0xc0]
0x0000000180004db7:  mov        dword ptr [rsi], eax
0x0000000180004db9:  movaps     xmm0, xmmword ptr [rbp + 0xa0]
0x0000000180004dc0:  movups     xmmword ptr [rsi + 8], xmm0
0x0000000180004dc4:  movaps     xmm1, xmmword ptr [rbp + 0xb0]
0x0000000180004dcb:  movups     xmmword ptr [rsi + 0x18], xmm1
0x0000000180004dcf:  movdqa     xmm0, xmmword ptr [rip + 0x2a89b9]
0x0000000180004dd7:  movdqa     xmmword ptr [rbp + 0xb0], xmm0
0x0000000180004ddf:  mov        byte ptr [rbp + 0xa0], 0
0x0000000180004de6:  mov        rdx, qword ptr [rbp + 0xf8]
0x0000000180004ded:  mov        qword ptr [rbp + 0xf8], r15
0x0000000180004df4:  mov        rcx, qword ptr [rbp + 0xf0]
0x0000000180004dfb:  mov        qword ptr [rbp + 0xf0], r15
0x0000000180004e02:  mov        rax, qword ptr [rbp + 0xe8]
0x0000000180004e09:  mov        qword ptr [rbp + 0xe8], r15
0x0000000180004e10:  mov        qword ptr [rsi + 0x28], rax
0x0000000180004e14:  mov        qword ptr [rsi + 0x30], rcx
0x0000000180004e18:  mov        qword ptr [rsi + 0x38], rdx
0x0000000180004e1c:  mov        dword ptr [rsp + 0x30], 1
0x0000000180004e24:  lea        rcx, [rbp + 0xe8]
0x0000000180004e2b:  call       0x180009820
0x0000000180004e30:  nop
0x0000000180004e31:  lea        rcx, [rbp + 0xc8]
0x0000000180004e38:  call       0x180009930
0x0000000180004e3d:  nop
0x0000000180004e3e:  lea        rcx, [rbp + 0xa0]
0x0000000180004e45:  call       0x180009930
0x0000000180004e4a:  nop
0x0000000180004e4b:  lea        rcx, [rbp + 0x60]
0x0000000180004e4f:  call       0x180009820
0x0000000180004e54:  nop
0x0000000180004e55:  lea        rcx, [rbp + 0x78]
0x0000000180004e59:  call       0x180009930
0x0000000180004e5e:  mov        rax, rsi
0x0000000180004e61:  mov        rcx, qword ptr [rbp + 0x100]
0x0000000180004e68:  xor        rcx, rsp
0x0000000180004e6b:  call       0x1801c4e00
0x0000000180004e70:  mov        rbx, qword ptr [rsp + 0x258]
0x0000000180004e78:  add        rsp, 0x210
0x0000000180004e7f:  pop        r15
0x0000000180004e81:  pop        r14
0x0000000180004e83:  pop        rdi
0x0000000180004e84:  pop        rsi
0x0000000180004e85:  pop        rbp
0x0000000180004e86:  ret
0x0000000180004e87:  int3
0x0000000180004e88:  int3
0x0000000180004e89:  int3
0x0000000180004e8a:  int3
0x0000000180004e8b:  int3
0x0000000180004e8c:  int3
0x0000000180004e8d:  int3
0x0000000180004e8e:  int3
0x0000000180004e8f:  int3
0x0000000180004e90:  mov        qword ptr [rsp + 8], rcx
0x0000000180004e95:  push       rbx
0x0000000180004e96:  sub        rsp, 0x20
0x0000000180004e9a:  mov        rbx, rcx
0x0000000180004e9d:  add        rcx, 0x48
0x0000000180004ea1:  call       0x180009820
0x0000000180004ea6:  nop
0x0000000180004ea7:  lea        rcx, [rbx + 0x28]
0x0000000180004eab:  call       0x180009930
0x0000000180004eb0:  nop
0x0000000180004eb1:  mov        rcx, rbx
0x0000000180004eb4:  add        rsp, 0x20
0x0000000180004eb8:  pop        rbx
0x0000000180004eb9:  jmp        0x180009930
0x0000000180004ebe:  int3
0x0000000180004ebf:  int3
0x0000000180004ec0:  mov        qword ptr [rsp + 8], rcx
0x0000000180004ec5:  push       rbx
0x0000000180004ec6:  sub        rsp, 0x20
0x0000000180004eca:  mov        rbx, rcx
0x0000000180004ecd:  add        rcx, 0x28
0x0000000180004ed1:  call       0x180009820
0x0000000180004ed6:  nop
0x0000000180004ed7:  lea        rcx, [rbx + 8]
0x0000000180004edb:  add        rsp, 0x20
0x0000000180004edf:  pop        rbx
0x0000000180004ee0:  jmp        0x180009930
0x0000000180004ee5:  int3
0x0000000180004ee6:  int3
0x0000000180004ee7:  int3
0x0000000180004ee8:  int3
0x0000000180004ee9:  int3
0x0000000180004eea:  int3
0x0000000180004eeb:  int3
0x0000000180004eec:  int3
0x0000000180004eed:  int3
0x0000000180004eee:  int3
0x0000000180004eef:  int3
0x0000000180004ef0:  mov        qword ptr [rsp + 0x18], rbx
0x0000000180004ef5:  push       rbp
0x0000000180004ef6:  push       rsi
0x0000000180004ef7:  push       rdi
0x0000000180004ef8:  sub        rsp, 0x30
0x0000000180004efc:  mov        rdi, rcx
0x0000000180004eff:  mov        qword ptr [rsp + 0x28], rcx
0x0000000180004f04:  xor        ebp, ebp
0x0000000180004f06:  mov        dword ptr [rsp + 0x20], ebp
0x0000000180004f0a:  mov        rbx, qword ptr [rdx]
0x0000000180004f0d:  mov        rsi, qword ptr [rdx + 8]
0x0000000180004f11:  cmp        rbx, rsi
0x0000000180004f14:  je         0x180004f5f
0x0000000180004f16:  cmp        qword ptr [rbx + 0x10], 4
0x0000000180004f1b:  jbe        0x180004f56
0x0000000180004f1d:  mov        rcx, rbx
0x0000000180004f20:  cmp        qword ptr [rbx + 0x18], 0xf
0x0000000180004f25:  jbe        0x180004f2a
0x0000000180004f27:  mov        rcx, qword ptr [rbx]
0x0000000180004f2a:  mov        r8d, 4
0x0000000180004f30:  lea        rdx, [rip + 0x227ef1]
0x0000000180004f37:  call       0x1801cb9d0
0x0000000180004f3c:  test       eax, eax
0x0000000180004f3e:  jne        0x180004f56
0x0000000180004f40:  mov        rax, rbx
0x0000000180004f43:  mov        rdx, qword ptr [rbx + 0x18]
0x0000000180004f47:  cmp        rdx, 0xf
0x0000000180004f4b:  jbe        0x180004f50
0x0000000180004f4d:  mov        rax, qword ptr [rbx]
0x0000000180004f50:  cmp        byte ptr [rax + 4], 0x3a
0x0000000180004f54:  je         0x180004f8c
0x0000000180004f56:  add        rbx, 0x20
0x0000000180004f5a:  cmp        rbx, rsi
0x0000000180004f5d:  jne        0x180004f16
0x0000000180004f5f:  xorps      xmm0, xmm0
0x0000000180004f62:  movups     xmmword ptr [rdi], xmm0
0x0000000180004f65:  mov        qword ptr [rdi + 0x10], rbp
0x0000000180004f69:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000180004f71:  mov        byte ptr [rdi], bpl
0x0000000180004f74:  mov        dword ptr [rsp + 0x20], 1
0x0000000180004f7c:  mov        rax, rdi
0x0000000180004f7f:  mov        rbx, qword ptr [rsp + 0x60]
0x0000000180004f84:  add        rsp, 0x30
0x0000000180004f88:  pop        rdi
0x0000000180004f89:  pop        rsi
0x0000000180004f8a:  pop        rbp
0x0000000180004f8b:  ret
0x0000000180004f8c:  mov        eax, 5
0x0000000180004f91:  mov        r8, qword ptr [rbx + 0x10]
0x0000000180004f95:  cmp        r8, rax
0x0000000180004f98:  jbe        0x180004fcc
0x0000000180004f9a:  nop        word ptr [rax + rax]
0x0000000180004fa0:  mov        rcx, rbx
0x0000000180004fa3:  cmp        rdx, 0xf
0x0000000180004fa7:  jbe        0x180004fac
0x0000000180004fa9:  mov        rcx, qword ptr [rbx]
0x0000000180004fac:  cmp        byte ptr [rcx + rax], 0x20
0x0000000180004fb0:  je         0x180004fc4
0x0000000180004fb2:  mov        rcx, rbx
0x0000000180004fb5:  cmp        rdx, 0xf
0x0000000180004fb9:  jbe        0x180004fbe
0x0000000180004fbb:  mov        rcx, qword ptr [rbx]
0x0000000180004fbe:  cmp        byte ptr [rcx + rax], 9
0x0000000180004fc2:  jne        0x180004fcc
0x0000000180004fc4:  inc        rax
0x0000000180004fc7:  cmp        rax, r8
0x0000000180004fca:  jb         0x180004fa0
0x0000000180004fcc:  xorps      xmm0, xmm0
0x0000000180004fcf:  movups     xmmword ptr [rdi], xmm0
0x0000000180004fd2:  mov        qword ptr [rdi + 0x10], rbp
0x0000000180004fd6:  mov        qword ptr [rdi + 0x18], rbp
0x0000000180004fda:  mov        rcx, qword ptr [rbx + 0x10]
0x0000000180004fde:  cmp        rcx, rax
0x0000000180004fe1:  jb         0x180005031
0x0000000180004fe3:  sub        rcx, rax
0x0000000180004fe6:  mov        r8, 0xffffffffffffffff
0x0000000180004fed:  cmp        rcx, r8
0x0000000180004ff0:  cmovb      r8, rcx
0x0000000180004ff4:  cmp        qword ptr [rbx + 0x18], 0xf
0x0000000180004ff9:  jbe        0x180004ffe
0x0000000180004ffb:  mov        rbx, qword ptr [rbx]
0x0000000180004ffe:  lea        rdx, [rbx + rax]
0x0000000180005002:  mov        rcx, rdi
0x0000000180005005:  call       0x180009620
0x000000018000500a:  mov        ecx, 2
0x000000018000500f:  mov        dword ptr [rsp + 0x20], ecx
0x0000000180005013:  and        ecx, 0xfffffffd
0x0000000180005016:  mov        dword ptr [rsp + 0x20], ecx
0x000000018000501a:  or         ecx, 1
0x000000018000501d:  mov        dword ptr [rsp + 0x20], ecx
0x0000000180005021:  mov        rax, rdi
0x0000000180005024:  mov        rbx, qword ptr [rsp + 0x60]
0x0000000180005029:  add        rsp, 0x30
0x000000018000502d:  pop        rdi
0x000000018000502e:  pop        rsi
0x000000018000502f:  pop        rbp
0x0000000180005030:  ret
0x0000000180005031:  call       0x180009e00
0x0000000180005036:  int3
0x0000000180005037:  int3
0x0000000180005038:  int3
0x0000000180005039:  int3
0x000000018000503a:  int3
0x000000018000503b:  int3
0x000000018000503c:  int3
0x000000018000503d:  int3
0x000000018000503e:  int3
0x000000018000503f:  int3
0x0000000180005040:  mov        qword ptr [rsp + 8], rbx
0x0000000180005045:  mov        qword ptr [rsp + 0x10], rbp
0x000000018000504a:  mov        qword ptr [rsp + 0x18], rsi
0x000000018000504f:  push       rdi
0x0000000180005050:  push       r12
0x0000000180005052:  push       r13
0x0000000180005054:  push       r14
0x0000000180005056:  push       r15
0x0000000180005058:  sub        rsp, 0x50
0x000000018000505c:  mov        rax, qword ptr [rip + 0x2e831d]
0x0000000180005063:  xor        rax, rsp
0x0000000180005066:  mov        qword ptr [rsp + 0x48], rax
0x000000018000506b:  mov        rdi, rcx
0x000000018000506e:  mov        rcx, qword ptr [rcx + 0x10]
0x0000000180005072:  cmp        rcx, 0x14
0x0000000180005076:  jb         0x180005456
0x000000018000507c:  mov        rdx, qword ptr [rdi + 0x18]
0x0000000180005080:  xor        ebx, ebx
0x0000000180005082:  mov        rax, rdi
0x0000000180005085:  cmp        rdx, 0xf
0x0000000180005089:  jbe        0x18000508e
0x000000018000508b:  mov        rax, qword ptr [rdi]
0x000000018000508e:  cmp        byte ptr [rax + rbx], 0x20
0x0000000180005092:  je         0x18000509c
0x0000000180005094:  inc        rbx
0x0000000180005097:  cmp        rbx, rcx
0x000000018000509a:  jb         0x180005082
0x000000018000509c:  cmp        rbx, rcx
0x000000018000509f:  jae        0x1800050bf
0x00000001800050a1:  mov        rdx, qword ptr [rdi + 0x18]
0x00000001800050a5:  mov        rax, rdi
0x00000001800050a8:  cmp        rdx, 0xf
0x00000001800050ac:  jbe        0x1800050b1
0x00000001800050ae:  mov        rax, qword ptr [rdi]
0x00000001800050b1:  cmp        byte ptr [rax + rbx], 0x20
0x00000001800050b5:  jne        0x1800050bf
0x00000001800050b7:  inc        rbx
0x00000001800050ba:  cmp        rbx, rcx
0x00000001800050bd:  jb         0x1800050a5
0x00000001800050bf:  mov        r8, qword ptr [rdi + 0x10]
0x00000001800050c3:  xor        r13d, r13d
0x00000001800050c6:  mov        r9d, ebx
0x00000001800050c9:  cmp        rbx, r8
0x00000001800050cc:  jae        0x180005125
0x00000001800050ce:  mov        rdx, qword ptr [rdi + 0x18]
0x00000001800050d2:  mov        rax, rdi
0x00000001800050d5:  cmp        rdx, 0xf
0x00000001800050d9:  jbe        0x1800050de
0x00000001800050db:  mov        rax, qword ptr [rdi]
0x00000001800050de:  cmp        byte ptr [rax + rbx], 0x30
0x00000001800050e2:  jl         0x180005125
0x00000001800050e4:  mov        rax, rdi
0x00000001800050e7:  cmp        rdx, 0xf
0x00000001800050eb:  jbe        0x1800050f0
0x00000001800050ed:  mov        rax, qword ptr [rdi]
0x00000001800050f0:  cmp        byte ptr [rax + rbx], 0x39
0x00000001800050f4:  jg         0x180005125
0x00000001800050f6:  mov        eax, ebx
0x00000001800050f8:  sub        eax, r9d
0x00000001800050fb:  cmp        eax, 2
0x00000001800050fe:  jge        0x180005125
0x0000000180005100:  mov        rax, rdi
0x0000000180005103:  cmp        rdx, 0xf
0x0000000180005107:  jbe        0x18000510c
0x0000000180005109:  mov        rax, qword ptr [rdi]
0x000000018000510c:  movsx      ecx, byte ptr [rax + rbx]
0x0000000180005110:  lea        r13d, [r13 + r13*4]
0x0000000180005115:  inc        rbx
0x0000000180005118:  lea        r13d, [r13 - 0x18]
0x000000018000511c:  lea        r13d, [rcx + r13*2]
0x0000000180005120:  cmp        rbx, r8
0x0000000180005123:  jb         0x1800050d2
0x0000000180005125:  mov        rcx, qword ptr [rdi + 0x10]
0x0000000180005129:  cmp        rbx, rcx
0x000000018000512c:  jae        0x18000514c
0x000000018000512e:  mov        rdx, qword ptr [rdi + 0x18]
0x0000000180005132:  mov        rax, rdi
0x0000000180005135:  cmp        rdx, 0xf
0x0000000180005139:  jbe        0x18000513e
0x000000018000513b:  mov        rax, qword ptr [rdi]
0x000000018000513e:  cmp        byte ptr [rax + rbx], 0x20
0x0000000180005142:  jne        0x18000514c
0x0000000180005144:  inc        rbx
0x0000000180005147:  cmp        rbx, rcx
0x000000018000514a:  jb         0x180005132
0x000000018000514c:  mov        r15, qword ptr [rdi + 0x10]
0x0000000180005150:  lea        rax, [rbx + 3]
0x0000000180005154:  cmp        rax, r15
0x0000000180005157:  ja         0x180005456
0x000000018000515d:  xor        r12d, r12d
0x0000000180005160:  lea        rdx, [rip + 0x227e29]
0x0000000180005167:  cmp        r15, rbx
0x000000018000516a:  jb         0x180005483
0x0000000180005170:  mov        rsi, 0xffffffffffffffff
0x0000000180005177:  inc        rsi
0x000000018000517a:  cmp        byte ptr [rdx + rsi], 0
0x000000018000517e:  jne        0x180005177
0x0000000180005180:  mov        r14, qword ptr [rdi + 0x18]
0x0000000180005184:  mov        ebp, 3
0x0000000180005189:  mov        rax, r15
0x000000018000518c:  sub        rax, rbx
0x000000018000518f:  cmp        rax, rbp
0x0000000180005192:  cmovb      rbp, rax
0x0000000180005196:  mov        rax, rdi
0x0000000180005199:  cmp        r14, 0xf
0x000000018000519d:  jbe        0x1800051a2
0x000000018000519f:  mov        rax, qword ptr [rdi]
0x00000001800051a2:  cmp        rsi, rbp
0x00000001800051a5:  lea        rcx, [rax + rbx]
0x00000001800051a9:  mov        r8, rbp
0x00000001800051ac:  cmovb      r8, rsi
0x00000001800051b0:  call       0x1801feeb0
0x00000001800051b5:  test       eax, eax
0x00000001800051b7:  jne        0x1800051c0
0x00000001800051b9:  cmp        rbp, rsi
0x00000001800051bc:  jb         0x1800051c0
0x00000001800051be:  jbe        0x1800051dd
0x00000001800051c0:  inc        r12d
0x00000001800051c3:  cmp        r12d, 0xc
0x00000001800051c7:  jge        0x180005456
0x00000001800051cd:  movsxd     rax, r12d
0x00000001800051d0:  lea        rcx, [rip + 0x227db9]
0x00000001800051d7:  lea        rdx, [rcx + rax*4]
0x00000001800051db:  jmp        0x180005170
0x00000001800051dd:  test       r12d, r12d
0x00000001800051e0:  js         0x180005456
0x00000001800051e6:  mov        rcx, qword ptr [rdi + 0x10]
0x00000001800051ea:  add        rbx, 3
0x00000001800051ee:  cmp        rbx, rcx
0x00000001800051f1:  jae        0x18000520d
0x00000001800051f3:  mov        rax, rdi
0x00000001800051f6:  cmp        r14, 0xf
0x00000001800051fa:  jbe        0x1800051ff
0x00000001800051fc:  mov        rax, qword ptr [rdi]

; === RobloxPlayerExecutor.so Auth & KDF (0x180006b60..0x180008dbe) ===
0x0000000180006b60:  mov        rax, rsp
0x0000000180006b63:  mov        qword ptr [rax + 0x10], rbx
0x0000000180006b67:  mov        qword ptr [rax + 0x18], rsi
0x0000000180006b6b:  mov        qword ptr [rax + 0x20], rdi
0x0000000180006b6f:  push       rbp
0x0000000180006b70:  push       r12
0x0000000180006b72:  push       r13
0x0000000180006b74:  push       r14
0x0000000180006b76:  push       r15
0x0000000180006b78:  lea        rbp, [rax - 0x418]
0x0000000180006b7f:  sub        rsp, 0x4f0
0x0000000180006b86:  movaps     xmmword ptr [rax - 0x38], xmm6
0x0000000180006b8a:  movaps     xmmword ptr [rax - 0x48], xmm7
0x0000000180006b8e:  movaps     xmmword ptr [rax - 0x58], xmm8
0x0000000180006b93:  mov        rax, qword ptr [rip + 0x2e67e6]
0x0000000180006b9a:  xor        rax, rsp
0x0000000180006b9d:  mov        qword ptr [rbp + 0x3b0], rax
0x0000000180006ba4:  mov        r15, rcx
0x0000000180006ba7:  mov        qword ptr [rbp + 0x110], rcx
0x0000000180006bae:  xor        r13d, r13d
0x0000000180006bb1:  mov        r14d, r13d
0x0000000180006bb4:  mov        dword ptr [rsp + 0x40], r13d
0x0000000180006bb9:  call       0x1800049f0
0x0000000180006bbe:  test       al, al
0x0000000180006bc0:  jne        0x180008ccd
0x0000000180006bc6:  call       0x180004a10
0x0000000180006bcb:  test       al, al
0x0000000180006bcd:  jne        0x180008ccd
0x0000000180006bd3:  call       0x180004a40
0x0000000180006bd8:  test       al, al
0x0000000180006bda:  jne        0x180008ccd
0x0000000180006be0:  mov        rcx, r15
0x0000000180006be3:  call       0x180005950
0x0000000180006be8:  test       al, al
0x0000000180006bea:  jne        0x180006c38
0x0000000180006bec:  mov        rcx, qword ptr [r15 + 0x10]
0x0000000180006bf0:  mov        rax, r15
0x0000000180006bf3:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180006bf8:  jbe        0x180006bfd
0x0000000180006bfa:  mov        rax, qword ptr [r15]
0x0000000180006bfd:  test       rcx, rcx
0x0000000180006c00:  je         0x180006c0f
0x0000000180006c02:  mov        byte ptr [rax], 0
0x0000000180006c05:  lea        rax, [rax + 1]
0x0000000180006c09:  sub        rcx, 1
0x0000000180006c0d:  jne        0x180006c02
0x0000000180006c0f:  mov        r8d, 0xe
0x0000000180006c15:  lea        rdx, [rip + 0x2260cc]
0x0000000180006c1c:  lea        rcx, [rip + 0x2e773d]
0x0000000180006c23:  call       0x180009e20
0x0000000180006c28:  nop
0x0000000180006c29:  mov        rcx, r15
0x0000000180006c2c:  call       0x180009930
0x0000000180006c31:  mov        al, 2
0x0000000180006c33:  jmp        0x180008cf1
0x0000000180006c38:  call       0x18000a640
0x0000000180006c3d:  test       al, al
0x0000000180006c3f:  jne        0x180006c6a
0x0000000180006c41:  mov        r8d, 0xb
0x0000000180006c47:  lea        rdx, [rip + 0x2260aa]
0x0000000180006c4e:  lea        rcx, [rip + 0x2e770b]
0x0000000180006c55:  call       0x180009e20
0x0000000180006c5a:  nop
0x0000000180006c5b:  mov        rcx, r15
0x0000000180006c5e:  call       0x180009930
0x0000000180006c63:  mov        al, 0xa
0x0000000180006c65:  jmp        0x180008cf1
0x0000000180006c6a:  lea        rcx, [rbp - 0x30]
0x0000000180006c6e:  call       0x1800060b0
0x0000000180006c73:  mov        rbx, rax
0x0000000180006c76:  lea        r12, [rip + 0x2e76c3]
0x0000000180006c7d:  cmp        r12, rax
0x0000000180006c80:  je         0x180006d04
0x0000000180006c86:  mov        rdx, qword ptr [rip + 0x2e76cb]
0x0000000180006c8d:  cmp        rdx, 0xf
0x0000000180006c91:  jbe        0x180006cc7
0x0000000180006c93:  inc        rdx
0x0000000180006c96:  mov        rcx, qword ptr [rip + 0x2e76a3]
0x0000000180006c9d:  mov        rax, rcx
0x0000000180006ca0:  cmp        rdx, 0x1000
0x0000000180006ca7:  jb         0x180006cc2
0x0000000180006ca9:  add        rdx, 0x27
0x0000000180006cad:  mov        rcx, qword ptr [rcx - 8]
0x0000000180006cb1:  sub        rax, rcx
0x0000000180006cb4:  sub        rax, 8
0x0000000180006cb8:  cmp        rax, 0x1f
0x0000000180006cbc:  ja         0x180008d36
0x0000000180006cc2:  call       0x1801c51cc
0x0000000180006cc7:  mov        qword ptr [rip + 0x2e7682], r13
0x0000000180006cce:  mov        qword ptr [rip + 0x2e767f], 0xf
0x0000000180006cd9:  mov        byte ptr [rip + 0x2e7660], 0
0x0000000180006ce0:  movups     xmm0, xmmword ptr [rbx]
0x0000000180006ce3:  movups     xmmword ptr [rip + 0x2e7656], xmm0
0x0000000180006cea:  movups     xmm1, xmmword ptr [rbx + 0x10]
0x0000000180006cee:  movups     xmmword ptr [rip + 0x2e765b], xmm1
0x0000000180006cf5:  mov        qword ptr [rbx + 0x10], r13
0x0000000180006cf9:  mov        qword ptr [rbx + 0x18], 0xf
0x0000000180006d01:  mov        byte ptr [rbx], 0
0x0000000180006d04:  lea        rcx, [rbp - 0x30]
0x0000000180006d08:  call       0x180009930
0x0000000180006d0d:  lea        rcx, [rbp - 0x30]
0x0000000180006d11:  call       0x180006650
0x0000000180006d16:  mov        rbx, rax
0x0000000180006d19:  lea        rsi, [rip + 0x2e76a0]
0x0000000180006d20:  cmp        rsi, rax
0x0000000180006d23:  je         0x180006da7
0x0000000180006d29:  mov        rdx, qword ptr [rip + 0x2e76a8]
0x0000000180006d30:  cmp        rdx, 0xf
0x0000000180006d34:  jbe        0x180006d6a
0x0000000180006d36:  inc        rdx
0x0000000180006d39:  mov        rcx, qword ptr [rip + 0x2e7680]
0x0000000180006d40:  mov        rax, rcx
0x0000000180006d43:  cmp        rdx, 0x1000
0x0000000180006d4a:  jb         0x180006d65
0x0000000180006d4c:  add        rdx, 0x27
0x0000000180006d50:  mov        rcx, qword ptr [rcx - 8]
0x0000000180006d54:  sub        rax, rcx
0x0000000180006d57:  sub        rax, 8
0x0000000180006d5b:  cmp        rax, 0x1f
0x0000000180006d5f:  ja         0x180008d4b
0x0000000180006d65:  call       0x1801c51cc
0x0000000180006d6a:  mov        qword ptr [rip + 0x2e765f], r13
0x0000000180006d71:  mov        qword ptr [rip + 0x2e765c], 0xf
0x0000000180006d7c:  mov        byte ptr [rip + 0x2e763d], 0
0x0000000180006d83:  movups     xmm0, xmmword ptr [rbx]
0x0000000180006d86:  movups     xmmword ptr [rip + 0x2e7633], xmm0
0x0000000180006d8d:  movups     xmm1, xmmword ptr [rbx + 0x10]
0x0000000180006d91:  movups     xmmword ptr [rip + 0x2e7638], xmm1
0x0000000180006d98:  mov        qword ptr [rbx + 0x10], r13
0x0000000180006d9c:  mov        qword ptr [rbx + 0x18], 0xf
0x0000000180006da4:  mov        byte ptr [rbx], 0
0x0000000180006da7:  lea        rcx, [rbp - 0x30]
0x0000000180006dab:  call       0x180009930
0x0000000180006db0:  cmp        qword ptr [rip + 0x2e7598], 0
0x0000000180006db8:  jne        0x180006e06
0x0000000180006dba:  mov        rcx, qword ptr [r15 + 0x10]
0x0000000180006dbe:  mov        rax, r15
0x0000000180006dc1:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180006dc6:  jbe        0x180006dcb
0x0000000180006dc8:  mov        rax, qword ptr [r15]
0x0000000180006dcb:  test       rcx, rcx
0x0000000180006dce:  je         0x180006ddd
0x0000000180006dd0:  mov        byte ptr [rax], 0
0x0000000180006dd3:  lea        rax, [rax + 1]
0x0000000180006dd7:  sub        rcx, 1
0x0000000180006ddb:  jne        0x180006dd0
0x0000000180006ddd:  mov        r8d, 0xb
0x0000000180006de3:  lea        rdx, [rip + 0x225f1e]
0x0000000180006dea:  lea        rcx, [rip + 0x2e756f]
0x0000000180006df1:  call       0x180009e20
0x0000000180006df6:  nop
0x0000000180006df7:  mov        rcx, r15
0x0000000180006dfa:  call       0x180009930
0x0000000180006dff:  mov        al, 0xa
0x0000000180006e01:  jmp        0x180008cf1
0x0000000180006e06:  call       0x1800049f0
0x0000000180006e0b:  test       al, al
0x0000000180006e0d:  jne        0x180008ca1
0x0000000180006e13:  call       0x180004a10
0x0000000180006e18:  test       al, al
0x0000000180006e1a:  jne        0x180008ca1
0x0000000180006e20:  call       0x180004a40
0x0000000180006e25:  test       al, al
0x0000000180006e27:  jne        0x180008ca1
0x0000000180006e2d:  mov        edi, 0x20
0x0000000180006e32:  mov        edx, edi
0x0000000180006e34:  lea        rcx, [rbp + 0x338]
0x0000000180006e3b:  call       0x18000a8e0
0x0000000180006e40:  and        byte ptr [rbp + 0x338], 0xf8
0x0000000180006e47:  movzx      eax, byte ptr [rbp + 0x357]
0x0000000180006e4e:  and        al, 0x3f
0x0000000180006e50:  or         al, 0x40
0x0000000180006e52:  mov        byte ptr [rbp + 0x357], al
0x0000000180006e58:  mov        byte ptr [rsp + 0x70], 9
0x0000000180006e5d:  xorps      xmm0, xmm0
0x0000000180006e60:  xor        eax, eax
0x0000000180006e62:  movups     xmmword ptr [rsp + 0x71], xmm0
0x0000000180006e67:  mov        qword ptr [rbp - 0x7f], rax
0x0000000180006e6b:  mov        dword ptr [rbp - 0x77], eax
0x0000000180006e6e:  mov        word ptr [rbp - 0x73], ax
0x0000000180006e72:  mov        byte ptr [rbp - 0x71], al
0x0000000180006e75:  lea        r8, [rbp + 0x318]
0x0000000180006e7c:  lea        rdx, [rsp + 0x70]
0x0000000180006e81:  lea        rcx, [rbp + 0x338]
0x0000000180006e88:  call       0x18000b860
0x0000000180006e8d:  mov        r8d, edi
0x0000000180006e90:  lea        rdx, [rbp + 0x318]
0x0000000180006e97:  lea        rcx, [rbp + 0x1b8]
0x0000000180006e9e:  call       0x18000ce30
0x0000000180006ea3:  nop
0x0000000180006ea4:  xorps      xmm0, xmm0
0x0000000180006ea7:  movups     xmmword ptr [rbp + 0x118], xmm0
0x0000000180006eae:  xorps      xmm1, xmm1
0x0000000180006eb1:  movdqu     xmmword ptr [rbp + 0x128], xmm1
0x0000000180006eb9:  movdqa     xmm6, xmmword ptr [rip + 0x2a68cf]
0x0000000180006ec1:  movdqu     xmmword ptr [rbp + 0x128], xmm6
0x0000000180006ec9:  mov        byte ptr [rbp + 0x118], 0
0x0000000180006ed0:  mov        edx, 0x100
0x0000000180006ed5:  lea        rcx, [rbp + 0x118]
0x0000000180006edc:  call       0x180009170
0x0000000180006ee1:  mov        r8d, 8
0x0000000180006ee7:  lea        rdx, [rip + 0x225e2a]
0x0000000180006eee:  lea        rcx, [rbp + 0x118]
0x0000000180006ef5:  call       0x1800092b0
0x0000000180006efa:  mov        rdx, r15
0x0000000180006efd:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180006f02:  jbe        0x180006f07
0x0000000180006f04:  mov        rdx, qword ptr [r15]
0x0000000180006f07:  mov        r8, qword ptr [r15 + 0x10]
0x0000000180006f0b:  lea        rcx, [rbp + 0x118]
0x0000000180006f12:  call       0x1800092b0
0x0000000180006f17:  mov        r8d, 0xa
0x0000000180006f1d:  lea        rdx, [rip + 0x225e04]
0x0000000180006f24:  lea        rcx, [rbp + 0x118]
0x0000000180006f2b:  call       0x1800092b0
0x0000000180006f30:  mov        rdx, r12
0x0000000180006f33:  cmp        qword ptr [rip + 0x2e741d], 0xf
0x0000000180006f3b:  cmova      rdx, qword ptr [rip + 0x2e73fd]
0x0000000180006f43:  mov        r8, qword ptr [rip + 0x2e7406]
0x0000000180006f4a:  lea        rcx, [rbp + 0x118]
0x0000000180006f51:  call       0x1800092b0
0x0000000180006f56:  mov        r8, qword ptr [rip + 0x2e7473]
0x0000000180006f5d:  test       r8, r8
0x0000000180006f60:  je         0x180006fdd
0x0000000180006f66:  cmp        qword ptr [rip + 0x2e73ea], 0xf
0x0000000180006f6e:  cmova      r12, qword ptr [rip + 0x2e73ca]
0x0000000180006f76:  mov        rcx, rsi
0x0000000180006f79:  cmp        qword ptr [rip + 0x2e7457], 0xf
0x0000000180006f81:  cmova      rcx, qword ptr [rip + 0x2e7437]
0x0000000180006f89:  cmp        r8, qword ptr [rip + 0x2e73c0]
0x0000000180006f90:  jne        0x180006f9e
0x0000000180006f92:  mov        rdx, r12
0x0000000180006f95:  call       0x1801feeb0
0x0000000180006f9a:  test       eax, eax
0x0000000180006f9c:  je         0x180006fdd
0x0000000180006f9e:  mov        r8d, 0x11
0x0000000180006fa4:  lea        rdx, [rip + 0x225d8d]
0x0000000180006fab:  lea        rcx, [rbp + 0x118]
0x0000000180006fb2:  call       0x1800092b0
0x0000000180006fb7:  cmp        qword ptr [rip + 0x2e7419], 0xf
0x0000000180006fbf:  cmova      rsi, qword ptr [rip + 0x2e73f9]
0x0000000180006fc7:  mov        r8, qword ptr [rip + 0x2e7402]
0x0000000180006fce:  mov        rdx, rsi
0x0000000180006fd1:  lea        rcx, [rbp + 0x118]
0x0000000180006fd8:  call       0x1800092b0
0x0000000180006fdd:  mov        r8d, 0xd
0x0000000180006fe3:  lea        rdx, [rip + 0x225d66]
0x0000000180006fea:  lea        rcx, [rbp + 0x118]
0x0000000180006ff1:  call       0x1800092b0
0x0000000180006ff6:  mov        r8d, 6
0x0000000180006ffc:  lea        rdx, [rip + 0x225d5d]
0x0000000180007003:  lea        rcx, [rbp + 0x118]
0x000000018000700a:  call       0x1800092b0
0x000000018000700f:  mov        r8d, 2
0x0000000180007015:  lea        rdx, [rip + 0x225d4c]
0x000000018000701c:  lea        rcx, [rbp + 0x118]
0x0000000180007023:  call       0x1800092b0
0x0000000180007028:  mov        rcx, qword ptr [r15 + 0x10]
0x000000018000702c:  mov        rax, r15
0x000000018000702f:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180007034:  jbe        0x180007039
0x0000000180007036:  mov        rax, qword ptr [r15]
0x0000000180007039:  test       rcx, rcx
0x000000018000703c:  je         0x18000704d
0x000000018000703e:  nop
0x0000000180007040:  mov        byte ptr [rax], 0
0x0000000180007043:  lea        rax, [rax + 1]
0x0000000180007047:  sub        rcx, 1
0x000000018000704b:  jne        0x180007040
0x000000018000704d:  mov        qword ptr [r15 + 0x10], r13
0x0000000180007051:  mov        rax, r15
0x0000000180007054:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180007059:  jbe        0x18000705e
0x000000018000705b:  mov        rax, qword ptr [r15]
0x000000018000705e:  mov        byte ptr [rax], 0
0x0000000180007061:  xorps      xmm0, xmm0
0x0000000180007064:  movups     xmmword ptr [rbp + 0x2f8], xmm0
0x000000018000706b:  movups     xmmword ptr [rbp + 0x308], xmm0
0x0000000180007072:  xor        eax, eax
0x0000000180007074:  mov        qword ptr [rbp + 0x2e8], rax
0x000000018000707b:  mov        dword ptr [rbp + 0x2f0], eax
0x0000000180007081:  movups     xmmword ptr [rbp + 0x138], xmm0
0x0000000180007088:  mov        qword ptr [rbp + 0x148], r13
0x000000018000708f:  mov        qword ptr [rbp + 0x150], r13
0x0000000180007096:  mov        qword ptr [rbp + 0x148], r13
0x000000018000709d:  mov        esi, 0xf
0x00000001800070a2:  mov        qword ptr [rbp + 0x150], rsi
0x00000001800070a9:  mov        byte ptr [rbp + 0x138], al
0x00000001800070af:  movups     xmmword ptr [rbp + 0x1d8], xmm0
0x00000001800070b6:  xorps      xmm1, xmm1
0x00000001800070b9:  movdqu     xmmword ptr [rbp + 0x1e8], xmm1
0x00000001800070c1:  movdqu     xmmword ptr [rbp + 0x1e8], xmm6
0x00000001800070c9:  mov        byte ptr [rbp + 0x1d8], al
0x00000001800070cf:  mov        byte ptr [rsp + 0x44], al
0x00000001800070d3:  mov        dword ptr [rsp + 0x68], r13d
0x00000001800070d8:  movups     xmm7, xmmword ptr [rbp + 0x328]
0x00000001800070df:  movups     xmm8, xmmword ptr [rbp + 0x318]
0x00000001800070e7:  movzx      ebx, byte ptr [rsp + 0x44]
0x00000001800070ec:  nop        dword ptr [rax]
0x00000001800070f0:  mov        edx, 0xc
0x00000001800070f5:  lea        rcx, [rbp + 0x2e8]
0x00000001800070fc:  call       0x18000a8e0
0x0000000180007101:  call       0x180005b40
0x0000000180007106:  mov        r12, rax
0x0000000180007109:  xorps      xmm0, xmm0
0x000000018000710c:  movups     xmmword ptr [rsp + 0x48], xmm0
0x0000000180007111:  mov        qword ptr [rsp + 0x58], r13
0x0000000180007116:  mov        qword ptr [rsp + 0x60], r13
0x000000018000711b:  mov        qword ptr [rsp + 0x58], r13
0x0000000180007120:  mov        qword ptr [rsp + 0x60], 0xf
0x0000000180007129:  mov        byte ptr [rsp + 0x48], 0
0x000000018000712e:  bts        r14d, 9
0x0000000180007133:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007138:  mov        byte ptr [rsp + 0x20], 0
0x000000018000713d:  mov        r9d, 0x18
0x0000000180007143:  movzx      r8d, bl
0x0000000180007147:  mov        edx, r9d
0x000000018000714a:  lea        rcx, [rsp + 0x48]
0x000000018000714f:  call       0x18000d590
0x0000000180007154:  movzx      eax, byte ptr [rbp + 0x2e8]
0x000000018000715b:  shr        rax, 4
0x000000018000715f:  lea        rdx, [rip + 0x226012]
0x0000000180007166:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000716a:  lea        rax, [rsp + 0x48]
0x000000018000716f:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007175:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000717b:  mov        byte ptr [rax], cl
0x000000018000717d:  movzx      eax, byte ptr [rbp + 0x2e8]
0x0000000180007184:  and        eax, 0xf
0x0000000180007187:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000718b:  lea        rax, [rsp + 0x48]
0x0000000180007190:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007196:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000719c:  mov        byte ptr [rax + 1], cl
0x000000018000719f:  movzx      eax, byte ptr [rbp + 0x2e9]
0x00000001800071a6:  shr        rax, 4
0x00000001800071aa:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800071ae:  lea        rax, [rsp + 0x48]
0x00000001800071b3:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800071b9:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800071bf:  mov        byte ptr [rax + 2], cl
0x00000001800071c2:  movzx      eax, byte ptr [rbp + 0x2e9]
0x00000001800071c9:  and        eax, 0xf
0x00000001800071cc:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800071d0:  lea        rax, [rsp + 0x48]
0x00000001800071d5:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800071db:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800071e1:  mov        byte ptr [rax + 3], cl
0x00000001800071e4:  movzx      eax, byte ptr [rbp + 0x2ea]
0x00000001800071eb:  shr        rax, 4
0x00000001800071ef:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800071f3:  lea        rax, [rsp + 0x48]
0x00000001800071f8:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800071fe:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007204:  mov        byte ptr [rax + 4], cl
0x0000000180007207:  movzx      eax, byte ptr [rbp + 0x2ea]
0x000000018000720e:  and        eax, 0xf
0x0000000180007211:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007215:  lea        rax, [rsp + 0x48]
0x000000018000721a:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007220:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007226:  mov        byte ptr [rax + 5], cl
0x0000000180007229:  movzx      eax, byte ptr [rbp + 0x2eb]
0x0000000180007230:  shr        rax, 4
0x0000000180007234:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007238:  lea        rax, [rsp + 0x48]
0x000000018000723d:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007243:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007249:  mov        byte ptr [rax + 6], cl
0x000000018000724c:  movzx      eax, byte ptr [rbp + 0x2eb]
0x0000000180007253:  and        eax, 0xf
0x0000000180007256:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000725a:  lea        rax, [rsp + 0x48]
0x000000018000725f:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007265:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000726b:  mov        byte ptr [rax + 7], cl
0x000000018000726e:  movzx      eax, byte ptr [rbp + 0x2ec]
0x0000000180007275:  shr        rax, 4
0x0000000180007279:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000727d:  lea        rax, [rsp + 0x48]
0x0000000180007282:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007288:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000728e:  mov        byte ptr [rax + 8], cl
0x0000000180007291:  movzx      eax, byte ptr [rbp + 0x2ec]
0x0000000180007298:  and        eax, 0xf
0x000000018000729b:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000729f:  lea        rax, [rsp + 0x48]
0x00000001800072a4:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800072aa:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800072b0:  mov        byte ptr [rax + 9], cl
0x00000001800072b3:  movzx      eax, byte ptr [rbp + 0x2ed]
0x00000001800072ba:  shr        rax, 4
0x00000001800072be:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800072c2:  lea        rax, [rsp + 0x48]
0x00000001800072c7:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800072cd:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800072d3:  mov        byte ptr [rax + 0xa], cl
0x00000001800072d6:  movzx      eax, byte ptr [rbp + 0x2ed]
0x00000001800072dd:  and        eax, 0xf
0x00000001800072e0:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800072e4:  lea        rax, [rsp + 0x48]
0x00000001800072e9:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800072ef:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800072f5:  mov        byte ptr [rax + 0xb], cl
0x00000001800072f8:  movzx      eax, byte ptr [rbp + 0x2ee]
0x00000001800072ff:  shr        rax, 4
0x0000000180007303:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007307:  lea        rax, [rsp + 0x48]
0x000000018000730c:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007312:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007318:  mov        byte ptr [rax + 0xc], cl
0x000000018000731b:  movzx      eax, byte ptr [rbp + 0x2ee]
0x0000000180007322:  and        eax, 0xf
0x0000000180007325:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007329:  lea        rax, [rsp + 0x48]
0x000000018000732e:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007334:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000733a:  mov        byte ptr [rax + 0xd], cl
0x000000018000733d:  movzx      eax, byte ptr [rbp + 0x2ef]
0x0000000180007344:  shr        rax, 4
0x0000000180007348:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000734c:  lea        rax, [rsp + 0x48]
0x0000000180007351:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007357:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000735d:  mov        byte ptr [rax + 0xe], cl
0x0000000180007360:  movzx      eax, byte ptr [rbp + 0x2ef]
0x0000000180007367:  and        eax, 0xf
0x000000018000736a:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000736e:  lea        rax, [rsp + 0x48]
0x0000000180007373:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007379:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000737f:  mov        byte ptr [rax + 0xf], cl
0x0000000180007382:  movzx      eax, byte ptr [rbp + 0x2f0]
0x0000000180007389:  shr        rax, 4
0x000000018000738d:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007391:  lea        rax, [rsp + 0x48]
0x0000000180007396:  cmp        qword ptr [rsp + 0x60], 0xf
0x000000018000739c:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800073a2:  mov        byte ptr [rax + 0x10], cl
0x00000001800073a5:  movzx      eax, byte ptr [rbp + 0x2f0]
0x00000001800073ac:  and        eax, 0xf
0x00000001800073af:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800073b3:  lea        rax, [rsp + 0x48]
0x00000001800073b8:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800073be:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800073c4:  mov        byte ptr [rax + 0x11], cl
0x00000001800073c7:  movzx      eax, byte ptr [rbp + 0x2f1]
0x00000001800073ce:  shr        rax, 4
0x00000001800073d2:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800073d6:  lea        rax, [rsp + 0x48]
0x00000001800073db:  cmp        qword ptr [rsp + 0x60], 0xf
0x00000001800073e1:  cmova      rax, qword ptr [rsp + 0x48]
0x00000001800073e7:  mov        byte ptr [rax + 0x12], cl
0x00000001800073ea:  movzx      eax, byte ptr [rbp + 0x2f1]
0x00000001800073f1:  and        eax, 0xf
0x00000001800073f4:  movzx      ecx, byte ptr [rax + rdx]
0x00000001800073f8:  lea        rax, [rsp + 0x48]
0x00000001800073fd:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007403:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007409:  mov        byte ptr [rax + 0x13], cl
0x000000018000740c:  movzx      eax, byte ptr [rbp + 0x2f2]
0x0000000180007413:  shr        rax, 4
0x0000000180007417:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000741b:  lea        rax, [rsp + 0x48]
0x0000000180007420:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007426:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000742c:  mov        byte ptr [rax + 0x14], cl
0x000000018000742f:  movzx      eax, byte ptr [rbp + 0x2f2]
0x0000000180007436:  and        eax, 0xf
0x0000000180007439:  movzx      ecx, byte ptr [rax + rdx]
0x000000018000743d:  lea        rax, [rsp + 0x48]
0x0000000180007442:  cmp        qword ptr [rsp + 0x60], 0xf
0x0000000180007448:  cmova      rax, qword ptr [rsp + 0x48]
0x000000018000744e:  mov        byte ptr [rax + 0x15], cl
0x0000000180007451:  movzx      eax, byte ptr [rbp + 0x2f3]
0x0000000180007458:  shr        rax, 4
0x000000018000745c:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007460:  lea        rax, [rsp + 0x48]
0x0000000180007465:  cmp        qword ptr [rsp + 0x60], 0xf
0x000000018000746b:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007471:  mov        byte ptr [rax + 0x16], cl
0x0000000180007474:  movzx      eax, byte ptr [rbp + 0x2f3]
0x000000018000747b:  and        eax, 0xf
0x000000018000747e:  movzx      ecx, byte ptr [rax + rdx]
0x0000000180007482:  lea        rax, [rsp + 0x48]
0x0000000180007487:  cmp        qword ptr [rsp + 0x60], 0xf
0x000000018000748d:  cmova      rax, qword ptr [rsp + 0x48]
0x0000000180007493:  mov        byte ptr [rax + 0x17], cl
0x0000000180007496:  cmp        rsi, 0xf
0x000000018000749a:  jbe        0x1800074d1
0x000000018000749c:  lea        rdx, [rsi + 1]
0x00000001800074a0:  mov        rcx, qword ptr [rbp + 0x138]
0x00000001800074a7:  mov        rax, rcx
0x00000001800074aa:  cmp        rdx, 0x1000
0x00000001800074b1:  jb         0x1800074cc
0x00000001800074b3:  add        rdx, 0x27
0x00000001800074b7:  mov        rcx, qword ptr [rcx - 8]
0x00000001800074bb:  sub        rax, rcx
0x00000001800074be:  sub        rax, 8
0x00000001800074c2:  cmp        rax, 0x1f
0x00000001800074c6:  ja         0x180008d60
0x00000001800074cc:  call       0x1801c51cc
0x00000001800074d1:  mov        qword ptr [rbp + 0x148], r13
0x00000001800074d8:  mov        qword ptr [rbp + 0x150], 0xf
0x00000001800074e3:  mov        byte ptr [rbp + 0x138], 0
0x00000001800074ea:  movups     xmm0, xmmword ptr [rsp + 0x48]
0x00000001800074ef:  movups     xmmword ptr [rbp + 0x138], xmm0
0x00000001800074f6:  movups     xmm1, xmmword ptr [rsp + 0x58]
0x00000001800074fb:  movups     xmmword ptr [rbp + 0x148], xmm1
0x0000000180007502:  mov        qword ptr [rsp + 0x58], r13
0x0000000180007507:  mov        qword ptr [rsp + 0x60], 0xf
0x0000000180007510:  mov        byte ptr [rsp + 0x48], 0
0x0000000180007515:  btr        r14d, 9
0x000000018000751a:  mov        dword ptr [rsp + 0x40], r14d
0x000000018000751f:  lea        rcx, [rsp + 0x48]
0x0000000180007524:  call       0x180009930
0x0000000180007529:  movups     xmmword ptr [rbp + 0x358], xmm8
0x0000000180007531:  movups     xmmword ptr [rbp + 0x368], xmm7
0x0000000180007538:  mov        byte ptr [rbp + 0x378], r12b
0x000000018000753f:  mov        rax, r12
0x0000000180007542:  shr        rax, 8
0x0000000180007546:  mov        byte ptr [rbp + 0x379], al
0x000000018000754c:  mov        rax, r12
0x000000018000754f:  shr        rax, 0x10
0x0000000180007553:  mov        byte ptr [rbp + 0x37a], al
0x0000000180007559:  mov        rax, r12
0x000000018000755c:  shr        rax, 0x18
0x0000000180007560:  mov        byte ptr [rbp + 0x37b], al
0x0000000180007566:  mov        rax, r12
0x0000000180007569:  shr        rax, 0x20
0x000000018000756d:  mov        byte ptr [rbp + 0x37c], al
0x0000000180007573:  mov        rax, r12
0x0000000180007576:  shr        rax, 0x28
0x000000018000757a:  mov        byte ptr [rbp + 0x37d], al
0x0000000180007580:  mov        rax, r12
0x0000000180007583:  shr        rax, 0x30
0x0000000180007587:  mov        byte ptr [rbp + 0x37e], al
0x000000018000758d:  mov        rax, r12
0x0000000180007590:  shr        rax, 0x38
0x0000000180007594:  mov        byte ptr [rbp + 0x37f], al
0x000000018000759a:  movsd      xmm0, qword ptr [rbp + 0x2e8]
0x00000001800075a2:  movsd      qword ptr [rbp + 0x380], xmm0
0x00000001800075aa:  mov        eax, dword ptr [rbp + 0x2f0]
0x00000001800075b0:  mov        dword ptr [rbp + 0x388], eax
0x00000001800075b6:  lea        rax, [rbp + 0x2f8]
0x00000001800075bd:  mov        qword ptr [rsp + 0x30], rax
0x00000001800075c2:  mov        qword ptr [rsp + 0x28], 0xb
0x00000001800075cb:  lea        rax, [rip + 0x22579e]
0x00000001800075d2:  mov        qword ptr [rsp + 0x20], rax
0x00000001800075d7:  mov        r9d, 0xb
0x00000001800075dd:  lea        r8, [rip + 0x22579c]
0x00000001800075e4:  mov        edx, 0x34
0x00000001800075e9:  lea        rcx, [rbp + 0x358]
0x00000001800075f0:  call       0x18000c430
0x00000001800075f5:  mov        rdx, r12
0x00000001800075f8:  lea        rcx, [rbp + 0xb0]
0x00000001800075ff:  call       0x180004610
0x0000000180007604:  mov        qword ptr [rbp - 0x68], rax
0x0000000180007608:  mov        rax, qword ptr [rbp + 0x1c8]
0x000000018000760f:  mov        qword ptr [rbp - 0x70], rax
0x0000000180007613:  movabs     rdx, 0x7fffffffffffffff
0x000000018000761d:  mov        rcx, rdx
0x0000000180007620:  sub        rcx, rax
0x0000000180007623:  cmp        rcx, 1
0x0000000180007627:  jb         0x180008d30
0x000000018000762d:  lea        rcx, [rbp + 0x1b8]
0x0000000180007634:  cmp        qword ptr [rbp + 0x1d0], 0xf
0x000000018000763c:  cmova      rcx, qword ptr [rbp + 0x1b8]
0x0000000180007644:  mov        qword ptr [rbp - 0x58], rcx
0x0000000180007648:  xorps      xmm0, xmm0
0x000000018000764b:  movups     xmmword ptr [rsp + 0x70], xmm0
0x0000000180007650:  xorps      xmm1, xmm1
0x0000000180007653:  movdqu     xmmword ptr [rbp - 0x80], xmm1
0x0000000180007658:  inc        rax
0x000000018000765b:  mov        qword ptr [rbp - 0x60], rax
0x000000018000765f:  mov        esi, 0xf
0x0000000180007664:  lea        r13, [rsp + 0x70]
0x0000000180007669:  cmp        rax, rsi
0x000000018000766c:  jbe        0x1800076a5
0x000000018000766e:  mov        rsi, rax
0x0000000180007671:  or         rsi, 0xf
0x0000000180007675:  cmp        rsi, rdx
0x0000000180007678:  jbe        0x18000767f
0x000000018000767a:  mov        rsi, rdx
0x000000018000767d:  jmp        0x18000768c
0x000000018000767f:  cmp        rsi, 0x16
0x0000000180007683:  mov        eax, 0x16
0x0000000180007688:  cmovb      rsi, rax
0x000000018000768c:  lea        rcx, [rsi + 1]
0x0000000180007690:  call       0x180009fc0
0x0000000180007695:  mov        r13, rax
0x0000000180007698:  mov        qword ptr [rsp + 0x70], rax
0x000000018000769d:  mov        rax, qword ptr [rbp - 0x60]
0x00000001800076a1:  mov        rcx, qword ptr [rbp - 0x58]
0x00000001800076a5:  mov        qword ptr [rbp - 0x80], rax
0x00000001800076a9:  mov        qword ptr [rbp - 0x78], rsi
0x00000001800076ad:  mov        rsi, qword ptr [rbp - 0x70]
0x00000001800076b1:  mov        r8, rsi
0x00000001800076b4:  mov        rdx, rcx
0x00000001800076b7:  mov        rcx, r13
0x00000001800076ba:  call       0x1801fe3d0
0x00000001800076bf:  mov        word ptr [rsi + r13], 0x7c
0x00000001800076c6:  or         r14d, 8
0x00000001800076ca:  mov        dword ptr [rsp + 0x40], r14d
0x00000001800076cf:  mov        r9, qword ptr [rbp - 0x68]
0x00000001800076d3:  lea        r8, [rsp + 0x70]
0x00000001800076d8:  lea        rcx, [rbp + 0x30]
0x00000001800076dc:  call       0x180009b00
0x00000001800076e1:  or         r14d, 4
0x00000001800076e5:  mov        dword ptr [rsp + 0x40], r14d
0x00000001800076ea:  mov        r8d, 1
0x00000001800076f0:  lea        rdx, [rip + 0x225695]
0x00000001800076f7:  lea        rcx, [rbp + 0x30]
0x00000001800076fb:  call       0x1800092b0
0x0000000180007700:  xorps      xmm0, xmm0
0x0000000180007703:  movups     xmmword ptr [rbp - 0x10], xmm0
0x0000000180007707:  xorps      xmm1, xmm1
0x000000018000770a:  movdqu     xmmword ptr [rbp], xmm1
0x000000018000770f:  movups     xmm0, xmmword ptr [rax]
0x0000000180007712:  movups     xmmword ptr [rbp - 0x10], xmm0
0x0000000180007716:  movups     xmm1, xmmword ptr [rax + 0x10]
0x000000018000771a:  movups     xmmword ptr [rbp], xmm1
0x000000018000771e:  mov        byte ptr [rax], 0
0x0000000180007721:  xor        r13d, r13d
0x0000000180007724:  mov        qword ptr [rax + 0x10], r13
0x0000000180007728:  mov        qword ptr [rax + 0x18], 0xf
0x0000000180007730:  or         r14d, 2
0x0000000180007734:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007739:  lea        r8, [rbp + 0x138]
0x0000000180007740:  lea        rdx, [rbp - 0x10]
0x0000000180007744:  lea        rcx, [rbp + 0x288]
0x000000018000774b:  call       0x180008f90
0x0000000180007750:  nop
0x0000000180007751:  and        r14d, 0xfffffffd
0x0000000180007755:  mov        dword ptr [rsp + 0x40], r14d
0x000000018000775a:  lea        rcx, [rbp - 0x10]
0x000000018000775e:  call       0x180009930
0x0000000180007763:  and        r14d, 0xfffffffb
0x0000000180007767:  mov        dword ptr [rsp + 0x40], r14d
0x000000018000776c:  lea        rcx, [rbp + 0x30]
0x0000000180007770:  call       0x180009930
0x0000000180007775:  and        r14d, 0xfffffff7
0x0000000180007779:  mov        dword ptr [rsp + 0x40], r14d
0x000000018000777e:  lea        rcx, [rsp + 0x70]
0x0000000180007783:  call       0x180009930
0x0000000180007788:  nop
0x0000000180007789:  lea        rcx, [rbp + 0xb0]
0x0000000180007790:  call       0x180009930
0x0000000180007795:  xorps      xmm0, xmm0
0x0000000180007798:  movups     xmmword ptr [rbp + 0x178], xmm0
0x000000018000779f:  mov        qword ptr [rbp + 0x188], r13
0x00000001800077a6:  mov        qword ptr [rbp + 0x190], r13
0x00000001800077ad:  mov        qword ptr [rbp + 0x188], r13
0x00000001800077b4:  mov        qword ptr [rbp + 0x190], 0xf
0x00000001800077bf:  mov        byte ptr [rbp + 0x178], r13b
0x00000001800077c6:  mov        rax, qword ptr [rbp + 0x298]
0x00000001800077cd:  lea        r9, [rbp + 0x288]
0x00000001800077d4:  cmp        qword ptr [rbp + 0x2a0], 0xf
0x00000001800077dc:  cmova      r9, qword ptr [rbp + 0x288]
0x00000001800077e4:  lea        rdx, [rbp + 0x118]
0x00000001800077eb:  cmp        qword ptr [rbp + 0x130], 0xf
0x00000001800077f3:  cmova      rdx, qword ptr [rbp + 0x118]
0x00000001800077fb:  lea        rcx, [rbp + 0x178]
0x0000000180007802:  mov        qword ptr [rsp + 0x28], rcx
0x0000000180007807:  mov        qword ptr [rsp + 0x20], rax
0x000000018000780c:  mov        r8, qword ptr [rbp + 0x128]
0x0000000180007813:  lea        rcx, [rbp + 0x2f8]
0x000000018000781a:  call       0x18000c740
0x000000018000781f:  test       al, al
0x0000000180007821:  je         0x180008bd8
0x0000000180007827:  xorps      xmm0, xmm0
0x000000018000782a:  movups     xmmword ptr [rbp + 0x198], xmm0
0x0000000180007831:  xorps      xmm1, xmm1
0x0000000180007834:  movdqu     xmmword ptr [rbp + 0x1a8], xmm1
0x000000018000783c:  movdqu     xmmword ptr [rbp + 0x1a8], xmm6
0x0000000180007844:  mov        byte ptr [rbp + 0x198], r13b
0x000000018000784b:  mov        edx, 0x200
0x0000000180007850:  lea        rcx, [rbp + 0x198]
0x0000000180007857:  call       0x180009170
0x000000018000785c:  mov        r8d, 0x11
0x0000000180007862:  lea        rdx, [rip + 0x225537]
0x0000000180007869:  lea        rcx, [rbp + 0x198]
0x0000000180007870:  call       0x1800092b0
0x0000000180007875:  lea        rdx, [rbp + 0x1b8]
0x000000018000787c:  cmp        qword ptr [rbp + 0x1d0], 0xf
0x0000000180007884:  cmova      rdx, qword ptr [rbp + 0x1b8]
0x000000018000788c:  mov        r8, qword ptr [rbp + 0x1c8]
0x0000000180007893:  lea        rcx, [rbp + 0x198]
0x000000018000789a:  call       0x1800092b0
0x000000018000789f:  mov        r8d, 0xb
0x00000001800078a5:  lea        rdx, [rip + 0x22550c]
0x00000001800078ac:  lea        rcx, [rbp + 0x198]
0x00000001800078b3:  call       0x1800092b0
0x00000001800078b8:  lea        rdx, [rbp + 0x138]
0x00000001800078bf:  cmp        qword ptr [rbp + 0x150], 0xf
0x00000001800078c7:  cmova      rdx, qword ptr [rbp + 0x138]
0x00000001800078cf:  mov        r8, qword ptr [rbp + 0x148]
0x00000001800078d6:  lea        rcx, [rbp + 0x198]
0x00000001800078dd:  call       0x1800092b0
0x00000001800078e2:  mov        r8d, 7
0x00000001800078e8:  lea        rdx, [rip + 0x2254d9]
0x00000001800078ef:  lea        rcx, [rbp + 0x198]
0x00000001800078f6:  call       0x1800092b0
0x00000001800078fb:  mov        rdx, r12
0x00000001800078fe:  lea        rcx, [rbp + 0x90]
0x0000000180007905:  call       0x180004610
0x000000018000790a:  nop
0x000000018000790b:  mov        r8, qword ptr [rax + 0x10]
0x000000018000790f:  cmp        qword ptr [rax + 0x18], 0xf
0x0000000180007914:  jbe        0x180007919
0x0000000180007916:  mov        rax, qword ptr [rax]
0x0000000180007919:  mov        rdx, rax
0x000000018000791c:  lea        rcx, [rbp + 0x198]
0x0000000180007923:  call       0x1800092b0
0x0000000180007928:  nop
0x0000000180007929:  lea        rcx, [rbp + 0x90]
0x0000000180007930:  call       0x180009930
0x0000000180007935:  mov        r8d, 0xc
0x000000018000793b:  lea        rdx, [rip + 0x22548e]
0x0000000180007942:  lea        rcx, [rbp + 0x198]
0x0000000180007949:  call       0x1800092b0
0x000000018000794e:  lea        rdx, [rbp + 0x178]
0x0000000180007955:  cmp        qword ptr [rbp + 0x190], 0xf
0x000000018000795d:  cmova      rdx, qword ptr [rbp + 0x178]
0x0000000180007965:  mov        r8, qword ptr [rbp + 0x188]
0x000000018000796c:  lea        rcx, [rbp + 0x198]
0x0000000180007973:  call       0x1800092b0
0x0000000180007978:  mov        r8d, 2
0x000000018000797e:  lea        rdx, [rip + 0x2253e3]
0x0000000180007985:  lea        rcx, [rbp + 0x198]
0x000000018000798c:  call       0x1800092b0
0x0000000180007991:  lea        r8, [rbp + 0x198]
0x0000000180007998:  lea        rdx, [rip + 0x225441]
0x000000018000799f:  lea        rcx, [rbp + 0xd0]
0x00000001800079a6:  call       0x180004a80
0x00000001800079ab:  nop
0x00000001800079ac:  lea        rax, [rbp + 0x198]
0x00000001800079b3:  cmp        qword ptr [rbp + 0x1b0], 0xf
0x00000001800079bb:  cmova      rax, qword ptr [rbp + 0x198]
0x00000001800079c3:  mov        rcx, qword ptr [rbp + 0x1a8]
0x00000001800079ca:  test       rcx, rcx
0x00000001800079cd:  je         0x1800079dd
0x00000001800079cf:  nop
0x00000001800079d0:  mov        byte ptr [rax], 0
0x00000001800079d3:  lea        rax, [rax + 1]
0x00000001800079d7:  sub        rcx, 1
0x00000001800079db:  jne        0x1800079d0
0x00000001800079dd:  cmp        qword ptr [rbp + 0xe8], 0
0x00000001800079e5:  je         0x180008abf
0x00000001800079eb:  lea        r8, [rip + 0x225426]
0x00000001800079f2:  lea        rdx, [rbp + 0xd8]
0x00000001800079f9:  lea        rcx, [rbp + 0x70]
0x00000001800079fd:  call       0x1800056c0
0x0000000180007a02:  nop
0x0000000180007a03:  mov        rsi, qword ptr [rax + 0x10]
0x0000000180007a07:  lea        rcx, [rbp + 0x70]
0x0000000180007a0b:  call       0x180009930
0x0000000180007a10:  test       rsi, rsi
0x0000000180007a13:  jne        0x180007c80
0x0000000180007a19:  lea        r8, [rip + 0x225400]
0x0000000180007a20:  lea        rdx, [rbp + 0xd8]
0x0000000180007a27:  lea        rcx, [rbp + 0x2c8]
0x0000000180007a2e:  call       0x1800056c0
0x0000000180007a33:  nop
0x0000000180007a34:  lea        rax, [rbp + 0x2c8]
0x0000000180007a3b:  cmp        qword ptr [rbp + 0x2e0], 0xf
0x0000000180007a43:  cmova      rax, qword ptr [rbp + 0x2c8]
0x0000000180007a4b:  cmp        qword ptr [rbp + 0x2d8], 0xe
0x0000000180007a53:  jne        0x180007b80
0x0000000180007a59:  movabs     rcx, 0x4d415453454d4954
0x0000000180007a63:  cmp        qword ptr [rax], rcx
0x0000000180007a66:  jne        0x180007b80
0x0000000180007a6c:  cmp        dword ptr [rax + 8], 0x4b535f50
0x0000000180007a73:  jne        0x180007b80
0x0000000180007a79:  cmp        word ptr [rax + 0xc], 0x5745
0x0000000180007a7f:  jne        0x180007b80
0x0000000180007a85:  cmp        byte ptr [rsp + 0x44], sil
0x0000000180007a8a:  jne        0x180007b80
0x0000000180007a90:  lea        rdx, [rbp + 0xf8]
0x0000000180007a97:  lea        rcx, [rbp + 0x50]
0x0000000180007a9b:  call       0x180004ef0
0x0000000180007aa0:  nop
0x0000000180007aa1:  mov        rcx, rax
0x0000000180007aa4:  call       0x180005040
0x0000000180007aa9:  mov        rsi, rax
0x0000000180007aac:  lea        rcx, [rbp + 0x50]
0x0000000180007ab0:  call       0x180009930
0x0000000180007ab5:  test       rsi, rsi
0x0000000180007ab8:  je         0x180007b80
0x0000000180007abe:  call       0x1801c03ec
0x0000000180007ac3:  mov        rcx, rax
0x0000000180007ac6:  movabs     rax, 0x346dc5d63886594b
0x0000000180007ad0:  imul       rcx
0x0000000180007ad3:  sar        rdx, 0xb
0x0000000180007ad7:  mov        rax, rdx
0x0000000180007ada:  shr        rax, 0x3f
0x0000000180007ade:  add        rdx, rax
0x0000000180007ae1:  sub        rsi, rdx
0x0000000180007ae4:  mov        qword ptr [rip + 0x2ef9d5], rsi
0x0000000180007aeb:  mov        byte ptr [rsp + 0x44], 1
0x0000000180007af0:  mov        rax, rdi
0x0000000180007af3:  lea        rcx, [rbp + 0x2f8]
0x0000000180007afa:  nop        word ptr [rax + rax]
0x0000000180007b00:  mov        byte ptr [rcx], 0
0x0000000180007b03:  lea        rcx, [rcx + 1]
0x0000000180007b07:  sub        rax, 1
0x0000000180007b0b:  jne        0x180007b00
0x0000000180007b0d:  lea        rcx, [rbp + 0x2c8]
0x0000000180007b14:  call       0x180009930
0x0000000180007b19:  nop
0x0000000180007b1a:  lea        rcx, [rbp + 0xf8]
0x0000000180007b21:  call       0x180009820
0x0000000180007b26:  nop
0x0000000180007b27:  lea        rcx, [rbp + 0xd8]
0x0000000180007b2e:  call       0x180009930
0x0000000180007b33:  nop
0x0000000180007b34:  lea        rcx, [rbp + 0x198]
0x0000000180007b3b:  call       0x180009930
0x0000000180007b40:  nop
0x0000000180007b41:  lea        rcx, [rbp + 0x178]
0x0000000180007b48:  call       0x180009930
0x0000000180007b4d:  nop
0x0000000180007b4e:  lea        rcx, [rbp + 0x288]
0x0000000180007b55:  call       0x180009930
0x0000000180007b5a:  mov        r13d, dword ptr [rsp + 0x68]
0x0000000180007b5f:  inc        r13d
0x0000000180007b62:  mov        dword ptr [rsp + 0x68], r13d
0x0000000180007b67:  cmp        r13d, 2
0x0000000180007b6b:  jge        0x180007d45
0x0000000180007b71:  mov        rsi, qword ptr [rbp + 0x150]
0x0000000180007b78:  xor        r13d, r13d
0x0000000180007b7b:  jmp        0x1800070f0
0x0000000180007b80:  lea        rax, [rbp + 0x118]
0x0000000180007b87:  cmp        qword ptr [rbp + 0x130], 0xf
0x0000000180007b8f:  cmova      rax, qword ptr [rbp + 0x118]
0x0000000180007b97:  mov        rcx, qword ptr [rbp + 0x128]
0x0000000180007b9e:  test       rcx, rcx
0x0000000180007ba1:  je         0x180007bb0
0x0000000180007ba3:  mov        byte ptr [rax], 0
0x0000000180007ba6:  lea        rax, [rax + 1]
0x0000000180007baa:  sub        rcx, 1
0x0000000180007bae:  jne        0x180007ba3
0x0000000180007bb0:  lea        rax, [rbp + 0x2f8]
0x0000000180007bb7:  nop        word ptr [rax + rax]
0x0000000180007bc0:  mov        byte ptr [rax], 0
0x0000000180007bc3:  lea        rax, [rax + 1]
0x0000000180007bc7:  sub        rdi, 1
0x0000000180007bcb:  jne        0x180007bc0
0x0000000180007bcd:  mov        r8d, 0xe
0x0000000180007bd3:  lea        rdx, [rip + 0x225256]
0x0000000180007bda:  lea        rbx, [rip + 0x2e677f]
0x0000000180007be1:  mov        rcx, rbx
0x0000000180007be4:  call       0x180009e20
0x0000000180007be9:  mov        r8, qword ptr [rbp + 0xe8]
0x0000000180007bf0:  mov        eax, 0x80
0x0000000180007bf5:  lea        rdx, [rbp + 0xd8]
0x0000000180007bfc:  cmp        r8, rax
0x0000000180007bff:  jbe        0x180007c2f
0x0000000180007c01:  cmovb      rax, r8
0x0000000180007c05:  cmp        qword ptr [rbp + 0xf0], 0xf
0x0000000180007c0d:  cmova      rdx, qword ptr [rbp + 0xd8]
0x0000000180007c15:  mov        r8, rax
0x0000000180007c18:  mov        rcx, rbx
0x0000000180007c1b:  call       0x1800092b0
0x0000000180007c20:  lea        rdx, [rip + 0x225219]
0x0000000180007c27:  mov        r8d, 3
0x0000000180007c2d:  jmp        0x180007c3f
0x0000000180007c2f:  cmp        qword ptr [rbp + 0xf0], 0xf
0x0000000180007c37:  cmova      rdx, qword ptr [rbp + 0xd8]
0x0000000180007c3f:  mov        rcx, rbx
0x0000000180007c42:  call       0x1800092b0
0x0000000180007c47:  nop
0x0000000180007c48:  lea        rcx, [rbp + 0x2c8]
0x0000000180007c4f:  call       0x180009930
0x0000000180007c54:  nop
0x0000000180007c55:  lea        rcx, [rbp + 0xf8]
0x0000000180007c5c:  call       0x180009820
0x0000000180007c61:  nop
0x0000000180007c62:  lea        rcx, [rbp + 0xd8]
0x0000000180007c69:  call       0x180009930
0x0000000180007c6e:  nop
0x0000000180007c6f:  lea        rcx, [rbp + 0x198]
0x0000000180007c76:  call       0x180009930
0x0000000180007c7b:  jmp        0x180008c47
0x0000000180007c80:  mov        rdx, qword ptr [rbp + 0x1f0]
0x0000000180007c87:  cmp        rdx, 0xf
0x0000000180007c8b:  jbe        0x180007cc1
0x0000000180007c8d:  inc        rdx
0x0000000180007c90:  mov        rcx, qword ptr [rbp + 0x1d8]
0x0000000180007c97:  mov        rax, rcx
0x0000000180007c9a:  cmp        rdx, 0x1000
0x0000000180007ca1:  jb         0x180007cbc
0x0000000180007ca3:  add        rdx, 0x27
0x0000000180007ca7:  mov        rcx, qword ptr [rcx - 8]
0x0000000180007cab:  sub        rax, rcx
0x0000000180007cae:  sub        rax, 8
0x0000000180007cb2:  cmp        rax, 0x1f
0x0000000180007cb6:  ja         0x180008d75
0x0000000180007cbc:  call       0x1801c51cc
0x0000000180007cc1:  movdqu     xmmword ptr [rbp + 0x1e8], xmm6
0x0000000180007cc9:  mov        byte ptr [rbp + 0x1d8], 0
0x0000000180007cd0:  movups     xmm0, xmmword ptr [rbp + 0xd8]
0x0000000180007cd7:  movups     xmmword ptr [rbp + 0x1d8], xmm0
0x0000000180007cde:  movups     xmm1, xmmword ptr [rbp + 0xe8]
0x0000000180007ce5:  movups     xmmword ptr [rbp + 0x1e8], xmm1
0x0000000180007cec:  mov        qword ptr [rbp + 0xe8], r13
0x0000000180007cf3:  mov        qword ptr [rbp + 0xf0], 0xf
0x0000000180007cfe:  mov        byte ptr [rbp + 0xd8], 0
0x0000000180007d05:  lea        rcx, [rbp + 0xf8]
0x0000000180007d0c:  call       0x180009820
0x0000000180007d11:  nop
0x0000000180007d12:  lea        rcx, [rbp + 0xd8]
0x0000000180007d19:  call       0x180009930
0x0000000180007d1e:  nop
0x0000000180007d1f:  lea        rcx, [rbp + 0x198]
0x0000000180007d26:  call       0x180009930
0x0000000180007d2b:  nop
0x0000000180007d2c:  lea        rcx, [rbp + 0x178]
0x0000000180007d33:  call       0x180009930
0x0000000180007d38:  nop
0x0000000180007d39:  lea        rcx, [rbp + 0x288]
0x0000000180007d40:  call       0x180009930
0x0000000180007d45:  lea        rax, [rbp + 0x118]
0x0000000180007d4c:  cmp        qword ptr [rbp + 0x130], 0xf
0x0000000180007d54:  cmova      rax, qword ptr [rbp + 0x118]
0x0000000180007d5c:  mov        rcx, qword ptr [rbp + 0x128]
0x0000000180007d63:  test       rcx, rcx
0x0000000180007d66:  je         0x180007d7d
0x0000000180007d68:  nop        dword ptr [rax + rax]
0x0000000180007d70:  mov        byte ptr [rax], 0
0x0000000180007d73:  lea        rax, [rax + 1]
0x0000000180007d77:  sub        rcx, 1
0x0000000180007d7b:  jne        0x180007d70
0x0000000180007d7d:  lea        r8, [rip + 0x2250c4]
0x0000000180007d84:  lea        rdx, [rbp + 0x1d8]
0x0000000180007d8b:  lea        rcx, [rbp + 0x228]
0x0000000180007d92:  call       0x1800056c0
0x0000000180007d97:  nop
0x0000000180007d98:  lea        r8, [rip + 0x225079]
0x0000000180007d9f:  lea        rdx, [rbp + 0x1d8]
0x0000000180007da6:  lea        rcx, [rbp + 0x2a8]
0x0000000180007dad:  call       0x1800056c0
0x0000000180007db2:  nop
0x0000000180007db3:  mov        rdx, r12
0x0000000180007db6:  lea        rcx, [rbp - 0x50]
0x0000000180007dba:  call       0x180004610
0x0000000180007dbf:  mov        qword ptr [rbp - 0x70], rax
0x0000000180007dc3:  mov        r13, qword ptr [rbp + 0x1c8]
0x0000000180007dca:  movabs     rdx, 0x7fffffffffffffff
0x0000000180007dd4:  mov        rcx, rdx
0x0000000180007dd7:  sub        rcx, r13
0x0000000180007dda:  cmp        rcx, 1
0x0000000180007dde:  jb         0x180008d8a
0x0000000180007de4:  lea        rax, [rbp + 0x1b8]
0x0000000180007deb:  cmp        qword ptr [rbp + 0x1d0], 0xf
0x0000000180007df3:  cmova      rax, qword ptr [rbp + 0x1b8]
0x0000000180007dfb:  mov        qword ptr [rbp - 0x68], rax
0x0000000180007dff:  xorps      xmm0, xmm0
0x0000000180007e02:  movups     xmmword ptr [rsp + 0x70], xmm0
0x0000000180007e07:  xorps      xmm1, xmm1
0x0000000180007e0a:  movdqu     xmmword ptr [rbp - 0x80], xmm1
0x0000000180007e0f:  lea        r12, [r13 + 1]
0x0000000180007e13:  mov        ebx, 0xf
0x0000000180007e18:  lea        rsi, [rsp + 0x70]
0x0000000180007e1d:  cmp        r12, rbx
0x0000000180007e20:  jbe        0x180007e55
0x0000000180007e22:  mov        rbx, r12
0x0000000180007e25:  or         rbx, 0xf
0x0000000180007e29:  cmp        rbx, rdx
0x0000000180007e2c:  jbe        0x180007e33
0x0000000180007e2e:  mov        rbx, rdx
0x0000000180007e31:  jmp        0x180007e40
0x0000000180007e33:  cmp        rbx, 0x16
0x0000000180007e37:  mov        eax, 0x16
0x0000000180007e3c:  cmovb      rbx, rax
0x0000000180007e40:  lea        rcx, [rbx + 1]
0x0000000180007e44:  call       0x180009fc0
0x0000000180007e49:  mov        rsi, rax
0x0000000180007e4c:  mov        qword ptr [rsp + 0x70], rax
0x0000000180007e51:  mov        rax, qword ptr [rbp - 0x68]
0x0000000180007e55:  mov        qword ptr [rbp - 0x80], r12
0x0000000180007e59:  mov        qword ptr [rbp - 0x78], rbx
0x0000000180007e5d:  mov        r8, r13
0x0000000180007e60:  mov        rdx, rax
0x0000000180007e63:  mov        rcx, rsi
0x0000000180007e66:  call       0x1801fe3d0
0x0000000180007e6b:  mov        byte ptr [rsi + r13], 0x7c
0x0000000180007e70:  mov        byte ptr [rsi + r12], 0
0x0000000180007e75:  bts        r14d, 8
0x0000000180007e7a:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007e7f:  mov        r9, qword ptr [rbp - 0x70]
0x0000000180007e83:  lea        r8, [rsp + 0x70]
0x0000000180007e88:  lea        rcx, [rbp - 0x30]
0x0000000180007e8c:  call       0x180009b00
0x0000000180007e91:  bts        r14d, 7
0x0000000180007e96:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007e9b:  mov        esi, 1
0x0000000180007ea0:  mov        r8d, esi
0x0000000180007ea3:  lea        rdx, [rip + 0x224ee2]
0x0000000180007eaa:  lea        rcx, [rbp - 0x30]
0x0000000180007eae:  call       0x1800092b0
0x0000000180007eb3:  xorps      xmm0, xmm0
0x0000000180007eb6:  movups     xmmword ptr [rbp + 0x318], xmm0
0x0000000180007ebd:  xorps      xmm1, xmm1
0x0000000180007ec0:  movdqu     xmmword ptr [rbp + 0x328], xmm1
0x0000000180007ec8:  movups     xmm0, xmmword ptr [rax]
0x0000000180007ecb:  movups     xmmword ptr [rbp + 0x318], xmm0
0x0000000180007ed2:  movups     xmm1, xmmword ptr [rax + 0x10]
0x0000000180007ed6:  movups     xmmword ptr [rbp + 0x328], xmm1
0x0000000180007edd:  mov        byte ptr [rax], 0
0x0000000180007ee0:  xor        r12d, r12d
0x0000000180007ee3:  mov        qword ptr [rax + 0x10], r12
0x0000000180007ee7:  mov        qword ptr [rax + 0x18], 0xf
0x0000000180007eef:  or         r14d, 0x40
0x0000000180007ef3:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007ef8:  lea        rdx, [rbp + 0x138]
0x0000000180007eff:  cmp        qword ptr [rbp + 0x150], 0xf
0x0000000180007f07:  cmova      rdx, qword ptr [rbp + 0x138]
0x0000000180007f0f:  mov        r8, qword ptr [rbp + 0x148]
0x0000000180007f16:  lea        rcx, [rbp + 0x318]
0x0000000180007f1d:  call       0x1800092b0
0x0000000180007f22:  xorps      xmm0, xmm0
0x0000000180007f25:  movups     xmmword ptr [rbp + 0x10], xmm0
0x0000000180007f29:  xorps      xmm1, xmm1
0x0000000180007f2c:  movdqu     xmmword ptr [rbp + 0x20], xmm1
0x0000000180007f31:  movups     xmm0, xmmword ptr [rax]
0x0000000180007f34:  movups     xmmword ptr [rbp + 0x10], xmm0
0x0000000180007f38:  movups     xmm1, xmmword ptr [rax + 0x10]
0x0000000180007f3c:  movups     xmmword ptr [rbp + 0x20], xmm1
0x0000000180007f40:  mov        byte ptr [rax], r12b
0x0000000180007f43:  mov        qword ptr [rax + 0x10], r12
0x0000000180007f47:  mov        qword ptr [rax + 0x18], 0xf
0x0000000180007f4f:  or         r14d, 0x20
0x0000000180007f53:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007f58:  lea        r8, [rip + 0x224ef5]
0x0000000180007f5f:  lea        rdx, [rbp + 0x10]
0x0000000180007f63:  lea        rcx, [rbp + 0x248]
0x0000000180007f6a:  call       0x180008f10
0x0000000180007f6f:  nop
0x0000000180007f70:  and        r14d, 0xffffffdf
0x0000000180007f74:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007f79:  lea        rcx, [rbp + 0x10]
0x0000000180007f7d:  call       0x180009930
0x0000000180007f82:  and        r14d, 0xffffffbf
0x0000000180007f86:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007f8b:  lea        rcx, [rbp + 0x318]
0x0000000180007f92:  call       0x180009930
0x0000000180007f97:  btr        r14d, 7
0x0000000180007f9c:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007fa1:  lea        rcx, [rbp - 0x30]
0x0000000180007fa5:  call       0x180009930
0x0000000180007faa:  btr        r14d, 8
0x0000000180007faf:  mov        dword ptr [rsp + 0x40], r14d
0x0000000180007fb4:  lea        rcx, [rsp + 0x70]
0x0000000180007fb9:  call       0x180009930
0x0000000180007fbe:  nop
0x0000000180007fbf:  lea        rcx, [rbp - 0x50]
0x0000000180007fc3:  call       0x180009930
0x0000000180007fc8:  xorps      xmm0, xmm0
0x0000000180007fcb:  xor        eax, eax
0x0000000180007fcd:  movups     xmmword ptr [rbp + 0x1f8], xmm0
0x0000000180007fd4:  mov        qword ptr [rbp + 0x208], rax
0x0000000180007fdb:  xorps      xmm1, xmm1
0x0000000180007fde:  movdqu     xmmword ptr [rbp + 0x1f8], xmm1
0x0000000180007fe6:  mov        qword ptr [rbp + 0x208], r12
0x0000000180007fed:  lea        r8, [rbp + 0x248]
0x0000000180007ff4:  cmp        qword ptr [rbp + 0x260], 0xf
0x0000000180007ffc:  cmova      r8, qword ptr [rbp + 0x248]
0x0000000180008004:  lea        rax, [rbp + 0x1f8]
0x000000018000800b:  mov        qword ptr [rsp + 0x20], rax
0x0000000180008010:  mov        r9, qword ptr [rbp + 0x258]
0x0000000180008017:  lea        rdx, [rbp + 0x2a8]
0x000000018000801e:  lea        rcx, [rbp + 0x2f8]
0x0000000180008025:  call       0x18000cb20
0x000000018000802a:  test       al, al
0x000000018000802c:  jne        0x18000809a
0x000000018000802e:  lea        rax, [rbp + 0x2f8]
0x0000000180008035:  nop        word ptr [rax + rax]
0x0000000180008040:  mov        byte ptr [rax], 0
0x0000000180008043:  lea        rax, [rax + 1]
0x0000000180008047:  sub        rdi, 1
0x000000018000804b:  jne        0x180008040
0x000000018000804d:  mov        r8d, 0x17
0x0000000180008053:  lea        rdx, [rip + 0x224e06]
0x000000018000805a:  lea        rcx, [rip + 0x2e62ff]
0x0000000180008061:  call       0x180009e20
0x0000000180008066:  nop
0x0000000180008067:  lea        rcx, [rbp + 0x1f8]
0x000000018000806e:  call       0x1800098c0
0x0000000180008073:  nop
0x0000000180008074:  lea        rcx, [rbp + 0x248]
0x000000018000807b:  call       0x180009930
0x0000000180008080:  nop
0x0000000180008081:  lea        rcx, [rbp + 0x2a8]
0x0000000180008088:  call       0x180009930
0x000000018000808d:  nop
0x000000018000808e:  lea        rcx, [rbp + 0x228]
0x0000000180008095:  jmp        0x180008c5b
0x000000018000809a:  mov        rax, rdi
0x000000018000809d:  lea        rcx, [rbp + 0x2f8]
0x00000001800080a4:  nop        dword ptr [rax]
0x00000001800080a8:  nop        dword ptr [rax + rax]
0x00000001800080b0:  mov        byte ptr [rcx], 0
0x00000001800080b3:  lea        rcx, [rcx + 1]
0x00000001800080b7:  sub        rax, 1
0x00000001800080bb:  jne        0x1800080b0
0x00000001800080bd:  xorps      xmm0, xmm0
0x00000001800080c0:  movups     xmmword ptr [rbp + 0x158], xmm0
0x00000001800080c7:  xorps      xmm1, xmm1
0x00000001800080ca:  movdqu     xmmword ptr [rbp + 0x168], xmm1
0x00000001800080d2:  mov        r8, qword ptr [rbp + 0x200]
0x00000001800080d9:  mov        rdx, qword ptr [rbp + 0x1f8]
0x00000001800080e0:  sub        r8, rdx
0x00000001800080e3:  lea        rcx, [rbp + 0x158]
0x00000001800080ea:  call       0x180009620
0x00000001800080ef:  nop
0x00000001800080f0:  mov        rax, qword ptr [rbp + 0x200]
0x00000001800080f7:  mov        rcx, qword ptr [rbp + 0x1f8]
0x00000001800080fe:  sub        rax, rcx
0x0000000180008101:  je         0x180008110
0x0000000180008103:  mov        byte ptr [rcx], 0
0x0000000180008106:  lea        rcx, [rcx + 1]
0x000000018000810a:  sub        rax, 1
0x000000018000810e:  jne        0x180008103
0x0000000180008110:  lea        rdx, [rip + 0x224d61]
0x0000000180008117:  lea        rcx, [rbp + 0x158]
0x000000018000811e:  call       0x1800058b0
0x0000000180008123:  lea        rdx, [rbp + 0x158]
0x000000018000812a:  test       al, al
0x000000018000812c:  jne        0x1800083da
0x0000000180008132:  lea        r8, [rip + 0x224ce7]
0x0000000180008139:  lea        rcx, [rbp + 0x178]
0x0000000180008140:  call       0x1800056c0
0x0000000180008145:  nop
0x0000000180008146:  lea        r8, [rip + 0x224d2f]
0x000000018000814d:  lea        rdx, [rbp + 0x158]
0x0000000180008154:  lea        rcx, [rbp - 0x50]
0x0000000180008158:  call       0x1800056c0
0x000000018000815d:  mov        rdi, rax
0x0000000180008160:  lea        rbx, [rip + 0x2e61f9]
0x0000000180008167:  cmp        rbx, rax
0x000000018000816a:  je         0x1800081ea
0x000000018000816c:  mov        rdx, qword ptr [rip + 0x2e6205]
0x0000000180008173:  cmp        rdx, 0xf
0x0000000180008177:  jbe        0x1800081ad
0x0000000180008179:  inc        rdx
0x000000018000817c:  mov        rcx, qword ptr [rip + 0x2e61dd]
0x0000000180008183:  mov        rax, rcx
0x0000000180008186:  cmp        rdx, 0x1000
0x000000018000818d:  jb         0x1800081a8
0x000000018000818f:  add        rdx, 0x27
0x0000000180008193:  mov        rcx, qword ptr [rcx - 8]
0x0000000180008197:  sub        rax, rcx
0x000000018000819a:  sub        rax, 8
0x000000018000819e:  cmp        rax, 0x1f
0x00000001800081a2:  ja         0x180008d90
0x00000001800081a8:  call       0x1801c51cc
0x00000001800081ad:  mov        qword ptr [rip + 0x2e61bc], r12
0x00000001800081b4:  mov        qword ptr [rip + 0x2e61b9], 0xf
0x00000001800081bf:  mov        byte ptr [rip + 0x2e619a], 0
0x00000001800081c6:  movups     xmm0, xmmword ptr [rdi]
0x00000001800081c9:  movups     xmmword ptr [rip + 0x2e6190], xmm0
0x00000001800081d0:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x00000001800081d4:  movups     xmmword ptr [rip + 0x2e6195], xmm1
0x00000001800081db:  mov        qword ptr [rdi + 0x10], r12
0x00000001800081df:  mov        qword ptr [rdi + 0x18], 0xf
0x00000001800081e7:  mov        byte ptr [rdi], 0
0x00000001800081ea:  lea        rcx, [rbp - 0x50]
0x00000001800081ee:  call       0x180009930
0x00000001800081f3:  mov        bl, 0xb
0x00000001800081f5:  lea        rcx, [rbp + 0x178]
0x00000001800081fc:  mov        rdi, qword ptr [rbp + 0x178]
0x0000000180008203:  mov        rsi, qword ptr [rbp + 0x190]
0x000000018000820a:  cmp        rsi, 0xf
0x000000018000820e:  cmova      rcx, rdi
0x0000000180008212:  mov        r14, qword ptr [rbp + 0x188]
0x0000000180008219:  cmp        r14, 0xd
0x000000018000821d:  jne        0x180008239
0x000000018000821f:  mov        r8, r14
0x0000000180008222:  lea        rdx, [rip + 0x224c5f]
0x0000000180008229:  call       0x1801feeb0
0x000000018000822e:  test       eax, eax
0x0000000180008230:  jne        0x180008239
0x0000000180008232:  mov        bl, 3
0x0000000180008234:  jmp        0x180008351
0x0000000180008239:  lea        rcx, [rbp + 0x178]
0x0000000180008240:  cmp        rsi, 0xf
0x0000000180008244:  cmova      rcx, rdi
0x0000000180008248:  cmp        r14, 0x10
0x000000018000824c:  jne        0x180008268
0x000000018000824e:  mov        r8, r14
0x0000000180008251:  lea        rdx, [rip + 0x224c40]
0x0000000180008258:  call       0x1801feeb0
0x000000018000825d:  test       eax, eax
0x000000018000825f:  jne        0x180008268
0x0000000180008261:  mov        bl, 4
0x0000000180008263:  jmp        0x180008351
0x0000000180008268:  lea        rcx, [rbp + 0x178]
0x000000018000826f:  cmp        rsi, 0xf
0x0000000180008273:  cmova      rcx, rdi
0x0000000180008277:  cmp        r14, 0xb
0x000000018000827b:  jne        0x180008297
0x000000018000827d:  mov        r8, r14
0x0000000180008280:  lea        rdx, [rip + 0x224c29]
0x0000000180008287:  call       0x1801feeb0
0x000000018000828c:  test       eax, eax
0x000000018000828e:  jne        0x180008297
0x0000000180008290:  mov        bl, 5
0x0000000180008292:  jmp        0x180008351
0x0000000180008297:  lea        rcx, [rbp + 0x178]
0x000000018000829e:  cmp        rsi, 0xf
0x00000001800082a2:  cmova      rcx, rdi
0x00000001800082a6:  cmp        r14, 0xb
0x00000001800082aa:  jne        0x1800082c6
0x00000001800082ac:  mov        r8, r14
0x00000001800082af:  lea        rdx, [rip + 0x224c0a]
0x00000001800082b6:  call       0x1801feeb0
0x00000001800082bb:  test       eax, eax
0x00000001800082bd:  jne        0x1800082c6
0x00000001800082bf:  mov        bl, 6
0x00000001800082c1:  jmp        0x180008351
0x00000001800082c6:  lea        rcx, [rbp + 0x178]
0x00000001800082cd:  cmp        rsi, 0xf
0x00000001800082d1:  cmova      rcx, rdi
0x00000001800082d5:  cmp        r14, 0xd
0x00000001800082d9:  jne        0x1800082f2
0x00000001800082db:  mov        r8, r14
0x00000001800082de:  lea        rdx, [rip + 0x224beb]
0x00000001800082e5:  call       0x1801feeb0
0x00000001800082ea:  test       eax, eax
0x00000001800082ec:  jne        0x1800082f2
0x00000001800082ee:  mov        bl, 7
0x00000001800082f0:  jmp        0x180008351
0x00000001800082f2:  lea        rcx, [rbp + 0x178]
0x00000001800082f9:  cmp        rsi, 0xf
0x00000001800082fd:  cmova      rcx, rdi
0x0000000180008301:  cmp        r14, 0xd
0x0000000180008305:  jne        0x18000831e
0x0000000180008307:  mov        r8, r14
0x000000018000830a:  lea        rdx, [rip + 0x224bcf]
0x0000000180008311:  call       0x1801feeb0
0x0000000180008316:  test       eax, eax
0x0000000180008318:  jne        0x18000831e
0x000000018000831a:  mov        bl, 8
0x000000018000831c:  jmp        0x180008351
0x000000018000831e:  lea        rcx, [rbp + 0x178]
0x0000000180008325:  cmp        rsi, 0xf
0x0000000180008329:  cmova      rcx, rdi
0x000000018000832d:  cmp        r14, 0xc
0x0000000180008331:  jne        0x180008351
0x0000000180008333:  mov        r8, r14
0x0000000180008336:  lea        rdx, [rip + 0x224bb3]
0x000000018000833d:  call       0x1801feeb0
0x0000000180008342:  movzx      ebx, bl
0x0000000180008345:  mov        r8d, 9
0x000000018000834b:  test       eax, eax
0x000000018000834d:  cmove      ebx, r8d
0x0000000180008351:  lea        rax, [rbp + 0x158]
0x0000000180008358:  cmp        qword ptr [rbp + 0x170], 0xf
0x0000000180008360:  cmova      rax, qword ptr [rbp + 0x158]
0x0000000180008368:  mov        rcx, qword ptr [rbp + 0x168]
0x000000018000836f:  test       rcx, rcx
0x0000000180008372:  je         0x18000838d
0x0000000180008374:  nop        dword ptr [rax]
0x0000000180008378:  nop        dword ptr [rax + rax]
0x0000000180008380:  mov        byte ptr [rax], 0
0x0000000180008383:  lea        rax, [rax + 1]
0x0000000180008387:  sub        rcx, 1
0x000000018000838b:  jne        0x180008380
0x000000018000838d:  lea        rcx, [rbp + 0x178]
0x0000000180008394:  call       0x180009930
0x0000000180008399:  nop
0x000000018000839a:  lea        rcx, [rbp + 0x158]
0x00000001800083a1:  call       0x180009930
0x00000001800083a6:  nop
0x00000001800083a7:  lea        rcx, [rbp + 0x1f8]
0x00000001800083ae:  call       0x1800098c0
0x00000001800083b3:  nop
0x00000001800083b4:  lea        rcx, [rbp + 0x248]
0x00000001800083bb:  call       0x180009930
0x00000001800083c0:  nop
0x00000001800083c1:  lea        rcx, [rbp + 0x2a8]
0x00000001800083c8:  call       0x180009930
0x00000001800083cd:  nop
0x00000001800083ce:  lea        rcx, [rbp + 0x228]
0x00000001800083d5:  jmp        0x180008b8e
0x00000001800083da:  lea        r8, [rip + 0x224b1f]
0x00000001800083e1:  lea        rcx, [rbp + 0x268]
0x00000001800083e8:  call       0x1800056c0
0x00000001800083ed:  nop
0x00000001800083ee:  lea        r8, [rip + 0x224b13]
0x00000001800083f5:  lea        rdx, [rbp + 0x158]
0x00000001800083fc:  lea        rcx, [rbp - 0x50]
0x0000000180008400:  call       0x1800056c0
0x0000000180008405:  mov        rbx, rax
0x0000000180008408:  lea        rax, [rip + 0x2e5f71]
0x000000018000840f:  cmp        rax, rbx
0x0000000180008412:  je         0x180008488
0x0000000180008414:  mov        rdx, qword ptr [rip + 0x2e5f7d]
0x000000018000841b:  cmp        rdx, 0xf
0x000000018000841f:  jbe        0x180008455
0x0000000180008421:  inc        rdx
0x0000000180008424:  mov        rcx, qword ptr [rip + 0x2e5f55]
0x000000018000842b:  mov        rax, rcx
0x000000018000842e:  cmp        rdx, 0x1000
0x0000000180008435:  jb         0x180008450
0x0000000180008437:  add        rdx, 0x27
0x000000018000843b:  mov        rcx, qword ptr [rcx - 8]
0x000000018000843f:  sub        rax, rcx
0x0000000180008442:  sub        rax, 8
0x0000000180008446:  cmp        rax, 0x1f
0x000000018000844a:  ja         0x180008da5
0x0000000180008450:  call       0x1801c51cc
0x0000000180008455:  movdqu     xmmword ptr [rip + 0x2e5f33], xmm6
0x000000018000845d:  mov        byte ptr [rip + 0x2e5f1c], 0
0x0000000180008464:  movups     xmm0, xmmword ptr [rbx]
0x0000000180008467:  movups     xmmword ptr [rip + 0x2e5f12], xmm0
0x000000018000846e:  movups     xmm1, xmmword ptr [rbx + 0x10]
0x0000000180008472:  movups     xmmword ptr [rip + 0x2e5f17], xmm1
0x0000000180008479:  mov        qword ptr [rbx + 0x10], r12
0x000000018000847d:  mov        qword ptr [rbx + 0x18], 0xf
0x0000000180008485:  mov        byte ptr [rbx], 0
0x0000000180008488:  lea        rcx, [rbp - 0x50]
0x000000018000848c:  call       0x180009930
0x0000000180008491:  lea        r8, [rip + 0x224a78]
0x0000000180008498:  lea        rdx, [rbp + 0x158]
0x000000018000849f:  lea        rcx, [rbp - 0x50]
0x00000001800084a3:  call       0x1800056c0
0x00000001800084a8:  mov        rbx, rax
0x00000001800084ab:  lea        rax, [rip + 0x2e5eee]
0x00000001800084b2:  cmp        rax, rbx
0x00000001800084b5:  je         0x18000852b
0x00000001800084b7:  mov        rdx, qword ptr [rip + 0x2e5efa]
0x00000001800084be:  cmp        rdx, 0xf
0x00000001800084c2:  jbe        0x1800084f8
0x00000001800084c4:  inc        rdx
0x00000001800084c7:  mov        rcx, qword ptr [rip + 0x2e5ed2]
0x00000001800084ce:  mov        rax, rcx
0x00000001800084d1:  cmp        rdx, 0x1000
0x00000001800084d8:  jb         0x1800084f3
0x00000001800084da:  add        rdx, 0x27
0x00000001800084de:  mov        rcx, qword ptr [rcx - 8]
0x00000001800084e2:  sub        rax, rcx
0x00000001800084e5:  sub        rax, 8
0x00000001800084e9:  cmp        rax, 0x1f
0x00000001800084ed:  ja         0x180008dba
0x00000001800084f3:  call       0x1801c51cc
0x00000001800084f8:  movdqu     xmmword ptr [rip + 0x2e5eb0], xmm6
0x0000000180008500:  mov        byte ptr [rip + 0x2e5e99], 0
0x0000000180008507:  movups     xmm0, xmmword ptr [rbx]
0x000000018000850a:  movups     xmmword ptr [rip + 0x2e5e8f], xmm0
0x0000000180008511:  movups     xmm1, xmmword ptr [rbx + 0x10]
0x0000000180008515:  movups     xmmword ptr [rip + 0x2e5e94], xmm1
0x000000018000851c:  mov        qword ptr [rbx + 0x10], r12
0x0000000180008520:  mov        qword ptr [rbx + 0x18], 0xf
0x0000000180008528:  mov        byte ptr [rbx], 0
0x000000018000852b:  lea        rcx, [rbp - 0x50]
0x000000018000852f:  call       0x180009930
0x0000000180008534:  lea        rdx, [rip + 0x2249e5]
0x000000018000853b:  lea        rcx, [rbp + 0x158]
0x0000000180008542:  call       0x1800058b0
0x0000000180008547:  movzx      r13d, al
0x000000018000854b:  xorps      xmm0, xmm0
0x000000018000854e:  xor        eax, eax
0x0000000180008550:  movups     xmmword ptr [rbp + 0x210], xmm0
0x0000000180008557:  mov        qword ptr [rbp + 0x220], rax
0x000000018000855e:  xorps      xmm1, xmm1
0x0000000180008561:  movdqu     xmmword ptr [rbp + 0x210], xmm1
0x0000000180008569:  mov        qword ptr [rbp + 0x220], r12
0x0000000180008570:  mov        rdx, qword ptr [rbp + 0x238]
0x0000000180008577:  test       dl, 1
0x000000018000857a:  jne        0x180008a77
0x0000000180008580:  shr        rdx, 1
0x0000000180008583:  lea        rcx, [rbp + 0x210]
0x000000018000858a:  call       0x18000cf90
0x000000018000858f:  mov        r9, r12
0x0000000180008592:  mov        rcx, qword ptr [rbp + 0x218]
0x0000000180008599:  mov        r10, qword ptr [rbp + 0x210]
0x00000001800085a0:  cmp        rcx, r10
0x00000001800085a3:  je         0x18000866c
0x00000001800085a9:  mov        r8, 0xffffffffffffffff
0x00000001800085b0:  lea        rax, [rbp + 0x228]
0x00000001800085b7:  mov        rdx, qword ptr [rbp + 0x228]
0x00000001800085be:  mov        r11, qword ptr [rbp + 0x240]
0x00000001800085c5:  cmp        r11, 0xf
0x00000001800085c9:  cmova      rax, rdx
0x00000001800085cd:  movsx      ecx, byte ptr [rax + r9*2]
0x00000001800085d2:  lea        eax, [rcx - 0x30]
0x00000001800085d5:  cmp        al, 9
0x00000001800085d7:  ja         0x1800085de
0x00000001800085d9:  sub        ecx, 0x30
0x00000001800085dc:  jmp        0x1800085f9
0x00000001800085de:  lea        eax, [rcx - 0x61]
0x00000001800085e1:  cmp        al, 5
0x00000001800085e3:  ja         0x1800085ea
0x00000001800085e5:  sub        ecx, 0x57
0x00000001800085e8:  jmp        0x1800085f9
0x00000001800085ea:  lea        eax, [rcx - 0x41]
0x00000001800085ed:  cmp        al, 5
0x00000001800085ef:  ja         0x1800085f6
0x00000001800085f1:  sub        ecx, 0x37
0x00000001800085f4:  jmp        0x1800085f9
0x00000001800085f6:  mov        ecx, r8d
0x00000001800085f9:  lea        rax, [rbp + 0x228]
0x0000000180008600:  cmp        r11, 0xf
0x0000000180008604:  cmova      rax, rdx
0x0000000180008608:  movsx      edx, byte ptr [rax + r9*2 + 1]
0x000000018000860e:  lea        eax, [rdx - 0x30]
0x0000000180008611:  cmp        al, 9
0x0000000180008613:  ja         0x18000861a
0x0000000180008615:  lea        eax, [rdx - 0x30]
0x0000000180008618:  jmp        0x180008633
0x000000018000861a:  lea        eax, [rdx - 0x61]
0x000000018000861d:  cmp        al, 5
0x000000018000861f:  ja         0x180008626
0x0000000180008621:  lea        eax, [rdx - 0x57]
0x0000000180008624:  jmp        0x180008633
0x0000000180008626:  lea        eax, [rdx - 0x41]
0x0000000180008629:  cmp        al, 5
0x000000018000862b:  lea        eax, [rdx - 0x37]
0x000000018000862e:  jbe        0x180008633
0x0000000180008630:  mov        eax, r8d
0x0000000180008633:  test       ecx, ecx
0x0000000180008635:  js         0x180008a77
0x000000018000863b:  test       eax, eax
0x000000018000863d:  js         0x180008a77
0x0000000180008643:  shl        cl, 4
0x0000000180008646:  or         cl, al
0x0000000180008648:  mov        byte ptr [r10 + r9], cl
0x000000018000864c:  inc        r9
0x000000018000864f:  mov        rcx, qword ptr [rbp + 0x218]
0x0000000180008656:  mov        rax, rcx
0x0000000180008659:  mov        r10, qword ptr [rbp + 0x210]
0x0000000180008660:  sub        rax, r10
0x0000000180008663:  cmp        r9, rax
0x0000000180008666:  jb         0x1800085b0
0x000000018000866c:  sub        rcx, r10
0x000000018000866f:  cmp        rcx, 0x20
0x0000000180008673:  jne        0x180008a77
0x0000000180008679:  lea        r8, [rbp + 0x390]
0x0000000180008680:  mov        rdx, r10
0x0000000180008683:  lea        rcx, [rbp + 0x338]
0x000000018000868a:  call       0x18000b860
0x000000018000868f:  lea        rax, [rip + 0x2eee5a]
0x0000000180008696:  mov        qword ptr [rsp + 0x30], rax
0x000000018000869b:  mov        qword ptr [rsp + 0x28], 7
0x00000001800086a4:  lea        rax, [rip + 0x224895]
0x00000001800086ab:  mov        qword ptr [rsp + 0x20], rax
0x00000001800086b0:  mov        r9d, 0xb
0x00000001800086b6:  lea        r8, [rip + 0x2246c3]
0x00000001800086bd:  mov        rdx, rdi
0x00000001800086c0:  lea        rcx, [rbp + 0x390]
0x00000001800086c7:  call       0x18000c430
0x00000001800086cc:  mov        rax, rdi
0x00000001800086cf:  lea        rcx, [rbp + 0x390]
0x00000001800086d6:  nop        word ptr [rax + rax]
0x00000001800086e0:  mov        byte ptr [rcx], 0
0x00000001800086e3:  lea        rcx, [rcx + 1]
0x00000001800086e7:  sub        rax, 1
0x00000001800086eb:  jne        0x1800086e0
0x00000001800086ed:  mov        rax, rdi
0x00000001800086f0:  lea        rcx, [rbp + 0x338]
0x00000001800086f7:  nop        word ptr [rax + rax]
0x0000000180008700:  mov        byte ptr [rcx], 0
0x0000000180008703:  lea        rcx, [rcx + 1]
0x0000000180008707:  sub        rax, 1
0x000000018000870b:  jne        0x180008700
0x000000018000870d:  mov        rax, rdi
0x0000000180008710:  lea        rcx, [rbp + 0x318]
0x0000000180008717:  nop        word ptr [rax + rax]
0x0000000180008720:  mov        byte ptr [rcx], 0
0x0000000180008723:  lea        rcx, [rcx + 1]
0x0000000180008727:  sub        rax, 1
0x000000018000872b:  jne        0x180008720
0x000000018000872d:  mov        byte ptr [rip + 0x2edf54], 1
0x0000000180008734:  mov        rdx, qword ptr [rbp + 0x278]
0x000000018000873b:  test       rdx, rdx
0x000000018000873e:  jne        0x1800087b5
0x0000000180008740:  lea        rax, [rbp + 0x158]
0x0000000180008747:  cmp        qword ptr [rbp + 0x170], 0xf
0x000000018000874f:  cmova      rax, qword ptr [rbp + 0x158]
0x0000000180008757:  mov        rcx, qword ptr [rbp + 0x168]
0x000000018000875e:  test       rcx, rcx
0x0000000180008761:  je         0x180008770
0x0000000180008763:  mov        byte ptr [rax], 0
0x0000000180008766:  lea        rax, [rax + 1]
0x000000018000876a:  sub        rcx, 1
0x000000018000876e:  jne        0x180008763
0x0000000180008770:  mov        r8d, 8
0x0000000180008776:  lea        rdx, [rip + 0x2247cb]
0x000000018000877d:  lea        rcx, [rip + 0x2e5bdc]
0x0000000180008784:  call       0x180009e20
0x0000000180008789:  nop
0x000000018000878a:  lea        rcx, [rbp + 0x210]
0x0000000180008791:  call       0x1800098c0
0x0000000180008796:  nop
0x0000000180008797:  lea        rcx, [rbp + 0x268]
0x000000018000879e:  call       0x180009930
0x00000001800087a3:  nop
0x00000001800087a4:  lea        rcx, [rbp + 0x158]
0x00000001800087ab:  call       0x180009930
0x00000001800087b0:  jmp        0x180008067
0x00000001800087b5:  lea        rbx, [rip + 0x2eed14]
0x00000001800087bc:  cmp        byte ptr [rip + 0x2edec6], 0
0x00000001800087c3:  jne        0x1800087de
0x00000001800087c5:  mov        rdx, rdi
0x00000001800087c8:  mov        rcx, rbx
0x00000001800087cb:  call       0x18000a8e0
0x00000001800087d0:  mov        byte ptr [rip + 0x2edeb2], 1
0x00000001800087d7:  mov        rdx, qword ptr [rbp + 0x278]
0x00000001800087de:  lea        r9, [rip + 0x2ee4db]
0x00000001800087e5:  mov        r14, qword ptr [rbp + 0x280]
0x00000001800087ec:  mov        r12, qword ptr [rbp + 0x268]
0x00000001800087f3:  mov        r10d, 0x800
0x00000001800087f9:  cmp        rdx, r10
0x00000001800087fc:  jae        0x18000880c
0x00000001800087fe:  mov        dword ptr [rip + 0x2eecc4], edx
0x0000000180008804:  mov        eax, edx
0x0000000180008806:  test       edx, edx
0x0000000180008808:  je         0x180008853
0x000000018000880a:  jmp        0x180008816
0x000000018000880c:  mov        eax, r10d
0x000000018000880f:  mov        dword ptr [rip + 0x2eecb2], r10d
0x0000000180008816:  xor        r8d, r8d
0x0000000180008819:  xor        r11d, r11d
0x000000018000881c:  mov        esi, eax
0x000000018000881e:  nop
0x0000000180008820:  lea        rcx, [rbp + 0x268]
0x0000000180008827:  cmp        r14, 0xf
0x000000018000882b:  cmova      rcx, r12
0x000000018000882f:  mov        rax, r11
0x0000000180008832:  and        eax, 0x1f
0x0000000180008835:  movzx      eax, byte ptr [rax + rbx]
0x0000000180008839:  xor        al, byte ptr [rcx + r8]
0x000000018000883d:  mov        byte ptr [r8 + r9], al
0x0000000180008841:  inc        r11
0x0000000180008844:  lea        r8, [r8 + 1]
0x0000000180008848:  sub        rsi, 1
0x000000018000884c:  jne        0x180008820
0x000000018000884e:  mov        esi, 1
0x0000000180008853:  lea        rax, [rbp + 0x268]
0x000000018000885a:  cmp        r14, 0xf
0x000000018000885e:  cmova      rax, r12
0x0000000180008862:  test       rdx, rdx
0x0000000180008865:  je         0x18000887d
0x0000000180008867:  nop        word ptr [rax + rax]
0x0000000180008870:  mov        byte ptr [rax], 0
0x0000000180008873:  lea        rax, [rax + 1]
0x0000000180008877:  sub        rdx, 1
0x000000018000887b:  jne        0x180008870
0x000000018000887d:  lea        rax, [rbp + 0x158]
0x0000000180008884:  cmp        qword ptr [rbp + 0x170], 0xf
0x000000018000888c:  cmova      rax, qword ptr [rbp + 0x158]
0x0000000180008894:  mov        rcx, qword ptr [rbp + 0x168]
0x000000018000889b:  test       rcx, rcx
0x000000018000889e:  je         0x1800088ad
0x00000001800088a0:  mov        byte ptr [rax], 0
0x00000001800088a3:  lea        rax, [rax + 1]
0x00000001800088a7:  sub        rcx, 1
0x00000001800088ab:  jne        0x1800088a0
0x00000001800088ad:  call       0x1800049f0
0x00000001800088b2:  test       al, al
0x00000001800088b4:  jne        0x1800089a0
0x00000001800088ba:  call       0x180004a10
0x00000001800088bf:  test       al, al
0x00000001800088c1:  jne        0x1800089a0
0x00000001800088c7:  call       0x180004a40
0x00000001800088cc:  test       al, al
0x00000001800088ce:  jne        0x1800089a0
0x00000001800088d4:  xchg       byte ptr [rip + 0x2edd76], sil
0x00000001800088db:  mov        qword ptr [rip + 0x2e5a8a], 0
0x00000001800088e6:  lea        rbx, [rip + 0x2e5a73]
0x00000001800088ed:  cmp        qword ptr [rip + 0x2e5a83], 0xf
0x00000001800088f5:  cmova      rbx, qword ptr [rip + 0x2e5a63]
0x00000001800088fd:  mov        byte ptr [rbx], al
0x00000001800088ff:  lea        rcx, [rbp + 0x210]
0x0000000180008906:  call       0x1800098c0
0x000000018000890b:  nop
0x000000018000890c:  lea        rcx, [rbp + 0x268]
0x0000000180008913:  call       0x180009930
0x0000000180008918:  nop
0x0000000180008919:  lea        rcx, [rbp + 0x158]
0x0000000180008920:  call       0x180009930
0x0000000180008925:  nop
0x0000000180008926:  lea        rcx, [rbp + 0x1f8]
0x000000018000892d:  call       0x1800098c0
0x0000000180008932:  nop
0x0000000180008933:  lea        rcx, [rbp + 0x248]
0x000000018000893a:  call       0x180009930
0x000000018000893f:  nop
0x0000000180008940:  lea        rcx, [rbp + 0x2a8]
0x0000000180008947:  call       0x180009930
0x000000018000894c:  nop
0x000000018000894d:  lea        rcx, [rbp + 0x228]
0x0000000180008954:  call       0x180009930
0x0000000180008959:  nop
0x000000018000895a:  lea        rcx, [rbp + 0x1d8]
0x0000000180008961:  call       0x180009930
0x0000000180008966:  nop
0x0000000180008967:  lea        rcx, [rbp + 0x138]
0x000000018000896e:  call       0x180009930
0x0000000180008973:  nop
0x0000000180008974:  lea        rcx, [rbp + 0x118]
0x000000018000897b:  call       0x180009930
0x0000000180008980:  nop
0x0000000180008981:  lea        rcx, [rbp + 0x1b8]
0x0000000180008988:  call       0x180009930
0x000000018000898d:  nop
0x000000018000898e:  mov        rcx, r15
0x0000000180008991:  call       0x180009930
0x0000000180008996:  movzx      eax, r13b
0x000000018000899a:  jmp        0x180008cf1
0x000000018000899f:  nop
0x00000001800089a0:  mov        byte ptr [r9], 0
0x00000001800089a4:  lea        r9, [r9 + 1]
0x00000001800089a8:  sub        r10, 1
0x00000001800089ac:  jne        0x1800089a0
0x00000001800089ae:  nop
0x00000001800089b0:  mov        byte ptr [rbx], 0
0x00000001800089b3:  lea        rbx, [rbx + 1]
0x00000001800089b7:  sub        rdi, 1
0x00000001800089bb:  jne        0x1800089b0
0x00000001800089bd:  mov        dword ptr [rip + 0x2eeb05], edi
0x00000001800089c3:  mov        byte ptr [rip + 0x2edcbf], dil
0x00000001800089ca:  mov        r8d, 9
0x00000001800089d0:  lea        rdx, [rip + 0x224301]
0x00000001800089d7:  lea        rcx, [rip + 0x2e5982]
0x00000001800089de:  call       0x180009e20
0x00000001800089e3:  nop
0x00000001800089e4:  lea        rcx, [rbp + 0x210]
0x00000001800089eb:  call       0x1800098c0
0x00000001800089f0:  nop
0x00000001800089f1:  lea        rcx, [rbp + 0x268]
0x00000001800089f8:  call       0x180009930
0x00000001800089fd:  nop
0x00000001800089fe:  lea        rcx, [rbp + 0x158]
0x0000000180008a05:  call       0x180009930
0x0000000180008a0a:  nop
0x0000000180008a0b:  lea        rcx, [rbp + 0x1f8]
0x0000000180008a12:  call       0x1800098c0
0x0000000180008a17:  nop
0x0000000180008a18:  lea        rcx, [rbp + 0x248]
0x0000000180008a1f:  call       0x180009930
0x0000000180008a24:  nop
0x0000000180008a25:  lea        rcx, [rbp + 0x2a8]
0x0000000180008a2c:  call       0x180009930
0x0000000180008a31:  nop
0x0000000180008a32:  lea        rcx, [rbp + 0x228]
0x0000000180008a39:  call       0x180009930
0x0000000180008a3e:  nop
0x0000000180008a3f:  lea        rcx, [rbp + 0x1d8]
0x0000000180008a46:  call       0x180009930
0x0000000180008a4b:  nop
0x0000000180008a4c:  lea        rcx, [rbp + 0x138]
0x0000000180008a53:  call       0x180009930
0x0000000180008a58:  nop
0x0000000180008a59:  lea        rcx, [rbp + 0x118]
0x0000000180008a60:  call       0x180009930
0x0000000180008a65:  nop
0x0000000180008a66:  lea        rcx, [rbp + 0x1b8]
0x0000000180008a6d:  call       0x180009930
0x0000000180008a72:  jmp        0x180008ce7
0x0000000180008a77:  lea        rax, [rbp + 0x158]
0x0000000180008a7e:  cmp        qword ptr [rbp + 0x170], 0xf
0x0000000180008a86:  cmova      rax, qword ptr [rbp + 0x158]
0x0000000180008a8e:  mov        rcx, qword ptr [rbp + 0x168]
0x0000000180008a95:  test       rcx, rcx
0x0000000180008a98:  je         0x180008aad
0x0000000180008a9a:  nop        word ptr [rax + rax]
0x0000000180008aa0:  mov        byte ptr [rax], 0
0x0000000180008aa3:  lea        rax, [rax + 1]
0x0000000180008aa7:  sub        rcx, 1
0x0000000180008aab:  jne        0x180008aa0
0x0000000180008aad:  mov        r8d, 0xe
0x0000000180008ab3:  lea        rdx, [rip + 0x224476]
0x0000000180008aba:  jmp        0x18000877d
0x0000000180008abf:  lea        rax, [rbp + 0x118]
0x0000000180008ac6:  cmp        qword ptr [rbp + 0x130], 0xf
0x0000000180008ace:  cmova      rax, qword ptr [rbp + 0x118]
0x0000000180008ad6:  mov        rcx, qword ptr [rbp + 0x128]
0x0000000180008add:  test       rcx, rcx
0x0000000180008ae0:  je         0x180008aef
0x0000000180008ae2:  mov        byte ptr [rax], 0
0x0000000180008ae5:  lea        rax, [rax + 1]
0x0000000180008ae9:  sub        rcx, 1
0x0000000180008aed:  jne        0x180008ae2
0x0000000180008aef:  lea        rax, [rbp + 0x2f8]
0x0000000180008af6:  nop        word ptr [rax + rax]
0x0000000180008b00:  mov        byte ptr [rax], 0
0x0000000180008b03:  lea        rax, [rax + 1]
0x0000000180008b07:  sub        rdi, 1
0x0000000180008b0b:  jne        0x180008b00
0x0000000180008b0d:  lea        rax, [rip + 0x2242e4]
0x0000000180008b14:  lea        rdx, [rip + 0x2242ed]
0x0000000180008b1b:  cmp        dword ptr [rbp + 0xd0], edi
0x0000000180008b21:  cmovl      rdx, rax
0x0000000180008b25:  mov        r8, 0xffffffffffffffff
0x0000000180008b2c:  nop        dword ptr [rax]
0x0000000180008b30:  inc        r8
0x0000000180008b33:  cmp        byte ptr [rdx + r8], 0
0x0000000180008b38:  jne        0x180008b30
0x0000000180008b3a:  lea        rcx, [rip + 0x2e581f]
0x0000000180008b41:  call       0x180009e20
0x0000000180008b46:  cmp        dword ptr [rbp + 0xd0], 0
0x0000000180008b4d:  setge      bl
0x0000000180008b50:  add        bl, 0xa
0x0000000180008b53:  lea        rcx, [rbp + 0xf8]
0x0000000180008b5a:  call       0x180009820
0x0000000180008b5f:  nop
0x0000000180008b60:  lea        rcx, [rbp + 0xd8]
0x0000000180008b67:  call       0x180009930
0x0000000180008b6c:  nop
0x0000000180008b6d:  lea        rcx, [rbp + 0x198]
0x0000000180008b74:  call       0x180009930
0x0000000180008b79:  nop
0x0000000180008b7a:  lea        rcx, [rbp + 0x178]
0x0000000180008b81:  call       0x180009930
0x0000000180008b86:  nop
0x0000000180008b87:  lea        rcx, [rbp + 0x288]
0x0000000180008b8e:  call       0x180009930
0x0000000180008b93:  nop
0x0000000180008b94:  lea        rcx, [rbp + 0x1d8]
0x0000000180008b9b:  call       0x180009930
0x0000000180008ba0:  nop
0x0000000180008ba1:  lea        rcx, [rbp + 0x138]
0x0000000180008ba8:  call       0x180009930
0x0000000180008bad:  nop
0x0000000180008bae:  lea        rcx, [rbp + 0x118]
0x0000000180008bb5:  call       0x180009930
0x0000000180008bba:  nop
0x0000000180008bbb:  lea        rcx, [rbp + 0x1b8]
0x0000000180008bc2:  call       0x180009930
0x0000000180008bc7:  nop
0x0000000180008bc8:  mov        rcx, r15
0x0000000180008bcb:  call       0x180009930
0x0000000180008bd0:  movzx      eax, bl
0x0000000180008bd3:  jmp        0x180008cf1
0x0000000180008bd8:  lea        rax, [rbp + 0x118]
0x0000000180008bdf:  cmp        qword ptr [rbp + 0x130], 0xf
0x0000000180008be7:  cmova      rax, qword ptr [rbp + 0x118]
0x0000000180008bef:  mov        rcx, qword ptr [rbp + 0x128]
0x0000000180008bf6:  test       rcx, rcx
0x0000000180008bf9:  je         0x180008c0d
0x0000000180008bfb:  nop        dword ptr [rax + rax]
0x0000000180008c00:  mov        byte ptr [rax], 0
0x0000000180008c03:  lea        rax, [rax + 1]
0x0000000180008c07:  sub        rcx, 1
0x0000000180008c0b:  jne        0x180008c00
0x0000000180008c0d:  lea        rax, [rbp + 0x2f8]
0x0000000180008c14:  nop        dword ptr [rax]
0x0000000180008c18:  nop        dword ptr [rax + rax]
0x0000000180008c20:  mov        byte ptr [rax], 0
0x0000000180008c23:  lea        rax, [rax + 1]
0x0000000180008c27:  sub        rdi, 1
0x0000000180008c2b:  jne        0x180008c20
0x0000000180008c2d:  mov        r8d, 0xe
0x0000000180008c33:  lea        rdx, [rip + 0x224156]
0x0000000180008c3a:  lea        rcx, [rip + 0x2e571f]
0x0000000180008c41:  call       0x180009e20
0x0000000180008c46:  nop
0x0000000180008c47:  lea        rcx, [rbp + 0x178]
0x0000000180008c4e:  call       0x180009930
0x0000000180008c53:  nop
0x0000000180008c54:  lea        rcx, [rbp + 0x288]
0x0000000180008c5b:  call       0x180009930
0x0000000180008c60:  nop
0x0000000180008c61:  lea        rcx, [rbp + 0x1d8]
0x0000000180008c68:  call       0x180009930
0x0000000180008c6d:  nop
0x0000000180008c6e:  lea        rcx, [rbp + 0x138]
0x0000000180008c75:  call       0x180009930
0x0000000180008c7a:  nop
0x0000000180008c7b:  lea        rcx, [rbp + 0x118]
0x0000000180008c82:  call       0x180009930
0x0000000180008c87:  nop
0x0000000180008c88:  lea        rcx, [rbp + 0x1b8]
0x0000000180008c8f:  call       0x180009930
0x0000000180008c94:  nop
0x0000000180008c95:  mov        rcx, r15
0x0000000180008c98:  call       0x180009930
0x0000000180008c9d:  mov        al, 0xb
0x0000000180008c9f:  jmp        0x180008cf1
0x0000000180008ca1:  mov        rcx, qword ptr [r15 + 0x10]
0x0000000180008ca5:  mov        rax, r15
0x0000000180008ca8:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000180008cad:  jbe        0x180008cb2
0x0000000180008caf:  mov        rax, qword ptr [r15]
0x0000000180008cb2:  test       rcx, rcx
0x0000000180008cb5:  je         0x180008ccd
0x0000000180008cb7:  nop        word ptr [rax + rax]
0x0000000180008cc0:  mov        byte ptr [rax], 0
0x0000000180008cc3:  lea        rax, [rax + 1]
0x0000000180008cc7:  sub        rcx, 1
0x0000000180008ccb:  jne        0x180008cc0
0x0000000180008ccd:  mov        r8d, 9
0x0000000180008cd3:  lea        rdx, [rip + 0x223ffe]
0x0000000180008cda:  lea        rcx, [rip + 0x2e567f]
0x0000000180008ce1:  call       0x180009e20
0x0000000180008ce6:  nop
0x0000000180008ce7:  mov        rcx, r15
0x0000000180008cea:  call       0x180009930
0x0000000180008cef:  mov        al, 0xc
0x0000000180008cf1:  mov        rcx, qword ptr [rbp + 0x3b0]
0x0000000180008cf8:  xor        rcx, rsp
0x0000000180008cfb:  call       0x1801c4e00
0x0000000180008d00:  lea        r11, [rsp + 0x4f0]
0x0000000180008d08:  mov        rbx, qword ptr [r11 + 0x38]
0x0000000180008d0c:  mov        rsi, qword ptr [r11 + 0x40]
0x0000000180008d10:  mov        rdi, qword ptr [r11 + 0x48]
0x0000000180008d14:  movaps     xmm6, xmmword ptr [r11 - 0x10]
0x0000000180008d19:  movaps     xmm7, xmmword ptr [r11 - 0x20]
0x0000000180008d1e:  movaps     xmm8, xmmword ptr [r11 - 0x30]
0x0000000180008d23:  mov        rsp, r11
0x0000000180008d26:  pop        r15
0x0000000180008d28:  pop        r14
0x0000000180008d2a:  pop        r13
0x0000000180008d2c:  pop        r12
0x0000000180008d2e:  pop        rbp
0x0000000180008d2f:  ret
0x0000000180008d30:  call       0x1800045f0
0x0000000180008d35:  nop
0x0000000180008d36:  mov        qword ptr [rsp + 0x20], r13
0x0000000180008d3b:  xor        r9d, r9d
0x0000000180008d3e:  xor        r8d, r8d
0x0000000180008d41:  xor        edx, edx
0x0000000180008d43:  xor        ecx, ecx
0x0000000180008d45:  call       0x1801cb648
0x0000000180008d4a:  nop
0x0000000180008d4b:  mov        qword ptr [rsp + 0x20], r13
0x0000000180008d50:  xor        r9d, r9d
0x0000000180008d53:  xor        r8d, r8d
0x0000000180008d56:  xor        edx, edx
0x0000000180008d58:  xor        ecx, ecx
0x0000000180008d5a:  call       0x1801cb648
0x0000000180008d5f:  nop
0x0000000180008d60:  mov        qword ptr [rsp + 0x20], r13
0x0000000180008d65:  xor        r9d, r9d
0x0000000180008d68:  xor        r8d, r8d
0x0000000180008d6b:  xor        edx, edx
0x0000000180008d6d:  xor        ecx, ecx
0x0000000180008d6f:  call       0x1801cb648
0x0000000180008d74:  nop
0x0000000180008d75:  mov        qword ptr [rsp + 0x20], r13
0x0000000180008d7a:  xor        r9d, r9d
0x0000000180008d7d:  xor        r8d, r8d
0x0000000180008d80:  xor        edx, edx
0x0000000180008d82:  xor        ecx, ecx
0x0000000180008d84:  call       0x1801cb648
0x0000000180008d89:  nop
0x0000000180008d8a:  call       0x1800045f0
0x0000000180008d8f:  nop
0x0000000180008d90:  mov        qword ptr [rsp + 0x20], r12
0x0000000180008d95:  xor        r9d, r9d
0x0000000180008d98:  xor        r8d, r8d
0x0000000180008d9b:  xor        edx, edx
0x0000000180008d9d:  xor        ecx, ecx
0x0000000180008d9f:  call       0x1801cb648
0x0000000180008da4:  nop
0x0000000180008da5:  mov        qword ptr [rsp + 0x20], r12
0x0000000180008daa:  xor        r9d, r9d
0x0000000180008dad:  xor        r8d, r8d
0x0000000180008db0:  xor        edx, edx
0x0000000180008db2:  xor        ecx, ecx
0x0000000180008db4:  call       0x1801cb648
0x0000000180008db9:  nop

; === RobloxPlayerExecutor.so HKDF-SHA256 (0x18000c430..0x18000c7a0) ===
0x000000018000c430:  push       rbp
0x000000018000c432:  push       rbx
0x000000018000c433:  push       rsi
0x000000018000c434:  push       rdi
0x000000018000c435:  push       r12
0x000000018000c437:  push       r13
0x000000018000c439:  push       r14
0x000000018000c43b:  push       r15
0x000000018000c43d:  lea        rbp, [rsp - 8]
0x000000018000c442:  sub        rsp, 0x108
0x000000018000c449:  mov        rax, qword ptr [rip + 0x2e0f30]
0x000000018000c450:  xor        rax, rsp
0x000000018000c453:  mov        qword ptr [rbp - 8], rax
0x000000018000c457:  mov        r10, rdx
0x000000018000c45a:  mov        rax, rcx
0x000000018000c45d:  mov        rbx, qword ptr [rbp + 0x70]
0x000000018000c461:  mov        qword ptr [rsp + 0x48], rbx
0x000000018000c466:  mov        r12, qword ptr [rbp + 0x78]
0x000000018000c46a:  mov        rcx, qword ptr [rbp + 0x80]
0x000000018000c471:  mov        qword ptr [rsp + 0x50], rcx
0x000000018000c476:  xorps      xmm0, xmm0
0x000000018000c479:  movups     xmmword ptr [rbp - 0x68], xmm0
0x000000018000c47d:  movups     xmmword ptr [rbp - 0x58], xmm0
0x000000018000c481:  mov        edx, 0x20
0x000000018000c486:  test       r8, r8
0x000000018000c489:  cmovne     rdx, r9
0x000000018000c48d:  lea        rcx, [rbp - 0x68]
0x000000018000c491:  cmovne     rcx, r8
0x000000018000c495:  lea        r8, [rbp - 0x28]
0x000000018000c499:  mov        qword ptr [rsp + 0x20], r8
0x000000018000c49e:  mov        r9, r10
0x000000018000c4a1:  mov        r8, rax
0x000000018000c4a4:  call       0x18000c320
0x000000018000c4a9:  test       al, al
0x000000018000c4ab:  je         0x18000c6ba
0x000000018000c4b1:  xor        esi, esi
0x000000018000c4b3:  mov        r14d, esi
0x000000018000c4b6:  mov        r13d, esi
0x000000018000c4b9:  mov        r15b, 1
0x000000018000c4bc:  movabs     rdx, 0x7fffffffffffffff
0x000000018000c4c6:  xorps      xmm0, xmm0
0x000000018000c4c9:  xor        eax, eax
0x000000018000c4cb:  movups     xmmword ptr [rbp - 0x80], xmm0
0x000000018000c4cf:  mov        qword ptr [rbp - 0x70], rax
0x000000018000c4d3:  xorps      xmm1, xmm1
0x000000018000c4d6:  movdqu     xmmword ptr [rbp - 0x80], xmm1
0x000000018000c4db:  mov        qword ptr [rbp - 0x70], rsi
0x000000018000c4df:  lea        rsi, [r12 + 1]
0x000000018000c4e4:  add        rsi, r14
0x000000018000c4e7:  mov        rax, qword ptr [rbp - 0x70]
0x000000018000c4eb:  mov        rcx, qword ptr [rbp - 0x80]
0x000000018000c4ef:  sub        rax, rcx
0x000000018000c4f2:  cmp        rsi, rax
0x000000018000c4f5:  jbe        0x18000c559
0x000000018000c4f7:  cmp        rsi, rdx
0x000000018000c4fa:  ja         0x18000c6dc
0x000000018000c500:  mov        rdi, qword ptr [rbp - 0x78]
0x000000018000c504:  sub        rdi, rcx
0x000000018000c507:  mov        rcx, rsi
0x000000018000c50a:  call       0x180009fc0
0x000000018000c50f:  mov        rbx, rax
0x000000018000c512:  lea        rax, [rbp - 0x80]
0x000000018000c516:  mov        qword ptr [rsp + 0x58], rax
0x000000018000c51b:  mov        qword ptr [rsp + 0x60], rbx
0x000000018000c520:  mov        qword ptr [rsp + 0x68], rsi
0x000000018000c525:  mov        r8, qword ptr [rbp - 0x78]
0x000000018000c529:  mov        rdx, qword ptr [rbp - 0x80]
0x000000018000c52d:  sub        r8, rdx
0x000000018000c530:  mov        rcx, rbx
0x000000018000c533:  call       0x1801fe3d0
0x000000018000c538:  mov        qword ptr [rsp + 0x60], 0
0x000000018000c541:  mov        r9, rsi
0x000000018000c544:  mov        r8, rdi
0x000000018000c547:  mov        rdx, rbx
0x000000018000c54a:  lea        rcx, [rbp - 0x80]
0x000000018000c54e:  call       0x18000d770
0x000000018000c553:  nop
0x000000018000c554:  mov        rbx, qword ptr [rsp + 0x48]
0x000000018000c559:  test       r14, r14
0x000000018000c55c:  je         0x18000c572
0x000000018000c55e:  mov        r9, r14
0x000000018000c561:  lea        r8, [rbp - 0x48]
0x000000018000c565:  mov        rdx, qword ptr [rbp - 0x78]
0x000000018000c569:  lea        rcx, [rbp - 0x80]
0x000000018000c56d:  call       0x18000d270
0x000000018000c572:  mov        r9, r12
0x000000018000c575:  mov        r8, rbx
0x000000018000c578:  mov        rdx, qword ptr [rbp - 0x78]
0x000000018000c57c:  lea        rcx, [rbp - 0x80]
0x000000018000c580:  call       0x18000d270
0x000000018000c585:  mov        byte ptr [rsp + 0x40], r15b
0x000000018000c58a:  inc        r15b
0x000000018000c58d:  lea        rdx, [rsp + 0x40]
0x000000018000c592:  lea        rcx, [rbp - 0x80]
0x000000018000c596:  call       0x18000d0b0
0x000000018000c59b:  mov        rbx, qword ptr [rbp - 0x78]
0x000000018000c59f:  mov        rdi, qword ptr [rbp - 0x80]
0x000000018000c5a3:  sub        rbx, rdi
0x000000018000c5a6:  cmp        byte ptr [rip + 0x2ea14b], 0
0x000000018000c5ad:  je         0x18000c6b1
0x000000018000c5b3:  xor        esi, esi
0x000000018000c5b5:  mov        qword ptr [rsp + 0x78], rsi
0x000000018000c5ba:  mov        rax, qword ptr [rip + 0x2ea0cf]
0x000000018000c5c1:  mov        r9d, 8
0x000000018000c5c7:  xor        r8d, r8d
0x000000018000c5ca:  lea        rdx, [rip + 0x220b4f]
0x000000018000c5d1:  lea        rcx, [rsp + 0x78]
0x000000018000c5d6:  call       rax
0x000000018000c5d8:  test       eax, eax
0x000000018000c5da:  jne        0x18000c6b1
0x000000018000c5e0:  mov        qword ptr [rsp + 0x70], rsi
0x000000018000c5e5:  mov        rax, qword ptr [rip + 0x2ea0c4]
0x000000018000c5ec:  mov        dword ptr [rsp + 0x30], esi
0x000000018000c5f0:  mov        dword ptr [rsp + 0x28], 0x20
0x000000018000c5f8:  lea        rcx, [rbp - 0x28]
0x000000018000c5fc:  mov        qword ptr [rsp + 0x20], rcx
0x000000018000c601:  xor        r9d, r9d
0x000000018000c604:  xor        r8d, r8d
0x000000018000c607:  lea        rdx, [rsp + 0x70]
0x000000018000c60c:  mov        rcx, qword ptr [rsp + 0x78]
0x000000018000c611:  call       rax
0x000000018000c613:  test       eax, eax
0x000000018000c615:  jne        0x18000c6a3
0x000000018000c61b:  xor        r9d, r9d
0x000000018000c61e:  mov        r8d, ebx
0x000000018000c621:  mov        rdx, rdi
0x000000018000c624:  mov        rcx, qword ptr [rsp + 0x70]
0x000000018000c629:  call       qword ptr [rip + 0x2ea089]
0x000000018000c62f:  xor        r9d, r9d
0x000000018000c632:  mov        edi, 0x20
0x000000018000c637:  mov        r8d, edi
0x000000018000c63a:  lea        rdx, [rbp - 0x48]
0x000000018000c63e:  mov        rcx, qword ptr [rsp + 0x70]
0x000000018000c643:  call       qword ptr [rip + 0x2ea077]
0x000000018000c649:  mov        rcx, qword ptr [rsp + 0x70]
0x000000018000c64e:  call       qword ptr [rip + 0x2ea074]
0x000000018000c654:  xor        edx, edx
0x000000018000c656:  mov        rcx, qword ptr [rsp + 0x78]
0x000000018000c65b:  call       qword ptr [rip + 0x2ea037]
0x000000018000c661:  mov        r14d, edi
0x000000018000c664:  mov        ebx, edi
0x000000018000c666:  sub        rbx, r13
0x000000018000c669:  cmp        rbx, rdi
0x000000018000c66c:  cmovae     rbx, rdi
0x000000018000c670:  mov        rcx, qword ptr [rsp + 0x50]
0x000000018000c675:  add        rcx, r13
0x000000018000c678:  mov        r8, rbx
0x000000018000c67b:  lea        rdx, [rbp - 0x48]
0x000000018000c67f:  call       0x1801fe3d0
0x000000018000c684:  add        r13, rbx
0x000000018000c687:  lea        rcx, [rbp - 0x80]
0x000000018000c68b:  call       0x1800098c0
0x000000018000c690:  cmp        r13, rdi
0x000000018000c693:  jae        0x18000c69f
0x000000018000c695:  mov        rbx, qword ptr [rsp + 0x48]
0x000000018000c69a:  jmp        0x18000c4bc
0x000000018000c69f:  mov        al, 1
0x000000018000c6a1:  jmp        0x18000c6bc
0x000000018000c6a3:  xor        edx, edx
0x000000018000c6a5:  mov        rcx, qword ptr [rsp + 0x78]
0x000000018000c6aa:  call       qword ptr [rip + 0x2e9fe8]
0x000000018000c6b0:  nop
0x000000018000c6b1:  lea        rcx, [rbp - 0x80]
0x000000018000c6b5:  call       0x1800098c0
0x000000018000c6ba:  xor        al, al
0x000000018000c6bc:  mov        rcx, qword ptr [rbp - 8]
0x000000018000c6c0:  xor        rcx, rsp
0x000000018000c6c3:  call       0x1801c4e00
0x000000018000c6c8:  add        rsp, 0x108
0x000000018000c6cf:  pop        r15
0x000000018000c6d1:  pop        r14
0x000000018000c6d3:  pop        r13
0x000000018000c6d5:  pop        r12
0x000000018000c6d7:  pop        rdi
0x000000018000c6d8:  pop        rsi
0x000000018000c6d9:  pop        rbx
0x000000018000c6da:  pop        rbp
0x000000018000c6db:  ret
0x000000018000c6dc:  call       0x18000a0d0
0x000000018000c6e1:  nop
0x000000018000c6e2:  int3
0x000000018000c6e3:  int3
0x000000018000c6e4:  int3
0x000000018000c6e5:  int3
0x000000018000c6e6:  int3
0x000000018000c6e7:  int3
0x000000018000c6e8:  int3
0x000000018000c6e9:  int3
0x000000018000c6ea:  int3
0x000000018000c6eb:  int3
0x000000018000c6ec:  int3
0x000000018000c6ed:  int3
0x000000018000c6ee:  int3
0x000000018000c6ef:  int3
0x000000018000c6f0:  sub        rsp, 0x28
0x000000018000c6f4:  mov        rcx, qword ptr [rcx]
0x000000018000c6f7:  test       rcx, rcx
0x000000018000c6fa:  je         0x18000c70d
0x000000018000c6fc:  mov        rax, qword ptr [rip + 0x2e9f95]
0x000000018000c703:  test       rax, rax
0x000000018000c706:  je         0x18000c70d
0x000000018000c708:  xor        edx, edx
0x000000018000c70a:  call       rax
0x000000018000c70c:  nop
0x000000018000c70d:  add        rsp, 0x28
0x000000018000c711:  ret
0x000000018000c712:  int3
0x000000018000c713:  int3
0x000000018000c714:  int3
0x000000018000c715:  int3
0x000000018000c716:  int3
0x000000018000c717:  int3
0x000000018000c718:  int3
0x000000018000c719:  int3
0x000000018000c71a:  int3
0x000000018000c71b:  int3
0x000000018000c71c:  int3
0x000000018000c71d:  int3
0x000000018000c71e:  int3
0x000000018000c71f:  int3
0x000000018000c720:  sub        rsp, 0x28
0x000000018000c724:  mov        rcx, qword ptr [rcx]
0x000000018000c727:  test       rcx, rcx
0x000000018000c72a:  je         0x18000c73b
0x000000018000c72c:  mov        rax, qword ptr [rip + 0x2e9fb5]
0x000000018000c733:  test       rax, rax
0x000000018000c736:  je         0x18000c73b
0x000000018000c738:  call       rax
0x000000018000c73a:  nop
0x000000018000c73b:  add        rsp, 0x28
0x000000018000c73f:  ret
0x000000018000c740:  push       rbp
0x000000018000c742:  push       rbx
0x000000018000c743:  push       rsi
0x000000018000c744:  push       rdi
0x000000018000c745:  push       r12
0x000000018000c747:  push       r13
0x000000018000c749:  push       r14
0x000000018000c74b:  push       r15
0x000000018000c74d:  lea        rbp, [rsp - 0x58]
0x000000018000c752:  sub        rsp, 0x158
0x000000018000c759:  mov        rax, qword ptr [rip + 0x2e0c20]
0x000000018000c760:  xor        rax, rsp
0x000000018000c763:  mov        qword ptr [rbp + 0x48], rax
0x000000018000c767:  mov        r15, r9
0x000000018000c76a:  mov        rsi, r8
0x000000018000c76d:  mov        r12, rdx
0x000000018000c770:  mov        rbx, rcx
0x000000018000c773:  mov        r13, qword ptr [rbp + 0xc8]
0x000000018000c77a:  xor        edi, edi
0x000000018000c77c:  mov        dword ptr [rsp + 0x50], edi
0x000000018000c780:  cmp        byte ptr [rip + 0x2e9f71], dil
0x000000018000c787:  jne        0x18000c790
0x000000018000c789:  xor        al, al
0x000000018000c78b:  jmp        0x18000caf8
0x000000018000c790:  mov        qword ptr [rbp - 0x80], rdi
0x000000018000c794:  mov        qword ptr [rbp - 0x78], rdi
0x000000018000c798:  mov        rax, qword ptr [rip + 0x2e9ef1]
