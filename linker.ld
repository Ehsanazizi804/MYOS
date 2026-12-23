
ENTRY(_start)

SECTIONS
{
    . = 0x10000;

    .text :
    {
        *(.text*)
    }

    .rodata :
    {
        *(.rodata*)
    }

    .data :
    {
        *(.data*)
    }

    . = ALIGN(16);

    .bss :
    {
        __bss_start = .;

        *(COMMON)
        *(.bss*)

        __bss_end = .;
    }

    /DISCARD/ :
    {
        *(.comment)
        *(.note*)
        *(.eh_frame*)
    }
}

