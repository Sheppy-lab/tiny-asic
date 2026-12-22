<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This chip speaks serial protocols that are loaded into it as small programs. It has run
(in simulation) UART, SPI and I2C from both sides, 1-Wire, addressable LEDs, a picture
on a VGA monitor and a low-speed USB keyboard, and several of them at once.

It is a processor built around time. Up to eight programs ("threads") share one small
processor, and three things let each of them keep exact timing while they do:

- Eight **clock objects** say what a unit of time is. A clock object ticks every so
  many cycles of the chip's clock, or on edges of a pin, or on a count that the edges
  of a pin put right. A thread counts time in ticks of the clock object it has chosen.
- **Every instruction can say how long it lasts**, in ticks: `set TX, 0 for 1` drives a
  pin low and holds it for one tick.
- **Deadline hardware** for each thread changes the pins, and samples them, on the exact
  clock cycle a duration ends, whatever the processor is doing in that cycle. A thread
  that cannot keep up is flagged, not silently late.

This is a UART transmitter, complete:

```
        use   c0                  ; c0 ticks once in a bit time
        set   TX, 1      for 1    ; idle
next:   pull  osr                 ; wait for a byte from the host
        use   c0, restart
        rebase
        set   TX, 0      for 1    ; start bit
        li    x, 8
bit:    out   TX, 1      for 1    ; eight data bits
        djnz  x, bit
        set   TX, 1      for 1    ; stop bit
        jmp   next
```

Set the clock object to count edges of a pin and the same program is a shift register
clocked from outside. Start it on three threads with different clock objects and it is
three UARTs at three speeds.

There are also two CRC objects that follow the bits a thread sends or receives, FIFOs
between each thread and the host, and instructions with which one thread starts and
stops another (for chip select, I2C's START and STOP, a USB bus reset). Programs can
read and write the program memory as data, for tables and buffers.

A host, for example the demo board's microcontroller, loads the programs, sets up the
clock objects, starts threads and exchanges data with them, all over SPI.

The program memory holds 256 instructions, in two of IHP's 256 x 16-bit memory blocks.
The first 16 are kept in flip-flops as well, so a program that fits in them does not
depend on the blocks.

The hardware is written in [Hardcaml](https://github.com/janestreet/hardcaml). It is
tested against a reference model, register for register on every clock cycle.

More in the repository:
[architecture](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/architecture.md),
[reference](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/reference.md)
(instructions, assembler, registers),
[example programs](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/examples.md),
[the USB device](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/usb.md),
[verification](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/verification.md).

## How to test

Set the clock to 50 MHz and reset the design. Then, as the SPI host (mode 0, chip select
on `ui[0]`, clock on `ui[1]`, data in on `ui[2]`, data out on `uo[3]`, at most 6 MHz):

The chip can test itself first, with nothing connected to the bidirectional pins:

1. Write the words of `test/programs/selftest.hex` to the program memory: send the
   bytes `A4 00`, then each word as four bytes, most significant first.
2. Start thread 0: write `0xC000` to register `0x100` (bytes `C1 00 C0 00`).
3. A millisecond later, read register `0x110`: send the bytes `01 10 00` and read four
   more. `00 01 00 00` says that all eight checks passed. Otherwise the last byte is the
   number of the check that failed; [the examples page](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/examples.md)
   lists them. On the demo board the display shows P or F.

Then a UART transmitter:

1. Write the words of `test/programs/uart_tx.hex` to the program memory, in the same
   way.
2. Set clock object 0 to tick once in a UART bit: write the bit time in clock cycles,
   less one, to register `0x000` (bytes `C0 00`, then the value as two bytes), and `1`
   to register `0x001` (bytes `C0 01 00 01`). For 115,200 baud the value is 433.
3. Start thread 0: write `0xC000` to register `0x100` (bytes `C1 00 C0 00`).
4. Write bytes to register `0x110` (bytes `C1 10 00 xx`). Each appears on `uo[4]` as a
   UART frame of 8 data bits with no parity.

This program is 11 words long and so runs from the flip-flops alone.

`test/test.py` does exactly this in simulation. The other programs in `test/programs/`
are loaded the same way; [the examples page](https://github.com/sheppy-lab/tiny-asic/blob/HEAD/docs/examples.md)
says which clock objects each needs.

## External hardware

None for the test above: a USB-to-serial adapter or a logic analyser on `uo[4]` shows
the result.

The other examples use what their protocol needs:

| Example | Needs |
| --- | --- |
| SPI, I2C, 1-Wire | The device or master to talk to; pull-up resistors for I2C and 1-Wire |
| LEDs | A strip of WS2812 LEDs on the data pin |
| VGA | A VGA connector with resistors on `uio[0]` to `uio[2]` (red, green, blue), `uio[3]` (vertical sync) and `uio[7]` (horizontal sync) |
| USB keyboard | A USB cable with D+ on `uio[0]` and D- on `uio[1]`, and 1.5 kΩ from D- to 3.3 V |
| CAN | A 3.3 V CAN transceiver, its TXD on `uo[4]` and its RXD on `ui[3]` |
| DALI | A DALI interface circuit (the bus is at 16 V): its output on `ui[3]`, its input on `uo[4]`; the lamp on `uo[5]` |
| Infrared remote | An infrared LED (with a transistor) on `uo[4]`; a 38 kHz receiver module's output on `ui[3]` |
| PS/2 keyboard | A PS/2 plug: clock on `uio[0]`, data on `uio[1]`, each through a level shifter to the port's 5 V |
| Tune | A piezo loudspeaker or Tiny Tapeout's audio Pmod on `uio[7]` |
| Logic analyser | The signals to watch on `uio[0]` to `uio[7]`, the trigger on any input |
