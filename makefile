TARGET = firmware
CPU    = -mcpu=cortex-m4 -mthumb

ASFLAGS = $(CPU) -g

SRC = src
OUT = out

all: clean build

$(OUT):
	@mkdir -p $(OUT)

build: $(OUT)
	@echo "Building ASM version..."

	@arm-none-eabi-as $(ASFLAGS) \
		$(SRC)/startup.s -o $(OUT)/startup.o

	@arm-none-eabi-as $(ASFLAGS) \
		$(SRC)/main.s -o $(OUT)/main.o

	@arm-none-eabi-as $(ASFLAGS) \
		$(SRC)/led.s -o $(OUT)/led.o

	@arm-none-eabi-as $(ASFLAGS) \
		$(SRC)/systick.s -o $(OUT)/systick.o

	@arm-none-eabi-as \
		$(ASFLAGS) $(SRC)/uart.s -o $(OUT)/uart.o

	@arm-none-eabi-as \
		$(ASFLAGS) $(SRC)/data.s -o $(OUT)/data.o

	@arm-none-eabi-ld \
		-T linker.ld \
		-nostdlib \
		$(OUT)/startup.o \
		$(OUT)/main.o \
		$(OUT)/led.o \
		$(OUT)/systick.o \
		$(OUT)/uart.o \
		$(OUT)/data.o \
		-Map=$(OUT)/$(TARGET).map \
		-o $(OUT)/$(TARGET).elf

	@arm-none-eabi-objcopy -O binary \
		$(OUT)/$(TARGET).elf $(OUT)/$(TARGET).bin

clean:
	@rm -rf $(OUT) a.out

flash:
	# st-flash erase
	st-flash write $(OUT)/$(TARGET).bin 0x08000000

server:
	st-util

debug:
	arm-none-eabi-gdb \
		$(OUT)/$(TARGET).elf \
		-ex "target extended-remote :4242"


IP = 10.99.228.140
upload:
	# scp -r ~/asm_stm32 pi@$(IP):~/
	rsync -av --exclude='.git' ~/asm_stm32 pi@$(IP):~/	
rflash: upload
	ssh pi@$(IP) "cd asm_stm32 && make clean build flash"

