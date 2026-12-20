; === Remote Loader Stub (0x140011a50..0x140011c70, 545 bytes) ===
0x0000000140011a50:  movabs     r8, 0xaabbccddeefb
0x0000000140011a5a:  mov        rcx, r8
0x0000000140011a5d:  cmp        byte ptr [r8], 0
0x0000000140011a61:  je         0x140011c70
0x0000000140011a67:  nop        word ptr [rax + rax]
0x0000000140011a70:  movzx      edx, byte ptr [rcx]
0x0000000140011a73:  lea        eax, [rdx - 0x41]
0x0000000140011a76:  cmp        al, 0x19
0x0000000140011a78:  ja         0x140011a7d
0x0000000140011a7a:  add        dl, 0x20
0x0000000140011a7d:  cmp        dl, 0x72
0x0000000140011a80:  jne        0x140011c53
0x0000000140011a86:  movzx      edx, byte ptr [rcx + 1]
0x0000000140011a8a:  lea        eax, [rdx - 0x41]
0x0000000140011a8d:  cmp        al, 0x19
0x0000000140011a8f:  ja         0x140011a94
0x0000000140011a91:  add        dl, 0x20
0x0000000140011a94:  cmp        dl, 0x6f
0x0000000140011a97:  jne        0x140011c53
0x0000000140011a9d:  movzx      edx, byte ptr [rcx + 2]
0x0000000140011aa1:  lea        eax, [rdx - 0x41]
0x0000000140011aa4:  cmp        al, 0x19
0x0000000140011aa6:  ja         0x140011aab
0x0000000140011aa8:  add        dl, 0x20
0x0000000140011aab:  cmp        dl, 0x62
0x0000000140011aae:  jne        0x140011c53
0x0000000140011ab4:  movzx      edx, byte ptr [rcx + 3]
0x0000000140011ab8:  lea        eax, [rdx - 0x41]
0x0000000140011abb:  cmp        al, 0x19
0x0000000140011abd:  ja         0x140011ac2
0x0000000140011abf:  add        dl, 0x20
0x0000000140011ac2:  cmp        dl, 0x6c
0x0000000140011ac5:  jne        0x140011c53
0x0000000140011acb:  movzx      edx, byte ptr [rcx + 4]
0x0000000140011acf:  lea        eax, [rdx - 0x41]
0x0000000140011ad2:  cmp        al, 0x19
0x0000000140011ad4:  ja         0x140011ad9
0x0000000140011ad6:  add        dl, 0x20
0x0000000140011ad9:  cmp        dl, 0x6f
0x0000000140011adc:  jne        0x140011c53
0x0000000140011ae2:  movzx      edx, byte ptr [rcx + 5]
0x0000000140011ae6:  lea        eax, [rdx - 0x41]
0x0000000140011ae9:  cmp        al, 0x19
0x0000000140011aeb:  ja         0x140011af0
0x0000000140011aed:  add        dl, 0x20
0x0000000140011af0:  cmp        dl, 0x78
0x0000000140011af3:  jne        0x140011c53
0x0000000140011af9:  movzx      edx, byte ptr [rcx + 6]
0x0000000140011afd:  lea        eax, [rdx - 0x41]
0x0000000140011b00:  cmp        al, 0x19
0x0000000140011b02:  ja         0x140011b07
0x0000000140011b04:  add        dl, 0x20
0x0000000140011b07:  cmp        dl, 0x70
0x0000000140011b0a:  jne        0x140011c53
0x0000000140011b10:  movzx      edx, byte ptr [rcx + 7]
0x0000000140011b14:  lea        eax, [rdx - 0x41]
0x0000000140011b17:  cmp        al, 0x19
0x0000000140011b19:  ja         0x140011b1e
0x0000000140011b1b:  add        dl, 0x20
0x0000000140011b1e:  cmp        dl, 0x6c
0x0000000140011b21:  jne        0x140011c53
0x0000000140011b27:  movzx      edx, byte ptr [rcx + 8]
0x0000000140011b2b:  lea        eax, [rdx - 0x41]
0x0000000140011b2e:  cmp        al, 0x19
0x0000000140011b30:  ja         0x140011b35
0x0000000140011b32:  add        dl, 0x20
0x0000000140011b35:  cmp        dl, 0x61
0x0000000140011b38:  jne        0x140011c53
0x0000000140011b3e:  movzx      edx, byte ptr [rcx + 9]
0x0000000140011b42:  lea        eax, [rdx - 0x41]
0x0000000140011b45:  cmp        al, 0x19
0x0000000140011b47:  ja         0x140011b4c
0x0000000140011b49:  add        dl, 0x20
0x0000000140011b4c:  cmp        dl, 0x79
0x0000000140011b4f:  jne        0x140011c53
0x0000000140011b55:  movzx      edx, byte ptr [rcx + 0xa]
0x0000000140011b59:  lea        eax, [rdx - 0x41]
0x0000000140011b5c:  cmp        al, 0x19
0x0000000140011b5e:  ja         0x140011b63
0x0000000140011b60:  add        dl, 0x20
0x0000000140011b63:  cmp        dl, 0x65
0x0000000140011b66:  jne        0x140011c53
0x0000000140011b6c:  movzx      edx, byte ptr [rcx + 0xb]
0x0000000140011b70:  lea        eax, [rdx - 0x41]
0x0000000140011b73:  cmp        al, 0x19
0x0000000140011b75:  ja         0x140011b7a
0x0000000140011b77:  add        dl, 0x20
0x0000000140011b7a:  cmp        dl, 0x72
0x0000000140011b7d:  jne        0x140011c53
0x0000000140011b83:  movzx      edx, byte ptr [rcx + 0xc]
0x0000000140011b87:  lea        eax, [rdx - 0x41]
0x0000000140011b8a:  cmp        al, 0x19
0x0000000140011b8c:  ja         0x140011b91
0x0000000140011b8e:  add        dl, 0x20
0x0000000140011b91:  cmp        dl, 0x65
0x0000000140011b94:  jne        0x140011c53
0x0000000140011b9a:  movzx      edx, byte ptr [rcx + 0xd]
0x0000000140011b9e:  lea        eax, [rdx - 0x41]
0x0000000140011ba1:  cmp        al, 0x19
0x0000000140011ba3:  ja         0x140011ba8
0x0000000140011ba5:  add        dl, 0x20
0x0000000140011ba8:  cmp        dl, 0x78
0x0000000140011bab:  jne        0x140011c53
0x0000000140011bb1:  movzx      edx, byte ptr [rcx + 0xe]
0x0000000140011bb5:  lea        eax, [rdx - 0x41]
0x0000000140011bb8:  cmp        al, 0x19
0x0000000140011bba:  ja         0x140011bbf
0x0000000140011bbc:  add        dl, 0x20
0x0000000140011bbf:  cmp        dl, 0x65
0x0000000140011bc2:  jne        0x140011c53
0x0000000140011bc8:  movzx      edx, byte ptr [rcx + 0xf]
0x0000000140011bcc:  lea        eax, [rdx - 0x41]
0x0000000140011bcf:  cmp        al, 0x19
0x0000000140011bd1:  ja         0x140011bd6
0x0000000140011bd3:  add        dl, 0x20
0x0000000140011bd6:  cmp        dl, 0x63
0x0000000140011bd9:  jne        0x140011c53
0x0000000140011bdb:  movzx      edx, byte ptr [rcx + 0x10]
0x0000000140011bdf:  lea        eax, [rdx - 0x41]
0x0000000140011be2:  cmp        al, 0x19
0x0000000140011be4:  ja         0x140011be9
0x0000000140011be6:  add        dl, 0x20
0x0000000140011be9:  cmp        dl, 0x75
0x0000000140011bec:  jne        0x140011c53
0x0000000140011bee:  movzx      edx, byte ptr [rcx + 0x11]
0x0000000140011bf2:  lea        eax, [rdx - 0x41]
0x0000000140011bf5:  cmp        al, 0x19
0x0000000140011bf7:  ja         0x140011bfc
0x0000000140011bf9:  add        dl, 0x20
0x0000000140011bfc:  cmp        dl, 0x74
0x0000000140011bff:  jne        0x140011c53
0x0000000140011c01:  movzx      edx, byte ptr [rcx + 0x12]
0x0000000140011c05:  lea        eax, [rdx - 0x41]
0x0000000140011c08:  cmp        al, 0x19
0x0000000140011c0a:  ja         0x140011c0f
0x0000000140011c0c:  add        dl, 0x20
0x0000000140011c0f:  cmp        dl, 0x6f
0x0000000140011c12:  jne        0x140011c53
0x0000000140011c14:  movzx      edx, byte ptr [rcx + 0x13]
0x0000000140011c18:  lea        eax, [rdx - 0x41]
0x0000000140011c1b:  cmp        al, 0x19
0x0000000140011c1d:  ja         0x140011c22
0x0000000140011c1f:  add        dl, 0x20
0x0000000140011c22:  cmp        dl, 0x72
0x0000000140011c25:  jne        0x140011c53
0x0000000140011c27:  cmp        byte ptr [rcx + 0x14], 0x2e
0x0000000140011c2b:  jne        0x140011c53
0x0000000140011c2d:  movzx      edx, byte ptr [rcx + 0x15]
0x0000000140011c31:  lea        eax, [rdx - 0x41]
0x0000000140011c34:  cmp        al, 0x19
0x0000000140011c36:  ja         0x140011c3b
0x0000000140011c38:  add        dl, 0x20
0x0000000140011c3b:  cmp        dl, 0x73
0x0000000140011c3e:  jne        0x140011c53
0x0000000140011c40:  movzx      edx, byte ptr [rcx + 0x16]
0x0000000140011c44:  lea        eax, [rdx - 0x41]
0x0000000140011c47:  cmp        al, 0x19
0x0000000140011c49:  ja         0x140011c4e
0x0000000140011c4b:  add        dl, 0x20
0x0000000140011c4e:  cmp        dl, 0x6f
0x0000000140011c51:  je         0x140011c60
0x0000000140011c53:  inc        rcx
0x0000000140011c56:  cmp        byte ptr [rcx], 0
0x0000000140011c59:  jne        0x140011a70
0x0000000140011c5f:  ret        
0x0000000140011c60:  mov        rcx, r8
0x0000000140011c63:  movabs     rax, 0xaabbccddeefa
0x0000000140011c6d:  jmp        rax
0x0000000140011c70:  ret        

; === Sentinel Patcher Loop in Injector (0x1400123a8..0x140012432) ===
0x00000001400123a8:  mov        rbx, rax
0x00000001400123ab:  lea        r8, [rbp - 0x20]
0x00000001400123af:  lea        rdx, [rsp + 0x48]
0x00000001400123b4:  mov        rcx, r14
0x00000001400123b7:  call       0x140016990
0x00000001400123bc:  mov        r8, qword ptr [rax]
0x00000001400123bf:  sub        r8, rdi
0x00000001400123c2:  add        r8, rbx
0x00000001400123c5:  mov        rdx, r15
0x00000001400123c8:  movabs     r9, 0xaabbccddeefa
0x00000001400123d2:  mov        rcx, qword ptr [rsp + 0x30]
0x00000001400123d7:  cmp        qword ptr [rdx + rcx], r9
0x00000001400123db:  jne        0x1400123ea
0x00000001400123dd:  mov        qword ptr [rdx + rcx], r8
0x00000001400123e1:  add        rdx, 7
0x00000001400123e5:  mov        rcx, qword ptr [rsp + 0x30]
0x00000001400123ea:  inc        rdx
0x00000001400123ed:  mov        rax, qword ptr [rsp + 0x38]
0x00000001400123f2:  sub        rax, rcx
0x00000001400123f5:  sub        rax, 8
0x00000001400123f9:  cmp        rdx, rax
0x00000001400123fc:  jbe        0x1400123d7
0x00000001400123fe:  mov        rdx, r15
0x0000000140012401:  movabs     r9, 0xaabbccddeefb
0x000000014001240b:  nop        dword ptr [rax + rax]
0x0000000140012410:  cmp        qword ptr [rdx + rcx], r9
0x0000000140012414:  jne        0x140012423
0x0000000140012416:  mov        qword ptr [rdx + rcx], rsi
0x000000014001241a:  add        rdx, 7
0x000000014001241e:  mov        rcx, qword ptr [rsp + 0x30]
0x0000000140012423:  inc        rdx
0x0000000140012426:  mov        r8, qword ptr [rsp + 0x38]
0x000000014001242b:  sub        r8, rcx
0x000000014001242e:  lea        rax, [r8 - 8]
0x0000000140012432:  cmp        rdx, rax
