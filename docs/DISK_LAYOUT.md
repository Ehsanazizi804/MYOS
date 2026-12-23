# MYOS 0.1 - Disk Layout

Architecture: x86 32-bit
Boot mode: Legacy BIOS
Disk format: MBR
Image size: 64 MiB
Sector size: 512 bytes
Total sectors: 131072

## Disk Structure

| Start LBA | End LBA | Sectors | Description |
|---|---|---|---|
| 0 | 0 | 1 | MBR + Stage1 |
| 1 | 4 | 4 | Stage2 reserved area |
| 5 | 36 | 32 | Kernel reserved area |
| 37 | 2047 | 2011 | Reserved space |
| 2048 | 131071 | 129024 | Primary partition |

## MBR Structure

| Byte Offset | Size | Description |
|---|---:|---|
| 0 | 440 | Stage1 boot code and data |
| 440 | 4 | Disk signature |
| 444 | 2 | Reserved |
| 446 | 64 | Partition table |
| 510 | 2 | Boot signature (55 AA) |

Disk signature: 0x4D594F53

## Stage1

Load address: 0x7C00
Size: 512 bytes
Boot signature: 0xAA55

Stage1:
- Checks BIOS EDD support.
- Saves BIOS boot drive at physical address 0x0500.
- Loads Stage2 from LBA 1.
- Transfers execution to 0x8000.

## Stage2

Load address: 0x8000
Reserved size: 4 sectors (2048 bytes)

Stage2:
- Loads Kernel from LBA 5.
- Enters x86 Protected Mode.
- Uses GDT.
- Transfers execution to 0x10000.

## Kernel

Load address: 0x10000
Reserved size: 32 sectors (16384 bytes)
Maximum size: 16384 bytes

Kernel:
- Initializes BSS.
- Initializes VGA text terminal.
- Displays MYOS and Hello World!

## Primary Partition

Partition number: 1
Partition type: 0xDA
Bootable flag: 0x80
Start LBA: 2048
Size: 129024 sectors
Capacity: 63 MiB

Note:
The partition currently has no filesystem.
The bootloader loads Stage2 and Kernel using fixed disk LBAs.
The partition table is not yet used by the bootloader.

## Current Limitations

- No filesystem.
- No partition-aware kernel loader.
- No file storage API.
- No disk driver in the kernel.
- No UEFI boot support.
