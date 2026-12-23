
BITS 32

section .text
section .note.GNU-stack noalloc noexec nowrite progbits

global _start
extern kernel_main
extern __bss_start
extern __bss_end

_start:
    cli

    ; Initialize stack
    mov esp, 0x90000
    mov ebp, 0

    ; Clear BSS section
    cld
    mov edi, __bss_start
    mov ecx, __bss_end
    sub ecx, edi
    xor eax, eax
    rep stosb

    ; Call C kernel
    call kernel_main

.halt:
    cli
    hlt
    jmp .halt

