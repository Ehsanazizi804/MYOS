#include "drivers/terminal.h"

void kernel_main(void)
{
    terminal_initialize();

    terminal_write("MYOS\n");
    terminal_write("Hello World!");

    while (1)
    {
        __asm__ volatile ("hlt");
    }
}
