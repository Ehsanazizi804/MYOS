#include "drivers/terminal.h"
#include "shell.h"

void kernel_main(void)
{
    terminal_initialize();
    shell_run();
}
