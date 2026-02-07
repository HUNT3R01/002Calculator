#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

# Remove previous compiled objects and binaries
echo "Cleaning up previous build files..."
rm -f root.o main.o calculadora.elf calculadora.bin

echo "Assembling startup.s..."
arm-none-eabi-as -o OSLevel/root.o OSLevel/root.s

echo "Compiling main.c..."
arm-none-eabi-gcc -c -g -mcpu=arm926ej-s -o OSLevel/os.o OSLevel/os.c
arm-none-eabi-gcc -c -g -mcpu=arm926ej-s -I./OSLevel -o languageLibraryLevel/stdio.o languageLibraryLevel/stdio.c
arm-none-eabi-gcc -c -g -mcpu=arm926ej-s -I./languageLibraryLevel -o userLevel/main.o userLevel/main.c

echo "Linking object files..."
arm-none-eabi-gcc -nostdlib -T OSLevel/linker.ld -o calculadora.elf OSLevel/root.o OSLevel/os.o languageLibraryLevel/stdio.o userLevel/main.o -lgcc

echo "Converting ELF to binary..."
arm-none-eabi-objcopy -O binary calculadora.elf calculadora.bin

echo "Running QEMU..."
qemu-system-arm -M versatilepb -nographic -kernel calculadora.elf
