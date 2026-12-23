BITS 16
ORG 0x8000

stage2_start:

    cli

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x9000

    sti

    ; Restore boot drive
    mov dl, [0x0500]
    mov [DAP_DRIVE], dl

    ; Load Kernel: LBA 5, 32 sectors
    mov si, KERNEL_DAP

    mov ah, 0x42
    mov dl, [DAP_DRIVE]
    int 0x13

    jc disk_error

    ; Enter Protected Mode
    cli

    lgdt [gdt_descriptor]

    mov eax, cr0
    or eax, 1
    mov cr0, eax

    jmp CODE_SEG:protected_mode

disk_error:
    mov si, error_msg

.print:
    lodsb
    test al, al
    jz .halt

    mov ah, 0x0E
    int 0x10
    jmp .print

.halt:
    cli
    hlt
    jmp .halt

; Disk Address Packet
align 4
KERNEL_DAP:
    db 0x10
    db 0
    dw 32
    dw 0x0000
    dw 0x1000
    dq 5

DAP_DRIVE db 0

error_msg db 'MYOS: Kernel read error!', 0

; GDT
gdt_start:

gdt_null:
    dq 0

gdt_code:
    dw 0xFFFF
    dw 0
    db 0
    db 10011010b
    db 11001111b
    db 0

gdt_data:
    dw 0xFFFF
    dw 0
    db 0
    db 10010010b
    db 11001111b
    db 0

gdt_end:

gdt_descriptor:
    dw gdt_end - gdt_start - 1
    dd gdt_start

CODE_SEG equ 0x08
DATA_SEG equ 0x10

; 32-bit Protected Mode
BITS 32

protected_mode:

    mov ax, DATA_SEG

    mov ds, ax
    mov es, ax
    mov fs, ax
    mov gs, ax
    mov ss, ax

    mov esp, 0x90000

    ; Jump to Kernel
    jmp CODE_SEG:0x10000
