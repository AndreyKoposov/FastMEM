.intel_syntax noprefix

.section .text
    .global _lps

# rdi = "pattern"
# rsi = m
# rdx = lps
_lps:
    xor r8, r8 # length = 0
    mov r9, 1   # i = 1
l1:
    cmp r9, rsi   # i <? m
    jge done      # break

    mov al, [rdi+r9]
    cmp al, [rdi+r8] # pattern[i] =? pattern[length]
    jne else1

    inc r8d             # length++
    mov [rdx+r9*4], r8d # lsp[i] = length
    inc r9              # i++

    jmp l1

else1:
    cmp r8, 0       # length !=? 0
    je else2        # lengt == 0

    mov r8d, [rdx+r8*4-4]
    jmp l1

else2:
    mov dword ptr [rdx+r9*4], 0
    inc r9
    jmp l1

done:
    ret
