
# MYOS
**Proudly created in Iran, by an Iranian developer.**
**A Simple x86 Operating System Built from Scratch**

**یک سیستم‌عامل ساده مبتنی بر معماری x86 که از صفر ساخته شده است.**
![MYOS 0.2 Screenshot](docs/screenshots/myos-0.2.png)

![Version](https://img.shields.io/badge/Version-0.2-blue)
![Architecture](https://img.shields.io/badge/Architecture-x86%2032--bit-orange)
![Boot](https://img.shields.io/badge/Boot-Legacy%20BIOS-green)
![Language](https://img.shields.io/badge/Language-C%20%7C%20Assembly-purple)
![Status](https://img.shields.io/badge/Status-Under%20Development-yellow)

---

# English

## About MYOS

MYOS is a simple operating system developed from scratch as a learning and development project.

The main goal of this project is to understand how operating systems work internally, from the boot process and kernel initialization to hardware interaction and command-line interfaces.

MYOS is developed for the x86 32-bit architecture and uses the Legacy BIOS boot method.

The project is being developed step by step, with a focus on understanding low-level programming, computer architecture, and operating system design.

## Current Features

- Custom two-stage BIOS bootloader.
- 32-bit Protected Mode.
- Basic C kernel.
- VGA text-mode display (80×25).
- Text color control.
- Hardware cursor management.
- Keyboard input using Scancode Set 1.
- Basic input buffer.
- Backspace and Enter support.
- Interactive command-line shell.

## Available Commands

| Command | Description |
|---|---|
| `help` | Display available commands |
| `clear` | Clear the screen |
| `version` | Display MYOS version |

## Technical Details

| Component | Technology |
|---|---|
| Architecture | x86 32-bit |
| Boot Method | Legacy BIOS |
| Bootloader | NASM Assembly |
| Kernel | C and Assembly |
| Display | VGA Text Mode |
| Keyboard | PS/2-compatible interface |
| Build System | GNU Make |
| Compiler | GCC |
| Emulator | QEMU |
| Version Control | Git |

## Development Roadmap

- [x] Initial BIOS bootloader
- [x] Basic kernel
- [x] VGA text terminal
- [x] Keyboard input
- [x] Interactive shell
- [ ] Improved keyboard driver
- [ ] Command arguments and parsing
- [ ] Memory management
- [ ] Interrupt handling
- [ ] File system
- [ ] Program execution
- [ ] Graphical interface

## Building and Running

MYOS is currently developed and tested on Linux using GCC, NASM, GNU Make, and QEMU.

To build the project:

```bash
make
```

To run MYOS in QEMU:

```bash
make run
```

## Project Structure

```text
MYOS/
├── boot/
│   ├── stage1.asm
│   └── stage2.asm
├── kernel/
│   ├── drivers/
│   │   ├── keyboard.c
│   │   ├── keyboard.h
│   │   ├── terminal.c
│   │   └── terminal.h
│   ├── shell.c
│   ├── shell.h
│   ├── entry.asm
│   └── kernel.c
├── docs/
│   ├── DISK_LAYOUT.md
│   └── MEMORY_MAP.md
├── Makefile
└── linker.ld
```

## Project Goals

MYOS is intended to grow into a more capable operating system over time.

Future development may include memory management, file system support, independent program execution, and more advanced hardware interaction.

## Contributing

Suggestions, ideas, and contributions are welcome.

This is an ongoing learning and development project.

---

# فارسی

## درباره MYOS

MYOS یک سیستم‌عامل ساده است که با هدف یادگیری و توسعه، از صفر ساخته می‌شود.

هدف اصلی این پروژه، درک نحوه عملکرد داخلی سیستم‌عامل‌ها است؛ از فرآیند بوت و راه‌اندازی هسته گرفته تا ارتباط با سخت‌افزار و ایجاد محیط خط فرمان.

این سیستم‌عامل برای معماری ۳۲ بیتی x86 توسعه داده می‌شود و از روش بوت Legacy BIOS استفاده می‌کند.

توسعه MYOS به‌صورت مرحله‌به‌مرحله انجام می‌شود و تمرکز آن بر برنامه‌نویسی سطح پایین، معماری کامپیوتر و طراحی سیستم‌عامل است.

## قابلیت‌های فعلی

- بوت‌لودر اختصاصی دو مرحله‌ای مبتنی بر BIOS
- ورود به Protected Mode سی‌ودو بیتی
- هسته اولیه با زبان C
- نمایشگر متنی VGA با ابعاد ۸۰×۲۵
- کنترل رنگ متن و پس‌زمینه
- مدیریت مکان‌نمای سخت‌افزاری
- دریافت ورودی کیبورد با استفاده از Scancode Set 1
- بافر ورودی متن
- پشتیبانی از کلیدهای Backspace و Enter
- محیط خط فرمان تعاملی (Shell)

## دستورات موجود

| دستور | توضیحات |
|---|---|
| `help` | نمایش دستورات موجود |
| `clear` | پاک کردن صفحه |
| `version` | نمایش نسخه سیستم‌عامل |

## مشخصات فنی

| بخش | فناوری |
|---|---|
| معماری | x86 سی‌ودو بیتی |
| روش بوت | Legacy BIOS |
| بوت‌لودر | NASM Assembly |
| هسته | C و Assembly |
| نمایشگر | VGA Text Mode |
| کیبورد | رابط سازگار با PS/2 |
| سیستم ساخت | GNU Make |
| کامپایلر | GCC |
| شبیه‌ساز | QEMU |
| مدیریت نسخه | Git |

## نقشه راه توسعه

- [x] ساخت بوت‌لودر اختصاصی BIOS
- [x] راه‌اندازی هسته اولیه
- [x] ساخت ترمینال متنی VGA
- [x] دریافت ورودی کیبورد
- [x] ساخت محیط خط فرمان
- [ ] بهبود درایور کیبورد
- [ ] پردازش آرگومان‌های دستورات
- [ ] مدیریت حافظه
- [ ] مدیریت وقفه‌ها
- [ ] پشتیبانی از سیستم فایل
- [ ] اجرای برنامه‌های مستقل
- [ ] رابط گرافیکی

## ساخت و اجرای پروژه

توسعه و آزمایش MYOS در محیط Linux و با استفاده از GCC، NASM، GNU Make و QEMU انجام می‌شود.

برای ساخت پروژه:

```bash
make
```

برای اجرای سیستم‌عامل در QEMU:

```bash
make run
```

## ساختار پروژه

```text
MYOS/
├── boot/
│   ├── stage1.asm
│   └── stage2.asm
├── kernel/
│   ├── drivers/
│   │   ├── keyboard.c
│   │   ├── keyboard.h
│   │   ├── terminal.c
│   │   └── terminal.h
│   ├── shell.c
│   ├── shell.h
│   ├── entry.asm
│   └── kernel.c
├── docs/
│   ├── DISK_LAYOUT.md
│   └── MEMORY_MAP.md
├── Makefile
└── linker.ld
```

## اهداف پروژه

هدف MYOS تبدیل شدن به یک سیستم‌عامل کامل‌تر و توانمندتر در آینده است.

در نسخه‌های بعدی، قابلیت‌هایی مانند مدیریت حافظه، پشتیبانی از سیستم فایل، اجرای برنامه‌های مستقل و ارتباط پیشرفته‌تر با سخت‌افزار به پروژه اضافه خواهند شد.

## مشارکت در پروژه

از پیشنهادها، ایده‌ها و مشارکت در توسعه MYOS استقبال می‌شود.

این پروژه همچنان در حال یادگیری، آزمایش و توسعه است.

---

**MYOS — Built from Scratch, Step by Step.**

**MYOS — ساخته‌شده از صفر، قدم‌به‌قدم.**
