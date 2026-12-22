# Architecture

A protocol is mostly a statement about time: this pin goes low for one bit time, that
one is read in the middle of the bit, an answer must begin within six. Ordinary
processors treat time as something a program has to work out by counting its own
instructions. This machine has it built in:

- **Clock objects** say what a unit of time is. A tick can be so many cycles of the
  chip's clock, an edge on a pin, or a mix: a count that an edge puts right.
- **Every instruction can carry a duration**, in ticks of the clock its thread has
  chosen.
- **Deadline hardware**, a little of it for each thread, makes the pin changes and takes
  the pin samples on the exact clock cycle a duration ends, whatever the processor is
  doing in that cycle.

With that, eight threads can share a single small processor and still each keep
cycle-exact time. What a program can do is described in [reference.md](reference.md);
this page is about how the hardware does it and why it is shaped this way.

```
             +--------------------------------------------------------------+
  ui[7:0]    |  2 flip-flops    8 clock objects       8 thread units        |
  uio[7:0] ----> on each   ---> count, tick,     ---> registers, deadline   |
             |  input           edge, gate            hardware, staged pins |
             |                       ^                    |         ^       |
             |                       |                    v         |       |
             |   2 CRC objects <--- bits ---- one execute stage (shared) ---+--> uo[7:0]
             |                       |          ^         |                 |    uio[7:0]
             |   16 FIFOs  <---------+          |         v                 |
             |      ^                     program memory: 256 x 32          |
             |      |                     (2 memory blocks, and the first   |
             |      v                      16 words in flip-flops as well)  |
  SPI  <-------> host registers  <---------------> all of the above         |
             +--------------------------------------------------------------+
```

## One processor, eight threads

There is one execute stage. It is combinational: it takes a thread's registers and one
instruction and gives the thread's next registers and what the instruction asks of the
rest of the machine. In every cycle one thread fetches a word from the program memory,
and the word fetched in the cycle before is executed. Which thread fetches is read from
a table of 16 slots that the host sets, so the host decides how the processor is shared:
a thread with tight timing can have every second cycle and one that waits for a UART
byte one cycle in sixteen.

Two stages are the whole pipeline. A thread that executes cannot also fetch in that
cycle, because its program counter is changing, so one thread gets at most every second
cycle; a taken jump costs nothing extra.

This costs a thread speed (at best 25 million instructions a second, usually far
fewer) and buys area: one arithmetic unit, one decoder and one memory port for eight
programs. The next section is why the lost speed does not show at the pins.

## Time without counting instructions

Each thread has, beside its four registers and program counter:

| | |
| --- | --- |
| `clock` | Which clock object it counts in |
| `elapsed`, `target` | Ticks since the last deadline, and how many make the next |
| `staged` | Pin levels and directions, and a change of clock, waiting for the deadline |
| `snapshot` | The 16 input pins as they were on the last deadline |
| `next_dur` | The duration to start on the deadline, if the thread is already waiting for it |
| A few flags | A deadline is pending; the thread is waiting for it; it was late |

and a small circuit that runs in every cycle for every thread, whether or not that
thread has the processor. It counts ticks of the thread's clock. In the cycle the count
reaches the target it copies the staged changes to the pins, copies the pins to the
snapshot, and starts the next duration.

The processor works ahead of this circuit. A thread executes the instructions of an
instant, which only stage changes, reaches an instruction with a duration, and stops.
The deadline circuit does the rest on the cycle that counts. When the thread next gets
the processor it works on the instant after. So the sharing of the processor, a fetch
lost to the host's access, an instruction that had to wait for a FIFO: none of it moves
an edge at the pins, as long as the thread reaches the end of its instant before the
deadline. If it does not, the changes are made late and a flag says so to the host,
instead of the timing quietly being wrong.

The cost is about 130 flip-flops for a thread on top of its registers and program
counter, most of them the staged pins and the tick counters.

## Clock objects

A clock object is a 16-bit counter with a limit, and a small amount of control:

- what it counts: cycles of the chip's clock, or edges of a pin;
- what an edge of its pin does to a count of cycles: nothing, set it to the `phase`
  register, or make it tick at once;
- a gate: a pin that stops it;
- a capture register that keeps the count at each such edge;
- a pin it can toggle on each tick.

Each piece is a few gates, and the combinations are what protocols need:

| Protocol need | Clock object |
| --- | --- |
| A baud rate | Counts cycles |
| Be clocked by the other side (SPI device, I2C target, shift registers) | Counts edges of the clock pin |
| Recover the sender's clock from its data (USB, UART) | Counts cycles; every edge of the data sets the count to half a bit |
| Wait for an edge, but not for ever | An edge makes it tick; so does the limit; `jev` tells which |
| Measure a pulse or a period (finding a baud rate, decoding by pulse width) | The capture register |
| Let the other side hold things up (I2C clock stretching) | Gated by SCL |
| Recognise I2C's START and STOP | Counts edges of SDA, gated by SCL |
| Make a carrier or a reference clock | Toggles a pin |

Because they are registers, a program can change them while it runs. The UART receiver
that finds the sender's speed measures the first bit with one clock object and writes
the result into another.

The eight clock objects are shared. A thread chooses one with `use` and can change its
choice at any deadline, so one thread can time one part of a protocol in bit times and
another in microseconds.

## Program memory, and memory as data

The program memory is 256 words of 32 bits. It is two of IHP's 256 x 16-bit memory
blocks side by side, one for each half of a word. At 0.03 mm² each they hold what would
take most of the chip in flip-flops.

The blocks bring two risks, and the design answers both.

- *Timing.* A block needs its address early and gives its word late. The blocks are
  clocked on the falling edge of the clock: the address has half a cycle to arrive, the
  word half a cycle to come out, and an ordinary flip-flop takes it on the next rising
  edge. To the rest of the machine the memory looks like one of flip-flops that answers
  in the next cycle.
- *A block that does not work on the real chip.* The first 16 words are kept in
  flip-flops as well and are read from there. A program of up to 16 words runs with no
  working block at all: the UART, the LED driver and the shift register examples fit.
  The test suite runs once with the blocks' outputs unknown to show it.

A thread can read and write the memory too, a 16-bit cell (half a word) at a time, with
`ld` and `st`. That gives programs tables, buffers and state, and it is how threads
share data. An access takes the memory's port for one cycle in place of a fetch.

## Shared helpers

**CRC objects.** Two 16-bit registers with programmable feedback. One can be told to
follow a thread, and then takes every bit that thread reads or sends without the
program spending an instruction on it. The same circuit does any CRC up to 16 bits,
parity and pseudo-random sequences.

**FIFOs.** Four words each way for every thread, between it and the host.

**`start` and `stop`.** A thread can reset and start, or stop, any thread, as the host
can. A thread that waits for chip select or a bus reset uses them to restart the thread
that does the work.

## The host

The host is an SPI master, for example the microcontroller on Tiny Tapeout's demo
board. Over SPI it reads and writes registers: the program memory, the clock and CRC
objects, the schedule, each thread's start address and FIFOs. The SPI clock is not used
as a clock inside the chip; the three SPI inputs are sampled with the chip's clock, so
the whole design has one clock.

The host has priority everywhere and never waits. If it uses the configuration
registers in the cycle a thread wants them, the thread's instruction is tried again at
its next turn.

## Why this shape

*Why threads on one processor, and not eight small processors?* Area. Eight copies of
the arithmetic and decoding would not fit beside the memory, and the deadline hardware
makes the copies unnecessary for timing.

*Why durations, and not delay loops or cycle counting?* A delay loop makes timing depend
on how long the code around it takes. Here the time between two pin changes is what
the program says, whatever else is in between, and the same program keeps its timing
when the schedule changes or the clock object is set up differently.

*Why clock objects, and not a divider for each thread?* A divider only makes one kind
of time. Most of what separates protocols from each other is where their time comes
from: a local divider, the other side's clock, the data itself, or an event. Putting
that in a shared, programmable object is what lets one seven-word program be a
transmitter at a fixed rate, a device clocked from outside and a transmitter that can
be paused, with no change to the program.

The nearest well-known relative is the programmable I/O block of the RP2040
microcontroller: small state machines with a handful of instructions each, timed by a
clock divider, with a delay on each instruction. This design takes the same starting
point, instructions that move bits with exact timing, in a different direction: the
unit of time is a programmable object that pins can drive, and the state machines are
threads of one shared processor with memory, arithmetic and subroutines, so a whole
protocol layer (USB's packet checking and handshakes, an EEPROM's command set) fits in
the chip and not in the microcontroller beside it.

## Numbers

From the layout that GitHub's workflow makes of the current design, on IHP's 130 nm CMOS5L
process:

| | |
| --- | --- |
| Area | 8 x 4 Tiny Tapeout tiles, 1.23 mm² |
| Filled | 57 % |
| Flip-flops | 4,417 |
| Other logic cells | about 23,000, and 13,000 buffers added for timing |
| Memory blocks | 2, of 256 x 16 bits |
| Clock | 50 MHz; 0.73 ns to spare at the slow corner (1.08 V, 125 °C) |
| Power | About 19 mW at 50 MHz, by the layout tool's estimate (from a layout of the same design on our own machine) |

## How it is built

The hardware is written in [Hardcaml](https://github.com/janestreet/hardcaml), an OCaml
library for describing circuits.

- `hw/spec/` defines the machine in plain OCaml: instruction encoding, registers, the
  SPI protocol, the assembler, and a reference model that says what every register
  holds after every cycle.
- `hw/src/` is the circuit. It takes its field positions and register addresses from
  `hw/spec/`, so the two cannot disagree about an encoding. Its records of registers
  mirror the model's field for field.
- `hw/test/` runs the circuit and the model side by side on the same inputs and compares
  every register after every cycle.
- `src/project.v` is the Verilog generated from `hw/src/`, and is what gets laid out.

| File | Lines | What |
| --- | --- | --- |
| `tt_top.ml` | 100 | Tiny Tapeout's pins; reset |
| `spi_host.ml` | 150 | SPI transactions into register accesses |
| `machine.ml` | 170 | The engine and its program memory |
| `engine.ml` | 570 | Clocks, threads, FIFOs, pins, host registers, fetch |
| `execute.ml` | 420 | One instruction |
| `thread_unit.ml` | 115 | A thread's registers and deadline hardware |
| `clock_unit.ml` | 95 | A clock object |
| `crc_unit.ml` | 70 | A CRC object |
| `word_fifo.ml` | 60 | A FIFO |
