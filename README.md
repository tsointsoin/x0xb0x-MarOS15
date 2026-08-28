# x0xb0x-MarOS15
MarOS15 Operating System for x0xb0x - see https://forums.adafruit.com/viewtopic.php?f=13&t=33914

## Building

The firmware builds with the standard AVR toolchain (avr-gcc, avr-libc, binutils and make).

**Linux**

```sh
sudo apt install gcc-avr avr-libc make    # Debian / Ubuntu
```

**macOS**

```sh
brew tap osx-cross/avr
brew install avr-binutils avr-gcc avr-libc
```

**Windows**

Use Microchip Studio (the successor of Atmel Studio) and build the included `MarOS_2561.cproj`. Alternatively, install an avr-gcc toolchain with make and run `compile.cmd` from a command prompt.

Build either target from the repository root:

```sh
./compile.sh atmega162    # original x0xb0x CPU (default)
./compile.sh atmega2561   # x0xlarge
```

On Windows, run `compile.cmd <mcu>` instead.

The resulting hex file is written to `out/MarOS_<mcu>.hex`.

## Flashing

Flash the x0xb0x with avrdude:

`avrdude -p atmega2561 -c stk500v2 -P COM3 -b 57600 -e -U flash:w:MarOS_2561.hex`

(replace COM3 with the actual port used by the x0xb0x)

Original code by Limor Fried - https://www.adafruit.com/ - http://www.ladyada.net/

Modifications Sokkan - Mario1089 - Nordcore
