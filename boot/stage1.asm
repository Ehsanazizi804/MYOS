
BITS 16
ORG 0x7C00

start:
    cli
    cld

    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    sti

    ; Save BIOS boot drive
    mov [0x0500], dl
    mov [DAP_DRIVE], dl

    ; Check BIOS EDD support
    mov ah, 0x41
    mov bx, 0x55AA
    mov dl, [DAP_DRIVE]
    int 0x13

    jc edd_error

    cmp bx, 0xAA55
    jne edd_error

    test cx, 1
    jz edd_error

    ; Read Stage2 from LBA 1
    mov si, DAP
    mov ah, 0x42
    mov dl, [DAP_DRIVE]
    int 0x13

    jc disk_error

    ; Jump to Stage2
    jmp 0x0000:0x8000

edd_error:
    mov si, edd_error_msg
    jmp print_error

disk_error:
    mov si, disk_error_msg

print_error:
    mov ah, 0x0E

.print:
    lodsb
    test al, al
    jz .halt

    int 0x10
    jmp .print

.halt:
    cli
    hlt
    jmp .halt

align 4

; Disk Address Packet
DAP:
    db 0x10
    db 0
    dw 4
    dw 0x8000
    dw 0x0000
    dq 1

DAP_DRIVE db 0

edd_error_msg db 'MYOS: EDD not supported!', 0
disk_error_msg db 'MYOS: Stage2 read error!', 0

times 510-($-$$) db 0
dw 0xAA55
