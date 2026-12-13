.intel_syntax noprefix

.section .text
    .global _strlen

_strlen:
    xor rax, rax
l1:
    cmp byte ptr [rdi+rax], 0   # str[i] ?= \0
    je done                     # break

    inc rax                     # i++
    jmp l1
done:
    ret
