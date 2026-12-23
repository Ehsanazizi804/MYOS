#ifndef TERMINAL_H
#define TERMINAL_H

#include <stdint.h>

void terminal_initialize(void);

void terminal_write(const char* text);

void terminal_putchar(char c);

#endif
