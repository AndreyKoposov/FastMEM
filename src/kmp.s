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

    # cycle

    add rsp, r8    # free lsp

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbp

    ret
