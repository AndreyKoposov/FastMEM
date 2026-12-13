.intel_syntax noprefix

.section .text
    .global _kmp

# rdi = "text"
# rsi = "pattern"
_kmp:
    push rbp
    push r12
    push r13
    push r14
    push r15

    mov r14, rdi    # save text
    mov r15, rsi    # save pattern

    call _strlen    # strlen("text")
    mov r12, rax

    mov rdi, r15
    call _strlen    # strlen("pattern")
    mov r13, rax

    # lps[] = m*4
    lea r8, [r13*4 + 15]   # m*4 + 15
    and r8, -16     # округление вверх
    sub rsp, r8    # lsp = m*4
    # end lps[] = m*4

    # lps = [0]
    xor eax, eax
    mov rdi, rsp
    mov rcx, r13
    rep stosd       # lsp = [0,.,0]
    # end lps = [0]

    # lps call
    mov rdi, r15
    mov rsi, r13
    mov rdx, rsp

    push r8
    sub rsp, 8
    call _lps       # compute_lps(pattern, m, lps)
    add rsp, 8
    pop r8
    # end lps call

    xor rcx, rcx # i
    xor rdi, rdi # j

loop1:
    # i < n
    cmp rcx, r12
    jge done

    # text[i] == pattern[j]
    movzx r9d, byte ptr [r14+rcx]
    cmp r9b, byte ptr [r15+rdi]
    jne noteq1

    inc rcx
    inc rdi
noteq1:
    # j == m
    cmp rdi, r13
    jne noteq2

    mov rax, rcx
    sub rax, rdi
    jmp done
noteq2:
    # i < n and text[i] != pattern[j]
    cmp rcx, r12
    jge loop1

    movzx r9d, byte ptr [r14+rcx]
    movzx r10d, byte ptr [r15+rdi]
    cmp r9d, r10d
    je loop1

    # j != 0
    cmp rdi, 0
    je eq1

    # j = lps[j - 1]
    mov edi, dword ptr [rsp+rdi*4-4]
    jmp loop1
eq1:
    inc rcx
    jmp loop1

done:
    add rsp, r8    # free lps

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp

    ret
