bits 64
global main

section .data
arr: dw 1,  4095, 256,  1023, 2048, 7,  300,  4094, 4093, 12
result: dd 0

section .text

main:
    xor rdx, rdx
    lea rsi, [rel arr]
    mov rcx, 10

.loop:
    movzx eax, word [rsi]
    test eax, 1
    jz .skip
    add rdx, rax
.skip:
    add rsi, 2
    dec rcx
    jnz .loop

    mov [rel result], edx
    xor eax, eax
    ret
