<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project is a work in progress towards a reprogrammable protocol emulator: a small chip whose
programs read pins, drive pins and keep time precisely enough to speak serial protocols such as UART,
SPI and I2C.

The current design is a pipeline test. It repeatedly transmits the text `Hello, Tiny Tapeout!`
followed by a carriage return and line feed on `uo[4]`, as 8N1 UART at 115200 baud with a 50 MHz clock.

The hardware is written in [Hardcaml](https://github.com/janestreet/hardcaml) (see `hw/`), which
generates the Verilog in `src/project.v`.

## How to test

Set the clock to 50 MHz, reset the design, and connect a UART receiver (115200 baud, 8 data bits, no
parity, 1 stop bit) to `uo[4]`. On the Tiny Tapeout demo board this pin is wired to the on-board
microcontroller's UART, so the greeting appears on the board's USB serial port.

## External hardware

None.
