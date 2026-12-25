
#include "terminal.h"

#define VGA_MEMORY ((volatile uint16_t*)0xB8000)

#define VGA_WIDTH 80
#define VGA_HEIGHT 25

static uint16_t terminal_row = 0;
static uint16_t terminal_column = 0;

static uint8_t terminal_color = 0x07;

/* Create a VGA character entry */
static uint16_t vga_entry(char c)
{
    return (uint16_t)(uint8_t)c |
           ((uint16_t)terminal_color << 8);
}
/* Write a byte to an I/O port */
static inline void outb(uint16_t port, uint8_t value)
{
    __asm__ volatile ("outb %0, %1" : : "a"(value), "Nd"(port));
}

/* Update hardware cursor position */
static void terminal_update_cursor(void)
{
    uint16_t position =
        terminal_row * VGA_WIDTH + terminal_column;

    // Set lower 8 bits
    outb(0x3D4, 0x0F);
    outb(0x3D5, (uint8_t)(position & 0xFF));

    // Set upper 8 bits
    outb(0x3D4, 0x0E);
    outb(0x3D5, (uint8_t)((position >> 8) & 0xFF));
}

/* Clear one screen row */
static void terminal_clear_row(uint16_t row)
{
    for (uint16_t column = 0; column < VGA_WIDTH; column++)
    {
        VGA_MEMORY[row * VGA_WIDTH + column] = vga_entry(' ');
    }
}

/* Move all screen lines one row upward */
static void terminal_scroll(void)
{
    for (uint16_t row = 1; row < VGA_HEIGHT; row++)
    {
        for (uint16_t column = 0; column < VGA_WIDTH; column++)
        {
            VGA_MEMORY[(row - 1) * VGA_WIDTH + column] =
                VGA_MEMORY[row * VGA_WIDTH + column];
        }
    }

    terminal_clear_row(VGA_HEIGHT - 1);
}

/* Clear the entire terminal */
void terminal_clear(void)
{
    terminal_row = 0;
    terminal_column = 0;

    for (uint16_t i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++)
    {
        VGA_MEMORY[i] = vga_entry(' ');
    }
    terminal_update_cursor();
}

/* Set foreground and background colors */
void terminal_set_color(uint8_t foreground, uint8_t background)
{
    terminal_color = (foreground & 0x0F) |
                     ((background & 0x0F) << 4);
}

/* Initialize terminal */
void terminal_initialize(void)
{
    terminal_color = 0x07;
    terminal_clear();
}

/* Print one character */
void terminal_putchar(char c)
{
    if (c == '\n')
    {
        terminal_column = 0;
        terminal_row++;
    }
    else if (c == '\r')
    {
        terminal_column = 0;
    }
    else if (c == '\b')
    {
        if (terminal_column > 0)
        {
            terminal_column--;
        }
        else if (terminal_row > 0)
        {
            terminal_row--;
            terminal_column = VGA_WIDTH - 1;
        }

        VGA_MEMORY[terminal_row * VGA_WIDTH +
                   terminal_column] = vga_entry(' ');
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
        terminal_scroll();
        terminal_row = VGA_HEIGHT - 1;
    }
    terminal_update_cursor();
}

/* Print a string */
void terminal_write(const char* text)
{
    while (*text)
    {
        terminal_putchar(*text);
        text++;
    }
}
