; Disassembly of decompiled/erto3e4r_embedded_x86.bin (.text)
; ImageBase: 0x00400000 | EntryPoint RVA: 0x1000 (VA 0x00401000)
; IAT Entries:
;   0x00402000 -> KERNEL32.dll!ExitProcess
;   0x00402004 -> KERNEL32.dll!GetCommandLineA
;   0x00402008 -> KERNEL32.dll!GetStartupInfoA
;   0x0040200c -> KERNEL32.dll!OpenProcess
;   0x00402010 -> KERNEL32.dll!Sleep
;   0x00402014 -> KERNEL32.dll!TerminateProcess
;   0x00402018 -> KERNEL32.dll!CreateProcessA

0x00401000:  e8fd010000            call     0x401202
0x00401005:  8bf8                  mov      edi, eax
0x00401007:  803f22                cmp      byte ptr [edi], 0x22
0x0040100a:  751b                  jne      0x401027
0x0040100c:  47                    inc      edi
0x0040100d:  b022                  mov      al, 0x22
0x0040100f:  ae                    scasb    al, byte ptr es:[edi]
0x00401010:  75fd                  jne      0x40100f
0x00401012:  803f00                cmp      byte ptr [edi], 0
0x00401015:  0f842b010000          je       0x401146
0x0040101b:  47                    inc      edi
0x0040101c:  803f00                cmp      byte ptr [edi], 0
0x0040101f:  0f8421010000          je       0x401146
0x00401025:  eb14                  jmp      0x40103b
0x00401027:  803f00                cmp      byte ptr [edi], 0
0x0040102a:  0f8416010000          je       0x401146
0x00401030:  803f20                cmp      byte ptr [edi], 0x20
0x00401033:  7503                  jne      0x401038
0x00401035:  47                    inc      edi
0x00401036:  eb03                  jmp      0x40103b
0x00401038:  47                    inc      edi
0x00401039:  ebec                  jmp      0x401027
0x0040103b:  8bc7                  mov      eax, edi
0x0040103d:  50                    push     eax
0x0040103e:  6853314000            push     0x403153
0x00401043:  e805010000            call     0x40114d
0x00401048:  50                    push     eax
0x00401049:  6854304000            push     0x403054
0x0040104e:  e8fa000000            call     0x40114d
0x00401053:  803800                cmp      byte ptr [eax], 0
0x00401056:  7429                  je       0x401081
0x00401058:  50                    push     eax
0x00401059:  6861314000            push     0x403161
0x0040105e:  e8ea000000            call     0x40114d
0x00401063:  6864324000            push     0x403264
0x00401068:  6854304000            push     0x403054
0x0040106d:  e865010000            call     0x4011d7
0x00401072:  6861314000            push     0x403161
0x00401077:  6854304000            push     0x403054
0x0040107c:  e856010000            call     0x4011d7
0x00401081:  6853314000            push     0x403153
0x00401086:  e81e010000            call     0x4011a9
0x0040108b:  a35d314000            mov      dword ptr [0x40315d], eax
0x00401090:  ff355d314000          push     dword ptr [0x40315d]
0x00401096:  6a00                  push     0
0x00401098:  68ff0f1f00            push     0x1f0fff
0x0040109d:  e86c010000            call     0x40120e
0x004010a2:  6a00                  push     0
0x004010a4:  50                    push     eax
0x004010a5:  e870010000            call     0x40121a
0x004010aa:  668cdb                mov      bx, ds
0x004010ad:  f6c304                test     bl, 4
0x004010b0:  740a                  je       0x4010bc
0x004010b2:  68e8030000            push     0x3e8
0x004010b7:  e858010000            call     0x401214
0x004010bc:  68e8030000            push     0x3e8
0x004010c1:  e84e010000            call     0x401214
0x004010c6:  6800304000            push     0x403000
0x004010cb:  e838010000            call     0x401208
0x004010d0:  c7050030400044000000  mov      dword ptr [0x403000], 0x44
0x004010da:  c7050430400000000000  mov      dword ptr [0x403004], 0
0x004010e4:  c7052c30400001000000  mov      dword ptr [0x40302c], 1
0x004010ee:  66c705303040000100    mov      word ptr [0x403030], 1
0x004010f7:  833d6131400000        cmp      dword ptr [0x403161], 0
0x004010fe:  7424                  je       0x401124
0x00401100:  6844304000            push     0x403044
0x00401105:  6800304000            push     0x403000
0x0040110a:  6a00                  push     0
0x0040110c:  6a00                  push     0
0x0040110e:  6a30                  push     0x30
0x00401110:  6a00                  push     0
0x00401112:  6a00                  push     0
0x00401114:  6a00                  push     0
0x00401116:  6854304000            push     0x403054
0x0040111b:  6a00                  push     0
0x0040111d:  e8d4000000            call     0x4011f6
0x00401122:  eb22                  jmp      0x401146
0x00401124:  6844304000            push     0x403044
0x00401129:  6800304000            push     0x403000
0x0040112e:  6a00                  push     0
0x00401130:  6a00                  push     0
0x00401132:  6a30                  push     0x30
0x00401134:  6a00                  push     0
0x00401136:  6a00                  push     0
0x00401138:  6a00                  push     0
0x0040113a:  6a00                  push     0
0x0040113c:  6854304000            push     0x403054
0x00401141:  e8b0000000            call     0x4011f6
0x00401146:  6a00                  push     0
0x00401148:  e8af000000            call     0x4011fc
0x0040114d:  55                    push     ebp
0x0040114e:  8bec                  mov      ebp, esp
0x00401150:  83c4fc                add      esp, -4
0x00401153:  60                    pushal   
0x00401154:  8b7d08                mov      edi, dword ptr [ebp + 8]
0x00401157:  8b750c                mov      esi, dword ptr [ebp + 0xc]
0x0040115a:  eb01                  jmp      0x40115d
0x0040115c:  46                    inc      esi
0x0040115d:  803e22                cmp      byte ptr [esi], 0x22
0x00401160:  75fa                  jne      0x40115c
0x00401162:  46                    inc      esi
0x00401163:  eb01                  jmp      0x401166
0x00401165:  a4                    movsb    byte ptr es:[edi], byte ptr [esi]
0x00401166:  803e22                cmp      byte ptr [esi], 0x22
0x00401169:  75fa                  jne      0x401165
0x0040116b:  46                    inc      esi
0x0040116c:  8975fc                mov      dword ptr [ebp - 4], esi
0x0040116f:  61                    popal    
0x00401170:  8b45fc                mov      eax, dword ptr [ebp - 4]
0x00401173:  c9                    leave    
0x00401174:  c20800                ret      8
0x00401177:  55                    push     ebp
0x00401178:  8bec                  mov      ebp, esp
0x0040117a:  83c4fc                add      esp, -4
0x0040117d:  60                    pushal   
0x0040117e:  c745fc01000000        mov      dword ptr [ebp - 4], 1
0x00401185:  8b7508                mov      esi, dword ptr [ebp + 8]
0x00401188:  8b7d0c                mov      edi, dword ptr [ebp + 0xc]
0x0040118b:  eb03                  jmp      0x401190
0x0040118d:  a6                    cmpsb    byte ptr [esi], byte ptr es:[edi]
0x0040118e:  7511                  jne      0x4011a1
0x00401190:  803e00                cmp      byte ptr [esi], 0
0x00401193:  7405                  je       0x40119a
0x00401195:  803f00                cmp      byte ptr [edi], 0
0x00401198:  75f3                  jne      0x40118d
0x0040119a:  c745fc00000000        mov      dword ptr [ebp - 4], 0
0x004011a1:  61                    popal    
0x004011a2:  8b45fc                mov      eax, dword ptr [ebp - 4]
0x004011a5:  c9                    leave    
0x004011a6:  c20800                ret      8
0x004011a9:  52                    push     edx
0x004011aa:  8b542408              mov      edx, dword ptr [esp + 8]
0x004011ae:  33c0                  xor      eax, eax
0x004011b0:  803a2e                cmp      byte ptr [edx], 0x2e
0x004011b3:  19542408              sbb      dword ptr [esp + 8], edx
0x004011b7:  13d0                  adc      edx, eax
0x004011b9:  eb08                  jmp      0x4011c3
0x004011bb:  8d0480                lea      eax, [eax + eax*4]
0x004011be:  42                    inc      edx
0x004011bf:  8d4441d0              lea      eax, [ecx + eax*2 - 0x30]
0x004011c3:  0fb60a                movzx    ecx, byte ptr [edx]
0x004011c6:  803a30                cmp      byte ptr [edx], 0x30
0x004011c9:  79f0                  jns      0x4011bb
0x004011cb:  03442408              add      eax, dword ptr [esp + 8]
0x004011cf:  33442408              xor      eax, dword ptr [esp + 8]
0x004011d3:  5a                    pop      edx
0x004011d4:  c20400                ret      4
0x004011d7:  55                    push     ebp
0x004011d8:  8bec                  mov      ebp, esp
0x004011da:  60                    pushal   
0x004011db:  8b7d08                mov      edi, dword ptr [ebp + 8]
0x004011de:  8b750c                mov      esi, dword ptr [ebp + 0xc]
0x004011e1:  803f00                cmp      byte ptr [edi], 0
0x004011e4:  7403                  je       0x4011e9
0x004011e6:  47                    inc      edi
0x004011e7:  ebf8                  jmp      0x4011e1
0x004011e9:  803e00                cmp      byte ptr [esi], 0
0x004011ec:  7403                  je       0x4011f1
0x004011ee:  a4                    movsb    byte ptr es:[edi], byte ptr [esi]
0x004011ef:  ebf8                  jmp      0x4011e9
0x004011f1:  61                    popal    
0x004011f2:  c9                    leave    
0x004011f3:  c20800                ret      8
0x004011f6:  ff2518204000          jmp      dword ptr [0x402018] ; KERNEL32.dll!CreateProcessA
0x004011fc:  ff2500204000          jmp      dword ptr [0x402000] ; KERNEL32.dll!ExitProcess
0x00401202:  ff2504204000          jmp      dword ptr [0x402004] ; KERNEL32.dll!GetCommandLineA
0x00401208:  ff2508204000          jmp      dword ptr [0x402008] ; KERNEL32.dll!GetStartupInfoA
0x0040120e:  ff250c204000          jmp      dword ptr [0x40200c] ; KERNEL32.dll!OpenProcess
0x00401214:  ff2510204000          jmp      dword ptr [0x402010] ; KERNEL32.dll!Sleep
0x0040121a:  ff2514204000          jmp      dword ptr [0x402014] ; KERNEL32.dll!TerminateProcess