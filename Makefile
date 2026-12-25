
# ==========================================
# MYOS 0.1
# x86 32-bit | Legacy BIOS
# ==========================================

NASM    = nasm
GCC     = gcc
LD      = ld
OBJCOPY = objcopy
QEMU    = qemu-system-i386
PYTHON  = python3

BUILD  = build
BOOT   = boot
KERNEL = kernel

STAGE1 = $(BUILD)/stage1.bin
STAGE2 = $(BUILD)/stage2.bin

ENTRY_OBJ    = $(BUILD)/entry.o
KERNEL_OBJ   = $(BUILD)/kernel.o
TERMINAL_OBJ = $(BUILD)/terminal.o
KEYBOARD_OBJ = $(BUILD)/keyboard.o
SHELL_OBJ = $(BUILD)/shell.o

KERNEL_ELF = $(BUILD)/kernel.elf
KERNEL_BIN = $(BUILD)/kernel.bin
IMAGE      = $(BUILD)/myos.img

CFLAGS = -m32 \
         -ffreestanding \
         -fno-pie \
         -fno-stack-protector \
         -fno-builtin \
         -fno-asynchronous-unwind-tables \
         -Wall -Wextra \
         -Ikernel

LDFLAGS = -m elf_i386 -T linker.ld

IMAGE_SIZE = 64M
SECTOR_SIZE = 512

KERNEL_LBA = 5
KERNEL_SECTORS = 32

STAGE2_SECTORS = 4

MAX_STAGE1_SIZE = 512
MAX_STAGE2_SIZE = 2048
MAX_KERNEL_SIZE = 16384

PARTITION_START = 2048
PARTITION_SIZE  = 129024

.PHONY: all boot kernel image run run-usb clean

# ==========================================
# Main targets
# ==========================================

all: image

boot: $(STAGE1) $(STAGE2)

kernel: $(KERNEL_BIN)

image: $(IMAGE)

# ==========================================
# Build directory
# ==========================================

$(BUILD):
	mkdir -p $(BUILD)

# ==========================================
# Bootloader
# ==========================================

$(STAGE1): $(BOOT)/stage1.asm | $(BUILD)
	$(NASM) -f bin $< -o $@
	@test $$(wc -c < $@) -eq $(MAX_STAGE1_SIZE) || \
		(echo "ERROR: Stage1 must be exactly 512 bytes!"; exit 1)

$(STAGE2): $(BOOT)/stage2.asm | $(BUILD)
	$(NASM) -f bin $< -o $@
	@test $$(wc -c < $@) -le $(MAX_STAGE2_SIZE) || \
		(echo "ERROR: Stage2 is too large!"; exit 1)

# ==========================================
# Kernel objects
# ==========================================

$(ENTRY_OBJ): $(KERNEL)/entry.asm | $(BUILD)
	$(NASM) -f elf32 $< -o $@

$(KERNEL_OBJ): $(KERNEL)/kernel.c $(KERNEL)/shell.h $(KERNEL)/drivers/terminal.h | $(BUILD)
	$(GCC) $(CFLAGS) -c $< -o $@

$(TERMINAL_OBJ): $(KERNEL)/drivers/terminal.c $(KERNEL)/drivers/terminal.h | $(BUILD)
	$(GCC) $(CFLAGS) -c $< -o $@
$(KEYBOARD_OBJ): $(KERNEL)/drivers/keyboard.c $(KERNEL)/drivers/keyboard.h | $(BUILD)
	$(GCC) $(CFLAGS) -c $< -o $@
$(SHELL_OBJ): $(KERNEL)/shell.c $(KERNEL)/shell.h $(KERNEL)/drivers/terminal.h $(KERNEL)/drivers/keyboard.h | $(BUILD)
	$(GCC) $(CFLAGS) -c $< -o $@

# ==========================================
# Kernel linking
# ==========================================

$(KERNEL_ELF): $(ENTRY_OBJ) $(KERNEL_OBJ) $(TERMINAL_OBJ) $(KEYBOARD_OBJ) $(SHELL_OBJ) linker.ld
	$(LD) $(LDFLAGS) -o $@ \
		$(ENTRY_OBJ) \
		$(KERNEL_OBJ) \
		$(TERMINAL_OBJ) \
		$(KEYBOARD_OBJ) \
		$(SHELL_OBJ)

$(KERNEL_BIN): $(KERNEL_ELF)
	$(OBJCOPY) -O binary $< $@
	@test $$(wc -c < $@) -le $(MAX_KERNEL_SIZE) || \
		(echo "ERROR: Kernel is too large!"; rm -f $@; exit 1)

# ==========================================
# Disk image + MBR partition table
# ==========================================

$(IMAGE): Makefile $(STAGE1) $(STAGE2) $(KERNEL_BIN)
	truncate -s $(IMAGE_SIZE) $@

	# Write only Stage1 code, preserving MBR partition area
	dd if=$(STAGE1) of=$@ bs=440 count=1 conv=notrunc status=none

	# Write Stage2
	dd if=$(STAGE2) of=$@ bs=$(SECTOR_SIZE) seek=1 conv=notrunc status=none

	# Write Kernel
	dd if=$(KERNEL_BIN) of=$@ bs=$(SECTOR_SIZE) seek=$(KERNEL_LBA) conv=notrunc status=none

	# Generate MBR partition table
	$(PYTHON) -c 'import struct; p="$@"; f=open(p,"r+b"); m=bytearray(f.read(512)); struct.pack_into("<I",m,440,0x4D594F53); m[444:446]=b"\x00\x00"; m[446:462]=struct.pack("<B3sB3sII",0x80,b"\xfe\xff\xff",0xDA,b"\xfe\xff\xff",$(PARTITION_START),$(PARTITION_SIZE)); m[462:510]=bytes(48); m[510:512]=b"\x55\xaa"; f.seek(0); f.write(m); f.close()'

# ==========================================
# QEMU - HDD
# ==========================================

run: $(IMAGE)
	$(QEMU) -drive format=raw,file=$(IMAGE),if=ide,index=0 -boot c

# ==========================================
# QEMU - USB (Virtual)
# ==========================================

run-usb: $(IMAGE)
	$(QEMU) \
		-machine pc \
		-device piix3-usb-uhci,id=uhci \
		-drive if=none,id=usbdisk,format=raw,file=$(IMAGE) \
		-device usb-storage,bus=uhci.0,drive=usbdisk,bootindex=1 \
		-boot menu=on

# ==========================================
# Clean
# ==========================================

clean:
	rm -f $(BUILD)/*.o
	rm -f $(BUILD)/*.elf
	rm -f $(BUILD)/*.bin
	rm -f $(IMAGE)
