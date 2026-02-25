; boot/entry.asm
BITS 32

SECTION .multiboot
align 4
dd 0x1BADB002          ; magic
dd 0x00000000          ; flags
dd -(0x1BADB002)       ; checksum

SECTION .text
global _start
extern kmain

_start:
    cli                ; deshabilitar interrupciones
    mov esp, stack_top ; stack
    call kmain
.hang:
    hlt
    jmp .hang

SECTION .bss
align 16
stack_bottom:
resb 16384             ; 16 KB stack
stack_top: