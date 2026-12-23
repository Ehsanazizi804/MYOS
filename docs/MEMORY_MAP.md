
# MYOS 0.1 - Memory Map

Architecture: x86 32-bit
Boot: Legacy BIOS
CPU Mode: Protected Mode
Paging: Disabled

## Low Memory

| Start | End | Description |
|---|---|---|
| 0x00000 | 0x003FF | BIOS IVT |
| 0x00400 | 0x004FF | BIOS Data Area |
| 0x00500 | 0x00500 | Boot Drive Number |
| 0x07C00 | 0x07DFF | Stage1 |
| 0x08000 | 0x087FF | Stage2 |

## Kernel Memory

| Start | End | Section |
|---|---|---|
| 0x10000 | 0x1019F | .text |
| 0x101A0 | 0x101B2 | .rodata |
| 0x101B3 | 0x101BF | Alignment |
| 0x101C0 | 0x101C3 | .bss |

Kernel Load Address: 0x10000
Maximum Kernel Size: 16384 bytes
Reserved Load Region: 0x10000 - 0x13FFF

## Stack

Initial ESP: 0x90000
Stack Direction: Downward
Stack Protection: Not implemented
Stack Limit: Not enforced

## Video Memory

VGA Text Buffer: 0xB8000
Resolution: 80 x 25
Text Buffer Size: 4000 bytes

## Current Limitations

- Paging is disabled.
- No physical memory detection.
- No dynamic memory allocator.
- No stack guard.
- No virtual memory manager.
