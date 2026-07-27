ASM = nasm
QEMU = qemu-system-x86_64

BOOT = bootloader/boot.asm
IMG = build/kaleos.img

all: $(IMG)

$(IMG): $(BOOT)
	mkdir -p build
	$(ASM) -f bin $(BOOT) -o build/boot.bin
	dd if=/dev/zero of=$(IMG) bs=512 count=2880
	dd if=build/boot.bin of=$(IMG) conv=notrunc

run: $(IMG)
	$(QEMU) -drive format=raw,file=$(IMG)

clean:
	rm -rf build