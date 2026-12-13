.intel_syntax noprefix

.section .text
    .global _kmp

# rdi = "text"
# rsi = "pattern"
_kmp:
    mov r8, rdi     # save text

    call _strlen    # strlen("text")
    mov r9, rax
    call _strlen    # strlen("pattern")
    mov r10, rax

_exit_0:
    mov rax, 60
    xor rdi, rdi
    syscall

_exit_1:
    mov rax, 60
    mov rdi, -1
    syscall
