#!/usr/bin/env bash
set -e
xenon-gcc -ffreestanding -nostdlib -c pteputty.S -o pteputty.o
xenon-objcopy -O binary pteputty.o pteputty.bin
