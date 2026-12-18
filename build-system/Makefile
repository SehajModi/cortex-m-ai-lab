CC      = arm-none-eabi-gcc
OBJCOPY = arm-none-eabi-objcopy
SIZE    = arm-none-eabi-size

CFLAGS  = -mcpu=cortex-m4 -mthumb -Og -g -Wall -Wextra -ffreestanding
LDFLAGS = -T linker.ld -nostdlib -Wl,-Map=blink.map

all: blink.elf blink.bin

blink.elf: startup.o main.o fault_handler.o
	$(CC) $(CFLAGS) $(LDFLAGS) $^ -o $@

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

%.o: %.s
	$(CC) $(CFLAGS) -c $< -o $@

blink.bin: blink.elf
	$(OBJCOPY) -O binary $< $@

size: blink.elf
	$(SIZE) $<

clean:
	rm -f *.o *.elf *.bin *.map
