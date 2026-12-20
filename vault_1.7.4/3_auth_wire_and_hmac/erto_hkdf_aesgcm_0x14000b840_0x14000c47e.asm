0x000000014000b840:  push       rbx
0x000000014000b842:  push       rbp
0x000000014000b843:  push       rsi
0x000000014000b844:  push       rdi
0x000000014000b845:  sub        rsp, 0x58
0x000000014000b849:  cmp        byte ptr [rip + 0x359cb8], 0
0x000000014000b850:  mov        rsi, r9
0x000000014000b853:  mov        rbp, r8
0x000000014000b856:  mov        rbx, rdx
0x000000014000b859:  mov        rdi, rcx
0x000000014000b85c:  je         0x14000b8cd
0x000000014000b85e:  mov        rax, qword ptr [rip + 0x359c3b]
0x000000014000b865:  lea        rdx, [rip + 0x43344]
0x000000014000b86c:  mov        r9d, 8
0x000000014000b872:  mov        qword ptr [rsp + 0x48], 0
0x000000014000b87b:  xor        r8d, r8d
0x000000014000b87e:  lea        rcx, [rsp + 0x48]
0x000000014000b883:  call       rax
0x000000014000b885:  test       eax, eax
0x000000014000b887:  jne        0x14000b8cd
0x000000014000b889:  mov        rax, qword ptr [rip + 0x359c30]
0x000000014000b890:  lea        rdx, [rsp + 0x40]
0x000000014000b895:  mov        rcx, qword ptr [rsp + 0x48]
0x000000014000b89a:  xor        r9d, r9d
0x000000014000b89d:  mov        dword ptr [rsp + 0x30], 0
0x000000014000b8a5:  xor        r8d, r8d
0x000000014000b8a8:  mov        dword ptr [rsp + 0x28], ebx
0x000000014000b8ac:  mov        qword ptr [rsp + 0x20], rdi
0x000000014000b8b1:  mov        qword ptr [rsp + 0x40], 0
0x000000014000b8ba:  call       rax
0x000000014000b8bc:  test       eax, eax
0x000000014000b8be:  je         0x14000b8d8
0x000000014000b8c0:  mov        rcx, qword ptr [rsp + 0x48]
0x000000014000b8c5:  xor        edx, edx
0x000000014000b8c7:  call       qword ptr [rip + 0x359bdb]
0x000000014000b8cd:  xor        al, al
0x000000014000b8cf:  add        rsp, 0x58
0x000000014000b8d3:  pop        rdi
0x000000014000b8d4:  pop        rsi
0x000000014000b8d5:  pop        rbp
0x000000014000b8d6:  pop        rbx
0x000000014000b8d7:  ret        
0x000000014000b8d8:  mov        rcx, qword ptr [rsp + 0x40]
0x000000014000b8dd:  mov        r8d, esi
0x000000014000b8e0:  xor        r9d, r9d
0x000000014000b8e3:  mov        rdx, rbp
0x000000014000b8e6:  call       qword ptr [rip + 0x359bdc]
0x000000014000b8ec:  mov        rdx, qword ptr [rsp + 0xa0]
0x000000014000b8f4:  xor        r9d, r9d
0x000000014000b8f7:  mov        rcx, qword ptr [rsp + 0x40]
0x000000014000b8fc:  mov        r8d, 0x20
0x000000014000b902:  call       qword ptr [rip + 0x359bc8]
0x000000014000b908:  mov        rcx, qword ptr [rsp + 0x40]
0x000000014000b90d:  call       qword ptr [rip + 0x359bc5]
0x000000014000b913:  mov        rcx, qword ptr [rsp + 0x48]
0x000000014000b918:  xor        edx, edx
0x000000014000b91a:  call       qword ptr [rip + 0x359b88]
0x000000014000b920:  mov        al, 1
0x000000014000b922:  add        rsp, 0x58
0x000000014000b926:  pop        rdi
0x000000014000b927:  pop        rsi
0x000000014000b928:  pop        rbp
0x000000014000b929:  pop        rbx
0x000000014000b92a:  ret        
0x000000014000b92b:  int3       
0x000000014000b92c:  int3       
0x000000014000b92d:  int3       
0x000000014000b92e:  int3       
0x000000014000b92f:  int3       
0x000000014000b930:  push       rbp
0x000000014000b932:  push       rbx
0x000000014000b933:  push       rsi
0x000000014000b934:  push       rdi
0x000000014000b935:  push       r12
0x000000014000b937:  push       r13
0x000000014000b939:  push       r14
0x000000014000b93b:  push       r15
0x000000014000b93d:  lea        rbp, [rsp - 7]
0x000000014000b942:  sub        rsp, 0xe8
0x000000014000b949:  mov        rax, qword ptr [rip + 0x357770]
0x000000014000b950:  xor        rax, rsp
0x000000014000b953:  mov        qword ptr [rbp - 9], rax
0x000000014000b957:  mov        r10, rdx
0x000000014000b95a:  mov        rax, rcx
0x000000014000b95d:  mov        r13, qword ptr [rbp + 0x6f]
0x000000014000b961:  mov        r12, qword ptr [rbp + 0x77]
0x000000014000b965:  mov        rcx, qword ptr [rbp + 0x7f]
0x000000014000b969:  mov        qword ptr [rbp - 0x71], rcx
0x000000014000b96d:  xorps      xmm0, xmm0
0x000000014000b970:  movups     xmmword ptr [rbp - 0x69], xmm0
0x000000014000b974:  movups     xmmword ptr [rbp - 0x59], xmm0
0x000000014000b978:  lea        rcx, [rbp - 0x69]
0x000000014000b97c:  test       r8, r8
0x000000014000b97f:  cmovne     rcx, r8
0x000000014000b983:  mov        edx, 0x20
0x000000014000b988:  cmovne     rdx, r9
0x000000014000b98c:  lea        r8, [rbp - 0x29]
0x000000014000b990:  mov        qword ptr [rsp + 0x20], r8
0x000000014000b995:  mov        r9, r10
0x000000014000b998:  mov        r8, rax
0x000000014000b99b:  call       0x14000b840
0x000000014000b9a0:  test       al, al
0x000000014000b9a2:  je         0x14000bc6e
0x000000014000b9a8:  xor        esi, esi
0x000000014000b9aa:  xor        r15d, r15d
0x000000014000b9ad:  mov        r14b, 1
0x000000014000b9b0:  movabs     rax, 0x7fffffffffffffff
0x000000014000b9ba:  xorps      xmm0, xmm0
0x000000014000b9bd:  movdqu     xmmword ptr [rsp + 0x48], xmm0
0x000000014000b9c3:  mov        qword ptr [rsp + 0x58], 0
0x000000014000b9cc:  lea        rdi, [r12 + 1]
0x000000014000b9d1:  add        rdi, rsi
0x000000014000b9d4:  je         0x14000ba8c
0x000000014000b9da:  cmp        rdi, rax
0x000000014000b9dd:  ja         0x14000bca4
0x000000014000b9e3:  cmp        rdi, 0x1000
0x000000014000b9ea:  jb         0x14000ba19
0x000000014000b9ec:  lea        rcx, [r12 + 0x28]
0x000000014000b9f1:  add        rcx, rsi
0x000000014000b9f4:  cmp        rcx, rdi
0x000000014000b9f7:  jbe        0x14000bc97
0x000000014000b9fd:  call       0x14001ea30
0x000000014000ba02:  test       rax, rax
0x000000014000ba05:  je         0x14000bc9d
0x000000014000ba0b:  lea        rbx, [rax + 0x27]
0x000000014000ba0f:  and        rbx, 0xffffffffffffffe0
0x000000014000ba13:  mov        qword ptr [rbx - 8], rax
0x000000014000ba17:  jmp        0x14000ba24
0x000000014000ba19:  mov        rcx, rdi
0x000000014000ba1c:  call       0x14001ea30
0x000000014000ba21:  mov        rbx, rax
0x000000014000ba24:  mov        rdx, qword ptr [rsp + 0x48]
0x000000014000ba29:  mov        r8, qword ptr [rsp + 0x50]
0x000000014000ba2e:  sub        r8, rdx
0x000000014000ba31:  mov        rcx, rbx
0x000000014000ba34:  call       0x14003e440
0x000000014000ba39:  mov        rax, qword ptr [rsp + 0x48]
0x000000014000ba3e:  test       rax, rax
0x000000014000ba41:  je         0x14000ba77
0x000000014000ba43:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000ba48:  sub        rdx, rax
0x000000014000ba4b:  cmp        rdx, 0x1000
0x000000014000ba52:  jb         0x14000ba6f
0x000000014000ba54:  mov        rcx, qword ptr [rax - 8]
0x000000014000ba58:  sub        rax, rcx
0x000000014000ba5b:  add        rax, -8
0x000000014000ba5f:  cmp        rax, 0x1f
0x000000014000ba63:  ja         0x14000bc9d
0x000000014000ba69:  add        rdx, 0x27
0x000000014000ba6d:  jmp        0x14000ba72
0x000000014000ba6f:  mov        rcx, rax
0x000000014000ba72:  call       0x14001ed10
0x000000014000ba77:  mov        qword ptr [rsp + 0x48], rbx
0x000000014000ba7c:  mov        qword ptr [rsp + 0x50], rbx
0x000000014000ba81:  lea        rax, [rdi + rbx]
0x000000014000ba85:  mov        qword ptr [rsp + 0x58], rax
0x000000014000ba8a:  jmp        0x14000ba91
0x000000014000ba8c:  mov        rbx, qword ptr [rsp + 0x50]
0x000000014000ba91:  test       rsi, rsi
0x000000014000ba94:  je         0x14000baaf
0x000000014000ba96:  mov        r9, rsi
0x000000014000ba99:  lea        r8, [rbp - 0x49]
0x000000014000ba9d:  mov        rdx, rbx
0x000000014000baa0:  lea        rcx, [rsp + 0x48]
0x000000014000baa5:  call       0x14000c630
0x000000014000baaa:  mov        rbx, qword ptr [rsp + 0x50]
0x000000014000baaf:  mov        r9, r12
0x000000014000bab2:  mov        r8, r13
0x000000014000bab5:  mov        rdx, rbx
0x000000014000bab8:  lea        rcx, [rsp + 0x48]
0x000000014000babd:  call       0x14000c630
0x000000014000bac2:  mov        byte ptr [rsp + 0x40], r14b
0x000000014000bac7:  mov        rdx, qword ptr [rsp + 0x50]
0x000000014000bacc:  cmp        rdx, qword ptr [rsp + 0x58]
0x000000014000bad1:  je         0x14000bae5
0x000000014000bad3:  mov        byte ptr [rdx], r14b
0x000000014000bad6:  mov        rbx, qword ptr [rsp + 0x50]
0x000000014000badb:  inc        rbx
0x000000014000bade:  mov        qword ptr [rsp + 0x50], rbx
0x000000014000bae3:  jmp        0x14000baf9
0x000000014000bae5:  lea        r8, [rsp + 0x40]
0x000000014000baea:  lea        rcx, [rsp + 0x48]
0x000000014000baef:  call       0x14000c9e0
0x000000014000baf4:  mov        rbx, qword ptr [rsp + 0x50]
0x000000014000baf9:  cmp        byte ptr [rip + 0x359a08], 0
0x000000014000bb00:  je         0x14000bc34
0x000000014000bb06:  mov        rdi, qword ptr [rsp + 0x48]
0x000000014000bb0b:  sub        rbx, rdi
0x000000014000bb0e:  xor        esi, esi
0x000000014000bb10:  mov        qword ptr [rbp - 0x79], rsi
0x000000014000bb14:  mov        rax, qword ptr [rip + 0x359985]
0x000000014000bb1b:  mov        r9d, 8
0x000000014000bb21:  xor        r8d, r8d
0x000000014000bb24:  lea        rdx, [rip + 0x43085]
0x000000014000bb2b:  lea        rcx, [rbp - 0x79]
0x000000014000bb2f:  call       rax
0x000000014000bb31:  test       eax, eax
0x000000014000bb33:  jne        0x14000bc34
0x000000014000bb39:  mov        qword ptr [rsp + 0x60], rsi
0x000000014000bb3e:  mov        rax, qword ptr [rip + 0x35997b]
0x000000014000bb45:  mov        dword ptr [rsp + 0x30], esi
0x000000014000bb49:  mov        esi, 0x20
0x000000014000bb4e:  mov        dword ptr [rsp + 0x28], esi
0x000000014000bb52:  lea        rcx, [rbp - 0x29]
0x000000014000bb56:  mov        qword ptr [rsp + 0x20], rcx
0x000000014000bb5b:  xor        r9d, r9d
0x000000014000bb5e:  xor        r8d, r8d
0x000000014000bb61:  lea        rdx, [rsp + 0x60]
0x000000014000bb66:  mov        rcx, qword ptr [rbp - 0x79]
0x000000014000bb6a:  call       rax
0x000000014000bb6c:  test       eax, eax
0x000000014000bb6e:  jne        0x14000bc27
0x000000014000bb74:  mov        r8d, ebx
0x000000014000bb77:  xor        r9d, r9d
0x000000014000bb7a:  mov        rdx, rdi
0x000000014000bb7d:  mov        rcx, qword ptr [rsp + 0x60]
0x000000014000bb82:  call       qword ptr [rip + 0x359940]
0x000000014000bb88:  xor        r9d, r9d
0x000000014000bb8b:  mov        r8d, esi
0x000000014000bb8e:  lea        rdx, [rbp - 0x49]
0x000000014000bb92:  mov        rcx, qword ptr [rsp + 0x60]
0x000000014000bb97:  call       qword ptr [rip + 0x359933]
0x000000014000bb9d:  mov        rcx, qword ptr [rsp + 0x60]
0x000000014000bba2:  call       qword ptr [rip + 0x359930]
0x000000014000bba8:  xor        edx, edx
0x000000014000bbaa:  mov        rcx, qword ptr [rbp - 0x79]
0x000000014000bbae:  call       qword ptr [rip + 0x3598f4]
0x000000014000bbb4:  mov        ebx, esi
0x000000014000bbb6:  sub        rbx, r15
0x000000014000bbb9:  cmp        rbx, rsi
0x000000014000bbbc:  cmovae     rbx, rsi
0x000000014000bbc0:  mov        rcx, qword ptr [rbp - 0x71]
0x000000014000bbc4:  add        rcx, r15
0x000000014000bbc7:  mov        r8, rbx
0x000000014000bbca:  lea        rdx, [rbp - 0x49]
0x000000014000bbce:  call       0x14003e440
0x000000014000bbd3:  nop        
0x000000014000bbd4:  mov        rax, qword ptr [rsp + 0x48]
0x000000014000bbd9:  test       rax, rax
0x000000014000bbdc:  je         0x14000bc12
0x000000014000bbde:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000bbe3:  sub        rdx, rax
0x000000014000bbe6:  cmp        rdx, 0x1000
0x000000014000bbed:  jb         0x14000bc0a
0x000000014000bbef:  mov        rcx, qword ptr [rax - 8]
0x000000014000bbf3:  sub        rax, rcx
0x000000014000bbf6:  add        rax, -8
0x000000014000bbfa:  cmp        rax, 0x1f
0x000000014000bbfe:  ja         0x14000bc90
0x000000014000bc04:  add        rdx, 0x27
0x000000014000bc08:  jmp        0x14000bc0d
0x000000014000bc0a:  mov        rcx, rax
0x000000014000bc0d:  call       0x14001ed10
0x000000014000bc12:  add        r15, rbx
0x000000014000bc15:  cmp        r15, 0x20
0x000000014000bc19:  jae        0x14000bc23
0x000000014000bc1b:  inc        r14b
0x000000014000bc1e:  jmp        0x14000b9b0
0x000000014000bc23:  mov        al, 1
0x000000014000bc25:  jmp        0x14000bc70
0x000000014000bc27:  xor        edx, edx
0x000000014000bc29:  mov        rcx, qword ptr [rbp - 0x79]
0x000000014000bc2d:  call       qword ptr [rip + 0x359875]
0x000000014000bc33:  nop        
0x000000014000bc34:  mov        rax, qword ptr [rsp + 0x48]
0x000000014000bc39:  test       rax, rax
0x000000014000bc3c:  je         0x14000bc6e
0x000000014000bc3e:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000bc43:  sub        rdx, rax
0x000000014000bc46:  cmp        rdx, 0x1000
0x000000014000bc4d:  jb         0x14000bc66
0x000000014000bc4f:  mov        rcx, qword ptr [rax - 8]
0x000000014000bc53:  sub        rax, rcx
0x000000014000bc56:  add        rax, -8
0x000000014000bc5a:  cmp        rax, 0x1f
0x000000014000bc5e:  ja         0x14000bc90
0x000000014000bc60:  add        rdx, 0x27
0x000000014000bc64:  jmp        0x14000bc69
0x000000014000bc66:  mov        rcx, rax
0x000000014000bc69:  call       0x14001ed10
0x000000014000bc6e:  xor        al, al
0x000000014000bc70:  mov        rcx, qword ptr [rbp - 9]
0x000000014000bc74:  xor        rcx, rsp
0x000000014000bc77:  call       0x14001ea10
0x000000014000bc7c:  add        rsp, 0xe8
0x000000014000bc83:  pop        r15
0x000000014000bc85:  pop        r14
0x000000014000bc87:  pop        r13
0x000000014000bc89:  pop        r12
0x000000014000bc8b:  pop        rdi
0x000000014000bc8c:  pop        rsi
0x000000014000bc8d:  pop        rbx
0x000000014000bc8e:  pop        rbp
0x000000014000bc8f:  ret        
0x000000014000bc90:  mov        ecx, 5
0x000000014000bc95:  int        0x29
0x000000014000bc97:  call       0x140001b60
0x000000014000bc9c:  nop        
0x000000014000bc9d:  mov        ecx, 5
0x000000014000bca2:  int        0x29
0x000000014000bca4:  call       0x140009290
0x000000014000bca9:  int3       
0x000000014000bcaa:  int3       
0x000000014000bcab:  int3       
0x000000014000bcac:  int3       
0x000000014000bcad:  int3       
0x000000014000bcae:  int3       
0x000000014000bcaf:  int3       
0x000000014000bcb0:  sub        rsp, 0x28
0x000000014000bcb4:  mov        rcx, qword ptr [rcx]
0x000000014000bcb7:  test       rcx, rcx
0x000000014000bcba:  je         0x14000bccd
0x000000014000bcbc:  mov        rax, qword ptr [rip + 0x3597e5]
0x000000014000bcc3:  test       rax, rax
0x000000014000bcc6:  je         0x14000bccd
0x000000014000bcc8:  xor        edx, edx
0x000000014000bcca:  call       rax
0x000000014000bccc:  nop        
0x000000014000bccd:  add        rsp, 0x28
0x000000014000bcd1:  ret        
0x000000014000bcd2:  int3       
0x000000014000bcd3:  int3       
0x000000014000bcd4:  int3       
0x000000014000bcd5:  int3       
0x000000014000bcd6:  int3       
0x000000014000bcd7:  int3       
0x000000014000bcd8:  int3       
0x000000014000bcd9:  int3       
0x000000014000bcda:  int3       
0x000000014000bcdb:  int3       
0x000000014000bcdc:  int3       
0x000000014000bcdd:  int3       
0x000000014000bcde:  int3       
0x000000014000bcdf:  int3       
0x000000014000bce0:  sub        rsp, 0x28
0x000000014000bce4:  mov        rcx, qword ptr [rcx]
0x000000014000bce7:  test       rcx, rcx
0x000000014000bcea:  je         0x14000bcfb
0x000000014000bcec:  mov        rax, qword ptr [rip + 0x359805]
0x000000014000bcf3:  test       rax, rax
0x000000014000bcf6:  je         0x14000bcfb
0x000000014000bcf8:  call       rax
0x000000014000bcfa:  nop        
0x000000014000bcfb:  add        rsp, 0x28
0x000000014000bcff:  ret        
0x000000014000bd00:  push       rbp
0x000000014000bd02:  push       rbx
0x000000014000bd03:  push       rsi
0x000000014000bd04:  push       rdi
0x000000014000bd05:  push       r12
0x000000014000bd07:  push       r13
0x000000014000bd09:  push       r14
0x000000014000bd0b:  push       r15
0x000000014000bd0d:  lea        rbp, [rsp - 0x58]
0x000000014000bd12:  sub        rsp, 0x158
0x000000014000bd19:  mov        rax, qword ptr [rip + 0x3573a0]
0x000000014000bd20:  xor        rax, rsp
0x000000014000bd23:  mov        qword ptr [rbp + 0x40], rax
0x000000014000bd27:  mov        rdi, r9
0x000000014000bd2a:  mov        rsi, r8
0x000000014000bd2d:  mov        r13, rdx
0x000000014000bd30:  mov        rbx, rcx
0x000000014000bd33:  mov        rax, qword ptr [rbp + 0xc8]
0x000000014000bd3a:  mov        qword ptr [rbp - 0x68], rax
0x000000014000bd3e:  cmp        byte ptr [rip + 0x3597c3], 0
0x000000014000bd45:  jne        0x14000bd4e
0x000000014000bd47:  xor        al, al
0x000000014000bd49:  jmp        0x14000c101
0x000000014000bd4e:  xor        r14d, r14d
0x000000014000bd51:  mov        qword ptr [rsp + 0x70], r14
0x000000014000bd56:  mov        qword ptr [rsp + 0x78], r14
0x000000014000bd5b:  mov        rax, qword ptr [rip + 0x35973e]
0x000000014000bd62:  xor        r9d, r9d
0x000000014000bd65:  xor        r8d, r8d
0x000000014000bd68:  lea        rdx, [rip + 0x42e51]
0x000000014000bd6f:  lea        rcx, [rsp + 0x70]
0x000000014000bd74:  call       rax
0x000000014000bd76:  test       eax, eax
0x000000014000bd78:  jne        0x14000c0c5
0x000000014000bd7e:  mov        rax, qword ptr [rip + 0x359733]
0x000000014000bd85:  mov        dword ptr [rsp + 0x20], r14d
0x000000014000bd8a:  mov        r9d, 0x20
0x000000014000bd90:  lea        r8, [rip + 0x42e31]
0x000000014000bd97:  lea        rdx, [rip + 0x42e4a]
0x000000014000bd9e:  mov        rcx, qword ptr [rsp + 0x70]
0x000000014000bda3:  call       rax
0x000000014000bda5:  test       eax, eax
0x000000014000bda7:  jne        0x14000c0c5
0x000000014000bdad:  mov        rax, qword ptr [rip + 0x35972c]
0x000000014000bdb4:  mov        dword ptr [rsp + 0x30], r14d
0x000000014000bdb9:  mov        dword ptr [rsp + 0x28], 0x20
0x000000014000bdc1:  mov        qword ptr [rsp + 0x20], rbx
0x000000014000bdc6:  xor        r9d, r9d
0x000000014000bdc9:  xor        r8d, r8d
0x000000014000bdcc:  lea        rdx, [rsp + 0x78]
0x000000014000bdd1:  mov        rcx, qword ptr [rsp + 0x70]
0x000000014000bdd6:  call       rax
0x000000014000bdd8:  test       eax, eax
0x000000014000bdda:  jne        0x14000c0c5
0x000000014000bde0:  mov        edx, 0xc
0x000000014000bde5:  lea        rcx, [rbp + 0x20]
0x000000014000bde9:  call       0x140009e70
0x000000014000bdee:  xorps      xmm0, xmm0
0x000000014000bdf1:  xor        eax, eax
0x000000014000bdf3:  movups     xmmword ptr [rbp - 0x60], xmm0
0x000000014000bdf7:  movups     xmmword ptr [rbp - 0x50], xmm0
0x000000014000bdfb:  movups     xmmword ptr [rbp - 0x40], xmm0
0x000000014000bdff:  movups     xmmword ptr [rbp - 0x30], xmm0
0x000000014000be03:  movups     xmmword ptr [rbp - 0x20], xmm0
0x000000014000be07:  mov        qword ptr [rbp - 0x10], rax
0x000000014000be0b:  mov        dword ptr [rbp - 0x60], 0x58
0x000000014000be12:  mov        dword ptr [rbp - 0x5c], 1
0x000000014000be19:  lea        rax, [rbp + 0x20]
0x000000014000be1d:  mov        qword ptr [rbp - 0x58], rax
0x000000014000be21:  mov        dword ptr [rbp - 0x50], 0xc
0x000000014000be28:  lea        rax, [rbp + 0x30]
0x000000014000be2c:  mov        qword ptr [rbp - 0x38], rax
0x000000014000be30:  mov        dword ptr [rbp - 0x30], 0x10
0x000000014000be37:  mov        qword ptr [rbp - 0x48], rdi
0x000000014000be3b:  mov        eax, dword ptr [rbp + 0xc0]
0x000000014000be41:  mov        dword ptr [rbp - 0x40], eax
0x000000014000be44:  movdqu     xmmword ptr [rbp - 0x80], xmm0
0x000000014000be49:  mov        edi, r14d
0x000000014000be4c:  mov        qword ptr [rbp - 0x70], r14
0x000000014000be50:  test       rsi, rsi
0x000000014000be53:  je         0x14000be9c
0x000000014000be55:  movabs     rax, 0x7fffffffffffffff
0x000000014000be5f:  cmp        rsi, rax
0x000000014000be62:  ja         0x14000c128
0x000000014000be68:  mov        rdx, rsi
0x000000014000be6b:  lea        rcx, [rbp - 0x80]
0x000000014000be6f:  call       0x140009370
0x000000014000be74:  mov        r14, qword ptr [rbp - 0x80]
0x000000014000be78:  lea        r15, [rsi + r14]
0x000000014000be7c:  mov        r8, rsi
0x000000014000be7f:  xor        edx, edx
0x000000014000be81:  mov        rcx, r14
0x000000014000be84:  call       0x14003ebe0
0x000000014000be89:  mov        qword ptr [rbp - 0x78], r15
0x000000014000be8d:  mov        ecx, r14d
0x000000014000be90:  mov        rbx, r14
0x000000014000be93:  mov        r12, r14
0x000000014000be96:  mov        rdi, qword ptr [rbp - 0x70]
0x000000014000be9a:  jmp        0x14000beac
0x000000014000be9c:  mov        r15d, r14d
0x000000014000be9f:  mov        rbx, r14
0x000000014000bea2:  mov        ecx, r14d
0x000000014000bea5:  mov        r12, r14
0x000000014000bea8:  mov        r14, qword ptr [rbp - 0x80]
0x000000014000beac:  mov        dword ptr [rsp + 0x50], 0
0x000000014000beb4:  mov        rax, qword ptr [rip + 0x35962d]
0x000000014000bebb:  sub        r15d, ecx
0x000000014000bebe:  mov        r8d, esi
0x000000014000bec1:  xor        esi, esi
0x000000014000bec3:  mov        dword ptr [rsp + 0x48], esi
0x000000014000bec7:  lea        rcx, [rsp + 0x50]
0x000000014000becc:  mov        qword ptr [rsp + 0x40], rcx
0x000000014000bed1:  mov        dword ptr [rsp + 0x38], r15d
0x000000014000bed6:  mov        qword ptr [rsp + 0x30], r14
0x000000014000bedb:  mov        dword ptr [rsp + 0x28], esi
0x000000014000bedf:  mov        qword ptr [rsp + 0x20], rsi
0x000000014000bee4:  lea        r9, [rbp - 0x60]
0x000000014000bee8:  mov        rdx, r13
0x000000014000beeb:  mov        rcx, qword ptr [rsp + 0x78]
0x000000014000bef0:  call       rax
0x000000014000bef2:  test       eax, eax
0x000000014000bef4:  jne        0x14000c088
0x000000014000befa:  xorps      xmm0, xmm0
0x000000014000befd:  movdqu     xmmword ptr [rsp + 0x58], xmm0
0x000000014000bf03:  mov        qword ptr [rsp + 0x68], rsi
0x000000014000bf08:  mov        eax, dword ptr [rsp + 0x50]
0x000000014000bf0c:  add        eax, 0x1c
0x000000014000bf0f:  mov        ebx, esi
0x000000014000bf11:  je         0x14000bfba
0x000000014000bf17:  mov        esi, eax
0x000000014000bf19:  cmp        eax, 0x1000
0x000000014000bf1e:  jb         0x14000bf49
0x000000014000bf20:  lea        rcx, [rax + 0x27]
0x000000014000bf24:  cmp        rcx, rsi
0x000000014000bf27:  jbe        0x14000c12e
0x000000014000bf2d:  call       0x14001ea30
0x000000014000bf32:  test       rax, rax
0x000000014000bf35:  je         0x14000c134
0x000000014000bf3b:  lea        rbx, [rax + 0x27]
0x000000014000bf3f:  and        rbx, 0xffffffffffffffe0
0x000000014000bf43:  mov        qword ptr [rbx - 8], rax
0x000000014000bf47:  jmp        0x14000bf54
0x000000014000bf49:  mov        rcx, rsi
0x000000014000bf4c:  call       0x14001ea30
0x000000014000bf51:  mov        rbx, rax
0x000000014000bf54:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000bf59:  mov        r8, qword ptr [rsp + 0x60]
0x000000014000bf5e:  sub        r8, rdx
0x000000014000bf61:  mov        rcx, rbx
0x000000014000bf64:  call       0x14003e440
0x000000014000bf69:  mov        rax, qword ptr [rsp + 0x58]
0x000000014000bf6e:  test       rax, rax
0x000000014000bf71:  je         0x14000bfa7
0x000000014000bf73:  mov        rdx, qword ptr [rsp + 0x68]
0x000000014000bf78:  sub        rdx, rax
0x000000014000bf7b:  cmp        rdx, 0x1000
0x000000014000bf82:  jb         0x14000bf9f
0x000000014000bf84:  mov        rcx, qword ptr [rax - 8]
0x000000014000bf88:  sub        rax, rcx
0x000000014000bf8b:  add        rax, -8
0x000000014000bf8f:  cmp        rax, 0x1f
0x000000014000bf93:  ja         0x14000c134
0x000000014000bf99:  add        rdx, 0x27
0x000000014000bf9d:  jmp        0x14000bfa2
0x000000014000bf9f:  mov        rcx, rax
0x000000014000bfa2:  call       0x14001ed10
0x000000014000bfa7:  mov        qword ptr [rsp + 0x58], rbx
0x000000014000bfac:  mov        qword ptr [rsp + 0x60], rbx
0x000000014000bfb1:  lea        rax, [rsi + rbx]
0x000000014000bfb5:  mov        qword ptr [rsp + 0x68], rax
0x000000014000bfba:  mov        r9d, 0xc
0x000000014000bfc0:  lea        r8, [rbp + 0x20]
0x000000014000bfc4:  mov        rdx, rbx
0x000000014000bfc7:  lea        rcx, [rsp + 0x58]
0x000000014000bfcc:  call       0x14000c630
0x000000014000bfd1:  mov        r9d, 0x10
0x000000014000bfd7:  lea        r8, [rbp + 0x30]
0x000000014000bfdb:  mov        rdx, qword ptr [rsp + 0x60]
0x000000014000bfe0:  lea        rcx, [rsp + 0x58]
0x000000014000bfe5:  call       0x14000c630
0x000000014000bfea:  mov        r9d, dword ptr [rsp + 0x50]
0x000000014000bfef:  add        r9, r14
0x000000014000bff2:  sub        r9, r12
0x000000014000bff5:  mov        r8, r12
0x000000014000bff8:  mov        rdx, qword ptr [rsp + 0x60]
0x000000014000bffd:  lea        rcx, [rsp + 0x58]
0x000000014000c002:  call       0x14000c630
0x000000014000c007:  mov        rdx, qword ptr [rsp + 0x58]
0x000000014000c00c:  mov        r8, qword ptr [rsp + 0x60]
0x000000014000c011:  sub        r8, rdx
0x000000014000c014:  lea        rcx, [rbp]
0x000000014000c018:  call       0x14000c480
0x000000014000c01d:  mov        rdx, rax
0x000000014000c020:  mov        rcx, qword ptr [rbp - 0x68]
0x000000014000c024:  call       0x1400083f0
0x000000014000c029:  lea        rcx, [rbp]
0x000000014000c02d:  call       0x1400088c0
0x000000014000c032:  mov        sil, 1
0x000000014000c035:  mov        rax, qword ptr [rsp + 0x58]
0x000000014000c03a:  test       rax, rax
0x000000014000c03d:  je         0x14000c085
0x000000014000c03f:  mov        rdx, qword ptr [rsp + 0x68]
0x000000014000c044:  sub        rdx, rax
0x000000014000c047:  cmp        rdx, 0x1000
0x000000014000c04e:  jb         0x14000c06b
0x000000014000c050:  mov        rcx, qword ptr [rax - 8]
0x000000014000c054:  sub        rax, rcx
0x000000014000c057:  add        rax, -8
0x000000014000c05b:  cmp        rax, 0x1f
0x000000014000c05f:  ja         0x14000c13b
0x000000014000c065:  add        rdx, 0x27
0x000000014000c069:  jmp        0x14000c06e
0x000000014000c06b:  mov        rcx, rax
0x000000014000c06e:  call       0x14001ed10
0x000000014000c073:  xorps      xmm0, xmm0
0x000000014000c076:  movdqu     xmmword ptr [rsp + 0x58], xmm0
0x000000014000c07c:  mov        qword ptr [rsp + 0x68], 0
0x000000014000c085:  mov        rbx, r12
0x000000014000c088:  test       rbx, rbx
0x000000014000c08b:  je         0x14000c0c8
0x000000014000c08d:  sub        rdi, rbx
0x000000014000c090:  cmp        rdi, 0x1000
0x000000014000c097:  jb         0x14000c0b8
0x000000014000c099:  mov        rcx, qword ptr [rbx - 8]
0x000000014000c09d:  sub        rbx, rcx
0x000000014000c0a0:  lea        rax, [rbx - 8]
0x000000014000c0a4:  cmp        rax, 0x1f
0x000000014000c0a8:  ja         0x14000c121
0x000000014000c0aa:  add        rdi, 0x27
0x000000014000c0ae:  mov        rdx, rdi
0x000000014000c0b1:  call       0x14001ed10
0x000000014000c0b6:  jmp        0x14000c0c8
0x000000014000c0b8:  mov        rcx, rbx
0x000000014000c0bb:  mov        rdx, rdi
0x000000014000c0be:  call       0x14001ed10
0x000000014000c0c3:  jmp        0x14000c0c8
0x000000014000c0c5:  xor        sil, sil
0x000000014000c0c8:  mov        rcx, qword ptr [rsp + 0x78]
0x000000014000c0cd:  test       rcx, rcx
0x000000014000c0d0:  je         0x14000c0e1
0x000000014000c0d2:  mov        rax, qword ptr [rip + 0x35941f]
0x000000014000c0d9:  test       rax, rax
0x000000014000c0dc:  je         0x14000c0e1
0x000000014000c0de:  call       rax
0x000000014000c0e0:  nop        
0x000000014000c0e1:  mov        rcx, qword ptr [rsp + 0x70]
0x000000014000c0e6:  test       rcx, rcx
0x000000014000c0e9:  je         0x14000c0fd
0x000000014000c0eb:  mov        r8, qword ptr [rip + 0x3593b6]
0x000000014000c0f2:  test       r8, r8
0x000000014000c0f5:  je         0x14000c0fd
0x000000014000c0f7:  xor        edx, edx
0x000000014000c0f9:  call       r8
0x000000014000c0fc:  nop        
0x000000014000c0fd:  movzx      eax, sil
0x000000014000c101:  mov        rcx, qword ptr [rbp + 0x40]
0x000000014000c105:  xor        rcx, rsp
0x000000014000c108:  call       0x14001ea10
0x000000014000c10d:  add        rsp, 0x158
0x000000014000c114:  pop        r15
0x000000014000c116:  pop        r14
0x000000014000c118:  pop        r13
0x000000014000c11a:  pop        r12
0x000000014000c11c:  pop        rdi
0x000000014000c11d:  pop        rsi
0x000000014000c11e:  pop        rbx
0x000000014000c11f:  pop        rbp
0x000000014000c120:  ret        
0x000000014000c121:  mov        ecx, 5
0x000000014000c126:  int        0x29
0x000000014000c128:  call       0x140009290
0x000000014000c12d:  nop        
0x000000014000c12e:  call       0x140001b60
0x000000014000c133:  int3       
0x000000014000c134:  mov        ecx, 5
0x000000014000c139:  int        0x29
0x000000014000c13b:  mov        ecx, 5
0x000000014000c140:  int        0x29
0x000000014000c142:  int3       
0x000000014000c143:  int3       
0x000000014000c144:  int3       
0x000000014000c145:  int3       
0x000000014000c146:  int3       
0x000000014000c147:  int3       
0x000000014000c148:  int3       
0x000000014000c149:  int3       
0x000000014000c14a:  int3       
0x000000014000c14b:  int3       
0x000000014000c14c:  int3       
0x000000014000c14d:  int3       
0x000000014000c14e:  int3       
0x000000014000c14f:  int3       
0x000000014000c150:  push       rbp
0x000000014000c152:  push       rbx
0x000000014000c153:  push       rsi
0x000000014000c154:  push       rdi
0x000000014000c155:  push       r14
0x000000014000c157:  push       r15
0x000000014000c159:  lea        rbp, [rsp - 0x27]
0x000000014000c15e:  sub        rsp, 0xe8
0x000000014000c165:  mov        rsi, r9
0x000000014000c168:  mov        r14, r8
0x000000014000c16b:  mov        rbx, rdx
0x000000014000c16e:  mov        rdi, rcx
0x000000014000c171:  cmp        byte ptr [rip + 0x359390], 0
0x000000014000c178:  jne        0x14000c18c
0x000000014000c17a:  xor        al, al
0x000000014000c17c:  add        rsp, 0xe8
0x000000014000c183:  pop        r15
0x000000014000c185:  pop        r14
0x000000014000c187:  pop        rdi
0x000000014000c188:  pop        rsi
0x000000014000c189:  pop        rbx
0x000000014000c18a:  pop        rbp
0x000000014000c18b:  ret        
0x000000014000c18c:  xorps      xmm0, xmm0
0x000000014000c18f:  movdqu     xmmword ptr [rbp - 0x61], xmm0
0x000000014000c194:  xor        r15d, r15d
0x000000014000c197:  mov        qword ptr [rbp - 0x51], r15
0x000000014000c19b:  mov        rdx, qword ptr [rdx + 0x10]
0x000000014000c19f:  test       dl, 1
0x000000014000c1a2:  jne        0x14000c428
0x000000014000c1a8:  shr        rdx, 1
0x000000014000c1ab:  lea        rcx, [rbp - 0x61]
0x000000014000c1af:  call       0x14000c860
0x000000014000c1b4:  mov        r9d, r15d
0x000000014000c1b7:  mov        rcx, qword ptr [rbp - 0x59]
0x000000014000c1bb:  mov        rax, rcx
0x000000014000c1be:  mov        r8, qword ptr [rbp - 0x61]
0x000000014000c1c2:  sub        rax, r8
0x000000014000c1c5:  cmp        r15, rax
0x000000014000c1c8:  jae        0x14000c285
0x000000014000c1ce:  nop        
0x000000014000c1d0:  mov        rcx, rbx
0x000000014000c1d3:  mov        r10, qword ptr [rbx + 0x18]
0x000000014000c1d7:  cmp        r10, 0xf
0x000000014000c1db:  jbe        0x14000c1e0
0x000000014000c1dd:  mov        rcx, qword ptr [rbx]
0x000000014000c1e0:  movsx      ecx, byte ptr [rcx + r9*2]
0x000000014000c1e5:  cmp        cl, 0x30
0x000000014000c1e8:  jl         0x14000c20d
0x000000014000c1ea:  cmp        cl, 0x39
0x000000014000c1ed:  jg         0x14000c1f4
0x000000014000c1ef:  lea        eax, [rcx - 0x30]
0x000000014000c1f2:  jmp        0x14000c212
0x000000014000c1f4:  cmp        cl, 0x61
0x000000014000c1f7:  jl         0x14000c203
0x000000014000c1f9:  cmp        cl, 0x66
0x000000014000c1fc:  jg         0x14000c20d
0x000000014000c1fe:  lea        eax, [rcx - 0x57]
0x000000014000c201:  jmp        0x14000c212
0x000000014000c203:  lea        eax, [rcx - 0x41]
0x000000014000c206:  cmp        al, 5
0x000000014000c208:  lea        eax, [rcx - 0x37]
0x000000014000c20b:  jbe        0x14000c212
0x000000014000c20d:  mov        eax, 0xffffffff
0x000000014000c212:  mov        rdx, rbx
0x000000014000c215:  cmp        r10, 0xf
0x000000014000c219:  jbe        0x14000c21e
0x000000014000c21b:  mov        rdx, qword ptr [rbx]
0x000000014000c21e:  movsx      edx, byte ptr [rdx + r9*2 + 1]
0x000000014000c224:  cmp        dl, 0x30
0x000000014000c227:  jl         0x14000c24d
0x000000014000c229:  cmp        dl, 0x39
0x000000014000c22c:  jg         0x14000c233
0x000000014000c22e:  lea        ecx, [rdx - 0x30]
0x000000014000c231:  jmp        0x14000c252
0x000000014000c233:  cmp        dl, 0x61
0x000000014000c236:  jl         0x14000c242
0x000000014000c238:  cmp        dl, 0x66
0x000000014000c23b:  jg         0x14000c24d
0x000000014000c23d:  lea        ecx, [rdx - 0x57]
0x000000014000c240:  jmp        0x14000c252
0x000000014000c242:  lea        ecx, [rdx - 0x41]
0x000000014000c245:  cmp        cl, 5
0x000000014000c248:  lea        ecx, [rdx - 0x37]
0x000000014000c24b:  jbe        0x14000c252
0x000000014000c24d:  mov        ecx, 0xffffffff
0x000000014000c252:  test       eax, eax
0x000000014000c254:  js         0x14000c42c
0x000000014000c25a:  test       ecx, ecx
0x000000014000c25c:  js         0x14000c42c
0x000000014000c262:  shl        al, 4
0x000000014000c265:  or         al, cl
0x000000014000c267:  mov        byte ptr [r8 + r9], al
0x000000014000c26b:  inc        r9
0x000000014000c26e:  mov        rcx, qword ptr [rbp - 0x59]
0x000000014000c272:  mov        rax, rcx
0x000000014000c275:  mov        r8, qword ptr [rbp - 0x61]
0x000000014000c279:  sub        rax, r8
0x000000014000c27c:  cmp        r9, rax
0x000000014000c27f:  jb         0x14000c1d0
0x000000014000c285:  sub        rcx, r8
0x000000014000c288:  cmp        rcx, 0x1c
0x000000014000c28c:  jb         0x14000c42c
0x000000014000c292:  mov        qword ptr [rbp - 0x69], r15
0x000000014000c296:  mov        qword ptr [rbp - 0x49], r15
0x000000014000c29a:  mov        rax, qword ptr [rip + 0x3591ff]
0x000000014000c2a1:  xor        r9d, r9d
0x000000014000c2a4:  xor        r8d, r8d
0x000000014000c2a7:  lea        rdx, [rip + 0x42912]
0x000000014000c2ae:  lea        rcx, [rbp - 0x69]
0x000000014000c2b2:  call       rax
0x000000014000c2b4:  test       eax, eax
0x000000014000c2b6:  jne        0x14000c3df
0x000000014000c2bc:  mov        rax, qword ptr [rip + 0x3591f5]
0x000000014000c2c3:  mov        dword ptr [rsp + 0x20], r15d
0x000000014000c2c8:  mov        r9d, 0x20
0x000000014000c2ce:  lea        r8, [rip + 0x428f3]
0x000000014000c2d5:  lea        rdx, [rip + 0x4290c]
0x000000014000c2dc:  mov        rcx, qword ptr [rbp - 0x69]
0x000000014000c2e0:  call       rax
0x000000014000c2e2:  test       eax, eax
0x000000014000c2e4:  jne        0x14000c3df
0x000000014000c2ea:  mov        rax, qword ptr [rip + 0x3591ef]
0x000000014000c2f1:  mov        dword ptr [rsp + 0x30], r15d
0x000000014000c2f6:  mov        dword ptr [rsp + 0x28], 0x20
0x000000014000c2fe:  mov        qword ptr [rsp + 0x20], rdi
0x000000014000c303:  xor        r9d, r9d
0x000000014000c306:  xor        r8d, r8d
0x000000014000c309:  lea        rdx, [rbp - 0x49]
0x000000014000c30d:  mov        rcx, qword ptr [rbp - 0x69]
0x000000014000c311:  call       rax
0x000000014000c313:  test       eax, eax
0x000000014000c315:  jne        0x14000c3df
0x000000014000c31b:  xorps      xmm0, xmm0
0x000000014000c31e:  xor        eax, eax
0x000000014000c320:  movups     xmmword ptr [rbp - 0x41], xmm0
0x000000014000c324:  movups     xmmword ptr [rbp - 0x31], xmm0
0x000000014000c328:  movups     xmmword ptr [rbp - 0x21], xmm0
0x000000014000c32c:  movups     xmmword ptr [rbp - 0x11], xmm0
0x000000014000c330:  movups     xmmword ptr [rbp - 1], xmm0
0x000000014000c334:  mov        qword ptr [rbp + 0xf], rax
0x000000014000c338:  mov        dword ptr [rbp - 0x41], 0x58
0x000000014000c33f:  mov        dword ptr [rbp - 0x3d], 1
0x000000014000c346:  mov        rcx, qword ptr [rbp - 0x61]
0x000000014000c34a:  mov        qword ptr [rbp - 0x39], rcx
0x000000014000c34e:  mov        dword ptr [rbp - 0x31], 0xc
0x000000014000c355:  lea        rax, [rcx + 0xc]
0x000000014000c359:  mov        qword ptr [rbp - 0x19], rax
0x000000014000c35d:  mov        dword ptr [rbp - 0x11], 0x10
0x000000014000c364:  mov        qword ptr [rbp - 0x29], r14
0x000000014000c368:  mov        dword ptr [rbp - 0x21], esi
0x000000014000c36b:  mov        rbx, qword ptr [rbp - 0x59]
0x000000014000c36f:  sub        rbx, rcx
0x000000014000c372:  lea        rdx, [rbx - 0x1c]
0x000000014000c376:  mov        rdi, qword ptr [rbp + 0x7f]
0x000000014000c37a:  mov        rcx, rdi
0x000000014000c37d:  call       0x14000c860
0x000000014000c382:  mov        dword ptr [rbp - 0x71], r15d
0x000000014000c386:  mov        r10, qword ptr [rip + 0x359163]
0x000000014000c38d:  mov        r9, qword ptr [rdi]
0x000000014000c390:  mov        eax, dword ptr [rdi + 8]
0x000000014000c393:  sub        eax, r9d
0x000000014000c396:  lea        r8d, [rbx - 0x1c]
0x000000014000c39a:  mov        rdx, qword ptr [rbp - 0x61]
0x000000014000c39e:  add        rdx, 0x1c
0x000000014000c3a2:  mov        dword ptr [rsp + 0x48], r15d
0x000000014000c3a7:  lea        rcx, [rbp - 0x71]
0x000000014000c3ab:  mov        qword ptr [rsp + 0x40], rcx
0x000000014000c3b0:  mov        dword ptr [rsp + 0x38], eax
0x000000014000c3b4:  mov        qword ptr [rsp + 0x30], r9
0x000000014000c3b9:  mov        dword ptr [rsp + 0x28], r15d
0x000000014000c3be:  mov        qword ptr [rsp + 0x20], r15
0x000000014000c3c3:  lea        r9, [rbp - 0x41]
0x000000014000c3c7:  mov        rcx, qword ptr [rbp - 0x49]
0x000000014000c3cb:  call       r10
0x000000014000c3ce:  test       eax, eax
0x000000014000c3d0:  je         0x14000c419
0x000000014000c3d2:  mov        rax, qword ptr [rdi]
0x000000014000c3d5:  cmp        rax, qword ptr [rdi + 8]
0x000000014000c3d9:  je         0x14000c3df
0x000000014000c3db:  mov        qword ptr [rdi + 8], rax
0x000000014000c3df:  xor        bl, bl
0x000000014000c3e1:  mov        rcx, qword ptr [rbp - 0x49]
0x000000014000c3e5:  test       rcx, rcx
0x000000014000c3e8:  je         0x14000c3f9
0x000000014000c3ea:  mov        rax, qword ptr [rip + 0x359107]
0x000000014000c3f1:  test       rax, rax
0x000000014000c3f4:  je         0x14000c3f9
0x000000014000c3f6:  call       rax
0x000000014000c3f8:  nop        
0x000000014000c3f9:  mov        rcx, qword ptr [rbp - 0x69]
0x000000014000c3fd:  test       rcx, rcx
0x000000014000c400:  je         0x14000c413
0x000000014000c402:  mov        rax, qword ptr [rip + 0x35909f]
0x000000014000c409:  test       rax, rax
0x000000014000c40c:  je         0x14000c413
0x000000014000c40e:  xor        edx, edx
0x000000014000c410:  call       rax
0x000000014000c412:  nop        
0x000000014000c413:  mov        r8, qword ptr [rbp - 0x61]
0x000000014000c417:  jmp        0x14000c42e
0x000000014000c419:  mov        edx, dword ptr [rbp - 0x71]
0x000000014000c41c:  mov        rcx, rdi
0x000000014000c41f:  call       0x14000c860
0x000000014000c424:  mov        bl, 1
0x000000014000c426:  jmp        0x14000c3e1
0x000000014000c428:  mov        r8, qword ptr [rbp - 0x61]
0x000000014000c42c:  xor        bl, bl
0x000000014000c42e:  test       r8, r8
0x000000014000c431:  je         0x14000c462
0x000000014000c433:  mov        rdx, qword ptr [rbp - 0x51]
0x000000014000c437:  sub        rdx, r8
0x000000014000c43a:  cmp        rdx, 0x1000
0x000000014000c441:  jb         0x14000c45a
0x000000014000c443:  mov        rcx, qword ptr [r8 - 8]
0x000000014000c447:  sub        r8, rcx
0x000000014000c44a:  lea        rax, [r8 - 8]
0x000000014000c44e:  cmp        rax, 0x1f
0x000000014000c452:  ja         0x14000c475
0x000000014000c454:  add        rdx, 0x27
0x000000014000c458:  jmp        0x14000c45d
0x000000014000c45a:  mov        rcx, r8
0x000000014000c45d:  call       0x14001ed10
0x000000014000c462:  movzx      eax, bl
0x000000014000c465:  add        rsp, 0xe8
0x000000014000c46c:  pop        r15
0x000000014000c46e:  pop        r14
0x000000014000c470:  pop        rdi
0x000000014000c471:  pop        rsi
0x000000014000c472:  pop        rbx
0x000000014000c473:  pop        rbp
0x000000014000c474:  ret        
0x000000014000c475:  mov        ecx, 5
0x000000014000c47a:  int        0x29
0x000000014000c47c:  int3       
0x000000014000c47d:  int3       
0x000000014000c47e:  int3       
