0x0000000140004770:  mov        rax, rsp
0x0000000140004773:  push       rbp
0x0000000140004774:  push       rbx
0x0000000140004775:  push       rsi
0x0000000140004776:  push       rdi
0x0000000140004777:  push       r12
0x0000000140004779:  push       r13
0x000000014000477b:  push       r14
0x000000014000477d:  push       r15
0x000000014000477f:  lea        rbp, [rax - 0x2f8]
0x0000000140004786:  sub        rsp, 0x3b8
0x000000014000478d:  movaps     xmmword ptr [rax - 0x58], xmm6
0x0000000140004791:  movaps     xmmword ptr [rax - 0x68], xmm7
0x0000000140004795:  mov        rax, qword ptr [rip + 0x35e924]
0x000000014000479c:  xor        rax, rsp
0x000000014000479f:  mov        qword ptr [rbp + 0x288], rax
0x00000001400047a6:  mov        r15, rcx
0x00000001400047a9:  mov        qword ptr [rsp + 0x60], rcx
0x00000001400047ae:  mov        qword ptr [rbp - 0x48], rcx
0x00000001400047b2:  call       0x1400021e0
0x00000001400047b7:  test       al, al
0x00000001400047b9:  jne        0x140007e0a
0x00000001400047bf:  call       0x140002200
0x00000001400047c4:  test       al, al
0x00000001400047c6:  jne        0x140007e0a
0x00000001400047cc:  call       0x140002230
0x00000001400047d1:  test       al, al
0x00000001400047d3:  jne        0x140007e0a
0x00000001400047d9:  mov        rcx, r15
0x00000001400047dc:  call       0x1400038c0
0x00000001400047e1:  test       al, al
0x00000001400047e3:  jne        0x140004882
0x00000001400047e9:  mov        rcx, qword ptr [r15 + 0x10]
0x00000001400047ed:  cmp        qword ptr [r15 + 0x18], 0xf
0x00000001400047f2:  jbe        0x1400047f9
0x00000001400047f4:  mov        rax, qword ptr [r15]
0x00000001400047f7:  jmp        0x1400047fc
0x00000001400047f9:  mov        rax, r15
0x00000001400047fc:  test       rcx, rcx
0x00000001400047ff:  je         0x14000480e
0x0000000140004801:  mov        byte ptr [rax], 0
0x0000000140004804:  lea        rax, [rax + 1]
0x0000000140004808:  sub        rcx, 1
0x000000014000480c:  jne        0x140004801
0x000000014000480e:  xor        ebx, ebx
0x0000000140004810:  lea        rsi, [rip - 0x4817]
0x0000000140004817:  movabs     r14, 0x38929b38f1961186
0x0000000140004821:  lea        rdi, [rip + 0x3617c8]
0x0000000140004828:  nop        dword ptr [rax + rax]
0x0000000140004830:  movzx      eax, byte ptr [rsi + rbx + 0x4ea88]
0x0000000140004838:  mov        byte ptr [rsp + 0x41], al
0x000000014000483c:  mov        r8, rbx
0x000000014000483f:  mov        rdx, r14
0x0000000140004842:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004847:  call       0x140001f80
0x000000014000484c:  mov        byte ptr [rdi + rbx], al
0x000000014000484f:  inc        rbx
0x0000000140004852:  cmp        rbx, 0xf
0x0000000140004856:  jb         0x140004830
0x0000000140004858:  mov        rcx, rdi
0x000000014000485b:  call       0x14003f010
0x0000000140004860:  mov        r8, rax
0x0000000140004863:  mov        rdx, rdi
0x0000000140004866:  lea        rcx, [rip + 0x35f483]
0x000000014000486d:  call       0x140009070
0x0000000140004872:  nop        
0x0000000140004873:  mov        rcx, r15
0x0000000140004876:  call       0x1400088c0
0x000000014000487b:  mov        al, 2
0x000000014000487d:  jmp        0x140007e7d
0x0000000140004882:  call       0x140009790
0x0000000140004887:  test       al, al
0x0000000140004889:  jne        0x140004902
0x000000014000488b:  xor        ebx, ebx
0x000000014000488d:  lea        rsi, [rip - 0x4894]
0x0000000140004894:  movabs     r14, 0x60d86ae5db5d0afd
0x000000014000489e:  lea        rdi, [rip + 0x36185b]
0x00000001400048a5:  nop        word ptr [rax + rax]
0x00000001400048b0:  movzx      eax, byte ptr [rsi + rbx + 0x4ea48]
0x00000001400048b8:  mov        byte ptr [rsp + 0x41], al
0x00000001400048bc:  mov        r8, rbx
0x00000001400048bf:  mov        rdx, r14
0x00000001400048c2:  movzx      ecx, byte ptr [rsp + 0x41]
0x00000001400048c7:  call       0x140001f80
0x00000001400048cc:  mov        byte ptr [rdi + rbx], al
0x00000001400048cf:  inc        rbx
0x00000001400048d2:  cmp        rbx, 0xc
0x00000001400048d6:  jb         0x1400048b0
0x00000001400048d8:  mov        rcx, rdi
0x00000001400048db:  call       0x14003f010
0x00000001400048e0:  mov        r8, rax
0x00000001400048e3:  mov        rdx, rdi
0x00000001400048e6:  lea        rcx, [rip + 0x35f403]
0x00000001400048ed:  call       0x140009070
0x00000001400048f2:  nop        
0x00000001400048f3:  mov        rcx, r15
0x00000001400048f6:  call       0x1400088c0
0x00000001400048fb:  mov        al, 0xa
0x00000001400048fd:  jmp        0x140007e7d
0x0000000140004902:  lea        rcx, [rbp + 0x180]
0x0000000140004909:  call       0x140004000
0x000000014000490e:  mov        rdi, rax
0x0000000140004911:  lea        r14, [rip + 0x35f3b8]
0x0000000140004918:  xor        ebx, ebx
0x000000014000491a:  mov        r13d, 0x28
0x0000000140004920:  cmp        r14, rax
0x0000000140004923:  je         0x1400049b1
0x0000000140004929:  mov        rdx, qword ptr [rip + 0x35f3b8]
0x0000000140004930:  cmp        rdx, 0xf
0x0000000140004934:  jbe        0x140004976
0x0000000140004936:  mov        rcx, qword ptr [rip + 0x35f393]
0x000000014000493d:  lea        rax, [rdx + 1]
0x0000000140004941:  cmp        rax, 0x1000
0x0000000140004947:  jb         0x140004963
0x0000000140004949:  mov        r8, qword ptr [rcx - 8]
0x000000014000494d:  sub        rcx, r8
0x0000000140004950:  lea        rax, [rcx - 8]
0x0000000140004954:  cmp        rax, 0x1f
0x0000000140004958:  ja         0x140007eb6
0x000000014000495e:  mov        eax, r13d
0x0000000140004961:  jmp        0x14000496b
0x0000000140004963:  mov        r8, rcx
0x0000000140004966:  mov        eax, 1
0x000000014000496b:  add        rdx, rax
0x000000014000496e:  mov        rcx, r8
0x0000000140004971:  call       0x14001ed10
0x0000000140004976:  mov        qword ptr [rip + 0x35f363], rbx
0x000000014000497d:  mov        qword ptr [rip + 0x35f360], 0xf
0x0000000140004988:  mov        byte ptr [rip + 0x35f342], bl
0x000000014000498e:  movups     xmm0, xmmword ptr [rdi]
0x0000000140004991:  movups     xmmword ptr [rip + 0x35f338], xmm0
0x0000000140004998:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x000000014000499c:  movups     xmmword ptr [rip + 0x35f33d], xmm1
0x00000001400049a3:  mov        qword ptr [rdi + 0x10], rbx
0x00000001400049a7:  mov        qword ptr [rdi + 0x18], 0xf
0x00000001400049af:  mov        byte ptr [rdi], bl
0x00000001400049b1:  lea        rcx, [rbp + 0x180]
0x00000001400049b8:  call       0x1400088c0
0x00000001400049bd:  lea        rcx, [rbp + 0x180]
0x00000001400049c4:  call       0x140004470
0x00000001400049c9:  mov        rdi, rax
0x00000001400049cc:  lea        r12, [rip + 0x35f37d]
0x00000001400049d3:  cmp        r12, rax
0x00000001400049d6:  je         0x140004a62
0x00000001400049dc:  mov        rdx, qword ptr [rip + 0x35f385]
0x00000001400049e3:  cmp        rdx, 0xf
0x00000001400049e7:  jbe        0x140004a27
0x00000001400049e9:  mov        rax, qword ptr [rip + 0x35f360]
0x00000001400049f0:  lea        rcx, [rdx + 1]
0x00000001400049f4:  cmp        rcx, 0x1000
0x00000001400049fb:  jb         0x140004a17
0x00000001400049fd:  mov        rcx, qword ptr [rax - 8]
0x0000000140004a01:  sub        rax, rcx
0x0000000140004a04:  add        rax, -8
0x0000000140004a08:  cmp        rax, 0x1f
0x0000000140004a0c:  ja         0x140007eb6
0x0000000140004a12:  mov        rax, r13
0x0000000140004a15:  jmp        0x140004a1f
0x0000000140004a17:  mov        rcx, rax
0x0000000140004a1a:  mov        eax, 1
0x0000000140004a1f:  add        rdx, rax
0x0000000140004a22:  call       0x14001ed10
0x0000000140004a27:  mov        qword ptr [rip + 0x35f332], rbx
0x0000000140004a2e:  mov        qword ptr [rip + 0x35f32f], 0xf
0x0000000140004a39:  mov        byte ptr [rip + 0x35f311], bl
0x0000000140004a3f:  movups     xmm0, xmmword ptr [rdi]
0x0000000140004a42:  movups     xmmword ptr [rip + 0x35f307], xmm0
0x0000000140004a49:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x0000000140004a4d:  movups     xmmword ptr [rip + 0x35f30c], xmm1
0x0000000140004a54:  mov        qword ptr [rdi + 0x10], rbx
0x0000000140004a58:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000140004a60:  mov        byte ptr [rdi], bl
0x0000000140004a62:  lea        rcx, [rbp + 0x180]
0x0000000140004a69:  call       0x1400088c0
0x0000000140004a6e:  cmp        qword ptr [rip + 0x35f26b], rbx
0x0000000140004a75:  jne        0x140004aed
0x0000000140004a77:  mov        rcx, qword ptr [r15 + 0x10]
0x0000000140004a7b:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000140004a80:  jbe        0x140004a87
0x0000000140004a82:  mov        rax, qword ptr [r15]
0x0000000140004a85:  jmp        0x140004a8a
0x0000000140004a87:  mov        rax, r15
0x0000000140004a8a:  test       rcx, rcx
0x0000000140004a8d:  je         0x140004a9c
0x0000000140004a8f:  nop        
0x0000000140004a90:  mov        byte ptr [rax], bl
0x0000000140004a92:  lea        rax, [rax + 1]
0x0000000140004a96:  sub        rcx, 1
0x0000000140004a9a:  jne        0x140004a90
0x0000000140004a9c:  lea        rsi, [rip - 0x4aa3]
0x0000000140004aa3:  movabs     r14, 0x71bcce93b0b5f43a
0x0000000140004aad:  lea        rdi, [rip + 0x36154c]
0x0000000140004ab4:  nop        dword ptr [rax]
0x0000000140004ab8:  nop        dword ptr [rax + rax]
0x0000000140004ac0:  movzx      eax, byte ptr [rsi + rbx + 0x4eb10]
0x0000000140004ac8:  mov        byte ptr [rsp + 0x41], al
0x0000000140004acc:  mov        r8, rbx
0x0000000140004acf:  mov        rdx, r14
0x0000000140004ad2:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004ad7:  call       0x140001f80
0x0000000140004adc:  mov        byte ptr [rdi + rbx], al
0x0000000140004adf:  inc        rbx
0x0000000140004ae2:  cmp        rbx, 0xc
0x0000000140004ae6:  jb         0x140004ac0
0x0000000140004ae8:  jmp        0x1400048d8
0x0000000140004aed:  call       0x1400021e0
0x0000000140004af2:  test       al, al
0x0000000140004af4:  jne        0x140007d9a
0x0000000140004afa:  call       0x140002200
0x0000000140004aff:  test       al, al
0x0000000140004b01:  jne        0x140007d9a
0x0000000140004b07:  call       0x140002230
0x0000000140004b0c:  test       al, al
0x0000000140004b0e:  jne        0x140007d9a
0x0000000140004b14:  mov        r15d, 0x20
0x0000000140004b1a:  mov        edx, r15d
0x0000000140004b1d:  lea        rcx, [rbp + 0x210]
0x0000000140004b24:  call       0x140009e70
0x0000000140004b29:  and        byte ptr [rbp + 0x210], 0xf8
0x0000000140004b30:  movzx      eax, byte ptr [rbp + 0x22f]
0x0000000140004b37:  and        al, 0x7f
0x0000000140004b39:  or         al, 0x40
0x0000000140004b3b:  mov        byte ptr [rbp + 0x22f], al
0x0000000140004b41:  mov        byte ptr [rbp + 0x100], 9
0x0000000140004b48:  xorps      xmm0, xmm0
0x0000000140004b4b:  movups     xmmword ptr [rbp + 0x101], xmm0
0x0000000140004b52:  movups     xmmword ptr [rbp + 0x110], xmm0
0x0000000140004b59:  lea        r8, [rbp + 0x1c0]
0x0000000140004b60:  lea        rdx, [rbp + 0x100]
0x0000000140004b67:  lea        rcx, [rbp + 0x210]
0x0000000140004b6e:  call       0x14000adb0
0x0000000140004b73:  mov        r8d, r15d
0x0000000140004b76:  lea        rdx, [rbp + 0x1c0]
0x0000000140004b7d:  lea        rcx, [rbp + 0xe0]
0x0000000140004b84:  call       0x14000c480
0x0000000140004b89:  nop        
0x0000000140004b8a:  xorps      xmm0, xmm0
0x0000000140004b8d:  movups     xmmword ptr [rbp - 0x20], xmm0
0x0000000140004b91:  mov        qword ptr [rbp - 0x10], rbx
0x0000000140004b95:  mov        qword ptr [rbp - 8], 0xf
0x0000000140004b9d:  mov        byte ptr [rbp - 0x20], 0
0x0000000140004ba1:  mov        edx, 0x100
0x0000000140004ba6:  lea        rcx, [rbp - 0x20]
0x0000000140004baa:  call       0x140008240
0x0000000140004baf:  mov        rdi, rbx
0x0000000140004bb2:  lea        rsi, [rip - 0x4bb9]
0x0000000140004bb9:  movabs     r14, 0x5b64d7db743d6a82
0x0000000140004bc3:  lea        r15, [rip + 0x36123e]
0x0000000140004bca:  nop        word ptr [rax + rax]
0x0000000140004bd0:  movzx      eax, byte ptr [rsi + rdi + 0x4e700]
0x0000000140004bd8:  mov        byte ptr [rsp + 0x41], al
0x0000000140004bdc:  mov        r8, rdi
0x0000000140004bdf:  mov        rdx, r14
0x0000000140004be2:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004be7:  call       0x140001f80
0x0000000140004bec:  mov        byte ptr [r15 + rdi], al
0x0000000140004bf0:  inc        rdi
0x0000000140004bf3:  cmp        rdi, 9
0x0000000140004bf7:  jb         0x140004bd0
0x0000000140004bf9:  mov        rcx, r15
0x0000000140004bfc:  call       0x14003f010
0x0000000140004c01:  mov        r8, rax
0x0000000140004c04:  mov        rdx, r15
0x0000000140004c07:  lea        rcx, [rbp - 0x20]
0x0000000140004c0b:  call       0x140008830
0x0000000140004c10:  mov        rcx, qword ptr [rsp + 0x60]
0x0000000140004c15:  cmp        qword ptr [rcx + 0x18], 0xf
0x0000000140004c1a:  jbe        0x140004c21
0x0000000140004c1c:  mov        rdx, qword ptr [rcx]
0x0000000140004c1f:  jmp        0x140004c24
0x0000000140004c21:  mov        rdx, rcx
0x0000000140004c24:  mov        r8, qword ptr [rcx + 0x10]
0x0000000140004c28:  lea        rcx, [rbp - 0x20]
0x0000000140004c2c:  call       0x140008830
0x0000000140004c31:  mov        rdi, rbx
0x0000000140004c34:  movabs     rbx, 0x76441af8d645fc52
0x0000000140004c3e:  lea        r14, [rip + 0x35f08b]
0x0000000140004c45:  lea        r12, [rip + 0x36143c]
0x0000000140004c4c:  nop        dword ptr [rax]
0x0000000140004c50:  movzx      eax, byte ptr [rsi + rdi + 0x4e8c8]
0x0000000140004c58:  mov        byte ptr [rsp + 0x41], al
0x0000000140004c5c:  mov        r8, rdi
0x0000000140004c5f:  mov        rdx, rbx
0x0000000140004c62:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004c67:  call       0x140001f80
0x0000000140004c6c:  mov        byte ptr [r12 + rdi], al
0x0000000140004c70:  inc        rdi
0x0000000140004c73:  cmp        rdi, 0xb
0x0000000140004c77:  jb         0x140004c50
0x0000000140004c79:  mov        rcx, r12
0x0000000140004c7c:  call       0x14003f010
0x0000000140004c81:  mov        r8, rax
0x0000000140004c84:  mov        rdx, r12
0x0000000140004c87:  lea        rcx, [rbp - 0x20]
0x0000000140004c8b:  call       0x140008830
0x0000000140004c90:  mov        rdx, r14
0x0000000140004c93:  cmp        qword ptr [rip + 0x35f04d], 0xf
0x0000000140004c9b:  cmova      rdx, qword ptr [rip + 0x35f02d]
0x0000000140004ca3:  mov        r8, qword ptr [rip + 0x35f036]
0x0000000140004caa:  lea        rcx, [rbp - 0x20]
0x0000000140004cae:  call       0x140008830
0x0000000140004cb3:  mov        r8, qword ptr [rip + 0x35f0a6]
0x0000000140004cba:  test       r8, r8
0x0000000140004cbd:  mov        ebx, 0
0x0000000140004cc2:  lea        r12, [rip + 0x35f087]
0x0000000140004cc9:  je         0x140004d93
0x0000000140004ccf:  cmp        qword ptr [rip + 0x35f011], 0xf
0x0000000140004cd7:  cmova      r14, qword ptr [rip + 0x35eff1]
0x0000000140004cdf:  mov        rcx, r12
0x0000000140004ce2:  cmp        qword ptr [rip + 0x35f07e], 0xf
0x0000000140004cea:  cmova      rcx, qword ptr [rip + 0x35f05e]
0x0000000140004cf2:  cmp        r8, qword ptr [rip + 0x35efe7]
0x0000000140004cf9:  jne        0x140004d14
0x0000000140004cfb:  test       r8, r8
0x0000000140004cfe:  je         0x140004d93
0x0000000140004d04:  mov        rdx, r14
0x0000000140004d07:  call       0x14003eae0
0x0000000140004d0c:  test       eax, eax
0x0000000140004d0e:  je         0x140004d93
0x0000000140004d14:  mov        rdi, rbx
0x0000000140004d17:  movabs     r15, 0x2ffca2ea39362c72
0x0000000140004d21:  lea        r14, [rip + 0x3613a8]
0x0000000140004d28:  nop        dword ptr [rax + rax]
0x0000000140004d30:  movzx      eax, byte ptr [rsi + rdi + 0x4e810]
0x0000000140004d38:  mov        byte ptr [rsp + 0x41], al
0x0000000140004d3c:  mov        r8, rdi
0x0000000140004d3f:  mov        rdx, r15
0x0000000140004d42:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004d47:  call       0x140001f80
0x0000000140004d4c:  mov        byte ptr [r14 + rdi], al
0x0000000140004d50:  inc        rdi
0x0000000140004d53:  cmp        rdi, 0x12
0x0000000140004d57:  jb         0x140004d30
0x0000000140004d59:  mov        rcx, r14
0x0000000140004d5c:  call       0x14003f010
0x0000000140004d61:  mov        r8, rax
0x0000000140004d64:  mov        rdx, r14
0x0000000140004d67:  lea        rcx, [rbp - 0x20]
0x0000000140004d6b:  call       0x140008830
0x0000000140004d70:  cmp        qword ptr [rip + 0x35eff0], 0xf
0x0000000140004d78:  cmova      r12, qword ptr [rip + 0x35efd0]
0x0000000140004d80:  mov        r8, qword ptr [rip + 0x35efd9]
0x0000000140004d87:  mov        rdx, r12
0x0000000140004d8a:  lea        rcx, [rbp - 0x20]
0x0000000140004d8e:  call       0x140008830
0x0000000140004d93:  mov        rdi, rbx
0x0000000140004d96:  movabs     r12, 0x2b37d7cc10a7da57
0x0000000140004da0:  lea        r14, [rip + 0x3610e1]
0x0000000140004da7:  nop        word ptr [rax + rax]
0x0000000140004db0:  movzx      eax, byte ptr [rsi + rdi + 0x4eae8]
0x0000000140004db8:  mov        byte ptr [rsp + 0x41], al
0x0000000140004dbc:  mov        r8, rdi
0x0000000140004dbf:  mov        rdx, r12
0x0000000140004dc2:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004dc7:  call       0x140001f80
0x0000000140004dcc:  mov        byte ptr [r14 + rdi], al
0x0000000140004dd0:  inc        rdi
0x0000000140004dd3:  cmp        rdi, 0xe
0x0000000140004dd7:  jb         0x140004db0
0x0000000140004dd9:  mov        rcx, r14
0x0000000140004ddc:  call       0x14003f010
0x0000000140004de1:  mov        r8, rax
0x0000000140004de4:  mov        rdx, r14
0x0000000140004de7:  lea        rcx, [rbp - 0x20]
0x0000000140004deb:  call       0x140008830
0x0000000140004df0:  mov        rdi, rbx
0x0000000140004df3:  movabs     r12, 0x6cdf2f330dc2e09e
0x0000000140004dfd:  lea        r14, [rip + 0x3612b8]
0x0000000140004e04:  nop        dword ptr [rax]
0x0000000140004e08:  nop        dword ptr [rax + rax]
0x0000000140004e10:  movzx      eax, byte ptr [rsi + rdi + 0x4eb70]
0x0000000140004e18:  mov        byte ptr [rsp + 0x41], al
0x0000000140004e1c:  mov        r8, rdi
0x0000000140004e1f:  mov        rdx, r12
0x0000000140004e22:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004e27:  call       0x140001f80
0x0000000140004e2c:  mov        byte ptr [r14 + rdi], al
0x0000000140004e30:  inc        rdi
0x0000000140004e33:  cmp        rdi, 7
0x0000000140004e37:  jb         0x140004e10
0x0000000140004e39:  mov        rcx, r14
0x0000000140004e3c:  call       0x14003f010
0x0000000140004e41:  mov        r8, rax
0x0000000140004e44:  mov        rdx, r14
0x0000000140004e47:  lea        rcx, [rbp - 0x20]
0x0000000140004e4b:  call       0x140008830
0x0000000140004e50:  mov        rdi, rbx
0x0000000140004e53:  movabs     r12, 0xe2eeb606e240ae6
0x0000000140004e5d:  lea        r14, [rip + 0x361200]
0x0000000140004e64:  nop        dword ptr [rax]
0x0000000140004e68:  nop        dword ptr [rax + rax]
0x0000000140004e70:  movzx      eax, byte ptr [rsi + rdi + 0x4e868]
0x0000000140004e78:  mov        byte ptr [rsp + 0x41], al
0x0000000140004e7c:  mov        r8, rdi
0x0000000140004e7f:  mov        rdx, r12
0x0000000140004e82:  movzx      ecx, byte ptr [rsp + 0x41]
0x0000000140004e87:  call       0x140001f80
0x0000000140004e8c:  mov        byte ptr [r14 + rdi], al
0x0000000140004e90:  inc        rdi
0x0000000140004e93:  cmp        rdi, 3
0x0000000140004e97:  jb         0x140004e70
0x0000000140004e99:  mov        rcx, r14
0x0000000140004e9c:  call       0x14003f010
0x0000000140004ea1:  mov        r8, rax
0x0000000140004ea4:  mov        rdx, r14
0x0000000140004ea7:  lea        rcx, [rbp - 0x20]
0x0000000140004eab:  call       0x140008830
0x0000000140004eb0:  mov        rdx, qword ptr [rsp + 0x60]
0x0000000140004eb5:  mov        rcx, rdx
0x0000000140004eb8:  cmp        qword ptr [rdx + 0x18], 0xf
0x0000000140004ebd:  jbe        0x140004ec2
0x0000000140004ebf:  mov        rcx, qword ptr [rdx]
0x0000000140004ec2:  mov        rax, qword ptr [rdx + 0x10]
0x0000000140004ec6:  test       rax, rax
0x0000000140004ec9:  je         0x140004edc
0x0000000140004ecb:  nop        dword ptr [rax + rax]
0x0000000140004ed0:  mov        byte ptr [rcx], bl
0x0000000140004ed2:  lea        rcx, [rcx + 1]
0x0000000140004ed6:  sub        rax, 1
0x0000000140004eda:  jne        0x140004ed0
0x0000000140004edc:  mov        qword ptr [rdx + 0x10], rbx
0x0000000140004ee0:  cmp        qword ptr [rdx + 0x18], 0xf
0x0000000140004ee5:  jbe        0x140004eec
0x0000000140004ee7:  mov        rax, qword ptr [rdx]
0x0000000140004eea:  jmp        0x140004eef
0x0000000140004eec:  mov        rax, rdx
0x0000000140004eef:  mov        byte ptr [rax], bl
0x0000000140004ef1:  xorps      xmm0, xmm0
0x0000000140004ef4:  movups     xmmword ptr [rbp + 0x1f0], xmm0
0x0000000140004efb:  movups     xmmword ptr [rbp + 0x200], xmm0
0x0000000140004f02:  xor        eax, eax
0x0000000140004f04:  mov        qword ptr [rbp + 0x1e0], rax
0x0000000140004f0b:  mov        dword ptr [rbp + 0x1e8], eax
0x0000000140004f11:  movups     xmmword ptr [rbp + 0xa0], xmm0
0x0000000140004f18:  mov        qword ptr [rbp - 0x58], rbx
0x0000000140004f1c:  mov        qword ptr [rbp + 0xb0], rbx
0x0000000140004f23:  mov        r14d, 0xf
0x0000000140004f29:  mov        qword ptr [rbp - 0x60], r14
0x0000000140004f2d:  mov        qword ptr [rbp + 0xb8], r14
0x0000000140004f34:  mov        byte ptr [rbp + 0xa0], al
0x0000000140004f3a:  movups     xmmword ptr [rbp + 0x80], xmm0
0x0000000140004f41:  mov        qword ptr [rbp + 0x90], rbx
0x0000000140004f48:  mov        qword ptr [rbp + 0x98], r14
0x0000000140004f4f:  mov        byte ptr [rbp + 0x80], al
0x0000000140004f55:  mov        byte ptr [rsp + 0x41], al
0x0000000140004f59:  mov        dword ptr [rbp - 0x78], ebx
0x0000000140004f5c:  movabs     rdx, 0x7fffffffffffffff
0x0000000140004f66:  mov        qword ptr [rbp - 0x70], rdx
0x0000000140004f6a:  movups     xmm6, xmmword ptr [rbp + 0x1d0]
0x0000000140004f71:  movups     xmm7, xmmword ptr [rbp + 0x1c0]
0x0000000140004f78:  nop        dword ptr [rax + rax]
0x0000000140004f80:  mov        edx, 0xc
0x0000000140004f85:  lea        rcx, [rbp + 0x1e0]
0x0000000140004f8c:  call       0x140009e70
0x0000000140004f91:  call       0x140003a90
0x0000000140004f96:  mov        r12, rax
0x0000000140004f99:  mov        qword ptr [rsp + 0x68], rax
0x0000000140004f9e:  mov        r8d, 0xc
0x0000000140004fa4:  lea        rdx, [rbp + 0x1e0]
0x0000000140004fab:  lea        rcx, [rbp + 0x180]
0x0000000140004fb2:  call       0x14000c480
0x0000000140004fb7:  mov        rdi, rax
0x0000000140004fba:  lea        rax, [rbp + 0xa0]
0x0000000140004fc1:  cmp        rax, rdi
0x0000000140004fc4:  je         0x140005042
0x0000000140004fc6:  cmp        r14, 0xf
0x0000000140004fca:  jbe        0x14000500b
0x0000000140004fcc:  mov        rdx, qword ptr [rbp + 0xa0]
0x0000000140004fd3:  lea        rcx, [r14 + 1]
0x0000000140004fd7:  cmp        rcx, 0x1000
0x0000000140004fde:  jb         0x140004ffa
0x0000000140004fe0:  mov        rcx, qword ptr [rdx - 8]
0x0000000140004fe4:  sub        rdx, rcx
0x0000000140004fe7:  lea        rax, [rdx - 8]
0x0000000140004feb:  cmp        rax, 0x1f
0x0000000140004fef:  ja         0x140007f31
0x0000000140004ff5:  mov        rax, r13
0x0000000140004ff8:  jmp        0x140005002
0x0000000140004ffa:  mov        rcx, rdx
0x0000000140004ffd:  mov        eax, 1
0x0000000140005002:  lea        rdx, [rax + r14]
0x0000000140005006:  call       0x14001ed10
0x000000014000500b:  movups     xmm0, xmmword ptr [rdi]
0x000000014000500e:  movups     xmmword ptr [rbp + 0xa0], xmm0
0x0000000140005015:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x0000000140005019:  movups     xmmword ptr [rbp + 0xb0], xmm1
0x0000000140005020:  mov        qword ptr [rdi + 0x10], rbx
0x0000000140005024:  mov        qword ptr [rdi + 0x18], 0xf
0x000000014000502c:  mov        byte ptr [rdi], 0
0x000000014000502f:  movdqa     xmm0, xmm1
0x0000000140005033:  psrldq     xmm0, 8
0x0000000140005038:  movq       qword ptr [rbp - 0x60], xmm0
0x000000014000503d:  movsd      qword ptr [rbp - 0x58], xmm1
0x0000000140005042:  lea        rcx, [rbp + 0x180]
0x0000000140005049:  call       0x1400088c0
0x000000014000504e:  movups     xmmword ptr [rbp + 0x230], xmm7
0x0000000140005055:  movups     xmmword ptr [rbp + 0x240], xmm6
0x000000014000505c:  mov        byte ptr [rbp + 0x250], r12b
0x0000000140005063:  mov        rax, r12
0x0000000140005066:  shr        rax, 8
0x000000014000506a:  mov        byte ptr [rbp + 0x251], al
0x0000000140005070:  mov        rax, r12
0x0000000140005073:  shr        rax, 0x10
0x0000000140005077:  mov        byte ptr [rbp + 0x252], al
0x000000014000507d:  mov        rax, r12
0x0000000140005080:  shr        rax, 0x18
0x0000000140005084:  mov        byte ptr [rbp + 0x253], al
0x000000014000508a:  mov        rax, r12
0x000000014000508d:  shr        rax, 0x20
0x0000000140005091:  mov        byte ptr [rbp + 0x254], al
0x0000000140005097:  mov        rax, r12
0x000000014000509a:  shr        rax, 0x28
0x000000014000509e:  mov        byte ptr [rbp + 0x255], al
0x00000001400050a4:  mov        rax, r12
0x00000001400050a7:  shr        rax, 0x30
0x00000001400050ab:  mov        byte ptr [rbp + 0x256], al
0x00000001400050b1:  mov        rax, r12
0x00000001400050b4:  shr        rax, 0x38
0x00000001400050b8:  mov        byte ptr [rbp + 0x257], al
0x00000001400050be:  movsd      xmm0, qword ptr [rbp + 0x1e0]
0x00000001400050c6:  movsd      qword ptr [rbp + 0x258], xmm0
0x00000001400050ce:  mov        eax, dword ptr [rbp + 0x1e8]
0x00000001400050d4:  mov        dword ptr [rbp + 0x260], eax
0x00000001400050da:  mov        rdi, rbx
0x00000001400050dd:  lea        r14, [rip + 0x36106c]
0x00000001400050e4:  movabs     r15, 0x5cc5050e91f5259f
0x00000001400050ee:  nop        
0x00000001400050f0:  movzx      eax, byte ptr [rsi + rdi + 0x4e720]
0x00000001400050f8:  mov        byte ptr [rsp + 0x40], al
0x00000001400050fc:  mov        r8, rdi
0x00000001400050ff:  mov        rdx, r15
0x0000000140005102:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005107:  call       0x140001f80
0x000000014000510c:  mov        byte ptr [r14 + rdi], al
0x0000000140005110:  inc        rdi
0x0000000140005113:  cmp        rdi, 0xc
0x0000000140005117:  jb         0x1400050f0
0x0000000140005119:  mov        rdi, rbx
0x000000014000511c:  lea        r12, [rip + 0x36103d]
0x0000000140005123:  movabs     r15, 0x3ce4d6aa7ea9c7f9
0x000000014000512d:  nop        dword ptr [rax]
0x0000000140005130:  movzx      eax, byte ptr [rsi + rdi + 0x4e7e0]
0x0000000140005138:  mov        byte ptr [rsp + 0x40], al
0x000000014000513c:  mov        r8, rdi
0x000000014000513f:  mov        rdx, r15
0x0000000140005142:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005147:  call       0x140001f80
0x000000014000514c:  mov        byte ptr [r12 + rdi], al
0x0000000140005150:  inc        rdi
0x0000000140005153:  cmp        rdi, 0xc
0x0000000140005157:  jb         0x140005130
0x0000000140005159:  mov        r15d, 0x20
0x000000014000515f:  lea        rax, [rbp + 0x1f0]
0x0000000140005166:  mov        qword ptr [rsp + 0x30], rax
0x000000014000516b:  mov        qword ptr [rsp + 0x28], 0xb
0x0000000140005174:  mov        qword ptr [rsp + 0x20], r14
0x0000000140005179:  mov        r9d, 0xb
0x000000014000517f:  lea        r8, [rip + 0x360fda]
0x0000000140005186:  mov        edx, 0x34
0x000000014000518b:  lea        rcx, [rbp + 0x230]
0x0000000140005192:  call       0x14000b930
0x0000000140005197:  mov        rdx, qword ptr [rsp + 0x68]
0x000000014000519c:  lea        rcx, [rbp + 0x120]
0x00000001400051a3:  call       0x140001c20
0x00000001400051a8:  mov        qword ptr [rbp - 0x50], rax
0x00000001400051ac:  mov        rax, qword ptr [rbp + 0xf0]
0x00000001400051b3:  mov        qword ptr [rbp - 0x68], rax
0x00000001400051b7:  movabs     rdx, 0x7fffffffffffffff
0x00000001400051c1:  mov        rcx, rdx
0x00000001400051c4:  sub        rcx, rax
0x00000001400051c7:  cmp        rcx, 1
0x00000001400051cb:  jb         0x140007eb0
0x00000001400051d1:  lea        r13, [rbp + 0xe0]
0x00000001400051d8:  cmp        qword ptr [rbp + 0xf8], 0xf
0x00000001400051e0:  cmova      r13, qword ptr [rbp + 0xe0]
0x00000001400051e8:  xorps      xmm0, xmm0
0x00000001400051eb:  movups     xmmword ptr [rbp + 0xc0], xmm0
0x00000001400051f2:  mov        qword ptr [rbp + 0xd0], rbx
0x00000001400051f9:  mov        qword ptr [rbp + 0xd8], rbx
0x0000000140005200:  lea        r12, [rax + 1]
0x0000000140005204:  cmp        r12, 0xf
0x0000000140005208:  jbe        0x1400052a0
0x000000014000520e:  mov        rdi, r12
0x0000000140005211:  or         rdi, 0xf
0x0000000140005215:  cmp        rdi, rdx
0x0000000140005218:  jbe        0x140005229
0x000000014000521a:  mov        rdi, rdx
0x000000014000521d:  movabs     rax, 0x8000000000000027
0x0000000140005227:  jmp        0x140005261
0x0000000140005229:  cmp        rdi, 0x16
0x000000014000522d:  mov        ecx, 0x16
0x0000000140005232:  cmovb      rdi, rcx
0x0000000140005236:  lea        rcx, [rdi + 1]
0x000000014000523a:  test       rcx, rcx
0x000000014000523d:  jne        0x14000524b
0x000000014000523f:  mov        r14, rbx
0x0000000140005242:  mov        qword ptr [rbp + 0xc0], rbx
0x0000000140005249:  jmp        0x1400052ac
0x000000014000524b:  cmp        rcx, 0x1000
0x0000000140005252:  jb         0x14000528b
0x0000000140005254:  lea        rax, [rdi + 0x28]
0x0000000140005258:  cmp        rax, rcx
0x000000014000525b:  jbe        0x140007ec4
0x0000000140005261:  mov        rcx, rax
0x0000000140005264:  call       0x14001ea30
0x0000000140005269:  test       rax, rax
0x000000014000526c:  je         0x140007ebd
0x0000000140005272:  lea        r14, [rax + 0x27]
0x0000000140005276:  and        r14, 0xffffffffffffffe0
0x000000014000527a:  mov        qword ptr [r14 - 8], rax
0x000000014000527e:  mov        rax, qword ptr [rbp - 0x68]
0x0000000140005282:  mov        qword ptr [rbp + 0xc0], r14
0x0000000140005289:  jmp        0x1400052ac
0x000000014000528b:  call       0x14001ea30
0x0000000140005290:  mov        r14, rax
0x0000000140005293:  mov        rax, qword ptr [rbp - 0x68]
0x0000000140005297:  mov        qword ptr [rbp + 0xc0], r14
0x000000014000529e:  jmp        0x1400052ac
0x00000001400052a0:  mov        edi, 0xf
0x00000001400052a5:  lea        r14, [rbp + 0xc0]
0x00000001400052ac:  mov        qword ptr [rbp + 0xd0], r12
0x00000001400052b3:  mov        qword ptr [rbp + 0xd8], rdi
0x00000001400052ba:  mov        r8, rax
0x00000001400052bd:  mov        rdx, r13
0x00000001400052c0:  mov        rcx, r14
0x00000001400052c3:  call       0x14003e440
0x00000001400052c8:  mov        rax, qword ptr [rbp - 0x68]
0x00000001400052cc:  mov        byte ptr [r14 + rax], 0x7c
0x00000001400052d1:  mov        byte ptr [r14 + r12], 0
0x00000001400052d6:  mov        r9, qword ptr [rbp - 0x50]
0x00000001400052da:  lea        r8, [rbp + 0xc0]
0x00000001400052e1:  lea        rcx, [rbp + 0x180]
0x00000001400052e8:  call       0x140008930
0x00000001400052ed:  nop        
0x00000001400052ee:  mov        r8d, 1
0x00000001400052f4:  lea        rdx, [rip + 0x49365]
0x00000001400052fb:  lea        rcx, [rbp + 0x180]
0x0000000140005302:  call       0x140008830
0x0000000140005307:  xorps      xmm0, xmm0
0x000000014000530a:  movups     xmmword ptr [rbp + 0x100], xmm0
0x0000000140005311:  mov        qword ptr [rbp + 0x110], rbx
0x0000000140005318:  mov        qword ptr [rbp + 0x118], rbx
0x000000014000531f:  movups     xmm0, xmmword ptr [rax]
0x0000000140005322:  movups     xmmword ptr [rbp + 0x100], xmm0
0x0000000140005329:  movups     xmm1, xmmword ptr [rax + 0x10]
0x000000014000532d:  movups     xmmword ptr [rbp + 0x110], xmm1
0x0000000140005334:  mov        byte ptr [rax], 0
0x0000000140005337:  mov        qword ptr [rax + 0x10], rbx
0x000000014000533b:  mov        qword ptr [rax + 0x18], 0xf
0x0000000140005343:  lea        rdx, [rbp + 0xa0]
0x000000014000534a:  cmp        qword ptr [rbp - 0x60], 0xf
0x000000014000534f:  cmova      rdx, qword ptr [rbp + 0xa0]
0x0000000140005357:  mov        r8, qword ptr [rbp - 0x58]
0x000000014000535b:  lea        rcx, [rbp + 0x100]
0x0000000140005362:  call       0x140008830
0x0000000140005367:  xorps      xmm0, xmm0
0x000000014000536a:  movups     xmmword ptr [rbp + 0x40], xmm0
0x000000014000536e:  mov        qword ptr [rbp + 0x50], rbx
0x0000000140005372:  mov        qword ptr [rbp + 0x58], rbx
0x0000000140005376:  movups     xmm0, xmmword ptr [rax]
0x0000000140005379:  movups     xmmword ptr [rbp + 0x40], xmm0
0x000000014000537d:  movups     xmm1, xmmword ptr [rax + 0x10]
0x0000000140005381:  movups     xmmword ptr [rbp + 0x50], xmm1
0x0000000140005385:  mov        byte ptr [rax], 0
0x0000000140005388:  mov        qword ptr [rax + 0x10], rbx
0x000000014000538c:  mov        qword ptr [rax + 0x18], 0xf
0x0000000140005394:  lea        rcx, [rbp + 0x100]
0x000000014000539b:  call       0x1400088c0
0x00000001400053a0:  nop        
0x00000001400053a1:  lea        rcx, [rbp + 0x180]
0x00000001400053a8:  call       0x1400088c0
0x00000001400053ad:  nop        
0x00000001400053ae:  mov        rdx, qword ptr [rbp + 0xd8]
0x00000001400053b5:  cmp        rdx, 0xf
0x00000001400053b9:  jbe        0x140005411
0x00000001400053bb:  mov        rcx, qword ptr [rbp + 0xc0]
0x00000001400053c2:  lea        rax, [rdx + 1]
0x00000001400053c6:  cmp        rax, 0x1000
0x00000001400053cc:  jb         0x1400053f9
0x00000001400053ce:  mov        r8, qword ptr [rcx - 8]
0x00000001400053d2:  sub        rcx, r8
0x00000001400053d5:  lea        rax, [rcx - 8]
0x00000001400053d9:  cmp        rax, 0x1f
0x00000001400053dd:  ja         0x140007eca
0x00000001400053e3:  mov        r12d, 0x28
0x00000001400053e9:  mov        eax, r12d
0x00000001400053ec:  add        rdx, rax
0x00000001400053ef:  mov        rcx, r8
0x00000001400053f2:  call       0x14001ed10
0x00000001400053f7:  jmp        0x140005417
0x00000001400053f9:  mov        r8, rcx
0x00000001400053fc:  mov        eax, 1
0x0000000140005401:  mov        r12d, 0x28
0x0000000140005407:  add        rdx, rax
0x000000014000540a:  call       0x14001ed10
0x000000014000540f:  jmp        0x140005417
0x0000000140005411:  mov        r12d, 0x28
0x0000000140005417:  lea        rcx, [rbp + 0x120]
0x000000014000541e:  call       0x1400088c0
0x0000000140005423:  xorps      xmm0, xmm0
0x0000000140005426:  movups     xmmword ptr [rbp + 0x60], xmm0
0x000000014000542a:  mov        qword ptr [rbp + 0x70], rbx
0x000000014000542e:  mov        qword ptr [rbp + 0x78], 0xf
0x0000000140005436:  mov        byte ptr [rbp + 0x60], 0
0x000000014000543a:  mov        rax, qword ptr [rbp + 0x50]
0x000000014000543e:  lea        r9, [rbp + 0x40]
0x0000000140005442:  cmp        qword ptr [rbp + 0x58], 0xf
0x0000000140005447:  cmova      r9, qword ptr [rbp + 0x40]
0x000000014000544c:  lea        rdx, [rbp - 0x20]
0x0000000140005450:  cmp        qword ptr [rbp - 8], 0xf
0x0000000140005455:  cmova      rdx, qword ptr [rbp - 0x20]
0x000000014000545a:  lea        rcx, [rbp + 0x60]
0x000000014000545e:  mov        qword ptr [rsp + 0x28], rcx
0x0000000140005463:  mov        qword ptr [rsp + 0x20], rax
0x0000000140005468:  mov        r8, qword ptr [rbp - 0x10]
0x000000014000546c:  lea        rcx, [rbp + 0x1f0]
0x0000000140005473:  call       0x14000bd00
0x0000000140005478:  test       al, al
0x000000014000547a:  je         0x140007c1b
0x0000000140005480:  xorps      xmm0, xmm0
0x0000000140005483:  movups     xmmword ptr [rbp], xmm0
0x0000000140005487:  mov        qword ptr [rbp + 0x10], rbx
0x000000014000548b:  mov        qword ptr [rbp + 0x18], 0xf
0x0000000140005493:  mov        byte ptr [rbp], 0
0x0000000140005497:  mov        edx, 0x200
0x000000014000549c:  lea        rcx, [rbp]
0x00000001400054a0:  call       0x140008240
0x00000001400054a5:  mov        rdi, rbx
0x00000001400054a8:  lea        r14, [rip + 0x360a09]
0x00000001400054af:  movabs     r15, 0x5ec519f9c25dafae
0x00000001400054b9:  nop        dword ptr [rax]
0x00000001400054c0:  movzx      eax, byte ptr [rsi + rdi + 0x4e8a0]
0x00000001400054c8:  mov        byte ptr [rsp + 0x40], al
0x00000001400054cc:  mov        r8, rdi
0x00000001400054cf:  mov        rdx, r15
0x00000001400054d2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400054d7:  call       0x140001f80
0x00000001400054dc:  mov        byte ptr [r14 + rdi], al
0x00000001400054e0:  inc        rdi
0x00000001400054e3:  cmp        rdi, 0x12
0x00000001400054e7:  jb         0x1400054c0
0x00000001400054e9:  mov        rcx, r14
0x00000001400054ec:  call       0x14003f010
0x00000001400054f1:  mov        r8, rax
0x00000001400054f4:  mov        rdx, r14
0x00000001400054f7:  lea        rcx, [rbp]
0x00000001400054fb:  call       0x140008830
0x0000000140005500:  lea        rdx, [rbp + 0xe0]
0x0000000140005507:  cmp        qword ptr [rbp + 0xf8], 0xf
0x000000014000550f:  cmova      rdx, qword ptr [rbp + 0xe0]
0x0000000140005517:  mov        r8, qword ptr [rbp + 0xf0]
0x000000014000551e:  lea        rcx, [rbp]
0x0000000140005522:  call       0x140008830
0x0000000140005527:  mov        rdi, rbx
0x000000014000552a:  lea        r14, [rip + 0x360bef]
0x0000000140005531:  movabs     r15, 0x72a5babb7fc25e0a
0x000000014000553b:  nop        dword ptr [rax + rax]
0x0000000140005540:  movzx      eax, byte ptr [rsi + rdi + 0x4ea68]
0x0000000140005548:  mov        byte ptr [rsp + 0x40], al
0x000000014000554c:  mov        r8, rdi
0x000000014000554f:  mov        rdx, r15
0x0000000140005552:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005557:  call       0x140001f80
0x000000014000555c:  mov        byte ptr [r14 + rdi], al
0x0000000140005560:  inc        rdi
0x0000000140005563:  cmp        rdi, 0xc
0x0000000140005567:  jb         0x140005540
0x0000000140005569:  mov        rcx, r14
0x000000014000556c:  call       0x14003f010
0x0000000140005571:  mov        r8, rax
0x0000000140005574:  mov        rdx, r14
0x0000000140005577:  lea        rcx, [rbp]
0x000000014000557b:  call       0x140008830
0x0000000140005580:  lea        rdx, [rbp + 0xa0]
0x0000000140005587:  cmp        qword ptr [rbp + 0xb8], 0xf
0x000000014000558f:  cmova      rdx, qword ptr [rbp + 0xa0]
0x0000000140005597:  mov        r8, qword ptr [rbp + 0xb0]
0x000000014000559e:  lea        rcx, [rbp]
0x00000001400055a2:  call       0x140008830
0x00000001400055a7:  mov        rdi, rbx
0x00000001400055aa:  lea        r14, [rip + 0x360b17]
0x00000001400055b1:  movabs     r15, 0x1c44fc0698e0f0ea
0x00000001400055bb:  nop        dword ptr [rax + rax]
0x00000001400055c0:  movzx      eax, byte ptr [rsi + rdi + 0x4e940]
0x00000001400055c8:  mov        byte ptr [rsp + 0x40], al
0x00000001400055cc:  mov        r8, rdi
0x00000001400055cf:  mov        rdx, r15
0x00000001400055d2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400055d7:  call       0x140001f80
0x00000001400055dc:  mov        byte ptr [r14 + rdi], al
0x00000001400055e0:  inc        rdi
0x00000001400055e3:  cmp        rdi, 8
0x00000001400055e7:  jb         0x1400055c0
0x00000001400055e9:  mov        rcx, r14
0x00000001400055ec:  call       0x14003f010
0x00000001400055f1:  mov        r8, rax
0x00000001400055f4:  mov        rdx, r14
0x00000001400055f7:  lea        rcx, [rbp]
0x00000001400055fb:  call       0x140008830
0x0000000140005600:  mov        rdx, qword ptr [rsp + 0x68]
0x0000000140005605:  lea        rcx, [rbp + 0x120]
0x000000014000560c:  call       0x140001c20
0x0000000140005611:  nop        
0x0000000140005612:  mov        r8, qword ptr [rax + 0x10]
0x0000000140005616:  cmp        qword ptr [rax + 0x18], 0xf
0x000000014000561b:  jbe        0x140005620
0x000000014000561d:  mov        rax, qword ptr [rax]
0x0000000140005620:  mov        rdx, rax
0x0000000140005623:  lea        rcx, [rbp]
0x0000000140005627:  call       0x140008830
0x000000014000562c:  nop        
0x000000014000562d:  lea        rcx, [rbp + 0x120]
0x0000000140005634:  call       0x1400088c0
0x0000000140005639:  mov        rdi, rbx
0x000000014000563c:  lea        r13, [rip + 0x36079d]
0x0000000140005643:  movabs     r14, 0xbf641e5236928ac6
0x000000014000564d:  nop        dword ptr [rax]
0x0000000140005650:  movzx      eax, byte ptr [rsi + rdi + 0x4e828]
0x0000000140005658:  mov        byte ptr [rsp + 0x40], al
0x000000014000565c:  mov        r8, rdi
0x000000014000565f:  mov        rdx, r14
0x0000000140005662:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005667:  call       0x140001f80
0x000000014000566c:  mov        byte ptr [rdi + r13], al
0x0000000140005670:  inc        rdi
0x0000000140005673:  cmp        rdi, 0xd
0x0000000140005677:  jb         0x140005650
0x0000000140005679:  mov        rcx, r13
0x000000014000567c:  call       0x14003f010
0x0000000140005681:  mov        r8, rax
0x0000000140005684:  mov        rdx, r13
0x0000000140005687:  lea        rcx, [rbp]
0x000000014000568b:  call       0x140008830
0x0000000140005690:  lea        rdx, [rbp + 0x60]
0x0000000140005694:  cmp        qword ptr [rbp + 0x78], 0xf
0x0000000140005699:  cmova      rdx, qword ptr [rbp + 0x60]
0x000000014000569e:  mov        r8, qword ptr [rbp + 0x70]
0x00000001400056a2:  lea        rcx, [rbp]
0x00000001400056a6:  call       0x140008830
0x00000001400056ab:  mov        rdi, rbx
0x00000001400056ae:  lea        r13, [rip + 0x360833]
0x00000001400056b5:  movabs     r15, 0xda0a5c875374151e
0x00000001400056bf:  nop        
0x00000001400056c0:  movzx      eax, byte ptr [rsi + rdi + 0x4e7a4]
0x00000001400056c8:  mov        byte ptr [rsp + 0x40], al
0x00000001400056cc:  mov        r8, rdi
0x00000001400056cf:  mov        rdx, r15
0x00000001400056d2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400056d7:  call       0x140001f80
0x00000001400056dc:  mov        byte ptr [rdi + r13], al
0x00000001400056e0:  inc        rdi
0x00000001400056e3:  cmp        rdi, 3
0x00000001400056e7:  jb         0x1400056c0
0x00000001400056e9:  mov        rcx, r13
0x00000001400056ec:  call       0x14003f010
0x00000001400056f1:  mov        r8, rax
0x00000001400056f4:  mov        rdx, r13
0x00000001400056f7:  lea        rcx, [rbp]
0x00000001400056fb:  call       0x140008830
0x0000000140005700:  mov        rdi, rbx
0x0000000140005703:  lea        r14, [rip + 0x360846]
0x000000014000570a:  movabs     r15, 0x5953396776843389
0x0000000140005714:  nop        dword ptr [rax]
0x0000000140005718:  nop        dword ptr [rax + rax]
0x0000000140005720:  movzx      eax, byte ptr [rsi + rdi + 0x4eb38]
0x0000000140005728:  mov        byte ptr [rsp + 0x40], al
0x000000014000572c:  mov        r8, rdi
0x000000014000572f:  mov        rdx, r15
0x0000000140005732:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005737:  call       0x140001f80
0x000000014000573c:  mov        byte ptr [r14 + rdi], al
0x0000000140005740:  inc        rdi
0x0000000140005743:  cmp        rdi, 0x15
0x0000000140005747:  jb         0x140005720
0x0000000140005749:  mov        r15d, 0x20
0x000000014000574f:  lea        r8, [rbp]
0x0000000140005753:  lea        rdx, [rip + 0x3607f6]
0x000000014000575a:  lea        rcx, [rbp + 0x140]
0x0000000140005761:  call       0x140002280
0x0000000140005766:  nop        
0x0000000140005767:  mov        rcx, qword ptr [rbp + 0x10]
0x000000014000576b:  lea        rax, [rbp]
0x000000014000576f:  cmp        qword ptr [rbp + 0x18], 0xf
0x0000000140005774:  cmova      rax, qword ptr [rbp]
0x0000000140005779:  test       rcx, rcx
0x000000014000577c:  je         0x14000578d
0x000000014000577e:  nop        
0x0000000140005780:  mov        byte ptr [rax], 0
0x0000000140005783:  lea        rax, [rax + 1]
0x0000000140005787:  sub        rcx, 1
0x000000014000578b:  jne        0x140005780
0x000000014000578d:  cmp        qword ptr [rbp + 0x158], 0
0x0000000140005795:  je         0x1400079c5
0x000000014000579b:  mov        rdi, rbx
0x000000014000579e:  lea        r14, [rip + 0x3608fb]
0x00000001400057a5:  movabs     r15, 0xb5fadb6c59f5d5e0
0x00000001400057af:  nop        
0x00000001400057b0:  movzx      eax, byte ptr [rsi + rdi + 0x4e7f0]
0x00000001400057b8:  mov        byte ptr [rsp + 0x40], al
0x00000001400057bc:  mov        r8, rdi
0x00000001400057bf:  mov        rdx, r15
0x00000001400057c2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400057c7:  call       0x140001f80
0x00000001400057cc:  mov        byte ptr [r14 + rdi], al
0x00000001400057d0:  inc        rdi
0x00000001400057d3:  cmp        rdi, 8
0x00000001400057d7:  jb         0x1400057b0
0x00000001400057d9:  mov        r15d, 0x20
0x00000001400057df:  mov        r14, qword ptr [rsp + 0x68]
0x00000001400057e4:  lea        r8, [rip + 0x3608b5]
0x00000001400057eb:  lea        rdx, [rbp + 0x148]
0x00000001400057f2:  lea        rcx, [rbp + 0x120]
0x00000001400057f9:  call       0x140003440
0x00000001400057fe:  mov        rdi, qword ptr [rax + 0x10]
0x0000000140005802:  lea        rcx, [rbp + 0x120]
0x0000000140005809:  call       0x1400088c0
0x000000014000580e:  test       rdi, rdi
0x0000000140005811:  jne        0x140005d26
0x0000000140005817:  mov        rdi, rbx
0x000000014000581a:  lea        r14, [rip + 0x3605df]
0x0000000140005821:  movabs     r15, 0xa0d6ffec3597623a
0x000000014000582b:  nop        dword ptr [rax + rax]
0x0000000140005830:  movzx      eax, byte ptr [rsi + rdi + 0x4e878]
0x0000000140005838:  mov        byte ptr [rsp + 0x40], al
0x000000014000583c:  mov        r8, rdi
0x000000014000583f:  mov        rdx, r15
0x0000000140005842:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005847:  call       0x140001f80
0x000000014000584c:  mov        byte ptr [r14 + rdi], al
0x0000000140005850:  inc        rdi
0x0000000140005853:  cmp        rdi, 5
0x0000000140005857:  jb         0x140005830
0x0000000140005859:  mov        r15d, 0x20
0x000000014000585f:  lea        r8, [rip + 0x36059a]
0x0000000140005866:  lea        rdx, [rbp + 0x148]
0x000000014000586d:  lea        rcx, [rbp + 0x1c0]
0x0000000140005874:  call       0x140003440
0x0000000140005879:  nop        
0x000000014000587a:  mov        rdi, rbx
0x000000014000587d:  lea        r13, [rip + 0x360624]
0x0000000140005884:  movabs     r14, 0xc1d61a03913fc8ba
0x000000014000588e:  nop        
0x0000000140005890:  movzx      eax, byte ptr [rsi + rdi + 0x4eb90]
0x0000000140005898:  mov        byte ptr [rsp + 0x40], al
0x000000014000589c:  mov        r8, rdi
0x000000014000589f:  mov        rdx, r14
0x00000001400058a2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400058a7:  call       0x140001f80
0x00000001400058ac:  mov        byte ptr [rdi + r13], al
0x00000001400058b0:  inc        rdi
0x00000001400058b3:  cmp        rdi, 0xf
0x00000001400058b7:  jb         0x140005890
0x00000001400058b9:  mov        rcx, r13
0x00000001400058bc:  call       0x14003f010
0x00000001400058c1:  mov        r8, qword ptr [rbp + 0x1d0]
0x00000001400058c8:  lea        rcx, [rbp + 0x1c0]
0x00000001400058cf:  cmp        qword ptr [rbp + 0x1d8], 0xf
0x00000001400058d7:  cmova      rcx, qword ptr [rbp + 0x1c0]
0x00000001400058df:  cmp        r8, rax
0x00000001400058e2:  jne        0x140005b20
0x00000001400058e8:  test       r8, r8
0x00000001400058eb:  je         0x1400058fd
0x00000001400058ed:  mov        rdx, r13
0x00000001400058f0:  call       0x14003eae0
0x00000001400058f5:  test       eax, eax
0x00000001400058f7:  jne        0x140005b20
0x00000001400058fd:  cmp        byte ptr [rsp + 0x41], 0
0x0000000140005902:  jne        0x140005b20
0x0000000140005908:  mov        rdi, rbx
0x000000014000590b:  lea        r14, [rip + 0x36081a]
0x0000000140005912:  movabs     r15, 0x4588dfe7e98dbb09
0x000000014000591c:  nop        dword ptr [rax]
0x0000000140005920:  movzx      eax, byte ptr [rsi + rdi + 0x4e8fc]
0x0000000140005928:  mov        byte ptr [rsp + 0x40], al
0x000000014000592c:  mov        r8, rdi
0x000000014000592f:  mov        rdx, r15
0x0000000140005932:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005937:  call       0x140001f80
0x000000014000593c:  mov        byte ptr [r14 + rdi], al
0x0000000140005940:  inc        rdi
0x0000000140005943:  cmp        rdi, 5
0x0000000140005947:  jb         0x140005920
0x0000000140005949:  mov        r15d, 0x20
0x000000014000594f:  mov        r14, qword ptr [rsp + 0x68]
0x0000000140005954:  lea        r8, [rip + 0x3607d1]
0x000000014000595b:  lea        rdx, [rbp + 0x168]
0x0000000140005962:  lea        rcx, [rbp + 0x120]
0x0000000140005969:  call       0x140002c70
0x000000014000596e:  nop        
0x000000014000596f:  mov        rcx, rax
0x0000000140005972:  call       0x140002da0
0x0000000140005977:  mov        rdi, rax
0x000000014000597a:  lea        rcx, [rbp + 0x120]
0x0000000140005981:  call       0x1400088c0
0x0000000140005986:  test       rdi, rdi
0x0000000140005989:  je         0x140005b20
0x000000014000598f:  call       0x14001d0b0
0x0000000140005994:  mov        rcx, rax
0x0000000140005997:  movabs     rax, 0x346dc5d63886594b
0x00000001400059a1:  imul       rcx
0x00000001400059a4:  sar        rdx, 0xb
0x00000001400059a8:  mov        rcx, rdx
0x00000001400059ab:  shr        rcx, 0x3f
0x00000001400059af:  add        rdx, rcx
0x00000001400059b2:  sub        rdi, rdx
0x00000001400059b5:  mov        qword ptr [rip + 0x35fadc], rdi
0x00000001400059bc:  mov        eax, r15d
0x00000001400059bf:  lea        rcx, [rbp + 0x1f0]
0x00000001400059c6:  nop        word ptr [rax + rax]
0x00000001400059d0:  mov        byte ptr [rcx], 0
0x00000001400059d3:  lea        rcx, [rcx + 1]
0x00000001400059d7:  sub        rax, 1
0x00000001400059db:  jne        0x1400059d0
0x00000001400059dd:  lea        rcx, [rbp + 0x1c0]
0x00000001400059e4:  call       0x1400088c0
0x00000001400059e9:  nop        
0x00000001400059ea:  lea        rcx, [rbp + 0x168]
0x00000001400059f1:  call       0x1400080b0
0x00000001400059f6:  lea        rcx, [rbp + 0x148]
0x00000001400059fd:  call       0x1400088c0
0x0000000140005a02:  nop        
0x0000000140005a03:  mov        rdx, qword ptr [rbp + 0x18]
0x0000000140005a07:  cmp        rdx, 0xf
0x0000000140005a0b:  jbe        0x140005a4a
0x0000000140005a0d:  mov        rcx, qword ptr [rbp]
0x0000000140005a11:  lea        rax, [rdx + 1]
0x0000000140005a15:  cmp        rax, 0x1000
0x0000000140005a1b:  jb         0x140005a37
0x0000000140005a1d:  mov        r8, qword ptr [rcx - 8]
0x0000000140005a21:  sub        rcx, r8
0x0000000140005a24:  lea        rax, [rcx - 8]
0x0000000140005a28:  cmp        rax, 0x1f
0x0000000140005a2c:  ja         0x140007f23
0x0000000140005a32:  mov        rax, r12
0x0000000140005a35:  jmp        0x140005a3f
0x0000000140005a37:  mov        r8, rcx
0x0000000140005a3a:  mov        eax, 1
0x0000000140005a3f:  add        rdx, rax
0x0000000140005a42:  mov        rcx, r8
0x0000000140005a45:  call       0x14001ed10
0x0000000140005a4a:  mov        qword ptr [rbp + 0x10], rbx
0x0000000140005a4e:  mov        qword ptr [rbp + 0x18], 0xf
0x0000000140005a56:  mov        byte ptr [rbp], 0
0x0000000140005a5a:  mov        rdx, qword ptr [rbp + 0x78]
0x0000000140005a5e:  cmp        rdx, 0xf
0x0000000140005a62:  jbe        0x140005aa2
0x0000000140005a64:  mov        rcx, qword ptr [rbp + 0x60]
0x0000000140005a68:  lea        rax, [rdx + 1]
0x0000000140005a6c:  cmp        rax, 0x1000
0x0000000140005a72:  jb         0x140005a8e
0x0000000140005a74:  mov        r8, qword ptr [rcx - 8]
0x0000000140005a78:  sub        rcx, r8
0x0000000140005a7b:  lea        rax, [rcx - 8]
0x0000000140005a7f:  cmp        rax, 0x1f
0x0000000140005a83:  ja         0x140007f2a
0x0000000140005a89:  mov        rax, r12
0x0000000140005a8c:  jmp        0x140005a96
0x0000000140005a8e:  mov        r8, rcx
0x0000000140005a91:  mov        eax, 1
0x0000000140005a96:  add        rdx, rax
0x0000000140005a99:  mov        rcx, r8
0x0000000140005a9c:  call       0x14001ed10
0x0000000140005aa1:  nop        
0x0000000140005aa2:  mov        rdx, qword ptr [rbp + 0x58]
0x0000000140005aa6:  cmp        rdx, 0xf
0x0000000140005aaa:  jbe        0x140005ae9
0x0000000140005aac:  mov        rcx, qword ptr [rbp + 0x40]
0x0000000140005ab0:  lea        rax, [rdx + 1]
0x0000000140005ab4:  cmp        rax, 0x1000
0x0000000140005aba:  jb         0x140005ad6
0x0000000140005abc:  mov        r8, qword ptr [rcx - 8]
0x0000000140005ac0:  sub        rcx, r8
0x0000000140005ac3:  lea        rax, [rcx - 8]
0x0000000140005ac7:  cmp        rax, 0x1f
0x0000000140005acb:  ja         0x140007f31
0x0000000140005ad1:  mov        rax, r12
0x0000000140005ad4:  jmp        0x140005ade
0x0000000140005ad6:  mov        r8, rcx
0x0000000140005ad9:  mov        eax, 1
0x0000000140005ade:  add        rdx, rax
0x0000000140005ae1:  mov        rcx, r8
0x0000000140005ae4:  call       0x14001ed10
0x0000000140005ae9:  mov        eax, dword ptr [rbp - 0x78]
0x0000000140005aec:  inc        eax
0x0000000140005aee:  mov        dword ptr [rbp - 0x78], eax
0x0000000140005af1:  cmp        eax, 2
0x0000000140005af4:  jge        0x140005ed3
0x0000000140005afa:  mov        byte ptr [rsp + 0x41], 1
0x0000000140005aff:  mov        r14, qword ptr [rbp + 0xb8]
0x0000000140005b06:  mov        qword ptr [rbp - 0x60], r14
0x0000000140005b0a:  mov        rax, qword ptr [rbp + 0xb0]
0x0000000140005b11:  mov        qword ptr [rbp - 0x58], rax
0x0000000140005b15:  mov        r13d, 0x28
0x0000000140005b1b:  jmp        0x140004f80
0x0000000140005b20:  mov        rcx, qword ptr [rbp - 0x10]
0x0000000140005b24:  lea        rax, [rbp - 0x20]
0x0000000140005b28:  cmp        qword ptr [rbp - 8], 0xf
0x0000000140005b2d:  cmova      rax, qword ptr [rbp - 0x20]
0x0000000140005b32:  test       rcx, rcx
0x0000000140005b35:  je         0x140005b4d
0x0000000140005b37:  nop        word ptr [rax + rax]
0x0000000140005b40:  mov        byte ptr [rax], 0
0x0000000140005b43:  lea        rax, [rax + 1]
0x0000000140005b47:  sub        rcx, 1
0x0000000140005b4b:  jne        0x140005b40
0x0000000140005b4d:  lea        rax, [rbp + 0x1f0]
0x0000000140005b54:  nop        dword ptr [rax]
0x0000000140005b58:  nop        dword ptr [rax + rax]
0x0000000140005b60:  mov        byte ptr [rax], 0
0x0000000140005b63:  lea        rax, [rax + 1]
0x0000000140005b67:  sub        r15, 1
0x0000000140005b6b:  jne        0x140005b60
0x0000000140005b6d:  mov        rdi, rbx
0x0000000140005b70:  movabs     r15, 0x6619029596ec2ab
0x0000000140005b7a:  lea        r14, [rip + 0x3604c7]
0x0000000140005b81:  movzx      eax, byte ptr [rsi + rdi + 0x4e7b8]
0x0000000140005b89:  mov        byte ptr [rsp + 0x40], al
0x0000000140005b8d:  mov        r8, rdi
0x0000000140005b90:  mov        rdx, r15
0x0000000140005b93:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005b98:  call       0x140001f80
0x0000000140005b9d:  mov        byte ptr [r14 + rdi], al
0x0000000140005ba1:  inc        rdi
0x0000000140005ba4:  cmp        rdi, 0xf
0x0000000140005ba8:  jb         0x140005b81
0x0000000140005baa:  mov        rcx, r14
0x0000000140005bad:  call       0x14003f010
0x0000000140005bb2:  mov        r8, rax
0x0000000140005bb5:  mov        rdx, r14
0x0000000140005bb8:  lea        rdi, [rip + 0x35e131]
0x0000000140005bbf:  mov        rcx, rdi
0x0000000140005bc2:  call       0x140009070
0x0000000140005bc7:  mov        rax, qword ptr [rbp + 0x158]
0x0000000140005bce:  cmp        rax, 0x80
0x0000000140005bd4:  jbe        0x140005c44
0x0000000140005bd6:  lea        rdx, [rbp + 0x148]
0x0000000140005bdd:  cmp        qword ptr [rbp + 0x160], 0xf
0x0000000140005be5:  cmova      rdx, qword ptr [rbp + 0x148]
0x0000000140005bed:  mov        r8d, 0x80
0x0000000140005bf3:  mov        rcx, rdi
0x0000000140005bf6:  call       0x140008830
0x0000000140005bfb:  mov        r14, rbx
0x0000000140005bfe:  movabs     r13, 0x56b3ea8b37abdc33
0x0000000140005c08:  lea        r15, [rip + 0x3602d5]
0x0000000140005c0f:  nop        
0x0000000140005c10:  movzx      eax, byte ptr [rsi + r14 + 0x4e70c]
0x0000000140005c19:  mov        byte ptr [rsp + 0x40], al
0x0000000140005c1d:  mov        r8, r14
0x0000000140005c20:  mov        rdx, r13
0x0000000140005c23:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005c28:  call       0x140001f80
0x0000000140005c2d:  mov        byte ptr [r15 + r14], al
0x0000000140005c31:  inc        r14
0x0000000140005c34:  cmp        r14, 4
0x0000000140005c38:  jb         0x140005c10
0x0000000140005c3a:  mov        rcx, r15
0x0000000140005c3d:  call       0x14003f010
0x0000000140005c42:  jmp        0x140005c5b
0x0000000140005c44:  lea        r15, [rbp + 0x148]
0x0000000140005c4b:  cmp        qword ptr [rbp + 0x160], 0xf
0x0000000140005c53:  cmova      r15, qword ptr [rbp + 0x148]
0x0000000140005c5b:  mov        r8, rax
0x0000000140005c5e:  mov        rdx, r15
0x0000000140005c61:  mov        rcx, rdi
0x0000000140005c64:  call       0x140008830
0x0000000140005c69:  nop        
0x0000000140005c6a:  lea        rcx, [rbp + 0x1c0]
0x0000000140005c71:  call       0x1400088c0
0x0000000140005c76:  nop        
0x0000000140005c77:  lea        rcx, [rbp + 0x168]
0x0000000140005c7e:  call       0x1400080b0
0x0000000140005c83:  lea        rcx, [rbp + 0x148]
0x0000000140005c8a:  call       0x1400088c0
0x0000000140005c8f:  nop        
0x0000000140005c90:  mov        rdx, qword ptr [rbp + 0x18]
0x0000000140005c94:  cmp        rdx, 0xf
0x0000000140005c98:  jbe        0x140005cd7
0x0000000140005c9a:  mov        rcx, qword ptr [rbp]
0x0000000140005c9e:  lea        rax, [rdx + 1]
0x0000000140005ca2:  cmp        rax, 0x1000
0x0000000140005ca8:  jb         0x140005cc4
0x0000000140005caa:  mov        r8, qword ptr [rcx - 8]
0x0000000140005cae:  sub        rcx, r8
0x0000000140005cb1:  lea        rax, [rcx - 8]
0x0000000140005cb5:  cmp        rax, 0x1f
0x0000000140005cb9:  ja         0x140007f23
0x0000000140005cbf:  mov        rax, r12
0x0000000140005cc2:  jmp        0x140005ccc
0x0000000140005cc4:  mov        r8, rcx
0x0000000140005cc7:  mov        eax, 1
0x0000000140005ccc:  add        rdx, rax
0x0000000140005ccf:  mov        rcx, r8
0x0000000140005cd2:  call       0x14001ed10
0x0000000140005cd7:  mov        qword ptr [rbp + 0x10], rbx
0x0000000140005cdb:  mov        qword ptr [rbp + 0x18], 0xf
0x0000000140005ce3:  mov        byte ptr [rbp], 0
0x0000000140005ce7:  mov        rdx, qword ptr [rbp + 0x78]
0x0000000140005ceb:  cmp        rdx, 0xf
0x0000000140005cef:  jbe        0x140007cff
0x0000000140005cf5:  mov        rcx, qword ptr [rbp + 0x60]
0x0000000140005cf9:  lea        rax, [rdx + 1]
0x0000000140005cfd:  cmp        rax, 0x1000
0x0000000140005d03:  jb         0x140007ceb
0x0000000140005d09:  mov        r8, qword ptr [rcx - 8]
0x0000000140005d0d:  sub        rcx, r8
0x0000000140005d10:  lea        rax, [rcx - 8]
0x0000000140005d14:  cmp        rax, 0x1f
0x0000000140005d18:  ja         0x140007f2a
0x0000000140005d1e:  mov        rax, r12
0x0000000140005d21:  jmp        0x140007cf3
0x0000000140005d26:  mov        rdx, qword ptr [rbp + 0x98]
0x0000000140005d2d:  cmp        rdx, 0xf
0x0000000140005d31:  jbe        0x140005d73
0x0000000140005d33:  mov        rcx, qword ptr [rbp + 0x80]
0x0000000140005d3a:  lea        rax, [rdx + 1]
0x0000000140005d3e:  cmp        rax, 0x1000
0x0000000140005d44:  jb         0x140005d60
0x0000000140005d46:  mov        r8, qword ptr [rcx - 8]
0x0000000140005d4a:  sub        rcx, r8
0x0000000140005d4d:  lea        rax, [rcx - 8]
0x0000000140005d51:  cmp        rax, 0x1f
0x0000000140005d55:  ja         0x140007ed1
0x0000000140005d5b:  mov        rax, r12
0x0000000140005d5e:  jmp        0x140005d68
0x0000000140005d60:  mov        r8, rcx
0x0000000140005d63:  mov        eax, 1
0x0000000140005d68:  add        rdx, rax
0x0000000140005d6b:  mov        rcx, r8
0x0000000140005d6e:  call       0x14001ed10
0x0000000140005d73:  mov        rax, qword ptr [rbp + 0x148]
0x0000000140005d7a:  mov        qword ptr [rbp + 0x80], rax
0x0000000140005d81:  mov        rax, qword ptr [rbp + 0x150]
0x0000000140005d88:  mov        qword ptr [rbp + 0x88], rax
0x0000000140005d8f:  mov        rax, qword ptr [rbp + 0x158]
0x0000000140005d96:  mov        qword ptr [rbp + 0x90], rax
0x0000000140005d9d:  mov        rax, qword ptr [rbp + 0x160]
0x0000000140005da4:  mov        qword ptr [rbp + 0x98], rax
0x0000000140005dab:  mov        qword ptr [rbp + 0x158], rbx
0x0000000140005db2:  mov        qword ptr [rbp + 0x160], 0xf
0x0000000140005dbd:  mov        byte ptr [rbp + 0x148], 0
0x0000000140005dc4:  lea        rcx, [rbp + 0x168]
0x0000000140005dcb:  call       0x1400080b0
0x0000000140005dd0:  lea        rcx, [rbp + 0x148]
0x0000000140005dd7:  call       0x1400088c0
0x0000000140005ddc:  nop        
0x0000000140005ddd:  mov        rdx, qword ptr [rbp + 0x18]
0x0000000140005de1:  cmp        rdx, 0xf
0x0000000140005de5:  jbe        0x140005e24
0x0000000140005de7:  mov        rcx, qword ptr [rbp]
0x0000000140005deb:  lea        rax, [rdx + 1]
0x0000000140005def:  cmp        rax, 0x1000
0x0000000140005df5:  jb         0x140005e11
0x0000000140005df7:  mov        r8, qword ptr [rcx - 8]
0x0000000140005dfb:  sub        rcx, r8
0x0000000140005dfe:  lea        rax, [rcx - 8]
0x0000000140005e02:  cmp        rax, 0x1f
0x0000000140005e06:  ja         0x140007f23
0x0000000140005e0c:  mov        rax, r12
0x0000000140005e0f:  jmp        0x140005e19
0x0000000140005e11:  mov        r8, rcx
0x0000000140005e14:  mov        eax, 1
0x0000000140005e19:  add        rdx, rax
0x0000000140005e1c:  mov        rcx, r8
0x0000000140005e1f:  call       0x14001ed10
0x0000000140005e24:  mov        qword ptr [rbp + 0x10], rbx
0x0000000140005e28:  mov        qword ptr [rbp + 0x18], 0xf
0x0000000140005e30:  mov        byte ptr [rbp], 0
0x0000000140005e34:  mov        rdx, qword ptr [rbp + 0x78]
0x0000000140005e38:  cmp        rdx, 0xf
0x0000000140005e3c:  jbe        0x140005e7c
0x0000000140005e3e:  mov        rcx, qword ptr [rbp + 0x60]
0x0000000140005e42:  lea        rax, [rdx + 1]
0x0000000140005e46:  cmp        rax, 0x1000
0x0000000140005e4c:  jb         0x140005e68
0x0000000140005e4e:  mov        r8, qword ptr [rcx - 8]
0x0000000140005e52:  sub        rcx, r8
0x0000000140005e55:  lea        rax, [rcx - 8]
0x0000000140005e59:  cmp        rax, 0x1f
0x0000000140005e5d:  ja         0x140007f2a
0x0000000140005e63:  mov        rax, r12
0x0000000140005e66:  jmp        0x140005e70
0x0000000140005e68:  mov        r8, rcx
0x0000000140005e6b:  mov        eax, 1
0x0000000140005e70:  add        rdx, rax
0x0000000140005e73:  mov        rcx, r8
0x0000000140005e76:  call       0x14001ed10
0x0000000140005e7b:  nop        
0x0000000140005e7c:  mov        rdx, qword ptr [rbp + 0x58]
0x0000000140005e80:  cmp        rdx, 0xf
0x0000000140005e84:  jbe        0x140005ec3
0x0000000140005e86:  mov        rcx, qword ptr [rbp + 0x40]
0x0000000140005e8a:  lea        rax, [rdx + 1]
0x0000000140005e8e:  cmp        rax, 0x1000
0x0000000140005e94:  jb         0x140005eb0
0x0000000140005e96:  mov        r8, qword ptr [rcx - 8]
0x0000000140005e9a:  sub        rcx, r8
0x0000000140005e9d:  lea        rax, [rcx - 8]
0x0000000140005ea1:  cmp        rax, 0x1f
0x0000000140005ea5:  ja         0x140007f31
0x0000000140005eab:  mov        rax, r12
0x0000000140005eae:  jmp        0x140005eb8
0x0000000140005eb0:  mov        r8, rcx
0x0000000140005eb3:  mov        eax, 1
0x0000000140005eb8:  add        rdx, rax
0x0000000140005ebb:  mov        rcx, r8
0x0000000140005ebe:  call       0x14001ed10
0x0000000140005ec3:  mov        qword ptr [rbp + 0x50], rbx
0x0000000140005ec7:  mov        qword ptr [rbp + 0x58], 0xf
0x0000000140005ecf:  mov        byte ptr [rbp + 0x40], 0
0x0000000140005ed3:  mov        rcx, qword ptr [rbp - 0x10]
0x0000000140005ed7:  lea        rax, [rbp - 0x20]
0x0000000140005edb:  cmp        qword ptr [rbp - 8], 0xf
0x0000000140005ee0:  cmova      rax, qword ptr [rbp - 0x20]
0x0000000140005ee5:  test       rcx, rcx
0x0000000140005ee8:  je         0x140005efd
0x0000000140005eea:  nop        word ptr [rax + rax]
0x0000000140005ef0:  mov        byte ptr [rax], 0
0x0000000140005ef3:  lea        rax, [rax + 1]
0x0000000140005ef7:  sub        rcx, 1
0x0000000140005efb:  jne        0x140005ef0
0x0000000140005efd:  mov        rdi, rbx
0x0000000140005f00:  movabs     r13, 0x85b7401a2f64db10
0x0000000140005f0a:  lea        r12, [rip + 0x35ffef]
0x0000000140005f11:  movzx      eax, byte ptr [rsi + rdi + 0x4e920]
0x0000000140005f19:  mov        byte ptr [rsp + 0x40], al
0x0000000140005f1d:  mov        r8, rdi
0x0000000140005f20:  mov        rdx, r13
0x0000000140005f23:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005f28:  call       0x140001f80
0x0000000140005f2d:  mov        byte ptr [r12 + rdi], al
0x0000000140005f31:  inc        rdi
0x0000000140005f34:  cmp        rdi, 0xb
0x0000000140005f38:  jb         0x140005f11
0x0000000140005f3a:  mov        r8, r12
0x0000000140005f3d:  lea        rdx, [rbp + 0x80]
0x0000000140005f44:  lea        rcx, [rbp + 0x1a0]
0x0000000140005f4b:  call       0x140003440
0x0000000140005f50:  nop        
0x0000000140005f51:  mov        rdi, rbx
0x0000000140005f54:  movabs     r13, 0x67d333aecb8242c4
0x0000000140005f5e:  lea        r12, [rip + 0x35fe73]
0x0000000140005f65:  nop        word ptr [rax + rax]
0x0000000140005f70:  movzx      eax, byte ptr [rsi + rdi + 0x4eae0]
0x0000000140005f78:  mov        byte ptr [rsp + 0x40], al
0x0000000140005f7c:  mov        r8, rdi
0x0000000140005f7f:  mov        rdx, r13
0x0000000140005f82:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005f87:  call       0x140001f80
0x0000000140005f8c:  mov        byte ptr [r12 + rdi], al
0x0000000140005f90:  inc        rdi
0x0000000140005f93:  cmp        rdi, 8
0x0000000140005f97:  jb         0x140005f70
0x0000000140005f99:  mov        r8, r12
0x0000000140005f9c:  lea        rdx, [rbp + 0x80]
0x0000000140005fa3:  lea        rcx, [rbp + 0x40]
0x0000000140005fa7:  call       0x140003440
0x0000000140005fac:  nop        
0x0000000140005fad:  mov        rdi, rbx
0x0000000140005fb0:  movabs     r12, 0xe01a9e48d7ce20e5
0x0000000140005fba:  lea        r13, [rip + 0x35ff83]
0x0000000140005fc1:  movzx      eax, byte ptr [rsi + rdi + 0x4e6e8]
0x0000000140005fc9:  mov        byte ptr [rsp + 0x40], al
0x0000000140005fcd:  mov        r8, rdi
0x0000000140005fd0:  mov        rdx, r12
0x0000000140005fd3:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140005fd8:  call       0x140001f80
0x0000000140005fdd:  mov        byte ptr [rdi + r13], al
0x0000000140005fe1:  inc        rdi
0x0000000140005fe4:  cmp        rdi, 6
0x0000000140005fe8:  jb         0x140005fc1
0x0000000140005fea:  mov        rdx, r14
0x0000000140005fed:  lea        rcx, [rbp + 0x120]
0x0000000140005ff4:  call       0x140001c20
0x0000000140005ff9:  mov        qword ptr [rbp - 0x50], rax
0x0000000140005ffd:  mov        r13, qword ptr [rbp + 0xf0]
0x0000000140006004:  movabs     rdx, 0x7fffffffffffffff
0x000000014000600e:  mov        rcx, rdx
0x0000000140006011:  sub        rcx, r13
0x0000000140006014:  cmp        rcx, 1
0x0000000140006018:  jb         0x140007ed8
0x000000014000601e:  lea        r12, [rbp + 0xe0]
0x0000000140006025:  cmp        qword ptr [rbp + 0xf8], 0xf
0x000000014000602d:  cmova      r12, qword ptr [rbp + 0xe0]
0x0000000140006035:  xorps      xmm0, xmm0
0x0000000140006038:  movups     xmmword ptr [rbp + 0xc0], xmm0
0x000000014000603f:  mov        qword ptr [rbp + 0xd0], rbx
0x0000000140006046:  mov        qword ptr [rbp + 0xd8], rbx
0x000000014000604d:  lea        r14, [r13 + 1]
0x0000000140006051:  cmp        r14, 0xf
0x0000000140006055:  jbe        0x1400060f5
0x000000014000605b:  mov        rax, r14
0x000000014000605e:  or         rax, 0xf
0x0000000140006062:  cmp        rax, rdx
0x0000000140006065:  jbe        0x140006073
0x0000000140006067:  movabs     rax, 0x8000000000000027
0x0000000140006071:  jmp        0x1400060b6
0x0000000140006073:  mov        rdx, rax
0x0000000140006076:  cmp        rax, 0x16
0x000000014000607a:  mov        eax, 0x16
0x000000014000607f:  cmovb      rdx, rax
0x0000000140006083:  mov        qword ptr [rbp - 0x70], rdx
0x0000000140006087:  lea        rcx, [rdx + 1]
0x000000014000608b:  test       rcx, rcx
0x000000014000608e:  jne        0x14000609c
0x0000000140006090:  mov        rdi, rbx
0x0000000140006093:  mov        qword ptr [rbp + 0xc0], rbx
0x000000014000609a:  jmp        0x140006101
0x000000014000609c:  cmp        rcx, 0x1000
0x00000001400060a3:  jb         0x1400060e0
0x00000001400060a5:  lea        rax, [rdx + 0x28]
0x00000001400060a9:  cmp        rax, rcx
0x00000001400060ac:  jbe        0x140007ede
0x00000001400060b2:  mov        qword ptr [rbp - 0x70], rdx
0x00000001400060b6:  mov        rcx, rax
0x00000001400060b9:  call       0x14001ea30
0x00000001400060be:  test       rax, rax
0x00000001400060c1:  je         0x140007ee4
0x00000001400060c7:  lea        rdi, [rax + 0x27]
0x00000001400060cb:  and        rdi, 0xffffffffffffffe0
0x00000001400060cf:  mov        qword ptr [rdi - 8], rax
0x00000001400060d3:  mov        rdx, qword ptr [rbp - 0x70]
0x00000001400060d7:  mov        qword ptr [rbp + 0xc0], rdi
0x00000001400060de:  jmp        0x140006101
0x00000001400060e0:  call       0x14001ea30
0x00000001400060e5:  mov        rdi, rax
0x00000001400060e8:  mov        rdx, qword ptr [rbp - 0x70]
0x00000001400060ec:  mov        qword ptr [rbp + 0xc0], rax
0x00000001400060f3:  jmp        0x140006101
0x00000001400060f5:  mov        edx, 0xf
0x00000001400060fa:  lea        rdi, [rbp + 0xc0]
0x0000000140006101:  mov        qword ptr [rbp + 0xd0], r14
0x0000000140006108:  mov        qword ptr [rbp + 0xd8], rdx
0x000000014000610f:  mov        r8, r13
0x0000000140006112:  mov        rdx, r12
0x0000000140006115:  mov        rcx, rdi
0x0000000140006118:  call       0x14003e440
0x000000014000611d:  mov        byte ptr [rdi + r13], 0x7c
0x0000000140006122:  mov        byte ptr [rdi + r14], 0
0x0000000140006127:  mov        r9, qword ptr [rbp - 0x50]
0x000000014000612b:  lea        r8, [rbp + 0xc0]
0x0000000140006132:  lea        rcx, [rbp + 0x180]
0x0000000140006139:  call       0x140008930
0x000000014000613e:  nop        
0x000000014000613f:  mov        r8d, 1
0x0000000140006145:  lea        rdx, [rip + 0x48514]
0x000000014000614c:  lea        rcx, [rbp + 0x180]
0x0000000140006153:  call       0x140008830
0x0000000140006158:  xorps      xmm0, xmm0
0x000000014000615b:  movups     xmmword ptr [rbp + 0x100], xmm0
0x0000000140006162:  mov        qword ptr [rbp + 0x110], rbx
0x0000000140006169:  mov        qword ptr [rbp + 0x118], rbx
0x0000000140006170:  movups     xmm0, xmmword ptr [rax]
0x0000000140006173:  movups     xmmword ptr [rbp + 0x100], xmm0
0x000000014000617a:  movups     xmm1, xmmword ptr [rax + 0x10]
0x000000014000617e:  movups     xmmword ptr [rbp + 0x110], xmm1
0x0000000140006185:  mov        byte ptr [rax], 0
0x0000000140006188:  mov        qword ptr [rax + 0x10], rbx
0x000000014000618c:  mov        qword ptr [rax + 0x18], 0xf
0x0000000140006194:  lea        rdx, [rbp + 0xa0]
0x000000014000619b:  cmp        qword ptr [rbp + 0xb8], 0xf
0x00000001400061a3:  cmova      rdx, qword ptr [rbp + 0xa0]
0x00000001400061ab:  mov        r8, qword ptr [rbp + 0xb0]
0x00000001400061b2:  lea        rcx, [rbp + 0x100]
0x00000001400061b9:  call       0x140008830
0x00000001400061be:  xorps      xmm0, xmm0
0x00000001400061c1:  movups     xmmword ptr [rbp + 0x1c0], xmm0
0x00000001400061c8:  mov        qword ptr [rbp + 0x1d0], rbx
0x00000001400061cf:  mov        qword ptr [rbp + 0x1d8], rbx
0x00000001400061d6:  movups     xmm0, xmmword ptr [rax]
0x00000001400061d9:  movups     xmmword ptr [rbp + 0x1c0], xmm0
0x00000001400061e0:  movups     xmm1, xmmword ptr [rax + 0x10]
0x00000001400061e4:  movups     xmmword ptr [rbp + 0x1d0], xmm1
0x00000001400061eb:  mov        byte ptr [rax], 0
0x00000001400061ee:  mov        qword ptr [rax + 0x10], rbx
0x00000001400061f2:  mov        qword ptr [rax + 0x18], 0xf
0x00000001400061fa:  lea        rcx, [rip + 0x35fd43]
0x0000000140006201:  call       0x14003f010
0x0000000140006206:  mov        r8, rax
0x0000000140006209:  lea        rdx, [rip + 0x35fd34]
0x0000000140006210:  lea        rcx, [rbp + 0x1c0]
0x0000000140006217:  call       0x140008830
0x000000014000621c:  xorps      xmm0, xmm0
0x000000014000621f:  movups     xmmword ptr [rbp + 0x20], xmm0
0x0000000140006223:  mov        qword ptr [rbp + 0x30], rbx
0x0000000140006227:  mov        qword ptr [rbp + 0x38], rbx
0x000000014000622b:  movups     xmm0, xmmword ptr [rax]
0x000000014000622e:  movups     xmmword ptr [rbp + 0x20], xmm0
0x0000000140006232:  movups     xmm1, xmmword ptr [rax + 0x10]
0x0000000140006236:  movups     xmmword ptr [rbp + 0x30], xmm1
0x000000014000623a:  mov        byte ptr [rax], 0
0x000000014000623d:  mov        qword ptr [rax + 0x10], rbx
0x0000000140006241:  mov        qword ptr [rax + 0x18], 0xf
0x0000000140006249:  lea        rcx, [rbp + 0x1c0]
0x0000000140006250:  call       0x1400088c0
0x0000000140006255:  nop        
0x0000000140006256:  lea        rcx, [rbp + 0x100]
0x000000014000625d:  call       0x1400088c0
0x0000000140006262:  nop        
0x0000000140006263:  lea        rcx, [rbp + 0x180]
0x000000014000626a:  call       0x1400088c0
0x000000014000626f:  nop        
0x0000000140006270:  lea        rcx, [rbp + 0xc0]
0x0000000140006277:  call       0x1400088c0
0x000000014000627c:  nop        
0x000000014000627d:  lea        rcx, [rbp + 0x120]
0x0000000140006284:  call       0x1400088c0
0x0000000140006289:  xorps      xmm0, xmm0
0x000000014000628c:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x0000000140006292:  mov        qword ptr [rsp + 0x58], rbx
0x0000000140006297:  lea        r8, [rbp + 0x20]
0x000000014000629b:  cmp        qword ptr [rbp + 0x38], 0xf
0x00000001400062a0:  cmova      r8, qword ptr [rbp + 0x20]
0x00000001400062a5:  lea        rax, [rsp + 0x48]
0x00000001400062aa:  mov        qword ptr [rsp + 0x20], rax
0x00000001400062af:  mov        r9, qword ptr [rbp + 0x30]
0x00000001400062b3:  lea        rdx, [rbp + 0x40]
0x00000001400062b7:  lea        rcx, [rbp + 0x1f0]
0x00000001400062be:  call       0x14000c150
0x00000001400062c3:  test       al, al
0x00000001400062c5:  jne        0x140006339
0x00000001400062c7:  lea        rax, [rbp + 0x1f0]
0x00000001400062ce:  nop        
0x00000001400062d0:  mov        byte ptr [rax], 0
0x00000001400062d3:  lea        rax, [rax + 1]
0x00000001400062d7:  sub        r15, 1
0x00000001400062db:  jne        0x1400062d0
0x00000001400062dd:  mov        rdi, rbx
0x00000001400062e0:  movabs     r15, 0x7437390277da6d91
0x00000001400062ea:  lea        r14, [rip + 0x35fa9f]
0x00000001400062f1:  movzx      eax, byte ptr [rsi + rdi + 0x4ea98]
0x00000001400062f9:  mov        byte ptr [rsp + 0x40], al
0x00000001400062fd:  mov        r8, rdi
0x0000000140006300:  mov        rdx, r15
0x0000000140006303:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006308:  call       0x140001f80
0x000000014000630d:  mov        byte ptr [r14 + rdi], al
0x0000000140006311:  inc        rdi
0x0000000140006314:  cmp        rdi, 0x18
0x0000000140006318:  jb         0x1400062f1
0x000000014000631a:  mov        rcx, r14
0x000000014000631d:  call       0x14003f010
0x0000000140006322:  mov        r8, rax
0x0000000140006325:  mov        rdx, r14
0x0000000140006328:  lea        rcx, [rip + 0x35d9c1]
0x000000014000632f:  call       0x140009070
0x0000000140006334:  jmp        0x140007905
0x0000000140006339:  mov        rax, r15
0x000000014000633c:  lea        rcx, [rbp + 0x1f0]
0x0000000140006343:  mov        byte ptr [rcx], 0
0x0000000140006346:  lea        rcx, [rcx + 1]
0x000000014000634a:  sub        rax, 1
0x000000014000634e:  jne        0x140006343
0x0000000140006350:  xorps      xmm0, xmm0
0x0000000140006353:  movups     xmmword ptr [rbp - 0x40], xmm0
0x0000000140006357:  mov        qword ptr [rbp - 0x30], rbx
0x000000014000635b:  mov        qword ptr [rbp - 0x28], rbx
0x000000014000635f:  mov        r8, qword ptr [rsp + 0x50]
0x0000000140006364:  mov        rdx, qword ptr [rsp + 0x48]
0x0000000140006369:  sub        r8, rdx
0x000000014000636c:  lea        rcx, [rbp - 0x40]
0x0000000140006370:  call       0x140008730
0x0000000140006375:  nop        
0x0000000140006376:  mov        rax, qword ptr [rsp + 0x50]
0x000000014000637b:  mov        rcx, qword ptr [rsp + 0x48]
0x0000000140006380:  sub        rax, rcx
0x0000000140006383:  je         0x14000639d
0x0000000140006385:  nop        word ptr [rax + rax]
0x0000000140006390:  mov        byte ptr [rcx], 0
0x0000000140006393:  lea        rcx, [rcx + 1]
0x0000000140006397:  sub        rax, 1
0x000000014000639b:  jne        0x140006390
0x000000014000639d:  lea        rdx, [rip + 0x482c0]
0x00000001400063a4:  lea        rcx, [rbp - 0x40]
0x00000001400063a8:  call       0x140003830
0x00000001400063ad:  mov        rdi, rbx
0x00000001400063b0:  test       al, al
0x00000001400063b2:  jne        0x140006902
0x00000001400063b8:  movabs     r15, 0x45f3a91d1d173a87
0x00000001400063c2:  lea        r14, [rip + 0x35fc9f]
0x00000001400063c9:  nop        dword ptr [rax]
0x00000001400063d0:  movzx      eax, byte ptr [rsi + rdi + 0x4eb08]
0x00000001400063d8:  mov        byte ptr [rsp + 0x40], al
0x00000001400063dc:  mov        r8, rdi
0x00000001400063df:  mov        rdx, r15
0x00000001400063e2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400063e7:  call       0x140001f80
0x00000001400063ec:  mov        byte ptr [r14 + rdi], al
0x00000001400063f0:  inc        rdi
0x00000001400063f3:  cmp        rdi, 5
0x00000001400063f7:  jb         0x1400063d0
0x00000001400063f9:  mov        r8, r14
0x00000001400063fc:  lea        rdx, [rbp - 0x40]
0x0000000140006400:  lea        rcx, [rbp + 0x60]
0x0000000140006404:  call       0x140003440
0x0000000140006409:  nop        
0x000000014000640a:  mov        rdi, rbx
0x000000014000640d:  movabs     r15, 0xa4d069a6b0af9151
0x0000000140006417:  lea        r14, [rip + 0x35fcda]
0x000000014000641e:  nop        
0x0000000140006420:  movzx      eax, byte ptr [rsi + rdi + 0x4e8f4]
0x0000000140006428:  mov        byte ptr [rsp + 0x40], al
0x000000014000642c:  mov        r8, rdi
0x000000014000642f:  mov        rdx, r15
0x0000000140006432:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006437:  call       0x140001f80
0x000000014000643c:  mov        byte ptr [r14 + rdi], al
0x0000000140006440:  inc        rdi
0x0000000140006443:  cmp        rdi, 6
0x0000000140006447:  jb         0x140006420
0x0000000140006449:  mov        r8, r14
0x000000014000644c:  lea        rdx, [rbp - 0x40]
0x0000000140006450:  lea        rcx, [rbp + 0x120]
0x0000000140006457:  call       0x140003440
0x000000014000645c:  mov        r14, rax
0x000000014000645f:  lea        rdi, [rip + 0x35d88a]
0x0000000140006466:  cmp        rdi, rax
0x0000000140006469:  je         0x1400064fc
0x000000014000646f:  mov        rdx, qword ptr [rip + 0x35d892]
0x0000000140006476:  cmp        rdx, 0xf
0x000000014000647a:  jbe        0x1400064bc
0x000000014000647c:  mov        rax, qword ptr [rip + 0x35d86d]
0x0000000140006483:  lea        rcx, [rdx + 1]
0x0000000140006487:  cmp        rcx, 0x1000
0x000000014000648e:  jb         0x1400064ac
0x0000000140006490:  mov        rcx, qword ptr [rax - 8]
0x0000000140006494:  sub        rax, rcx
0x0000000140006497:  add        rax, -8
0x000000014000649b:  cmp        rax, 0x1f
0x000000014000649f:  ja         0x140007eeb
0x00000001400064a5:  mov        eax, 0x28
0x00000001400064aa:  jmp        0x1400064b4
0x00000001400064ac:  mov        rcx, rax
0x00000001400064af:  mov        eax, 1
0x00000001400064b4:  add        rdx, rax
0x00000001400064b7:  call       0x14001ed10
0x00000001400064bc:  mov        qword ptr [rip + 0x35d83d], rbx
0x00000001400064c3:  mov        qword ptr [rip + 0x35d83a], 0xf
0x00000001400064ce:  mov        byte ptr [rip + 0x35d81b], 0
0x00000001400064d5:  movups     xmm0, xmmword ptr [r14]
0x00000001400064d9:  movups     xmmword ptr [rip + 0x35d810], xmm0
0x00000001400064e0:  movups     xmm1, xmmword ptr [r14 + 0x10]
0x00000001400064e5:  movups     xmmword ptr [rip + 0x35d814], xmm1
0x00000001400064ec:  mov        qword ptr [r14 + 0x10], rbx
0x00000001400064f0:  mov        qword ptr [r14 + 0x18], 0xf
0x00000001400064f8:  mov        byte ptr [r14], 0
0x00000001400064fc:  lea        rcx, [rbp + 0x120]
0x0000000140006503:  call       0x1400088c0
0x0000000140006508:  mov        rdi, rbx
0x000000014000650b:  movabs     r14, 0x98999af4c92d93b8
0x0000000140006515:  lea        r13, [rip + 0x35f9d4]
0x000000014000651c:  nop        dword ptr [rax]
0x0000000140006520:  movzx      eax, byte ptr [rsi + rdi + 0x4e8d8]
0x0000000140006528:  mov        byte ptr [rsp + 0x40], al
0x000000014000652c:  mov        r8, rdi
0x000000014000652f:  mov        rdx, r14
0x0000000140006532:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006537:  call       0x140001f80
0x000000014000653c:  mov        byte ptr [rdi + r13], al
0x0000000140006540:  inc        rdi
0x0000000140006543:  cmp        rdi, 0xe
0x0000000140006547:  jb         0x140006520
0x0000000140006549:  mov        rcx, r13
0x000000014000654c:  call       0x14003f010
0x0000000140006551:  mov        r14, qword ptr [rbp + 0x70]
0x0000000140006555:  mov        r15, qword ptr [rbp + 0x78]
0x0000000140006559:  lea        rcx, [rbp + 0x60]
0x000000014000655d:  mov        r12, qword ptr [rbp + 0x60]
0x0000000140006561:  cmp        r15, 0xf
0x0000000140006565:  cmova      rcx, r12
0x0000000140006569:  cmp        r14, rax
0x000000014000656c:  jne        0x14000658a
0x000000014000656e:  test       r14, r14
0x0000000140006571:  je         0x140006582
0x0000000140006573:  mov        r8, r14
0x0000000140006576:  mov        rdx, r13
0x0000000140006579:  call       0x14003eae0
0x000000014000657e:  test       eax, eax
0x0000000140006580:  jne        0x14000658a
0x0000000140006582:  mov        dil, 3
0x0000000140006585:  jmp        0x1400067bb
0x000000014000658a:  mov        rdi, rbx
0x000000014000658d:  movabs     r14, 0x7b2965a87496791c
0x0000000140006597:  lea        r13, [rip + 0x35fa1a]
0x000000014000659e:  nop        
0x00000001400065a0:  movzx      eax, byte ptr [rsi + rdi + 0x4eb78]
0x00000001400065a8:  mov        byte ptr [rsp + 0x40], al
0x00000001400065ac:  mov        r8, rdi
0x00000001400065af:  mov        rdx, r14
0x00000001400065b2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400065b7:  call       0x140001f80
0x00000001400065bc:  mov        byte ptr [rdi + r13], al
0x00000001400065c0:  inc        rdi
0x00000001400065c3:  cmp        rdi, 0x11
0x00000001400065c7:  jb         0x1400065a0
0x00000001400065c9:  mov        rcx, r13
0x00000001400065cc:  call       0x14003f010
0x00000001400065d1:  lea        rcx, [rbp + 0x60]
0x00000001400065d5:  cmp        r15, 0xf
0x00000001400065d9:  cmova      rcx, r12
0x00000001400065dd:  mov        r14, qword ptr [rbp + 0x70]
0x00000001400065e1:  cmp        r14, rax
0x00000001400065e4:  jne        0x140006602
0x00000001400065e6:  test       r14, r14
0x00000001400065e9:  je         0x1400065fa
0x00000001400065eb:  mov        r8, r14
0x00000001400065ee:  mov        rdx, r13
0x00000001400065f1:  call       0x14003eae0
0x00000001400065f6:  test       eax, eax
0x00000001400065f8:  jne        0x140006602
0x00000001400065fa:  mov        dil, 4
0x00000001400065fd:  jmp        0x1400067bb
0x0000000140006602:  mov        rdi, rbx
0x0000000140006605:  movabs     r14, 0x5a7936011108d0d0
0x000000014000660f:  lea        r13, [rip + 0x35f992]
0x0000000140006616:  nop        word ptr [rax + rax]
0x0000000140006620:  movzx      eax, byte ptr [rsi + rdi + 0x4e740]
0x0000000140006628:  mov        byte ptr [rsp + 0x40], al
0x000000014000662c:  mov        r8, rdi
0x000000014000662f:  mov        rdx, r14
0x0000000140006632:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006637:  call       0x140001f80
0x000000014000663c:  mov        byte ptr [rdi + r13], al
0x0000000140006640:  inc        rdi
0x0000000140006643:  cmp        rdi, 0xc
0x0000000140006647:  jb         0x140006620
0x0000000140006649:  mov        rcx, r13
0x000000014000664c:  call       0x14003f010
0x0000000140006651:  lea        rcx, [rbp + 0x60]
0x0000000140006655:  cmp        r15, 0xf
0x0000000140006659:  cmova      rcx, r12
0x000000014000665d:  mov        r14, qword ptr [rbp + 0x70]
0x0000000140006661:  cmp        r14, rax
0x0000000140006664:  jne        0x140006682
0x0000000140006666:  test       r14, r14
0x0000000140006669:  je         0x14000667a
0x000000014000666b:  mov        r8, r14
0x000000014000666e:  mov        rdx, r13
0x0000000140006671:  call       0x14003eae0
0x0000000140006676:  test       eax, eax
0x0000000140006678:  jne        0x140006682
0x000000014000667a:  mov        dil, 5
0x000000014000667d:  jmp        0x1400067bb
0x0000000140006682:  mov        rdi, rbx
0x0000000140006685:  movabs     r14, 0xbf69e053b1ded6a4
0x000000014000668f:  lea        r13, [rip + 0x35f722]
0x0000000140006696:  nop        word ptr [rax + rax]
0x00000001400066a0:  movzx      eax, byte ptr [rsi + rdi + 0x4e7d0]
0x00000001400066a8:  mov        byte ptr [rsp + 0x40], al
0x00000001400066ac:  mov        r8, rdi
0x00000001400066af:  mov        rdx, r14
0x00000001400066b2:  movzx      ecx, byte ptr [rsp + 0x40]
0x00000001400066b7:  call       0x140001f80
0x00000001400066bc:  mov        byte ptr [rdi + r13], al
0x00000001400066c0:  inc        rdi
0x00000001400066c3:  cmp        rdi, 0xc
0x00000001400066c7:  jb         0x1400066a0
0x00000001400066c9:  mov        rcx, r13
0x00000001400066cc:  call       0x14003f010
0x00000001400066d1:  lea        rcx, [rbp + 0x60]
0x00000001400066d5:  cmp        r15, 0xf
0x00000001400066d9:  cmova      rcx, r12
0x00000001400066dd:  mov        r14, qword ptr [rbp + 0x70]
0x00000001400066e1:  cmp        r14, rax
0x00000001400066e4:  jne        0x140006702
0x00000001400066e6:  test       r14, r14
0x00000001400066e9:  je         0x1400066fa
0x00000001400066eb:  mov        r8, r14
0x00000001400066ee:  mov        rdx, r13
0x00000001400066f1:  call       0x14003eae0
0x00000001400066f6:  test       eax, eax
0x00000001400066f8:  jne        0x140006702
0x00000001400066fa:  mov        dil, 6
0x00000001400066fd:  jmp        0x1400067bb
0x0000000140006702:  mov        rdi, rbx
0x0000000140006705:  movabs     r14, 0x1c58d19e5de47430
0x000000014000670f:  lea        r13, [rip + 0x35f852]
0x0000000140006716:  nop        word ptr [rax + rax]
0x0000000140006720:  movzx      eax, byte ptr [rsi + rdi + 0x4eab0]
0x0000000140006728:  mov        byte ptr [rsp + 0x40], al
0x000000014000672c:  mov        r8, rdi
0x000000014000672f:  mov        rdx, r14
0x0000000140006732:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006737:  call       0x140001f80
0x000000014000673c:  mov        byte ptr [rdi + r13], al
0x0000000140006740:  inc        rdi
0x0000000140006743:  cmp        rdi, 0xe
0x0000000140006747:  jb         0x140006720
0x0000000140006749:  mov        rcx, r13
0x000000014000674c:  call       0x14003f010
0x0000000140006751:  lea        rcx, [rbp + 0x60]
0x0000000140006755:  cmp        r15, 0xf
0x0000000140006759:  cmova      rcx, r12
0x000000014000675d:  mov        r14, qword ptr [rbp + 0x70]
0x0000000140006761:  cmp        r14, rax
0x0000000140006764:  jne        0x14000677f
0x0000000140006766:  test       r14, r14
0x0000000140006769:  je         0x14000677a
0x000000014000676b:  mov        r8, r14
0x000000014000676e:  mov        rdx, r13
0x0000000140006771:  call       0x14003eae0
0x0000000140006776:  test       eax, eax
0x0000000140006778:  jne        0x14000677f
0x000000014000677a:  mov        dil, 7
0x000000014000677d:  jmp        0x1400067bb
0x000000014000677f:  call       0x140007f40
0x0000000140006784:  mov        rdx, rax
0x0000000140006787:  lea        rcx, [rbp + 0x60]
0x000000014000678b:  call       0x140008040
0x0000000140006790:  test       al, al
0x0000000140006792:  je         0x140006799
0x0000000140006794:  mov        dil, 8
0x0000000140006797:  jmp        0x1400067bb
0x0000000140006799:  mov        dil, 0xb
0x000000014000679c:  call       0x140007fb0
0x00000001400067a1:  mov        rdx, rax
0x00000001400067a4:  lea        rcx, [rbp + 0x60]
0x00000001400067a8:  call       0x140008040
0x00000001400067ad:  movzx      edi, dil
0x00000001400067b1:  mov        ecx, 9
0x00000001400067b6:  test       al, al
0x00000001400067b8:  cmovne     edi, ecx
0x00000001400067bb:  mov        rcx, qword ptr [rbp - 0x30]
0x00000001400067bf:  lea        rax, [rbp - 0x40]
0x00000001400067c3:  cmp        qword ptr [rbp - 0x28], 0xf
0x00000001400067c8:  cmova      rax, qword ptr [rbp - 0x40]
0x00000001400067cd:  test       rcx, rcx
0x00000001400067d0:  je         0x1400067df
0x00000001400067d2:  mov        byte ptr [rax], 0
0x00000001400067d5:  lea        rax, [rax + 1]
0x00000001400067d9:  sub        rcx, 1
0x00000001400067dd:  jne        0x1400067d2
0x00000001400067df:  lea        rcx, [rbp + 0x60]
0x00000001400067e3:  call       0x1400088c0
0x00000001400067e8:  nop        
0x00000001400067e9:  mov        rdx, qword ptr [rbp - 0x28]
0x00000001400067ed:  cmp        rdx, 0xf
0x00000001400067f1:  jbe        0x140006832
0x00000001400067f3:  mov        rcx, qword ptr [rbp - 0x40]
0x00000001400067f7:  lea        rax, [rdx + 1]
0x00000001400067fb:  cmp        rax, 0x1000
0x0000000140006801:  jb         0x14000681f
0x0000000140006803:  mov        r8, qword ptr [rcx - 8]
0x0000000140006807:  sub        rcx, r8
0x000000014000680a:  lea        rax, [rcx - 8]
0x000000014000680e:  cmp        rax, 0x1f
0x0000000140006812:  ja         0x140007f0e
0x0000000140006818:  mov        eax, 0x28
0x000000014000681d:  jmp        0x140006827
0x000000014000681f:  mov        r8, rcx
0x0000000140006822:  mov        eax, 1
0x0000000140006827:  add        rdx, rax
0x000000014000682a:  mov        rcx, r8
0x000000014000682d:  call       0x14001ed10
0x0000000140006832:  mov        qword ptr [rbp - 0x30], rbx
0x0000000140006836:  mov        qword ptr [rbp - 0x28], 0xf
0x000000014000683e:  mov        byte ptr [rbp - 0x40], 0
0x0000000140006842:  mov        rax, qword ptr [rsp + 0x48]
0x0000000140006847:  test       rax, rax
0x000000014000684a:  je         0x14000688e
0x000000014000684c:  mov        rdx, qword ptr [rsp + 0x58]
0x0000000140006851:  sub        rdx, rax
0x0000000140006854:  cmp        rdx, 0x1000
0x000000014000685b:  jb         0x140006878
0x000000014000685d:  mov        rcx, qword ptr [rax - 8]
0x0000000140006861:  sub        rax, rcx
0x0000000140006864:  add        rax, -8
0x0000000140006868:  cmp        rax, 0x1f
0x000000014000686c:  ja         0x140007f15
0x0000000140006872:  add        rdx, 0x27
0x0000000140006876:  jmp        0x14000687b
0x0000000140006878:  mov        rcx, rax
0x000000014000687b:  call       0x14001ed10
0x0000000140006880:  xorps      xmm0, xmm0
0x0000000140006883:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x0000000140006889:  mov        qword ptr [rsp + 0x58], rbx
0x000000014000688e:  mov        rdx, qword ptr [rbp + 0x38]
0x0000000140006892:  cmp        rdx, 0xf
0x0000000140006896:  jbe        0x1400068d7
0x0000000140006898:  mov        rcx, qword ptr [rbp + 0x20]
0x000000014000689c:  lea        rax, [rdx + 1]
0x00000001400068a0:  cmp        rax, 0x1000
0x00000001400068a6:  jb         0x1400068c4
0x00000001400068a8:  mov        r8, qword ptr [rcx - 8]
0x00000001400068ac:  sub        rcx, r8
0x00000001400068af:  lea        rax, [rcx - 8]
0x00000001400068b3:  cmp        rax, 0x1f
0x00000001400068b7:  ja         0x140007f1c
0x00000001400068bd:  mov        eax, 0x28
0x00000001400068c2:  jmp        0x1400068cc
0x00000001400068c4:  mov        r8, rcx
0x00000001400068c7:  mov        eax, 1
0x00000001400068cc:  add        rdx, rax
0x00000001400068cf:  mov        rcx, r8
0x00000001400068d2:  call       0x14001ed10
0x00000001400068d7:  mov        qword ptr [rbp + 0x30], rbx
0x00000001400068db:  mov        qword ptr [rbp + 0x38], 0xf
0x00000001400068e3:  mov        byte ptr [rbp + 0x20], 0
0x00000001400068e7:  lea        rcx, [rbp + 0x40]
0x00000001400068eb:  call       0x1400088c0
0x00000001400068f0:  nop        
0x00000001400068f1:  lea        rcx, [rbp + 0x1a0]
0x00000001400068f8:  call       0x1400088c0
0x00000001400068fd:  jmp        0x140007bd7
0x0000000140006902:  movabs     r12, 0xa6cc53f80f1e8c78
0x000000014000690c:  lea        r14, [rip + 0x35f665]
0x0000000140006913:  nop        dword ptr [rax]
0x0000000140006917:  nop        word ptr [rax + rax]
0x0000000140006920:  movzx      eax, byte ptr [rsi + rdi + 0x4e880]
0x0000000140006928:  mov        byte ptr [rsp + 0x40], al
0x000000014000692c:  mov        r8, rdi
0x000000014000692f:  mov        rdx, r12
0x0000000140006932:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006937:  call       0x140001f80
0x000000014000693c:  mov        byte ptr [r14 + rdi], al
0x0000000140006940:  inc        rdi
0x0000000140006943:  cmp        rdi, 6
0x0000000140006947:  jb         0x140006920
0x0000000140006949:  mov        r8, r14
0x000000014000694c:  lea        rdx, [rbp - 0x40]
0x0000000140006950:  lea        rcx, [rbp + 0xc0]
0x0000000140006957:  call       0x140003440
0x000000014000695c:  nop        
0x000000014000695d:  mov        rdi, rbx
0x0000000140006960:  movabs     r12, 0x3d82bfaa84ee84
0x000000014000696a:  lea        r14, [rip + 0x35f727]
0x0000000140006971:  movzx      eax, byte ptr [rsi + rdi + 0x4e850]
0x0000000140006979:  mov        byte ptr [rsp + 0x40], al
0x000000014000697d:  mov        r8, rdi
0x0000000140006980:  mov        rdx, r12
0x0000000140006983:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006988:  call       0x140001f80
0x000000014000698d:  mov        byte ptr [r14 + rdi], al
0x0000000140006991:  inc        rdi
0x0000000140006994:  cmp        rdi, 8
0x0000000140006998:  jb         0x140006971
0x000000014000699a:  mov        r8, r14
0x000000014000699d:  lea        rdx, [rbp - 0x40]
0x00000001400069a1:  lea        rcx, [rbp + 0x120]
0x00000001400069a8:  call       0x140003440
0x00000001400069ad:  mov        rdi, rax
0x00000001400069b0:  lea        rax, [rip + 0x35d359]
0x00000001400069b7:  cmp        rax, rdi
0x00000001400069ba:  je         0x140006a4a
0x00000001400069c0:  mov        rdx, qword ptr [rip + 0x35d361]
0x00000001400069c7:  cmp        rdx, 0xf
0x00000001400069cb:  jbe        0x140006a0d
0x00000001400069cd:  mov        rax, qword ptr [rip + 0x35d33c]
0x00000001400069d4:  lea        rcx, [rdx + 1]
0x00000001400069d8:  cmp        rcx, 0x1000
0x00000001400069df:  jb         0x1400069fd
0x00000001400069e1:  mov        rcx, qword ptr [rax - 8]
0x00000001400069e5:  sub        rax, rcx
0x00000001400069e8:  add        rax, -8
0x00000001400069ec:  cmp        rax, 0x1f
0x00000001400069f0:  ja         0x140007f07
0x00000001400069f6:  mov        eax, 0x28
0x00000001400069fb:  jmp        0x140006a05
0x00000001400069fd:  mov        rcx, rax
0x0000000140006a00:  mov        eax, 1
0x0000000140006a05:  add        rdx, rax
0x0000000140006a08:  call       0x14001ed10
0x0000000140006a0d:  mov        qword ptr [rip + 0x35d30c], rbx
0x0000000140006a14:  mov        qword ptr [rip + 0x35d309], 0xf
0x0000000140006a1f:  mov        byte ptr [rip + 0x35d2ea], 0
0x0000000140006a26:  movups     xmm0, xmmword ptr [rdi]
0x0000000140006a29:  movups     xmmword ptr [rip + 0x35d2e0], xmm0
0x0000000140006a30:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x0000000140006a34:  movups     xmmword ptr [rip + 0x35d2e5], xmm1
0x0000000140006a3b:  mov        qword ptr [rdi + 0x10], rbx
0x0000000140006a3f:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000140006a47:  mov        byte ptr [rdi], 0
0x0000000140006a4a:  lea        rcx, [rbp + 0x120]
0x0000000140006a51:  call       0x1400088c0
0x0000000140006a56:  mov        rdi, rbx
0x0000000140006a59:  movabs     r12, 0xe18ef50544f95f28
0x0000000140006a63:  lea        r14, [rip + 0x35f4ae]
0x0000000140006a6a:  nop        word ptr [rax + rax]
0x0000000140006a70:  movzx      eax, byte ptr [rsi + rdi + 0x4e790]
0x0000000140006a78:  mov        byte ptr [rsp + 0x40], al
0x0000000140006a7c:  mov        r8, rdi
0x0000000140006a7f:  mov        rdx, r12
0x0000000140006a82:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006a87:  call       0x140001f80
0x0000000140006a8c:  mov        byte ptr [r14 + rdi], al
0x0000000140006a90:  inc        rdi
0x0000000140006a93:  cmp        rdi, 0xb
0x0000000140006a97:  jb         0x140006a70
0x0000000140006a99:  mov        r8, r14
0x0000000140006a9c:  lea        rdx, [rbp - 0x40]
0x0000000140006aa0:  lea        rcx, [rbp + 0x120]
0x0000000140006aa7:  call       0x140003440
0x0000000140006aac:  mov        rdi, rax
0x0000000140006aaf:  lea        rax, [rip + 0x35d27a]
0x0000000140006ab6:  cmp        rax, rdi
0x0000000140006ab9:  je         0x140006b49
0x0000000140006abf:  mov        rdx, qword ptr [rip + 0x35d282]
0x0000000140006ac6:  cmp        rdx, 0xf
0x0000000140006aca:  jbe        0x140006b0c
0x0000000140006acc:  mov        rax, qword ptr [rip + 0x35d25d]
0x0000000140006ad3:  lea        rcx, [rdx + 1]
0x0000000140006ad7:  cmp        rcx, 0x1000
0x0000000140006ade:  jb         0x140006afc
0x0000000140006ae0:  mov        rcx, qword ptr [rax - 8]
0x0000000140006ae4:  sub        rax, rcx
0x0000000140006ae7:  add        rax, -8
0x0000000140006aeb:  cmp        rax, 0x1f
0x0000000140006aef:  ja         0x140007f07
0x0000000140006af5:  mov        eax, 0x28
0x0000000140006afa:  jmp        0x140006b04
0x0000000140006afc:  mov        rcx, rax
0x0000000140006aff:  mov        eax, 1
0x0000000140006b04:  add        rdx, rax
0x0000000140006b07:  call       0x14001ed10
0x0000000140006b0c:  mov        qword ptr [rip + 0x35d22d], rbx
0x0000000140006b13:  mov        qword ptr [rip + 0x35d22a], 0xf
0x0000000140006b1e:  mov        byte ptr [rip + 0x35d20b], 0
0x0000000140006b25:  movups     xmm0, xmmword ptr [rdi]
0x0000000140006b28:  movups     xmmword ptr [rip + 0x35d201], xmm0
0x0000000140006b2f:  movups     xmm1, xmmword ptr [rdi + 0x10]
0x0000000140006b33:  movups     xmmword ptr [rip + 0x35d206], xmm1
0x0000000140006b3a:  mov        qword ptr [rdi + 0x10], rbx
0x0000000140006b3e:  mov        qword ptr [rdi + 0x18], 0xf
0x0000000140006b46:  mov        byte ptr [rdi], 0
0x0000000140006b49:  lea        rcx, [rbp + 0x120]
0x0000000140006b50:  call       0x1400088c0
0x0000000140006b55:  mov        rdi, rbx
0x0000000140006b58:  movabs     r12, 0xce1dc76ee229b18c
0x0000000140006b62:  lea        r14, [rip + 0x35f4ef]
0x0000000140006b69:  nop        dword ptr [rax]
0x0000000140006b70:  movzx      eax, byte ptr [rsi + rdi + 0x4e710]
0x0000000140006b78:  mov        byte ptr [rsp + 0x40], al
0x0000000140006b7c:  mov        r8, rdi
0x0000000140006b7f:  mov        rdx, r12
0x0000000140006b82:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006b87:  call       0x140001f80
0x0000000140006b8c:  mov        byte ptr [r14 + rdi], al
0x0000000140006b90:  inc        rdi
0x0000000140006b93:  cmp        rdi, 0xc
0x0000000140006b97:  jb         0x140006b70
0x0000000140006b99:  mov        rdx, r14
0x0000000140006b9c:  lea        rcx, [rbp - 0x40]
0x0000000140006ba0:  call       0x140003830
0x0000000140006ba5:  mov        byte ptr [rsp + 0x41], al
0x0000000140006ba9:  xorps      xmm0, xmm0
0x0000000140006bac:  movdqu     xmmword ptr [rsp + 0x70], xmm0
0x0000000140006bb2:  mov        qword ptr [rbp - 0x80], rbx
0x0000000140006bb6:  mov        rdx, qword ptr [rbp + 0x1b0]
0x0000000140006bbd:  test       dl, 1
0x0000000140006bc0:  jne        0x1400077d8
0x0000000140006bc6:  shr        rdx, 1
0x0000000140006bc9:  lea        rcx, [rsp + 0x70]
0x0000000140006bce:  call       0x14000c860
0x0000000140006bd3:  mov        r8, rbx
0x0000000140006bd6:  mov        rcx, qword ptr [rsp + 0x78]
0x0000000140006bdb:  mov        rax, rcx
0x0000000140006bde:  mov        r9, qword ptr [rsp + 0x70]
0x0000000140006be3:  sub        rax, r9
0x0000000140006be6:  cmp        rbx, rax
0x0000000140006be9:  jae        0x140006cba
0x0000000140006bef:  mov        r10, qword ptr [rbp + 0x1b8]
0x0000000140006bf6:  mov        r11, qword ptr [rbp + 0x1a0]
0x0000000140006bfd:  nop        dword ptr [rax]
0x0000000140006c00:  lea        rax, [rbp + 0x1a0]
0x0000000140006c07:  cmp        r10, 0xf
0x0000000140006c0b:  cmova      rax, r11
0x0000000140006c0f:  movsx      ecx, byte ptr [rax + r8*2]
0x0000000140006c14:  cmp        cl, 0x30
0x0000000140006c17:  jl         0x140006c3e
0x0000000140006c19:  cmp        cl, 0x39
0x0000000140006c1c:  jg         0x140006c23
0x0000000140006c1e:  sub        ecx, 0x30
0x0000000140006c21:  jmp        0x140006c43
0x0000000140006c23:  cmp        cl, 0x61
0x0000000140006c26:  jl         0x140006c32
0x0000000140006c28:  cmp        cl, 0x66
0x0000000140006c2b:  jg         0x140006c3e
0x0000000140006c2d:  sub        ecx, 0x57
0x0000000140006c30:  jmp        0x140006c43
0x0000000140006c32:  lea        eax, [rcx - 0x41]
0x0000000140006c35:  cmp        al, 5
0x0000000140006c37:  ja         0x140006c3e
0x0000000140006c39:  sub        ecx, 0x37
0x0000000140006c3c:  jmp        0x140006c43
0x0000000140006c3e:  mov        ecx, 0xffffffff
0x0000000140006c43:  lea        rax, [rbp + 0x1a0]
0x0000000140006c4a:  cmp        r10, 0xf
0x0000000140006c4e:  cmova      rax, r11
0x0000000140006c52:  movsx      edx, byte ptr [rax + r8*2 + 1]
0x0000000140006c58:  cmp        dl, 0x30
0x0000000140006c5b:  jl         0x140006c80
0x0000000140006c5d:  cmp        dl, 0x39
0x0000000140006c60:  jg         0x140006c67
0x0000000140006c62:  lea        eax, [rdx - 0x30]
0x0000000140006c65:  jmp        0x140006c85
0x0000000140006c67:  cmp        dl, 0x61
0x0000000140006c6a:  jl         0x140006c76
0x0000000140006c6c:  cmp        dl, 0x66
0x0000000140006c6f:  jg         0x140006c80
0x0000000140006c71:  lea        eax, [rdx - 0x57]
0x0000000140006c74:  jmp        0x140006c85
0x0000000140006c76:  lea        eax, [rdx - 0x41]
0x0000000140006c79:  cmp        al, 5
0x0000000140006c7b:  lea        eax, [rdx - 0x37]
0x0000000140006c7e:  jbe        0x140006c85
0x0000000140006c80:  mov        eax, 0xffffffff
0x0000000140006c85:  test       ecx, ecx
0x0000000140006c87:  js         0x1400077d8
0x0000000140006c8d:  test       eax, eax
0x0000000140006c8f:  js         0x1400077d8
0x0000000140006c95:  shl        cl, 4
0x0000000140006c98:  or         cl, al
0x0000000140006c9a:  mov        byte ptr [r9 + r8], cl
0x0000000140006c9e:  inc        r8
0x0000000140006ca1:  mov        rcx, qword ptr [rsp + 0x78]
0x0000000140006ca6:  mov        rax, rcx
0x0000000140006ca9:  mov        r9, qword ptr [rsp + 0x70]
0x0000000140006cae:  sub        rax, r9
0x0000000140006cb1:  cmp        r8, rax
0x0000000140006cb4:  jb         0x140006c00
0x0000000140006cba:  sub        rcx, r9
0x0000000140006cbd:  cmp        rcx, 0x20
0x0000000140006cc1:  jne        0x1400077d8
0x0000000140006cc7:  lea        r8, [rbp + 0x268]
0x0000000140006cce:  mov        rdx, r9
0x0000000140006cd1:  lea        rcx, [rbp + 0x210]
0x0000000140006cd8:  call       0x14000adb0
0x0000000140006cdd:  mov        rdi, rbx
0x0000000140006ce0:  movabs     r14, 0xfffea674a01e93ff
0x0000000140006cea:  lea        r12, [rip + 0x35f1af]
0x0000000140006cf1:  movzx      eax, byte ptr [rsi + rdi + 0x4e870]
0x0000000140006cf9:  mov        byte ptr [rsp + 0x40], al
0x0000000140006cfd:  mov        r8, rdi
0x0000000140006d00:  mov        rdx, r14
0x0000000140006d03:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006d08:  call       0x140001f80
0x0000000140006d0d:  mov        byte ptr [r12 + rdi], al
0x0000000140006d11:  inc        rdi
0x0000000140006d14:  cmp        rdi, 8
0x0000000140006d18:  jb         0x140006cf1
0x0000000140006d1a:  mov        rdi, rbx
0x0000000140006d1d:  movabs     r13, 0x1c0f90bc45a8f8f1
0x0000000140006d27:  lea        r14, [rip + 0x35f0c2]
0x0000000140006d2e:  nop        
0x0000000140006d30:  movzx      eax, byte ptr [rsi + rdi + 0x4e8e8]
0x0000000140006d38:  mov        byte ptr [rsp + 0x40], al
0x0000000140006d3c:  mov        r8, rdi
0x0000000140006d3f:  mov        rdx, r13
0x0000000140006d42:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006d47:  call       0x140001f80
0x0000000140006d4c:  mov        byte ptr [r14 + rdi], al
0x0000000140006d50:  inc        rdi
0x0000000140006d53:  cmp        rdi, 0xc
0x0000000140006d57:  jb         0x140006d30
0x0000000140006d59:  lea        rax, [rip + 0x35efd0]
0x0000000140006d60:  mov        qword ptr [rsp + 0x30], rax
0x0000000140006d65:  mov        qword ptr [rsp + 0x28], 7
0x0000000140006d6e:  mov        qword ptr [rsp + 0x20], r12
0x0000000140006d73:  mov        r9d, 0xb
0x0000000140006d79:  mov        r8, r14
0x0000000140006d7c:  mov        rdx, r15
0x0000000140006d7f:  lea        rcx, [rbp + 0x268]
0x0000000140006d86:  call       0x14000b930
0x0000000140006d8b:  mov        rax, r15
0x0000000140006d8e:  lea        rcx, [rbp + 0x268]
0x0000000140006d95:  nop        word ptr [rax + rax]
0x0000000140006da0:  mov        byte ptr [rcx], 0
0x0000000140006da3:  lea        rcx, [rcx + 1]
0x0000000140006da7:  sub        rax, 1
0x0000000140006dab:  jne        0x140006da0
0x0000000140006dad:  mov        rax, r15
0x0000000140006db0:  lea        rcx, [rbp + 0x210]
0x0000000140006db7:  nop        word ptr [rax + rax]
0x0000000140006dc0:  mov        byte ptr [rcx], 0
0x0000000140006dc3:  lea        rcx, [rcx + 1]
0x0000000140006dc7:  sub        rax, 1
0x0000000140006dcb:  jne        0x140006dc0
0x0000000140006dcd:  mov        rax, r15
0x0000000140006dd0:  lea        rcx, [rbp + 0x1c0]
0x0000000140006dd7:  nop        word ptr [rax + rax]
0x0000000140006de0:  mov        byte ptr [rcx], 0
0x0000000140006de3:  lea        rcx, [rcx + 1]
0x0000000140006de7:  sub        rax, 1
0x0000000140006deb:  jne        0x140006de0
0x0000000140006ded:  mov        byte ptr [rip + 0x35e68e], 1
0x0000000140006df4:  mov        r14, qword ptr [rbp + 0xd0]
0x0000000140006dfb:  test       r14, r14
0x0000000140006dfe:  jne        0x140007120
0x0000000140006e04:  mov        rcx, qword ptr [rbp - 0x30]
0x0000000140006e08:  lea        rax, [rbp - 0x40]
0x0000000140006e0c:  cmp        qword ptr [rbp - 0x28], 0xf
0x0000000140006e11:  cmova      rax, qword ptr [rbp - 0x40]
0x0000000140006e16:  test       rcx, rcx
0x0000000140006e19:  je         0x140006e2d
0x0000000140006e1b:  nop        dword ptr [rax + rax]
0x0000000140006e20:  mov        byte ptr [rax], 0
0x0000000140006e23:  lea        rax, [rax + 1]
0x0000000140006e27:  sub        rcx, 1
0x0000000140006e2b:  jne        0x140006e20
0x0000000140006e2d:  mov        rdi, rbx
0x0000000140006e30:  movabs     r15, 0xcf032e5304d80a71
0x0000000140006e3a:  lea        r14, [rip + 0x35f0f7]
0x0000000140006e41:  movzx      eax, byte ptr [rsi + rdi + 0x4e930]
0x0000000140006e49:  mov        byte ptr [rsp + 0x40], al
0x0000000140006e4d:  mov        r8, rdi
0x0000000140006e50:  mov        rdx, r15
0x0000000140006e53:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140006e58:  call       0x140001f80
0x0000000140006e5d:  mov        byte ptr [r14 + rdi], al
0x0000000140006e61:  inc        rdi
0x0000000140006e64:  cmp        rdi, 9
0x0000000140006e68:  jb         0x140006e41
0x0000000140006e6a:  mov        rcx, r14
0x0000000140006e6d:  call       0x14003f010
0x0000000140006e72:  mov        r8, rax
0x0000000140006e75:  mov        rdx, r14
0x0000000140006e78:  lea        rcx, [rip + 0x35ce71]
0x0000000140006e7f:  call       0x140009070
0x0000000140006e84:  nop        
0x0000000140006e85:  mov        rax, qword ptr [rsp + 0x70]
0x0000000140006e8a:  test       rax, rax
0x0000000140006e8d:  je         0x140006ecf
0x0000000140006e8f:  mov        rdx, qword ptr [rbp - 0x80]
0x0000000140006e93:  sub        rdx, rax
0x0000000140006e96:  cmp        rdx, 0x1000
0x0000000140006e9d:  jb         0x140006eba
0x0000000140006e9f:  mov        rcx, qword ptr [rax - 8]
0x0000000140006ea3:  sub        rax, rcx
0x0000000140006ea6:  add        rax, -8
0x0000000140006eaa:  cmp        rax, 0x1f
0x0000000140006eae:  ja         0x140007f07
0x0000000140006eb4:  add        rdx, 0x27
0x0000000140006eb8:  jmp        0x140006ebd
0x0000000140006eba:  mov        rcx, rax
0x0000000140006ebd:  call       0x14001ed10
0x0000000140006ec2:  xorps      xmm0, xmm0
0x0000000140006ec5:  movdqu     xmmword ptr [rsp + 0x70], xmm0
0x0000000140006ecb:  mov        qword ptr [rbp - 0x80], rbx
0x0000000140006ecf:  lea        rcx, [rbp + 0xc0]
0x0000000140006ed6:  call       0x1400088c0
0x0000000140006edb:  nop        
0x0000000140006edc:  mov        rdx, qword ptr [rbp - 0x28]
0x0000000140006ee0:  cmp        rdx, 0xf
0x0000000140006ee4:  jbe        0x140006f25
0x0000000140006ee6:  mov        rcx, qword ptr [rbp - 0x40]
0x0000000140006eea:  lea        rax, [rdx + 1]
0x0000000140006eee:  cmp        rax, 0x1000
0x0000000140006ef4:  jb         0x140006f12
0x0000000140006ef6:  mov        r8, qword ptr [rcx - 8]
0x0000000140006efa:  sub        rcx, r8
0x0000000140006efd:  lea        rax, [rcx - 8]
0x0000000140006f01:  cmp        rax, 0x1f
0x0000000140006f05:  ja         0x140007f0e
0x0000000140006f0b:  mov        eax, 0x28
0x0000000140006f10:  jmp        0x140006f1a
0x0000000140006f12:  mov        r8, rcx
0x0000000140006f15:  mov        eax, 1
0x0000000140006f1a:  add        rdx, rax
0x0000000140006f1d:  mov        rcx, r8
0x0000000140006f20:  call       0x14001ed10
0x0000000140006f25:  mov        qword ptr [rbp - 0x30], rbx
0x0000000140006f29:  mov        qword ptr [rbp - 0x28], 0xf
0x0000000140006f31:  mov        byte ptr [rbp - 0x40], 0
0x0000000140006f35:  mov        rax, qword ptr [rsp + 0x48]
0x0000000140006f3a:  test       rax, rax
0x0000000140006f3d:  je         0x140006f81
0x0000000140006f3f:  mov        rdx, qword ptr [rsp + 0x58]
0x0000000140006f44:  sub        rdx, rax
0x0000000140006f47:  cmp        rdx, 0x1000
0x0000000140006f4e:  jb         0x140006f6b
0x0000000140006f50:  mov        rcx, qword ptr [rax - 8]
0x0000000140006f54:  sub        rax, rcx
0x0000000140006f57:  add        rax, -8
0x0000000140006f5b:  cmp        rax, 0x1f
0x0000000140006f5f:  ja         0x140007f15
0x0000000140006f65:  add        rdx, 0x27
0x0000000140006f69:  jmp        0x140006f6e
0x0000000140006f6b:  mov        rcx, rax
0x0000000140006f6e:  call       0x14001ed10
0x0000000140006f73:  xorps      xmm0, xmm0
0x0000000140006f76:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x0000000140006f7c:  mov        qword ptr [rsp + 0x58], rbx
0x0000000140006f81:  mov        rdx, qword ptr [rbp + 0x38]
0x0000000140006f85:  cmp        rdx, 0xf
0x0000000140006f89:  jbe        0x140006fca
0x0000000140006f8b:  mov        rcx, qword ptr [rbp + 0x20]
0x0000000140006f8f:  lea        rax, [rdx + 1]
0x0000000140006f93:  cmp        rax, 0x1000
0x0000000140006f99:  jb         0x140006fb7
0x0000000140006f9b:  mov        r8, qword ptr [rcx - 8]
0x0000000140006f9f:  sub        rcx, r8
0x0000000140006fa2:  lea        rax, [rcx - 8]
0x0000000140006fa6:  cmp        rax, 0x1f
0x0000000140006faa:  ja         0x140007f1c
0x0000000140006fb0:  mov        eax, 0x28
0x0000000140006fb5:  jmp        0x140006fbf
0x0000000140006fb7:  mov        r8, rcx
0x0000000140006fba:  mov        eax, 1
0x0000000140006fbf:  add        rdx, rax
0x0000000140006fc2:  mov        rcx, r8
0x0000000140006fc5:  call       0x14001ed10
0x0000000140006fca:  mov        qword ptr [rbp + 0x30], rbx
0x0000000140006fce:  mov        qword ptr [rbp + 0x38], 0xf
0x0000000140006fd6:  mov        byte ptr [rbp + 0x20], 0
0x0000000140006fda:  lea        rcx, [rbp + 0x40]
0x0000000140006fde:  call       0x1400088c0
0x0000000140006fe3:  nop        
0x0000000140006fe4:  lea        rcx, [rbp + 0x1a0]
0x0000000140006feb:  call       0x1400088c0
0x0000000140006ff0:  nop        
0x0000000140006ff1:  mov        rdx, qword ptr [rbp + 0x98]
0x0000000140006ff8:  cmp        rdx, 0xf
0x0000000140006ffc:  jbe        0x140007040
0x0000000140006ffe:  mov        rcx, qword ptr [rbp + 0x80]
0x0000000140007005:  lea        rax, [rdx + 1]
0x0000000140007009:  cmp        rax, 0x1000
0x000000014000700f:  jb         0x14000702d
0x0000000140007011:  mov        r8, qword ptr [rcx - 8]
0x0000000140007015:  sub        rcx, r8
0x0000000140007018:  lea        rax, [rcx - 8]
0x000000014000701c:  cmp        rax, 0x1f
0x0000000140007020:  ja         0x140007ef2
0x0000000140007026:  mov        eax, 0x28
0x000000014000702b:  jmp        0x140007035
0x000000014000702d:  mov        r8, rcx
0x0000000140007030:  mov        eax, 1
0x0000000140007035:  add        rdx, rax
0x0000000140007038:  mov        rcx, r8
0x000000014000703b:  call       0x14001ed10
0x0000000140007040:  mov        qword ptr [rbp + 0x90], rbx
0x0000000140007047:  mov        qword ptr [rbp + 0x98], 0xf
0x0000000140007052:  mov        byte ptr [rbp + 0x80], 0
0x0000000140007059:  mov        rdx, qword ptr [rbp + 0xb8]
0x0000000140007060:  cmp        rdx, 0xf
0x0000000140007064:  jbe        0x1400070a9
0x0000000140007066:  mov        rcx, qword ptr [rbp + 0xa0]
0x000000014000706d:  lea        rax, [rdx + 1]
0x0000000140007071:  cmp        rax, 0x1000
0x0000000140007077:  jb         0x140007095
0x0000000140007079:  mov        r8, qword ptr [rcx - 8]
0x000000014000707d:  sub        rcx, r8
0x0000000140007080:  lea        rax, [rcx - 8]
0x0000000140007084:  cmp        rax, 0x1f
0x0000000140007088:  ja         0x140007ef9
0x000000014000708e:  mov        eax, 0x28
0x0000000140007093:  jmp        0x14000709d
0x0000000140007095:  mov        r8, rcx
0x0000000140007098:  mov        eax, 1
0x000000014000709d:  add        rdx, rax
0x00000001400070a0:  mov        rcx, r8
0x00000001400070a3:  call       0x14001ed10
0x00000001400070a8:  nop        
0x00000001400070a9:  mov        rdx, qword ptr [rbp - 8]
0x00000001400070ad:  cmp        rdx, 0xf
0x00000001400070b1:  jbe        0x1400070f2
0x00000001400070b3:  mov        rcx, qword ptr [rbp - 0x20]
0x00000001400070b7:  lea        rax, [rdx + 1]
0x00000001400070bb:  cmp        rax, 0x1000
0x00000001400070c1:  jb         0x1400070df
0x00000001400070c3:  mov        r8, qword ptr [rcx - 8]
0x00000001400070c7:  sub        rcx, r8
0x00000001400070ca:  lea        rax, [rcx - 8]
0x00000001400070ce:  cmp        rax, 0x1f
0x00000001400070d2:  ja         0x140007f00
0x00000001400070d8:  mov        eax, 0x28
0x00000001400070dd:  jmp        0x1400070e7
0x00000001400070df:  mov        r8, rcx
0x00000001400070e2:  mov        eax, 1
0x00000001400070e7:  add        rdx, rax
0x00000001400070ea:  mov        rcx, r8
0x00000001400070ed:  call       0x14001ed10
0x00000001400070f2:  mov        qword ptr [rbp - 0x10], rbx
0x00000001400070f6:  mov        qword ptr [rbp - 8], 0xf
0x00000001400070fe:  mov        byte ptr [rbp - 0x20], 0
0x0000000140007102:  lea        rcx, [rbp + 0xe0]
0x0000000140007109:  call       0x1400088c0
0x000000014000710e:  nop        
0x000000014000710f:  mov        rcx, qword ptr [rsp + 0x60]
0x0000000140007114:  call       0x1400088c0
0x0000000140007119:  mov        al, 0xb
0x000000014000711b:  jmp        0x140007e7d
0x0000000140007120:  lea        rdi, [rip + 0x35ebe9]
0x0000000140007127:  cmp        byte ptr [rip + 0x35e355], 0
0x000000014000712e:  jne        0x140007142
0x0000000140007130:  mov        rdx, r15
0x0000000140007133:  mov        rcx, rdi
0x0000000140007136:  call       0x140009e70
0x000000014000713b:  mov        byte ptr [rip + 0x35e341], 1
0x0000000140007142:  mov        r11d, r14d
0x0000000140007145:  mov        r10d, 0x800
0x000000014000714b:  cmp        r14, r10
0x000000014000714e:  cmovae     r11d, r10d
0x0000000140007152:  mov        dword ptr [rip + 0x35e32b], r11d
0x0000000140007159:  mov        r8d, ebx
0x000000014000715c:  mov        r12, qword ptr [rbp + 0xc0]
0x0000000140007163:  lea        r9, [rip + 0x35e3a6]
0x000000014000716a:  mov        r13, qword ptr [rbp + 0xd8]
0x0000000140007171:  cmp        ebx, r11d
0x0000000140007174:  jae        0x1400071c2
0x0000000140007176:  mov        rdx, rbx
0x0000000140007179:  cmp        r13, 0xf
0x000000014000717d:  jbe        0x14000719f
0x000000014000717f:  nop        
0x0000000140007180:  mov        rax, rdx
0x0000000140007183:  and        eax, 0x1f
0x0000000140007186:  movzx      ecx, byte ptr [rdi + rax]
0x000000014000718a:  xor        cl, byte ptr [rdx + r12]
0x000000014000718e:  mov        byte ptr [r9 + rdx], cl
0x0000000140007192:  inc        r8d
0x0000000140007195:  inc        rdx
0x0000000140007198:  cmp        r8d, r11d
0x000000014000719b:  jb         0x140007180
0x000000014000719d:  jmp        0x1400071c2
0x000000014000719f:  mov        r8d, ebx
0x00000001400071a2:  mov        rax, rdx
0x00000001400071a5:  and        eax, 0x1f
0x00000001400071a8:  movzx      ecx, byte ptr [rdi + rax]
0x00000001400071ac:  xor        cl, byte ptr [rbp + rdx + 0xc0]
0x00000001400071b3:  mov        byte ptr [r9 + rdx], cl
0x00000001400071b7:  inc        r8d
0x00000001400071ba:  inc        rdx
0x00000001400071bd:  cmp        r8d, r11d
0x00000001400071c0:  jb         0x1400071a2
0x00000001400071c2:  lea        rax, [rbp + 0xc0]
0x00000001400071c9:  cmp        r13, 0xf
0x00000001400071cd:  cmova      rax, r12
0x00000001400071d1:  test       r14, r14
0x00000001400071d4:  je         0x1400071ed
0x00000001400071d6:  nop        word ptr [rax + rax]
0x00000001400071e0:  mov        byte ptr [rax], 0
0x00000001400071e3:  lea        rax, [rax + 1]
0x00000001400071e7:  sub        r14, 1
0x00000001400071eb:  jne        0x1400071e0
0x00000001400071ed:  mov        rcx, qword ptr [rbp - 0x30]
0x00000001400071f1:  lea        rax, [rbp - 0x40]
0x00000001400071f5:  cmp        qword ptr [rbp - 0x28], 0xf
0x00000001400071fa:  cmova      rax, qword ptr [rbp - 0x40]
0x00000001400071ff:  test       rcx, rcx
0x0000000140007202:  je         0x14000721d
0x0000000140007204:  nop        dword ptr [rax]
0x0000000140007208:  nop        dword ptr [rax + rax]
0x0000000140007210:  mov        byte ptr [rax], 0
0x0000000140007213:  lea        rax, [rax + 1]
0x0000000140007217:  sub        rcx, 1
0x000000014000721b:  jne        0x140007210
0x000000014000721d:  call       0x1400021e0
0x0000000140007222:  test       al, al
0x0000000140007224:  jne        0x1400074c0
0x000000014000722a:  call       0x140002200
0x000000014000722f:  test       al, al
0x0000000140007231:  jne        0x1400074c0
0x0000000140007237:  call       0x140002230
0x000000014000723c:  test       al, al
0x000000014000723e:  jne        0x1400074c0
0x0000000140007244:  mov        eax, 1
0x0000000140007249:  xchg       byte ptr [rip + 0x35e232], al
0x000000014000724f:  mov        qword ptr [rip + 0x35caaa], rbx
0x0000000140007256:  lea        rdi, [rip + 0x35ca93]
0x000000014000725d:  cmp        qword ptr [rip + 0x35caa3], 0xf
0x0000000140007265:  cmova      rdi, qword ptr [rip + 0x35ca83]
0x000000014000726d:  mov        byte ptr [rdi], 0
0x0000000140007270:  mov        rax, qword ptr [rsp + 0x70]
0x0000000140007275:  test       rax, rax
0x0000000140007278:  je         0x1400072ba
0x000000014000727a:  mov        rdx, qword ptr [rbp - 0x80]
0x000000014000727e:  sub        rdx, rax
0x0000000140007281:  cmp        rdx, 0x1000
0x0000000140007288:  jb         0x1400072a5
0x000000014000728a:  mov        rcx, qword ptr [rax - 8]
0x000000014000728e:  sub        rax, rcx
0x0000000140007291:  add        rax, -8
0x0000000140007295:  cmp        rax, 0x1f
0x0000000140007299:  ja         0x140007f07
0x000000014000729f:  add        rdx, 0x27
0x00000001400072a3:  jmp        0x1400072a8
0x00000001400072a5:  mov        rcx, rax
0x00000001400072a8:  call       0x14001ed10
0x00000001400072ad:  xorps      xmm0, xmm0
0x00000001400072b0:  movdqu     xmmword ptr [rsp + 0x70], xmm0
0x00000001400072b6:  mov        qword ptr [rbp - 0x80], rbx
0x00000001400072ba:  lea        rcx, [rbp + 0xc0]
0x00000001400072c1:  call       0x1400088c0
0x00000001400072c6:  nop        
0x00000001400072c7:  mov        rdx, qword ptr [rbp - 0x28]
0x00000001400072cb:  cmp        rdx, 0xf
0x00000001400072cf:  jbe        0x140007310
0x00000001400072d1:  mov        rcx, qword ptr [rbp - 0x40]
0x00000001400072d5:  lea        rax, [rdx + 1]
0x00000001400072d9:  cmp        rax, 0x1000
0x00000001400072df:  jb         0x1400072fd
0x00000001400072e1:  mov        r8, qword ptr [rcx - 8]
0x00000001400072e5:  sub        rcx, r8
0x00000001400072e8:  lea        rax, [rcx - 8]
0x00000001400072ec:  cmp        rax, 0x1f
0x00000001400072f0:  ja         0x140007f0e
0x00000001400072f6:  mov        eax, 0x28
0x00000001400072fb:  jmp        0x140007305
0x00000001400072fd:  mov        r8, rcx
0x0000000140007300:  mov        eax, 1
0x0000000140007305:  add        rdx, rax
0x0000000140007308:  mov        rcx, r8
0x000000014000730b:  call       0x14001ed10
0x0000000140007310:  mov        qword ptr [rbp - 0x30], rbx
0x0000000140007314:  mov        qword ptr [rbp - 0x28], 0xf
0x000000014000731c:  mov        byte ptr [rbp - 0x40], 0
0x0000000140007320:  mov        rax, qword ptr [rsp + 0x48]
0x0000000140007325:  test       rax, rax
0x0000000140007328:  je         0x14000736c
0x000000014000732a:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000732f:  sub        rdx, rax
0x0000000140007332:  cmp        rdx, 0x1000
0x0000000140007339:  jb         0x140007356
0x000000014000733b:  mov        rcx, qword ptr [rax - 8]
0x000000014000733f:  sub        rax, rcx
0x0000000140007342:  add        rax, -8
0x0000000140007346:  cmp        rax, 0x1f
0x000000014000734a:  ja         0x140007f15
0x0000000140007350:  add        rdx, 0x27
0x0000000140007354:  jmp        0x140007359
0x0000000140007356:  mov        rcx, rax
0x0000000140007359:  call       0x14001ed10
0x000000014000735e:  xorps      xmm0, xmm0
0x0000000140007361:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x0000000140007367:  mov        qword ptr [rsp + 0x58], rbx
0x000000014000736c:  mov        rdx, qword ptr [rbp + 0x38]
0x0000000140007370:  cmp        rdx, 0xf
0x0000000140007374:  jbe        0x1400073b5
0x0000000140007376:  mov        rcx, qword ptr [rbp + 0x20]
0x000000014000737a:  lea        rax, [rdx + 1]
0x000000014000737e:  cmp        rax, 0x1000
0x0000000140007384:  jb         0x1400073a2
0x0000000140007386:  mov        r8, qword ptr [rcx - 8]
0x000000014000738a:  sub        rcx, r8
0x000000014000738d:  lea        rax, [rcx - 8]
0x0000000140007391:  cmp        rax, 0x1f
0x0000000140007395:  ja         0x140007f1c
0x000000014000739b:  mov        eax, 0x28
0x00000001400073a0:  jmp        0x1400073aa
0x00000001400073a2:  mov        r8, rcx
0x00000001400073a5:  mov        eax, 1
0x00000001400073aa:  add        rdx, rax
0x00000001400073ad:  mov        rcx, r8
0x00000001400073b0:  call       0x14001ed10
0x00000001400073b5:  mov        qword ptr [rbp + 0x30], rbx
0x00000001400073b9:  mov        qword ptr [rbp + 0x38], 0xf
0x00000001400073c1:  mov        byte ptr [rbp + 0x20], 0
0x00000001400073c5:  lea        rcx, [rbp + 0x40]
0x00000001400073c9:  call       0x1400088c0
0x00000001400073ce:  nop        
0x00000001400073cf:  lea        rcx, [rbp + 0x1a0]
0x00000001400073d6:  call       0x1400088c0
0x00000001400073db:  nop        
0x00000001400073dc:  mov        rdx, qword ptr [rbp + 0x98]
0x00000001400073e3:  cmp        rdx, 0xf
0x00000001400073e7:  jbe        0x14000742b
0x00000001400073e9:  mov        rcx, qword ptr [rbp + 0x80]
0x00000001400073f0:  lea        rax, [rdx + 1]
0x00000001400073f4:  cmp        rax, 0x1000
0x00000001400073fa:  jb         0x140007418
0x00000001400073fc:  mov        r8, qword ptr [rcx - 8]
0x0000000140007400:  sub        rcx, r8
0x0000000140007403:  lea        rax, [rcx - 8]
0x0000000140007407:  cmp        rax, 0x1f
0x000000014000740b:  ja         0x140007ef2
0x0000000140007411:  mov        eax, 0x28
0x0000000140007416:  jmp        0x140007420
0x0000000140007418:  mov        r8, rcx
0x000000014000741b:  mov        eax, 1
0x0000000140007420:  add        rdx, rax
0x0000000140007423:  mov        rcx, r8
0x0000000140007426:  call       0x14001ed10
0x000000014000742b:  mov        qword ptr [rbp + 0x90], rbx
0x0000000140007432:  mov        qword ptr [rbp + 0x98], 0xf
0x000000014000743d:  mov        byte ptr [rbp + 0x80], 0
0x0000000140007444:  mov        rdx, qword ptr [rbp + 0xb8]
0x000000014000744b:  cmp        rdx, 0xf
0x000000014000744f:  jbe        0x140007494
0x0000000140007451:  mov        rcx, qword ptr [rbp + 0xa0]
0x0000000140007458:  lea        rax, [rdx + 1]
0x000000014000745c:  cmp        rax, 0x1000
0x0000000140007462:  jb         0x140007480
0x0000000140007464:  mov        r8, qword ptr [rcx - 8]
0x0000000140007468:  sub        rcx, r8
0x000000014000746b:  lea        rax, [rcx - 8]
0x000000014000746f:  cmp        rax, 0x1f
0x0000000140007473:  ja         0x140007ef9
0x0000000140007479:  mov        eax, 0x28
0x000000014000747e:  jmp        0x140007488
0x0000000140007480:  mov        r8, rcx
0x0000000140007483:  mov        eax, 1
0x0000000140007488:  add        rdx, rax
0x000000014000748b:  mov        rcx, r8
0x000000014000748e:  call       0x14001ed10
0x0000000140007493:  nop        
0x0000000140007494:  lea        rcx, [rbp - 0x20]
0x0000000140007498:  call       0x1400088c0
0x000000014000749d:  nop        
0x000000014000749e:  lea        rcx, [rbp + 0xe0]
0x00000001400074a5:  call       0x1400088c0
0x00000001400074aa:  nop        
0x00000001400074ab:  mov        rcx, qword ptr [rsp + 0x60]
0x00000001400074b0:  call       0x1400088c0
0x00000001400074b5:  movzx      eax, byte ptr [rsp + 0x41]
0x00000001400074ba:  jmp        0x140007e7d
0x00000001400074bf:  nop        
0x00000001400074c0:  mov        byte ptr [r9], 0
0x00000001400074c4:  lea        r9, [r9 + 1]
0x00000001400074c8:  sub        r10, 1
0x00000001400074cc:  jne        0x1400074c0
0x00000001400074ce:  nop        
0x00000001400074d0:  mov        byte ptr [rdi], 0
0x00000001400074d3:  lea        rdi, [rdi + 1]
0x00000001400074d7:  sub        r15, 1
0x00000001400074db:  jne        0x1400074d0
0x00000001400074dd:  mov        dword ptr [rip + 0x35dfa1], ebx
0x00000001400074e3:  mov        byte ptr [rip + 0x35df99], r15b
0x00000001400074ea:  mov        rdi, rbx
0x00000001400074ed:  movabs     r15, 0xa26c2182f82c35fe
0x00000001400074f7:  lea        r14, [rip + 0x35ea82]
0x00000001400074fe:  nop        
0x0000000140007500:  movzx      eax, byte ptr [rsi + rdi + 0x4e690]
0x0000000140007508:  mov        byte ptr [rsp + 0x40], al
0x000000014000750c:  mov        r8, rdi
0x000000014000750f:  mov        rdx, r15
0x0000000140007512:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007517:  call       0x140001f80
0x000000014000751c:  mov        byte ptr [r14 + rdi], al
0x0000000140007520:  inc        rdi
0x0000000140007523:  cmp        rdi, 0xa
0x0000000140007527:  jb         0x140007500
0x0000000140007529:  mov        rcx, r14
0x000000014000752c:  call       0x14003f010
0x0000000140007531:  mov        r8, rax
0x0000000140007534:  mov        rdx, r14
0x0000000140007537:  lea        rcx, [rip + 0x35c7b2]
0x000000014000753e:  call       0x140009070
0x0000000140007543:  nop        
0x0000000140007544:  mov        rax, qword ptr [rsp + 0x70]
0x0000000140007549:  test       rax, rax
0x000000014000754c:  je         0x14000758e
0x000000014000754e:  mov        rdx, qword ptr [rbp - 0x80]
0x0000000140007552:  sub        rdx, rax
0x0000000140007555:  cmp        rdx, 0x1000
0x000000014000755c:  jb         0x140007579
0x000000014000755e:  mov        rcx, qword ptr [rax - 8]
0x0000000140007562:  sub        rax, rcx
0x0000000140007565:  add        rax, -8
0x0000000140007569:  cmp        rax, 0x1f
0x000000014000756d:  ja         0x140007f07
0x0000000140007573:  add        rdx, 0x27
0x0000000140007577:  jmp        0x14000757c
0x0000000140007579:  mov        rcx, rax
0x000000014000757c:  call       0x14001ed10
0x0000000140007581:  xorps      xmm0, xmm0
0x0000000140007584:  movdqu     xmmword ptr [rsp + 0x70], xmm0
0x000000014000758a:  mov        qword ptr [rbp - 0x80], rbx
0x000000014000758e:  lea        rcx, [rbp + 0xc0]
0x0000000140007595:  call       0x1400088c0
0x000000014000759a:  nop        
0x000000014000759b:  mov        rdx, qword ptr [rbp - 0x28]
0x000000014000759f:  cmp        rdx, 0xf
0x00000001400075a3:  jbe        0x1400075e4
0x00000001400075a5:  mov        rcx, qword ptr [rbp - 0x40]
0x00000001400075a9:  lea        rax, [rdx + 1]
0x00000001400075ad:  cmp        rax, 0x1000
0x00000001400075b3:  jb         0x1400075d1
0x00000001400075b5:  mov        r8, qword ptr [rcx - 8]
0x00000001400075b9:  sub        rcx, r8
0x00000001400075bc:  lea        rax, [rcx - 8]
0x00000001400075c0:  cmp        rax, 0x1f
0x00000001400075c4:  ja         0x140007f0e
0x00000001400075ca:  mov        eax, 0x28
0x00000001400075cf:  jmp        0x1400075d9
0x00000001400075d1:  mov        r8, rcx
0x00000001400075d4:  mov        eax, 1
0x00000001400075d9:  add        rdx, rax
0x00000001400075dc:  mov        rcx, r8
0x00000001400075df:  call       0x14001ed10
0x00000001400075e4:  mov        qword ptr [rbp - 0x30], rbx
0x00000001400075e8:  mov        qword ptr [rbp - 0x28], 0xf
0x00000001400075f0:  mov        byte ptr [rbp - 0x40], 0
0x00000001400075f4:  mov        rax, qword ptr [rsp + 0x48]
0x00000001400075f9:  test       rax, rax
0x00000001400075fc:  je         0x140007640
0x00000001400075fe:  mov        rdx, qword ptr [rsp + 0x58]
0x0000000140007603:  sub        rdx, rax
0x0000000140007606:  cmp        rdx, 0x1000
0x000000014000760d:  jb         0x14000762a
0x000000014000760f:  mov        rcx, qword ptr [rax - 8]
0x0000000140007613:  sub        rax, rcx
0x0000000140007616:  add        rax, -8
0x000000014000761a:  cmp        rax, 0x1f
0x000000014000761e:  ja         0x140007f15
0x0000000140007624:  add        rdx, 0x27
0x0000000140007628:  jmp        0x14000762d
0x000000014000762a:  mov        rcx, rax
0x000000014000762d:  call       0x14001ed10
0x0000000140007632:  xorps      xmm0, xmm0
0x0000000140007635:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x000000014000763b:  mov        qword ptr [rsp + 0x58], rbx
0x0000000140007640:  mov        rdx, qword ptr [rbp + 0x38]
0x0000000140007644:  cmp        rdx, 0xf
0x0000000140007648:  jbe        0x140007689
0x000000014000764a:  mov        rcx, qword ptr [rbp + 0x20]
0x000000014000764e:  lea        rax, [rdx + 1]
0x0000000140007652:  cmp        rax, 0x1000
0x0000000140007658:  jb         0x140007676
0x000000014000765a:  mov        r8, qword ptr [rcx - 8]
0x000000014000765e:  sub        rcx, r8
0x0000000140007661:  lea        rax, [rcx - 8]
0x0000000140007665:  cmp        rax, 0x1f
0x0000000140007669:  ja         0x140007f1c
0x000000014000766f:  mov        eax, 0x28
0x0000000140007674:  jmp        0x14000767e
0x0000000140007676:  mov        r8, rcx
0x0000000140007679:  mov        eax, 1
0x000000014000767e:  add        rdx, rax
0x0000000140007681:  mov        rcx, r8
0x0000000140007684:  call       0x14001ed10
0x0000000140007689:  mov        qword ptr [rbp + 0x30], rbx
0x000000014000768d:  mov        qword ptr [rbp + 0x38], 0xf
0x0000000140007695:  mov        byte ptr [rbp + 0x20], 0
0x0000000140007699:  lea        rcx, [rbp + 0x40]
0x000000014000769d:  call       0x1400088c0
0x00000001400076a2:  nop        
0x00000001400076a3:  lea        rcx, [rbp + 0x1a0]
0x00000001400076aa:  call       0x1400088c0
0x00000001400076af:  nop        
0x00000001400076b0:  mov        rdx, qword ptr [rbp + 0x98]
0x00000001400076b7:  cmp        rdx, 0xf
0x00000001400076bb:  jbe        0x1400076ff
0x00000001400076bd:  mov        rcx, qword ptr [rbp + 0x80]
0x00000001400076c4:  lea        rax, [rdx + 1]
0x00000001400076c8:  cmp        rax, 0x1000
0x00000001400076ce:  jb         0x1400076ec
0x00000001400076d0:  mov        r8, qword ptr [rcx - 8]
0x00000001400076d4:  sub        rcx, r8
0x00000001400076d7:  lea        rax, [rcx - 8]
0x00000001400076db:  cmp        rax, 0x1f
0x00000001400076df:  ja         0x140007ef2
0x00000001400076e5:  mov        eax, 0x28
0x00000001400076ea:  jmp        0x1400076f4
0x00000001400076ec:  mov        r8, rcx
0x00000001400076ef:  mov        eax, 1
0x00000001400076f4:  add        rdx, rax
0x00000001400076f7:  mov        rcx, r8
0x00000001400076fa:  call       0x14001ed10
0x00000001400076ff:  mov        qword ptr [rbp + 0x90], rbx
0x0000000140007706:  mov        qword ptr [rbp + 0x98], 0xf
0x0000000140007711:  mov        byte ptr [rbp + 0x80], 0
0x0000000140007718:  mov        rdx, qword ptr [rbp + 0xb8]
0x000000014000771f:  cmp        rdx, 0xf
0x0000000140007723:  jbe        0x140007768
0x0000000140007725:  mov        rcx, qword ptr [rbp + 0xa0]
0x000000014000772c:  lea        rax, [rdx + 1]
0x0000000140007730:  cmp        rax, 0x1000
0x0000000140007736:  jb         0x140007754
0x0000000140007738:  mov        r8, qword ptr [rcx - 8]
0x000000014000773c:  sub        rcx, r8
0x000000014000773f:  lea        rax, [rcx - 8]
0x0000000140007743:  cmp        rax, 0x1f
0x0000000140007747:  ja         0x140007ef9
0x000000014000774d:  mov        eax, 0x28
0x0000000140007752:  jmp        0x14000775c
0x0000000140007754:  mov        r8, rcx
0x0000000140007757:  mov        eax, 1
0x000000014000775c:  add        rdx, rax
0x000000014000775f:  mov        rcx, r8
0x0000000140007762:  call       0x14001ed10
0x0000000140007767:  nop        
0x0000000140007768:  mov        rdx, qword ptr [rbp - 8]
0x000000014000776c:  cmp        rdx, 0xf
0x0000000140007770:  jbe        0x1400077b1
0x0000000140007772:  mov        rcx, qword ptr [rbp - 0x20]
0x0000000140007776:  lea        rax, [rdx + 1]
0x000000014000777a:  cmp        rax, 0x1000
0x0000000140007780:  jb         0x14000779e
0x0000000140007782:  mov        r8, qword ptr [rcx - 8]
0x0000000140007786:  sub        rcx, r8
0x0000000140007789:  lea        rax, [rcx - 8]
0x000000014000778d:  cmp        rax, 0x1f
0x0000000140007791:  ja         0x140007f00
0x0000000140007797:  mov        eax, 0x28
0x000000014000779c:  jmp        0x1400077a6
0x000000014000779e:  mov        r8, rcx
0x00000001400077a1:  mov        eax, 1
0x00000001400077a6:  add        rdx, rax
0x00000001400077a9:  mov        rcx, r8
0x00000001400077ac:  call       0x14001ed10
0x00000001400077b1:  mov        qword ptr [rbp - 0x10], rbx
0x00000001400077b5:  mov        qword ptr [rbp - 8], 0xf
0x00000001400077bd:  mov        byte ptr [rbp - 0x20], 0
0x00000001400077c1:  lea        rcx, [rbp + 0xe0]
0x00000001400077c8:  call       0x1400088c0
0x00000001400077cd:  nop        
0x00000001400077ce:  mov        rcx, qword ptr [rsp + 0x60]
0x00000001400077d3:  jmp        0x140007e76
0x00000001400077d8:  mov        rcx, qword ptr [rbp - 0x30]
0x00000001400077dc:  lea        rax, [rbp - 0x40]
0x00000001400077e0:  cmp        qword ptr [rbp - 0x28], 0xf
0x00000001400077e5:  cmova      rax, qword ptr [rbp - 0x40]
0x00000001400077ea:  test       rcx, rcx
0x00000001400077ed:  je         0x1400077fd
0x00000001400077ef:  nop        
0x00000001400077f0:  mov        byte ptr [rax], 0
0x00000001400077f3:  lea        rax, [rax + 1]
0x00000001400077f7:  sub        rcx, 1
0x00000001400077fb:  jne        0x1400077f0
0x00000001400077fd:  mov        rdi, rbx
0x0000000140007800:  movabs     r15, 0x95b2bc60994efb3c
0x000000014000780a:  lea        r14, [rip + 0x35e95f]
0x0000000140007811:  movzx      eax, byte ptr [rsi + rdi + 0x4eb60]
0x0000000140007819:  mov        byte ptr [rsp + 0x40], al
0x000000014000781d:  mov        r8, rdi
0x0000000140007820:  mov        rdx, r15
0x0000000140007823:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007828:  call       0x140001f80
0x000000014000782d:  mov        byte ptr [r14 + rdi], al
0x0000000140007831:  inc        rdi
0x0000000140007834:  cmp        rdi, 0xf
0x0000000140007838:  jb         0x140007811
0x000000014000783a:  mov        rcx, r14
0x000000014000783d:  call       0x14003f010
0x0000000140007842:  mov        r8, rax
0x0000000140007845:  mov        rdx, r14
0x0000000140007848:  lea        rcx, [rip + 0x35c4a1]
0x000000014000784f:  call       0x140009070
0x0000000140007854:  nop        
0x0000000140007855:  mov        rax, qword ptr [rsp + 0x70]
0x000000014000785a:  test       rax, rax
0x000000014000785d:  je         0x14000789f
0x000000014000785f:  mov        rdx, qword ptr [rbp - 0x80]
0x0000000140007863:  sub        rdx, rax
0x0000000140007866:  cmp        rdx, 0x1000
0x000000014000786d:  jb         0x14000788a
0x000000014000786f:  mov        rcx, qword ptr [rax - 8]
0x0000000140007873:  sub        rax, rcx
0x0000000140007876:  add        rax, -8
0x000000014000787a:  cmp        rax, 0x1f
0x000000014000787e:  ja         0x140007f07
0x0000000140007884:  add        rdx, 0x27
0x0000000140007888:  jmp        0x14000788d
0x000000014000788a:  mov        rcx, rax
0x000000014000788d:  call       0x14001ed10
0x0000000140007892:  xorps      xmm0, xmm0
0x0000000140007895:  movdqu     xmmword ptr [rsp + 0x70], xmm0
0x000000014000789b:  mov        qword ptr [rbp - 0x80], rbx
0x000000014000789f:  lea        rcx, [rbp + 0xc0]
0x00000001400078a6:  call       0x1400088c0
0x00000001400078ab:  nop        
0x00000001400078ac:  mov        rdx, qword ptr [rbp - 0x28]
0x00000001400078b0:  cmp        rdx, 0xf
0x00000001400078b4:  jbe        0x1400078f5
0x00000001400078b6:  mov        rcx, qword ptr [rbp - 0x40]
0x00000001400078ba:  lea        rax, [rdx + 1]
0x00000001400078be:  cmp        rax, 0x1000
0x00000001400078c4:  jb         0x1400078e2
0x00000001400078c6:  mov        r8, qword ptr [rcx - 8]
0x00000001400078ca:  sub        rcx, r8
0x00000001400078cd:  lea        rax, [rcx - 8]
0x00000001400078d1:  cmp        rax, 0x1f
0x00000001400078d5:  ja         0x140007f0e
0x00000001400078db:  mov        eax, 0x28
0x00000001400078e0:  jmp        0x1400078ea
0x00000001400078e2:  mov        r8, rcx
0x00000001400078e5:  mov        eax, 1
0x00000001400078ea:  add        rdx, rax
0x00000001400078ed:  mov        rcx, r8
0x00000001400078f0:  call       0x14001ed10
0x00000001400078f5:  mov        qword ptr [rbp - 0x30], rbx
0x00000001400078f9:  mov        qword ptr [rbp - 0x28], 0xf
0x0000000140007901:  mov        byte ptr [rbp - 0x40], 0
0x0000000140007905:  mov        rax, qword ptr [rsp + 0x48]
0x000000014000790a:  test       rax, rax
0x000000014000790d:  je         0x140007951
0x000000014000790f:  mov        rdx, qword ptr [rsp + 0x58]
0x0000000140007914:  sub        rdx, rax
0x0000000140007917:  cmp        rdx, 0x1000
0x000000014000791e:  jb         0x14000793b
0x0000000140007920:  mov        rcx, qword ptr [rax - 8]
0x0000000140007924:  sub        rax, rcx
0x0000000140007927:  add        rax, -8
0x000000014000792b:  cmp        rax, 0x1f
0x000000014000792f:  ja         0x140007f15
0x0000000140007935:  add        rdx, 0x27
0x0000000140007939:  jmp        0x14000793e
0x000000014000793b:  mov        rcx, rax
0x000000014000793e:  call       0x14001ed10
0x0000000140007943:  xorps      xmm0, xmm0
0x0000000140007946:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x000000014000794c:  mov        qword ptr [rsp + 0x58], rbx
0x0000000140007951:  mov        rdx, qword ptr [rbp + 0x38]
0x0000000140007955:  cmp        rdx, 0xf
0x0000000140007959:  jbe        0x14000799a
0x000000014000795b:  mov        rcx, qword ptr [rbp + 0x20]
0x000000014000795f:  lea        rax, [rdx + 1]
0x0000000140007963:  cmp        rax, 0x1000
0x0000000140007969:  jb         0x140007987
0x000000014000796b:  mov        r8, qword ptr [rcx - 8]
0x000000014000796f:  sub        rcx, r8
0x0000000140007972:  lea        rax, [rcx - 8]
0x0000000140007976:  cmp        rax, 0x1f
0x000000014000797a:  ja         0x140007f1c
0x0000000140007980:  mov        eax, 0x28
0x0000000140007985:  jmp        0x14000798f
0x0000000140007987:  mov        r8, rcx
0x000000014000798a:  mov        eax, 1
0x000000014000798f:  add        rdx, rax
0x0000000140007992:  mov        rcx, r8
0x0000000140007995:  call       0x14001ed10
0x000000014000799a:  mov        qword ptr [rbp + 0x30], rbx
0x000000014000799e:  mov        qword ptr [rbp + 0x38], 0xf
0x00000001400079a6:  mov        byte ptr [rbp + 0x20], 0
0x00000001400079aa:  lea        rcx, [rbp + 0x40]
0x00000001400079ae:  call       0x1400088c0
0x00000001400079b3:  nop        
0x00000001400079b4:  lea        rcx, [rbp + 0x1a0]
0x00000001400079bb:  call       0x1400088c0
0x00000001400079c0:  jmp        0x140007d58
0x00000001400079c5:  mov        rcx, qword ptr [rbp - 0x10]
0x00000001400079c9:  lea        rax, [rbp - 0x20]
0x00000001400079cd:  cmp        qword ptr [rbp - 8], 0xf
0x00000001400079d2:  cmova      rax, qword ptr [rbp - 0x20]
0x00000001400079d7:  test       rcx, rcx
0x00000001400079da:  je         0x1400079ed
0x00000001400079dc:  nop        dword ptr [rax]
0x00000001400079e0:  mov        byte ptr [rax], 0
0x00000001400079e3:  lea        rax, [rax + 1]
0x00000001400079e7:  sub        rcx, 1
0x00000001400079eb:  jne        0x1400079e0
0x00000001400079ed:  lea        rax, [rbp + 0x1f0]
0x00000001400079f4:  nop        dword ptr [rax]
0x00000001400079f8:  nop        dword ptr [rax + rax]
0x0000000140007a00:  mov        byte ptr [rax], 0
0x0000000140007a03:  lea        rax, [rax + 1]
0x0000000140007a07:  sub        r15, 1
0x0000000140007a0b:  jne        0x140007a00
0x0000000140007a0d:  mov        rdi, rbx
0x0000000140007a10:  cmp        dword ptr [rbp + 0x140], r15d
0x0000000140007a17:  jge        0x140007a5b
0x0000000140007a19:  movabs     r15, 0x6d7e1091176e66f4
0x0000000140007a23:  lea        r14, [rip + 0x35e716]
0x0000000140007a2a:  nop        word ptr [rax + rax]
0x0000000140007a30:  movzx      eax, byte ptr [rsi + rdi + 0x4e6f0]
0x0000000140007a38:  mov        byte ptr [rsp + 0x40], al
0x0000000140007a3c:  mov        r8, rdi
0x0000000140007a3f:  mov        rdx, r15
0x0000000140007a42:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007a47:  call       0x140001f80
0x0000000140007a4c:  mov        byte ptr [r14 + rdi], al
0x0000000140007a50:  inc        rdi
0x0000000140007a53:  cmp        rdi, 0xc
0x0000000140007a57:  jb         0x140007a30
0x0000000140007a59:  jmp        0x140007a99
0x0000000140007a5b:  movabs     r15, 0x8c2fc25ff327c4a8
0x0000000140007a65:  lea        r14, [rip + 0x35e4bc]
0x0000000140007a6c:  nop        dword ptr [rax]
0x0000000140007a70:  movzx      eax, byte ptr [rsi + rdi + 0x4eb50]
0x0000000140007a78:  mov        byte ptr [rsp + 0x40], al
0x0000000140007a7c:  mov        r8, rdi
0x0000000140007a7f:  mov        rdx, r15
0x0000000140007a82:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007a87:  call       0x140001f80
0x0000000140007a8c:  mov        byte ptr [r14 + rdi], al
0x0000000140007a90:  inc        rdi
0x0000000140007a93:  cmp        rdi, 0xf
0x0000000140007a97:  jb         0x140007a70
0x0000000140007a99:  mov        rcx, r14
0x0000000140007a9c:  call       0x14003f010
0x0000000140007aa1:  mov        r8, rax
0x0000000140007aa4:  mov        rdx, r14
0x0000000140007aa7:  lea        rcx, [rip + 0x35c242]
0x0000000140007aae:  call       0x140009070
0x0000000140007ab3:  cmp        dword ptr [rbp + 0x140], 0
0x0000000140007aba:  setge      dil
0x0000000140007abe:  add        dil, 0xa
0x0000000140007ac2:  lea        rcx, [rbp + 0x168]
0x0000000140007ac9:  call       0x1400080b0
0x0000000140007ace:  lea        rcx, [rbp + 0x148]
0x0000000140007ad5:  call       0x1400088c0
0x0000000140007ada:  nop        
0x0000000140007adb:  mov        rdx, qword ptr [rbp + 0x18]
0x0000000140007adf:  cmp        rdx, 0xf
0x0000000140007ae3:  jbe        0x140007b24
0x0000000140007ae5:  mov        rcx, qword ptr [rbp]
0x0000000140007ae9:  lea        rax, [rdx + 1]
0x0000000140007aed:  cmp        rax, 0x1000
0x0000000140007af3:  jb         0x140007b11
0x0000000140007af5:  mov        r8, qword ptr [rcx - 8]
0x0000000140007af9:  sub        rcx, r8
0x0000000140007afc:  lea        rax, [rcx - 8]
0x0000000140007b00:  cmp        rax, 0x1f
0x0000000140007b04:  ja         0x140007f23
0x0000000140007b0a:  mov        eax, 0x28
0x0000000140007b0f:  jmp        0x140007b19
0x0000000140007b11:  mov        r8, rcx
0x0000000140007b14:  mov        eax, 1
0x0000000140007b19:  add        rdx, rax
0x0000000140007b1c:  mov        rcx, r8
0x0000000140007b1f:  call       0x14001ed10
0x0000000140007b24:  mov        qword ptr [rbp + 0x10], rbx
0x0000000140007b28:  mov        qword ptr [rbp + 0x18], 0xf
0x0000000140007b30:  mov        byte ptr [rbp], 0
0x0000000140007b34:  mov        rdx, qword ptr [rbp + 0x78]
0x0000000140007b38:  cmp        rdx, 0xf
0x0000000140007b3c:  jbe        0x140007b7e
0x0000000140007b3e:  mov        rcx, qword ptr [rbp + 0x60]
0x0000000140007b42:  lea        rax, [rdx + 1]
0x0000000140007b46:  cmp        rax, 0x1000
0x0000000140007b4c:  jb         0x140007b6a
0x0000000140007b4e:  mov        r8, qword ptr [rcx - 8]
0x0000000140007b52:  sub        rcx, r8
0x0000000140007b55:  lea        rax, [rcx - 8]
0x0000000140007b59:  cmp        rax, 0x1f
0x0000000140007b5d:  ja         0x140007f2a
0x0000000140007b63:  mov        eax, 0x28
0x0000000140007b68:  jmp        0x140007b72
0x0000000140007b6a:  mov        r8, rcx
0x0000000140007b6d:  mov        eax, 1
0x0000000140007b72:  add        rdx, rax
0x0000000140007b75:  mov        rcx, r8
0x0000000140007b78:  call       0x14001ed10
0x0000000140007b7d:  nop        
0x0000000140007b7e:  mov        rdx, qword ptr [rbp + 0x58]
0x0000000140007b82:  cmp        rdx, 0xf
0x0000000140007b86:  jbe        0x140007bc7
0x0000000140007b88:  mov        rcx, qword ptr [rbp + 0x40]
0x0000000140007b8c:  lea        rax, [rdx + 1]
0x0000000140007b90:  cmp        rax, 0x1000
0x0000000140007b96:  jb         0x140007bb4
0x0000000140007b98:  mov        r8, qword ptr [rcx - 8]
0x0000000140007b9c:  sub        rcx, r8
0x0000000140007b9f:  lea        rax, [rcx - 8]
0x0000000140007ba3:  cmp        rax, 0x1f
0x0000000140007ba7:  ja         0x140007f31
0x0000000140007bad:  mov        eax, 0x28
0x0000000140007bb2:  jmp        0x140007bbc
0x0000000140007bb4:  mov        r8, rcx
0x0000000140007bb7:  mov        eax, 1
0x0000000140007bbc:  add        rdx, rax
0x0000000140007bbf:  mov        rcx, r8
0x0000000140007bc2:  call       0x14001ed10
0x0000000140007bc7:  mov        qword ptr [rbp + 0x50], rbx
0x0000000140007bcb:  mov        qword ptr [rbp + 0x58], 0xf
0x0000000140007bd3:  mov        byte ptr [rbp + 0x40], 0
0x0000000140007bd7:  lea        rcx, [rbp + 0x80]
0x0000000140007bde:  call       0x1400088c0
0x0000000140007be3:  nop        
0x0000000140007be4:  lea        rcx, [rbp + 0xa0]
0x0000000140007beb:  call       0x1400088c0
0x0000000140007bf0:  nop        
0x0000000140007bf1:  lea        rcx, [rbp - 0x20]
0x0000000140007bf5:  call       0x1400088c0
0x0000000140007bfa:  nop        
0x0000000140007bfb:  lea        rcx, [rbp + 0xe0]
0x0000000140007c02:  call       0x1400088c0
0x0000000140007c07:  nop        
0x0000000140007c08:  mov        rcx, qword ptr [rsp + 0x60]
0x0000000140007c0d:  call       0x1400088c0
0x0000000140007c12:  movzx      eax, dil
0x0000000140007c16:  jmp        0x140007e7d
0x0000000140007c1b:  mov        rcx, qword ptr [rbp - 0x10]
0x0000000140007c1f:  lea        rax, [rbp - 0x20]
0x0000000140007c23:  cmp        qword ptr [rbp - 8], 0xf
0x0000000140007c28:  cmova      rax, qword ptr [rbp - 0x20]
0x0000000140007c2d:  test       rcx, rcx
0x0000000140007c30:  je         0x140007c3f
0x0000000140007c32:  mov        byte ptr [rax], 0
0x0000000140007c35:  lea        rax, [rax + 1]
0x0000000140007c39:  sub        rcx, 1
0x0000000140007c3d:  jne        0x140007c32
0x0000000140007c3f:  lea        rax, [rbp + 0x1f0]
0x0000000140007c46:  nop        word ptr [rax + rax]
0x0000000140007c50:  mov        byte ptr [rax], 0
0x0000000140007c53:  lea        rax, [rax + 1]
0x0000000140007c57:  sub        r15, 1
0x0000000140007c5b:  jne        0x140007c50
0x0000000140007c5d:  mov        rdi, rbx
0x0000000140007c60:  movabs     r15, 0x400bf7a22ce5606f
0x0000000140007c6a:  lea        r14, [rip + 0x35e477]
0x0000000140007c71:  movzx      eax, byte ptr [rsi + rdi + 0x4ead0]
0x0000000140007c79:  mov        byte ptr [rsp + 0x40], al
0x0000000140007c7d:  mov        r8, rdi
0x0000000140007c80:  mov        rdx, r15
0x0000000140007c83:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007c88:  call       0x140001f80
0x0000000140007c8d:  mov        byte ptr [r14 + rdi], al
0x0000000140007c91:  inc        rdi
0x0000000140007c94:  cmp        rdi, 0xf
0x0000000140007c98:  jb         0x140007c71
0x0000000140007c9a:  mov        rcx, r14
0x0000000140007c9d:  call       0x14003f010
0x0000000140007ca2:  mov        r8, rax
0x0000000140007ca5:  mov        rdx, r14
0x0000000140007ca8:  lea        rcx, [rip + 0x35c041]
0x0000000140007caf:  call       0x140009070
0x0000000140007cb4:  nop        
0x0000000140007cb5:  mov        rdx, qword ptr [rbp + 0x78]
0x0000000140007cb9:  cmp        rdx, 0xf
0x0000000140007cbd:  jbe        0x140007cff
0x0000000140007cbf:  mov        rcx, qword ptr [rbp + 0x60]
0x0000000140007cc3:  lea        rax, [rdx + 1]
0x0000000140007cc7:  cmp        rax, 0x1000
0x0000000140007ccd:  jb         0x140007ceb
0x0000000140007ccf:  mov        r8, qword ptr [rcx - 8]
0x0000000140007cd3:  sub        rcx, r8
0x0000000140007cd6:  lea        rax, [rcx - 8]
0x0000000140007cda:  cmp        rax, 0x1f
0x0000000140007cde:  ja         0x140007f2a
0x0000000140007ce4:  mov        eax, 0x28
0x0000000140007ce9:  jmp        0x140007cf3
0x0000000140007ceb:  mov        r8, rcx
0x0000000140007cee:  mov        eax, 1
0x0000000140007cf3:  add        rdx, rax
0x0000000140007cf6:  mov        rcx, r8
0x0000000140007cf9:  call       0x14001ed10
0x0000000140007cfe:  nop        
0x0000000140007cff:  mov        rdx, qword ptr [rbp + 0x58]
0x0000000140007d03:  cmp        rdx, 0xf
0x0000000140007d07:  jbe        0x140007d48
0x0000000140007d09:  mov        rcx, qword ptr [rbp + 0x40]
0x0000000140007d0d:  lea        rax, [rdx + 1]
0x0000000140007d11:  cmp        rax, 0x1000
0x0000000140007d17:  jb         0x140007d35
0x0000000140007d19:  mov        r8, qword ptr [rcx - 8]
0x0000000140007d1d:  sub        rcx, r8
0x0000000140007d20:  lea        rax, [rcx - 8]
0x0000000140007d24:  cmp        rax, 0x1f
0x0000000140007d28:  ja         0x140007f31
0x0000000140007d2e:  mov        eax, 0x28
0x0000000140007d33:  jmp        0x140007d3d
0x0000000140007d35:  mov        r8, rcx
0x0000000140007d38:  mov        eax, 1
0x0000000140007d3d:  add        rdx, rax
0x0000000140007d40:  mov        rcx, r8
0x0000000140007d43:  call       0x14001ed10
0x0000000140007d48:  mov        qword ptr [rbp + 0x50], rbx
0x0000000140007d4c:  mov        qword ptr [rbp + 0x58], 0xf
0x0000000140007d54:  mov        byte ptr [rbp + 0x40], 0
0x0000000140007d58:  lea        rcx, [rbp + 0x80]
0x0000000140007d5f:  call       0x1400088c0
0x0000000140007d64:  nop        
0x0000000140007d65:  lea        rcx, [rbp + 0xa0]
0x0000000140007d6c:  call       0x1400088c0
0x0000000140007d71:  nop        
0x0000000140007d72:  lea        rcx, [rbp - 0x20]
0x0000000140007d76:  call       0x1400088c0
0x0000000140007d7b:  nop        
0x0000000140007d7c:  lea        rcx, [rbp + 0xe0]
0x0000000140007d83:  call       0x1400088c0
0x0000000140007d88:  nop        
0x0000000140007d89:  mov        rcx, qword ptr [rsp + 0x60]
0x0000000140007d8e:  call       0x1400088c0
0x0000000140007d93:  mov        al, 0xb
0x0000000140007d95:  jmp        0x140007e7d
0x0000000140007d9a:  mov        rcx, qword ptr [r15 + 0x10]
0x0000000140007d9e:  cmp        qword ptr [r15 + 0x18], 0xf
0x0000000140007da3:  jbe        0x140007daa
0x0000000140007da5:  mov        rax, qword ptr [r15]
0x0000000140007da8:  jmp        0x140007dad
0x0000000140007daa:  mov        rax, r15
0x0000000140007dad:  test       rcx, rcx
0x0000000140007db0:  je         0x140007dbe
0x0000000140007db2:  mov        byte ptr [rax], bl
0x0000000140007db4:  lea        rax, [rax + 1]
0x0000000140007db8:  sub        rcx, 1
0x0000000140007dbc:  jne        0x140007db2
0x0000000140007dbe:  lea        rsi, [rip - 0x7dc5]
0x0000000140007dc5:  movabs     r14, 0xc9b35f0a880f3fbd
0x0000000140007dcf:  lea        rdi, [rip + 0x35df92]
0x0000000140007dd6:  nop        word ptr [rax + rax]
0x0000000140007de0:  movzx      eax, byte ptr [rsi + rbx + 0x4ea58]
0x0000000140007de8:  mov        byte ptr [rsp + 0x40], al
0x0000000140007dec:  mov        r8, rbx
0x0000000140007def:  mov        rdx, r14
0x0000000140007df2:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007df7:  call       0x140001f80
0x0000000140007dfc:  mov        byte ptr [rdi + rbx], al
0x0000000140007dff:  inc        rbx
0x0000000140007e02:  cmp        rbx, 0xa
0x0000000140007e06:  jb         0x140007de0
0x0000000140007e08:  jmp        0x140007e58
0x0000000140007e0a:  xor        ebx, ebx
0x0000000140007e0c:  lea        rsi, [rip - 0x7e13]
0x0000000140007e13:  movabs     r14, 0xf6cccc70ef571f2b
0x0000000140007e1d:  lea        rdi, [rip + 0x35df84]
0x0000000140007e24:  nop        dword ptr [rax]
0x0000000140007e28:  nop        dword ptr [rax + rax]
0x0000000140007e30:  movzx      eax, byte ptr [rsi + rbx + 0x4e948]
0x0000000140007e38:  mov        byte ptr [rsp + 0x40], al
0x0000000140007e3c:  mov        r8, rbx
0x0000000140007e3f:  mov        rdx, r14
0x0000000140007e42:  movzx      ecx, byte ptr [rsp + 0x40]
0x0000000140007e47:  call       0x140001f80
0x0000000140007e4c:  mov        byte ptr [rdi + rbx], al
0x0000000140007e4f:  inc        rbx
0x0000000140007e52:  cmp        rbx, 0xa
0x0000000140007e56:  jb         0x140007e30
0x0000000140007e58:  mov        rcx, rdi
0x0000000140007e5b:  call       0x14003f010
0x0000000140007e60:  mov        r8, rax
0x0000000140007e63:  mov        rdx, rdi
0x0000000140007e66:  lea        rcx, [rip + 0x35be83]
0x0000000140007e6d:  call       0x140009070
0x0000000140007e72:  nop        
0x0000000140007e73:  mov        rcx, r15
0x0000000140007e76:  call       0x1400088c0
0x0000000140007e7b:  mov        al, 0xc
0x0000000140007e7d:  mov        rcx, qword ptr [rbp + 0x288]
0x0000000140007e84:  xor        rcx, rsp
0x0000000140007e87:  call       0x14001ea10
0x0000000140007e8c:  movaps     xmm6, xmmword ptr [rsp + 0x3a0]
0x0000000140007e94:  movaps     xmm7, xmmword ptr [rsp + 0x390]
0x0000000140007e9c:  add        rsp, 0x3b8
0x0000000140007ea3:  pop        r15
0x0000000140007ea5:  pop        r14
0x0000000140007ea7:  pop        r13
0x0000000140007ea9:  pop        r12
0x0000000140007eab:  pop        rdi
0x0000000140007eac:  pop        rsi
0x0000000140007ead:  pop        rbx
0x0000000140007eae:  pop        rbp
0x0000000140007eaf:  ret        
0x0000000140007eb0:  call       0x140001c00
0x0000000140007eb5:  nop        
0x0000000140007eb6:  mov        ecx, 5
0x0000000140007ebb:  int        0x29
0x0000000140007ebd:  mov        ecx, 5
0x0000000140007ec2:  int        0x29
0x0000000140007ec4:  call       0x140001b60
0x0000000140007ec9:  nop        
0x0000000140007eca:  mov        ecx, 5
0x0000000140007ecf:  int        0x29
0x0000000140007ed1:  mov        ecx, 5
0x0000000140007ed6:  int        0x29
0x0000000140007ed8:  call       0x140001c00
0x0000000140007edd:  int3       
0x0000000140007ede:  call       0x140001b60
0x0000000140007ee3:  int3       
0x0000000140007ee4:  mov        ecx, 5
0x0000000140007ee9:  int        0x29
0x0000000140007eeb:  mov        ecx, 5
0x0000000140007ef0:  int        0x29
0x0000000140007ef2:  mov        ecx, 5
0x0000000140007ef7:  int        0x29
0x0000000140007ef9:  mov        ecx, 5
0x0000000140007efe:  int        0x29
0x0000000140007f00:  mov        ecx, 5
0x0000000140007f05:  int        0x29
0x0000000140007f07:  mov        ecx, 5
0x0000000140007f0c:  int        0x29
0x0000000140007f0e:  mov        ecx, 5
0x0000000140007f13:  int        0x29
0x0000000140007f15:  mov        ecx, 5
0x0000000140007f1a:  int        0x29
0x0000000140007f1c:  mov        ecx, 5
0x0000000140007f21:  int        0x29
0x0000000140007f23:  mov        ecx, 5
0x0000000140007f28:  int        0x29
0x0000000140007f2a:  mov        ecx, 5
0x0000000140007f2f:  int        0x29
0x0000000140007f31:  mov        ecx, 5
0x0000000140007f36:  int        0x29
0x0000000140007f38:  int3       
0x0000000140007f39:  int3       
0x0000000140007f3a:  int3       
0x0000000140007f3b:  int3       
0x0000000140007f3c:  int3       
0x0000000140007f3d:  int3       
0x0000000140007f3e:  int3       
0x0000000140007f3f:  int3       
0x0000000140007f40:  mov        qword ptr [rsp + 8], rcx
0x0000000140007f45:  push       rbx
0x0000000140007f46:  push       rsi
0x0000000140007f47:  push       rdi
0x0000000140007f48:  push       r14
0x0000000140007f4a:  sub        rsp, 0x28
0x0000000140007f4e:  xor        ebx, ebx
0x0000000140007f50:  lea        r14, [rip + 0x468a1]
0x0000000140007f57:  movabs     rsi, 0xf2a9e13afa01926c
0x0000000140007f61:  lea        rdi, [rip + 0x35dec0]
0x0000000140007f68:  nop        dword ptr [rax + rax]
0x0000000140007f70:  movzx      eax, byte ptr [r14 + rbx]
0x0000000140007f75:  mov        r8, rbx
0x0000000140007f78:  mov        byte ptr [rsp + 0x50], al
0x0000000140007f7c:  mov        rdx, rsi
0x0000000140007f7f:  movzx      ecx, byte ptr [rsp + 0x50]
0x0000000140007f84:  call       0x140001f80
0x0000000140007f89:  mov        byte ptr [rdi + rbx], al
0x0000000140007f8c:  inc        rbx
0x0000000140007f8f:  cmp        rbx, 0xe
0x0000000140007f93:  jb         0x140007f70
0x0000000140007f95:  mov        rax, rdi
0x0000000140007f98:  add        rsp, 0x28
0x0000000140007f9c:  pop        r14
0x0000000140007f9e:  pop        rdi
0x0000000140007f9f:  pop        rsi
0x0000000140007fa0:  pop        rbx
0x0000000140007fa1:  ret        
0x0000000140007fa2:  int3       
0x0000000140007fa3:  int3       
0x0000000140007fa4:  int3       
0x0000000140007fa5:  int3       
0x0000000140007fa6:  int3       
0x0000000140007fa7:  int3       
0x0000000140007fa8:  int3       
0x0000000140007fa9:  int3       
0x0000000140007faa:  int3       
0x0000000140007fab:  int3       
0x0000000140007fac:  int3       
0x0000000140007fad:  int3       
0x0000000140007fae:  int3       
0x0000000140007faf:  int3       
0x0000000140007fb0:  mov        qword ptr [rsp + 8], rcx
0x0000000140007fb5:  push       rbx
0x0000000140007fb6:  push       rsi
0x0000000140007fb7:  push       rdi
0x0000000140007fb8:  push       r14
0x0000000140007fba:  sub        rsp, 0x28
0x0000000140007fbe:  xor        ebx, ebx
0x0000000140007fc0:  lea        r14, [rip + 0x468f1]
0x0000000140007fc7:  movabs     rsi, 0xdffa2fef60910988
0x0000000140007fd1:  lea        rdi, [rip + 0x35dff8]
0x0000000140007fd8:  nop        dword ptr [rax + rax]
0x0000000140007fe0:  movzx      eax, byte ptr [r14 + rbx]
0x0000000140007fe5:  mov        r8, rbx
0x0000000140007fe8:  mov        byte ptr [rsp + 0x50], al
0x0000000140007fec:  mov        rdx, rsi
0x0000000140007fef:  movzx      ecx, byte ptr [rsp + 0x50]
0x0000000140007ff4:  call       0x140001f80
0x0000000140007ff9:  mov        byte ptr [rdi + rbx], al
0x0000000140007ffc:  inc        rbx
0x0000000140007fff:  cmp        rbx, 0xd
0x0000000140008003:  jb         0x140007fe0
0x0000000140008005:  mov        rax, rdi
0x0000000140008008:  add        rsp, 0x28
0x000000014000800c:  pop        r14
0x000000014000800e:  pop        rdi
0x000000014000800f:  pop        rsi
0x0000000140008010:  pop        rbx
0x0000000140008011:  ret        
