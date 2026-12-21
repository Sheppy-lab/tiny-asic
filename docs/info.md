<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project is a work in progress: a reprogrammable protocol emulator, a small chip whose programs
read pins, drive pins and keep time precisely enough to speak serial protocols such as UART, SPI and
I2C.

The chip runs up to eight small programs ("threads") at once on one shared processor. What makes it
suit protocols is how it treats time:

- There are eight **clock objects**. Each ticks every so many cycles of the chip's clock, or on
  edges of a pin, and a pin edge can restart or re-align one. A thread counts time in ticks of the
  clock object it has chosen.
- Every instruction can say how long it lasts, in ticks: `set tx, 0 for 1` drives a pin low and
  holds it for one tick. Pin changes are applied, and input pins sampled, on the exact clock cycle a
  duration ends, however the threads share the processor. A thread that cannot keep up is flagged
  rather than silently late.

A host (for example the demo board's microcontroller) loads programs, sets up the clock objects,
starts threads and exchanges data with them through small FIFOs, all over SPI.

The program memory holds 256 instructions, in two of IHP's 256 x 16-bit memory blocks. The first
16 are kept in flip-flops as well and are read from there, so a program that fits in them does not
depend on the blocks.

The hardware is written in [Hardcaml](https://github.com/janestreet/hardcaml) (see `hw/`), which
generates the Verilog in `src/project.v`. The instruction set, the host's registers and the SPI
protocol are defined in `hw/spec/`, together with a reference model that the hardware is tested
against cycle by cycle.

## How to test

Set the clock to 50 MHz and reset the design. Then, as the SPI host (mode 0, chip select on `ui[0]`,
clock on `ui[1]`, data in on `ui[2]`, data out on `uo[3]`, at most 6 MHz):

1. Write the words of `test/programs/uart_tx.hex` to the program memory, starting at address `0x400`.
2. Set clock object 0 to tick once per UART bit: write the bit time in clock cycles, minus one, to
   register `0x000`, and `1` to register `0x001`.
3. Start thread 0 by writing `0xC000` to register `0x100`.
4. Write bytes to register `0x110`. Each appears on `uo[4]` as an 8N1 UART frame.

`test/test.py` does exactly this in simulation.

## External hardware

None.
