PROJECT  = baremetal_linker_demo
BUILD    = build

CC       = arm-none-eabi-gcc
OBJDUMP  = arm-none-eabi-objdump
SIZE     = arm-none-eabi-size

CPUFLAGS = -mcpu=cortex-m3 -mthumb
CFLAGS   = $(CPUFLAGS) -ffreestanding -Wall -Wextra -O0 -g
LDFLAGS  = $(CPUFLAGS) -nostdlib -T lm3s6965.ld \
           -Wl,-Map=$(BUILD)/$(PROJECT).map -Wl,--gc-sections

SRCS     = main.c startup.c
OBJS     = $(patsubst %.c,$(BUILD)/%.o,$(SRCS))

all: $(BUILD)/$(PROJECT).elf

$(BUILD)/$(PROJECT).elf: $(OBJS) lm3s6965.ld
	@mkdir -p $(dir $@)
	$(CC) $(OBJS) $(LDFLAGS) -o $@
	$(SIZE) $@

$(BUILD)/%.o: %.c
	@mkdir -p $(dir $@)
	$(CC) $(CFLAGS) -c $< -o $@

# Inspect VMA, LMA, and section flags (.isr_vector, .text, .data, .bss)
sections: all
	$(OBJDUMP) -h $(BUILD)/$(PROJECT).elf

# Boot in QEMU (Ctrl+T then X to exit)
#run: all
#	qemu-system-arm -M lm3s6965evb -nographic -echr 0x14 -kernel $(BUILD)/$(PROJECT).elf

# Halt at reset vector for GDB inspection (target remote :1234)
debug: all
	qemu-system-arm -M lm3s6965evb -nographic -echr 0x14 -S -s -kernel $(BUILD)/$(PROJECT).elf

clean:
	rm -rf $(BUILD)

.PHONY: all sections run debug clean