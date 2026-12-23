#include "terminal.h"

#define VGA_MEMORY ((volatile uint16_t*)0xB8000)

#define VGA_WIDTH 80
#define VGA_HEIGHT 25

#define VGA_COLOR 0x07

static uint16_t terminal_row = 0;
static uint16_t terminal_column = 0;

static uint16_t vga_entry(char c)
{
    return (uint16_t)c | ((uint16_t)VGA_COLOR << 8);
}

void terminal_initialize(void)
{
    terminal_row = 0;
    terminal_column = 0;

    for (uint16_t i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++)
    {
        VGA_MEMORY[i] = vga_entry(' ');
    }
}

void terminal_putchar(char c)
{
    if (c == '\n')
    {
        terminal_column = 0;
        terminal_row++;
    }
    else
    {
        VGA_MEMORY[terminal_row * VGA_WIDTH +
                   terminal_column] = vga_entry(c);

        terminal_column++;

        if (terminal_column >= VGA_WIDTH)
        {
            terminal_column = 0;
            terminal_row++;
        }
    }

    if (terminal_row >= VGA_HEIGHT)
    {
        terminal_row = 0;
    }
}

void terminal_write(const char* text)
{
    while (*text)
    {
        terminal_putchar(*text);
        text++;
    }
}
