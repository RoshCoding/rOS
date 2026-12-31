# rOS
An x86 operating system (in progress) written from scratch: custom BIOS bootloader, 32-bit protected-mode kernel, with NASM and C.

## Project Overview:
**Status**: Milestone 2 of N - bootloader reaches protected mode, not a working OS yet.

## Build Instructions:
### Dependencies:
- Make
- NASM
- QEMU

Install all necessary dependencies. Download and unzip source code. Run `make` in the main folder location (outside of src, where the README is located).

### Bootloader:
A functioning 2 stage custom bootloader that loads the kernel. The bootloader is written entirely in assembly and contains the following parts:
- BIOS output functionality
- Multi-Sector stage loading with CHS convention
- A20 handling with int 0x15 and Fast A20 gate 
- Memory mapping with int 0x15 and E820
- GDT setup and Protected mode

### Kernel:
A functioning kernel is to be implemented with the following features, written with C:
- VGA and serial port drivers
- Port I/O
- CPU interrupt and fault handling
- Memory management with the E820 map, paging, and a kernel heap
- A functioning file system
- A shell

## Testing and Development
Development is done with Neovim. All testing is currently done with QEMU to emulate a working x86 system.

## Usage
This project is currently in progress. The bootloader is approaching completion, while the kernel is to be implemented.

### Building
This project depends on NASM and QEMU. It is currently not yet ready for real devices.

To build, open the directory and run `make`, using the Makefile.

<sub><sup>This project was built without the use of AI-written code. Every line was hand typed.</sub></sup>

