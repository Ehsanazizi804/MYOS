#include "shell.h"
#include "drivers/terminal.h"
#include "drivers/keyboard.h"

#define INPUT_SIZE 128

static char input_buffer[INPUT_SIZE];
static unsigned int input_length = 0;

/* Compare two strings */
static int string_equals(const char* a, const char* b)
{
    unsigned int i = 0;

    while (a[i] && b[i])
    {
        if (a[i] != b[i])
            return 0;

        i++;
    }

    return a[i] == b[i];
}

/* Execute a command */
static void shell_execute(const char* command)
{
    if (string_equals(command, "help"))
    {
        terminal_write("Available commands:\n");
        terminal_write("  help    - Show commands\n");
        terminal_write("  clear   - Clear screen\n");
        terminal_write("  version - Show MYOS version\n");
    }
    else if (string_equals(command, "version"))
    {
        terminal_write("MYOS 0.2\n");
        terminal_write("x86 32-bit | Legacy BIOS\n");
    }
    else if (string_equals(command, "clear"))
    {
        terminal_clear();
    }
    else if (command[0] != '\0')
    {
        terminal_write("Unknown command: ");
        terminal_write(command);
        terminal_putchar('\n');
    }
}

/* Main shell loop */
void shell_run(void)
{
    terminal_set_color(10, 0);
    terminal_write("MYOS 0.2 Shell\n");

    terminal_set_color(7, 0);
    terminal_write("-----------------------\n");
    terminal_write("Type 'help' for commands.\n\n");

    while (1)
    {
        terminal_write("MYOS> ");

        input_length = 0;

        while (1)
        {
            int character = keyboard_getchar();

            if (character < 0)
                continue;

            /* Backspace */
            if (character == '\b')
            {
                if (input_length > 0)
                {
                    input_length--;
                    terminal_putchar('\b');
                }
            }

            /* Enter */
            else if (character == '\n')
            {
                input_buffer[input_length] = '\0';
                terminal_putchar('\n');
                break;
            }

            /* Normal characters */
            else if (character >= 32 &&
                     character <= 126 &&
                     input_length < INPUT_SIZE - 1)
            {
                input_buffer[input_length++] = (char)character;
                terminal_putchar((char)character);
            }
        }

        shell_execute(input_buffer);
    }
}
