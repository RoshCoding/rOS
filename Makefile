ASM := nasm
QEMU := qemu-system-i386

BUILD := build
SRC := src
BOOT_PATH := $(SRC)/boot

OS_IMG := $(BUILD)/os.img

QEMUFLAGS := -no-reboot -drive format=raw,file=
ASMFLAGS := -f bin -w+all -w+error -w-reloc-abs

.PHONY: all bootloader stage2 stage1 run debug clean

all:
	mkdir -p $(BUILD)
	$(ASM) $(ASMFLAGS) -l build/stage2.lst $(BOOT_PATH)/stage2.asm -o $(BUILD)/stage2.bin
	$(ASM) $(ASMFLAGS) -l build/stage1.lst $(BOOT_PATH)/stage1.asm -o $(BUILD)/stage1.bin
	cat $(BUILD)/stage1.bin $(BUILD)/stage2.bin > $(OS_IMG)
	$(QEMU) $(QEMUFLAGS)$(OS_IMG)

bootloader:
	$(ASM) $(ASMFLAGS) $(BOOT_PATH)/stage2.asm -o $(BUILD)/stage2.bin
	$(ASM) $(ASMFLAGS) $(BOOT_PATH)/stage1.asm -o $(BUILD)/stage1.bin
	cat $(BUILD)/stage1.bin $(BUILD)/stage2.bin > $(OS_IMG)
	$(QEMU) $(QEMUFLAGS)$(OS_IMG)

run:
	$(QEMU) $(QEMUFLAGS)$(OS_IMG)

debug:
	mkdir -p $(BUILD)
	$(ASM) $(ASMFLAGS) -l build/stage2.lst $(BOOT_PATH)/stage2.asm -o $(BUILD)/stage2.bin
	$(ASM) $(ASMFLAGS) -l build/stage1.lst $(BOOT_PATH)/stage1.asm -o $(BUILD)/stage1.bin
	cat $(BUILD)/stage1.bin $(BUILD)/stage2.bin > $(OS_IMG)
	$(QEMU) $(QEMUFLAGS)$(OS_IMG) -s -S -no-shutdown -d int,cpu_reset -D build/qemu.log

clean:
	rm -rf $(BUILD)/*

