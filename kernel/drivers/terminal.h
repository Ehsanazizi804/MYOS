
#ifndef TERMINAL_H
#define TERMINAL_H

#include <stdint.h>

void terminal_initialize(void);

void terminal_clear(void);

void terminal_set_color(uint8_t foreground, uint8_t background);

void terminal_write(const char* text);

void terminal_putchar(char c);

#endif
