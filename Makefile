MCU    ?= atmega162
TARGET  = MarOS_$(MCU)
OUT     = out

CC      = avr-gcc
OBJCOPY = avr-objcopy
OBJDUMP = avr-objdump
SIZE    = avr-size

SRC = main.c compcontrol.c delay.c dinsync.c eeprom.c keyboard.c led.c \
      midi.c pattern_edit.c pattern_play.c randomizer.c switch.c synth.c
OBJ = $(addprefix $(OUT)/,$(SRC:.c=.o))

CPU_FLAGS_atmega162  = -mmcu=atmega162
CPU_FLAGS_atmega2561 = -mmcu=atmega2561

CFLAGS  = $(CPU_FLAGS_$(MCU)) -Os -Wall -I. -fpack-struct -fshort-enums \
          -funsigned-char -funsigned-bitfields \
          -ffunction-sections -fdata-sections -flto
LDFLAGS = $(CPU_FLAGS_$(MCU)) -Wl,--relax -Wl,--gc-sections -flto -lm

all: $(OUT)/$(TARGET).hex $(OUT)/$(TARGET).lss size

$(OUT):
	mkdir -p $(OUT)

$(OUT)/$(TARGET).elf: $(OBJ) | $(OUT)
	$(CC) $(LDFLAGS) -o $@ $(OBJ)

$(OUT)/%.o: %.c | $(OUT)
	$(CC) $(CFLAGS) -c -o $@ $<

$(OUT)/$(TARGET).hex: $(OUT)/$(TARGET).elf
	$(OBJCOPY) -j .text -j .data -O ihex $< $@

$(OUT)/$(TARGET).eep: $(OUT)/$(TARGET).elf
	$(OBJCOPY) -j .eeprom --change-section-lma .eeprom=0 -O ihex $< $@

$(OUT)/$(TARGET).lss: $(OUT)/$(TARGET).elf
	$(OBJDUMP) -h -S $< > $@

size: $(OUT)/$(TARGET).elf
	$(SIZE) $(OUT)/$(TARGET).elf

clean:
	rm -rf $(OUT)

.PHONY: all clean size
