CC=i686-elf-gcc
LD=i686-elf-ld
ASM=nasm

CFLAGS=-ffreestanding -O2 -Wall -Wextra
LDFLAGS=-T linker.ld -nostdlib

OBJS=boot/entry.o kernel/kernel.o

all: subos.iso

boot/entry.o: boot/entry.asm
	$(ASM) -f elf32 $< -o $@

kernel/kernel.o: kernel/kernel.c
	$(CC) $(CFLAGS) -c $< -o $@

subos.kernel: $(OBJS)
	$(LD) $(LDFLAGS) $(OBJS) -o $@

subos.iso: subos.kernel
	mkdir -p isodir/boot/grub
	cp subos.kernel isodir/boot/
	cp grub.cfg isodir/boot/grub/
	grub-mkrescue -o subos.iso isodir

run: subos.iso
	qemu-system-i386 -cdrom subos.iso

clean:
	rm -rf *.o boot/*.o kernel/*.o isodir subos.kernel subos.iso