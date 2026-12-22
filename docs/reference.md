# Reference

What a program, and the host that loads it, can rely on. The definition is the OCaml in
`hw/spec/`: the assembler, the reference model and the hardware's decoder are all built
from it, and the hardware is tested against the model cycle by cycle. Where this page
and `hw/spec/` differ, `hw/spec/` is right.

- [The machine in one page](#the-machine-in-one-page)
- [Time](#time)
- [Instructions](#instructions)
- [Assembler](#assembler)
- [Clock objects](#clock-objects)
- [CRC objects](#crc-objects)
- [Other configuration registers](#other-configuration-registers)
- [The host's registers](#the-hosts-registers)
- [The SPI link](#the-spi-link)
- [Encoding](#encoding)

## The machine in one page

| | |
| --- | --- |
| Threads | 8, sharing one datapath |
| Registers | 4 of 16 bits for each thread: `x`, `y`, `isr`, `osr` |
| Program memory | 256 words of 32 bits, shared by all threads. Also 512 memory cells of 16 bits, two to a word, that programs read and write |
| Clock objects | 8, shared: `c0` to `c7` |
| CRC objects | 2, shared: `crc0`, `crc1` |
| FIFOs | For each thread, 4 words to the host and 4 from it |
| Pins | 16 a program can drive: `uio0`-`uio7` and `uo0`-`uo7`. 16 it can read: `uio0`-`uio7` and `ui0`-`ui7` |
| Host link | SPI, on `ui0` (chip select), `ui1` (clock), `ui2` (data in) and `uo3` (data out, while chip select is low) |
| Speed | A thread runs at most one instruction every two cycles of the chip's clock (50 MHz), and with the schedule after reset one every eight |

Inputs pass two flip-flops before a program or a clock sees them, so everything is two
cycles later than on the pin.

**The schedule.** Every cycle, one thread fetches an instruction and the instruction
fetched the cycle before is executed. Which thread fetches is read from a table of 16
slots that the host sets, used round and round. After reset slot `s` belongs to thread
`s mod 8`. A thread cannot fetch in the cycle it executes, so giving a thread every
second slot is the most that helps. A slot whose thread is stopped, or waiting for its
deadline, is not given to another.

## Time

A thread counts time in ticks of one clock object: `c0` until it says otherwise with
`use`. What a tick is, the clock object decides. After reset no clock runs; the host
sets up the ones a program needs.

Every instruction may end with a duration, `for N`. The rule is:

> Instructions with no duration belong to the same instant. Their pin changes are
> remembered, not made. An instruction with a duration ends the instant: on the
> thread's deadline all the remembered changes are made in the same clock cycle, the
> input pins are sampled, and the next deadline is set that many ticks later.

So in

```
        set   TX, 0      for 1    ; start bit
        out   TX, 1      for 1    ; first data bit
```

the pin goes low on one deadline and takes the level of the data bit exactly one tick
later, however many cycles the thread had to wait for its turns in between. A thread
works ahead: it runs the instructions of the next instant as soon as it can, then waits
for the deadline.

Instructions that look at pins (`in`, `jpin`, `jnpin`, `jev`, `jnev`) wait for the
pending deadline first, and see the pins as they were sampled on it. A loop that looks
at a pin has to let time pass, or it sees the same sample for ever; the assembler warns
about such a loop.

**Late.** If a thread reaches an instruction with a duration after its deadline has
gone by, the changes it remembered are made at once, and the thread's `overrun` flag is
set for the host to see. If there were no changes to make, nothing is lost: the new
duration is counted from the deadline that went by, so the thread is back in step. If a
whole duration has gone by as well, time starts again from now and the flag is set.

**Starting again.** `rebase` is for a thread that has waited for something whose time
nobody knows, such as a word from the host or an edge on a pin. With no deadline pending
it makes the next duration start at once, with no flag. With a deadline pending it does
nothing unless the thread then misses that deadline, in which case time starts again
when the thread gets to its next duration, and the thread does not count as late. A
thread the host has just started is in the same state as after `rebase`.

**Changing clock.** `use` is remembered like a pin change and takes effect on the
deadline, so the duration that starts there is counted in the new clock. `use c1,
restart` also sets that clock's count to zero at that moment, so that its first tick is
a whole period later.

**Durations.** `for 1` to `for 251` on any instruction; `for x` (or `y`, `isr`, `osr`)
takes the number from a register, where 0 means 65536; `nop for N`, also written `wait
N`, takes any number up to 65536. `halt` takes none.

## Instructions

`rd`, `rs`, `rt` are registers. A target is a label or a number.

### Registers and arithmetic

| Instruction | Does |
| --- | --- |
| `nop` | Nothing. With a duration, waits |
| `li rd, value` | `rd` = a 16-bit constant |
| `mov rd, rs` | `rd` = `rs` |
| `add rd, rs, rt` | `rd` = `rs` + `rt`. The last operand of these seven can also be a constant from 0 to 1023, and `add rd, rt` is short for `add rd, rd, rt` |
| `sub rd, rs, rt` | `rd` = `rs` - `rt` |
| `and`, `or`, `xor` | Bit by bit |
| `shl rd, rs, rt` | `rd` = `rs` shifted left by the low four bits of `rt` |
| `shr rd, rs, rt` | The same to the right, zeros coming in |

There are no flags. Results are 16 bits and wrap.

### Pins

| Instruction | Does |
| --- | --- |
| `set pin, 0` | The pin will be low |
| `set pin, 1` | The pin will be high. An open-drain pin is let go instead |
| `set pin, z` | The pin will not be driven (bidirectional pins only) |
| `set pin, t` | The pin will be the opposite of what it is |
| `out pin, n` | Shifts `n` bits (1 to 16) out of the low end of `osr` to `n` pins starting at `pin`, bit 0 to the first. `osr` moves right by `n` |
| `out pin, n, msb` | Takes them from the high end of `osr`, and `osr` moves left |
| `in pin, n` | Shifts the sampled levels of `n` pins starting at `pin` into the high end of `isr`, which moves right by `n`. After 16 bits read one at a time, the first is bit 0 |
| `in pin, n, msb` | Shifts them into the low end, `isr` moving left |

"Will be" means on the thread's deadline. If two threads change one pin in the same
cycle, the lower-numbered thread wins.

### Jumps

| Instruction | Jumps if |
| --- | --- |
| `jmp target` | Always |
| `br eq ra, rb, target` | `ra` = `rb`. Also `ne`, `ltu` (less than, unsigned), `geu` |
| `brz ra, target` / `brnz ra, target` | `ra` is 0 / is not 0 |
| `djnz ra, target` | `ra`, after 1 is taken from it, is not 0 |
| `jpin pin, target` / `jnpin pin, target` | The sampled pin is high / low |
| `jev target` / `jnev target` | The tick that made the last deadline came from an edge on a pin / from the clock's count running out. For clocks that tick on an edge: an edge, or a timeout |
| `jpull target` / `jnpull target` | A word from the host is waiting / is not |
| `jpush target` / `jnpush target` | There is room for a word to the host / is not |
| `jal rd, target` | Always, leaving the address of the next instruction in `rd`: a call |
| `jr rs` | Always, to the address in `rs`: a return, or a jump through a table |

### Memory

A memory cell is half a word of the program memory: cell `2a` is the low half of word
`a`, cell `2a + 1` the high half. `@label` in a program is the number of the first cell
of the word at `label`.

| Instruction | Does |
| --- | --- |
| `ld rd, ra` | `rd` = the cell whose number is in `ra` |
| `ld rd, ra+` | The same, and `ra` goes up by one |
| `st rs, ra` | The cell whose number is in `ra` = `rs` |
| `st rs, ra+` | The same, and `ra` goes up by one |

These use the program memory for one cycle, so the thread whose slot that is does not
fetch in it, and they wait a turn if the host is using the program memory. Threads share
cells: that is how one thread hands data to another, and how the host hands a thread
more than a FIFO holds.

### The host

| Instruction | Does |
| --- | --- |
| `push rs` | Sends `rs` to the host. Waits while four words are already waiting |
| `pull rd` | Takes a word from the host into `rd`. Waits until there is one |

### Threads

| Instruction | Does |
| --- | --- |
| `start self+N, target` | Resets the thread N after this one and starts it at `target`, as the host does when it starts a thread |
| `stop self+N` | Stops that thread where it is |

`self` is the thread that runs the instruction, `self+1` the next one, and so on round
from thread 7 to thread 0, so a program does not depend on which threads the host gives
it.

These are for what can happen at any moment: chip select going up, I2C's START and
STOP, a bus reset, a timeout. A thread in the middle of a byte is waiting for its next
bit and cannot be told. So a second thread waits for the event, on a clock object set
up to tick on it, and starts the first again from the top. A thread that is started has
its registers at zero, nothing remembered for its pins, and its time in the state
`rebase` leaves; its FIFOs keep what they hold.

Like `cfgw`, they act when they are executed, and a thread works ahead of its deadline.
To act on an event, wait for it first with an instruction that looks at pins:

```
watch:  nop              for 1    ; until the next edge of chip select
        jpin  CS, off             ; waits for that edge, then looks which way it went
        start self+1, frame
```

### Clocks, CRCs and the rest

| Instruction | Does |
| --- | --- |
| `use cN` | The thread counts time in clock `cN` from its next deadline |
| `use cN, restart` | The same, and the clock's count starts again from zero there |
| `rebase` | See [Time](#time) |
| `cfgw register, rs` | Writes `rs` to a configuration register |
| `cfgr rd, register` | Reads one |
| `halt` | Stops the thread. The host sees that it has |

A register is a number, a name such as `out_set`, or a register of an object such as
`c3.limit` or `crc0.value`. `cfgw` and `cfgr` wait a turn if the host is using the
configuration registers in the same cycle.

A word that is no instruction stops its thread and sets its `fault` flag. A word of
zero is `nop`. Reset does not clear the memory: the host writes a program before it
starts a thread.

## Assembler

```
hw/_build/default/bin/asm.exe [-listing] [-origin ADDRESS] [-def NAME=TEXT]... program.s
```

prints the words in hexadecimal, one to a line, as `$readmemh` and the tests read them.
`-listing` prints address, word and instruction instead.

```
label:  mnemonic operand, operand   for duration   ; comment
```

| | |
| --- | --- |
| Numbers | Decimal, `0x` hexadecimal, `0b` binary |
| Labels | Anywhere an address is wanted. `@label` is twice the address: a cell number |
| `.def NAME text` | `NAME` then stands for one operand: `.def TX uo4`, `.def BIT c0`. `BIT.limit` is then the limit register of whatever clock `BIT` is |
| `.data a, b, ...` | Memory cells with these values, two to a word. An odd number is filled up with a zero |
| Threads | `self`, `self+1` to `self+7`, for `start` and `stop` |
| `-def NAME=TEXT` | Replaces a `.def` of the program, so that a program written for one pin or clock can be assembled for another |
| `-origin ADDRESS` | The address of the program's first word, to put several programs in the memory |

The assembler refuses anything that does not fit its field, and warns about a loop that
looks at pins without letting time pass.

## Clock objects

Each clock object is a counter. It ticks when its count reaches `limit` and starts
again from zero, so it ticks every `limit + 1` counts.

| Register | Address | |
| --- | --- | --- |
| `cN.limit` | 4N | The clock ticks every `limit + 1` counts |
| `cN.ctrl` | 4N + 1 | What the clock is; see below |
| `cN.phase` | 4N + 2 | What the count is set to by an edge that puts the clock right |
| `cN.capture` | 4N + 3 | Read only: what the count was at the last edge that acted on the clock |
| `cN.out` | 0x30 + N | The pin the clock drives by itself; see below |

`ctrl`:

| Bits | Name | |
| --- | --- | --- |
| 0 | enable | The clock runs |
| 1 | source | 0: it counts cycles of the chip's clock. 1: it counts edges on its pin |
| 3-2 | on_edge | For a clock that counts cycles, what an edge on its pin does. 0: nothing. 1: sets the count to `phase`, with no tick. 2: makes it tick now and start again from zero |
| 5-4 | polarity | Which edges: bit 4 rising, bit 5 falling |
| 9-6 | pin | The input pin whose edges it watches (0-7 `uio`, 8-15 `ui`) |
| 10 | gate | The clock only runs while the gate pin is at the gate level |
| 11 | gate level | |
| 15-12 | gate pin | |

What that gives:

| Set-up | Is |
| --- | --- |
| Counts cycles | A divider: a baud rate, a pixel clock, a microsecond |
| Counts edges of a pin | The other side's clock: the thread's deadlines are that pin's edges. Or a counter of events, with `limit` the number to wait for |
| Counts cycles, an edge sets the count to `phase` | Clock recovery: the clock keeps time by itself and every edge of the data puts it right. With `phase` half of `limit` it ticks in the middle of each bit |
| Counts cycles, an edge makes it tick | A wait for an edge with a timeout, told apart by `jev`. `capture` holds how long the wait was: a stopwatch |
| Any, with a gate | A clock that stands still while a pin says so: I2C clock stretching, flow control, an enable input |

`out`: bit 4 enables, bits 3-0 are an output pin. While enabled the pin is an output and
changes level on every tick of the clock, starting low: a square wave at up to half the
chip's clock, faster than any thread could make. Bit 15, read only, is the level. If
several clocks have the same pin, the lowest-numbered has it.

A program can write all of these while it runs, which is how a program changes its own
speed.

## CRC objects

A CRC object is 16 bits with feedback. Each bit fed to it does

```
value = (value >> 1) ^ (poly if (value & 1) != bit else 0)
```

which computes any CRC of up to 16 bits, in the order the bits arrive.

| Register | Address | |
| --- | --- | --- |
| `crcN.value` | 0x28 + 4N | The CRC so far. Write it to begin |
| `crcN.poly` | 0x29 + 4N | The polynomial, bits in reverse order |
| `crcN.ctrl` | 0x2A + 4N | Bit 0: take every bit that thread reads with `in`. Bit 1: take every bit it sends with `out`. Bits 4-2: which thread |
| `crcN.feed` | 0x2B + 4N | Write only: feeds bit 0 of what is written |

An object that follows a thread takes the bit of the first pin of each `in` or `out`,
which costs the program nothing.

| CRC | `poly` | Begin with | Used by |
| --- | --- | --- | --- |
| CRC-16 | 0xA001 | 0xFFFF | USB data (sent inverted), Modbus |
| CRC-16-CCITT | 0x8408 | 0 or 0xFFFF | Kermit, XMODEM, X.25, HDLC |
| CRC-15 | 0x4CD1 | 0 | CAN |
| CRC-8 | 0x8C | 0 | 1-Wire |
| CRC-8 | 0xE0 | 0 | SMBus |
| CRC-7 | 0x48 | 0 | SD cards |
| CRC-5 | 0x14 | 0x1F | USB tokens (sent inverted) |
| Parity | 0x01 | 0 | Bit 0 is the parity of the bits fed |

For a protocol that sends each byte most significant bit first, `value` holds the CRC
with its bits in reverse order, so shifting it out from bit 0 sends the CRC's top bit
first, which is what such protocols do. `hw/spec_test/test_crc.ml` checks each row
against the value published for that CRC.

Fed zeros, an object is a pseudo-random bit generator: with `poly` 0xB400 it goes
through all 65535 values that are not zero.

## Other configuration registers

| Name | Address | |
| --- | --- | --- |
| `open_drain` | 0x20 | Bit for each bidirectional pin. A pin set here is let go where it would be driven high |
| `pins_now` | 0x21 | Read only: the input pins now, not as sampled on a deadline. Bits 0-7 `uio`, 8-15 `ui` |
| `out_set` | 0x22 | Writing 1s makes those output pins high at once. Reading gives all the output levels |
| `out_clear` | 0x23 | Writing 1s makes them low |
| `drive_set` | 0x24 | Writing 1s makes those bidirectional pins outputs at once. Reading gives which are |
| `drive_clear` | 0x25 | Writing 1s lets them go |

These are for the host to set idle levels before it starts a thread (every output is
low after reset), and for tests of the board: a level driven on a bidirectional pin can
be read back from `pins_now` through the pin itself.

## The host's registers

Addresses are 12 bits, registers up to 32.

| Address | Write | Read |
| --- | --- | --- |
| 0x000-0x0FF | The configuration registers above | The same |
| 0x100 + t | Start or stop thread t | Thread t's status |
| 0x108 + t | Thread t's offsets | |
| 0x110 + t | A word for thread t to `pull` | A word thread t pushed, with bit 16 set; 0 if there is none |
| 0x118 | | Bit t: thread t has pushed a word. Bit 8 + t: thread t can be sent one |
| 0x119 | | Bit t: a word written to thread t's full FIFO was dropped. Reading clears it |
| 0x11A | | How many words wait from each thread, four bits each |
| 0x11B | | How many words wait for each thread, four bits each |
| 0x120 + s | The thread that fetches in slot s of the schedule | |
| 0x400 + a | Word a of the program memory | The same |

Starting and stopping, 0x100 + t:

| Bits | Written | Read |
| --- | --- | --- |
| 15 | 1: reset the thread and start it at the address in bits 9-0. 0: stop it where it is | The thread is started |
| 14 | Also empty both its FIFOs | It stopped itself, with `halt` or a word that is no instruction |
| 13 | Leave the thread as it is; with bit 14, only empty the FIFOs | It was a word that is no instruction |
| 12 | | `overrun`: it was late at least once |
| 11 | | It is waiting for its deadline |
| 10 | | It has a deadline pending |
| 9-0 | The address to start at | Where it is |

Offsets, 0x108 + t: bits 3-0 are added to every pin number the thread's program names,
bits 6-4 to every clock number, including the clock in the name of a clock's register.
One copy of a program can then run on several threads, each with its own pins and
clock. Pin numbers wrap from 15 to 0 and clock numbers from 7 to 0. Numbers a program
computes are not moved. A thread that is started counts time in the clock its program
would call `c0`.

The host makes at most one access in a cycle and never waits. An access to the program
memory takes that cycle's fetch.

## The SPI link

The chip is an SPI device in mode 0, most significant bit first. Chip select low frames
a transaction. The SPI clock must be no faster than an eighth of the chip's clock.

The host sends two bytes:

| Bit | |
| --- | --- |
| 15 | 1: write. 0: read |
| 14 | 1: words of 16 bits. 0: words of 32 bits |
| 13 | 1: the address goes up by one after each word |
| 11-0 | The address |

and then any number of words, most significant byte first. To write, it sends each word,
and the register is written as the last bit arrives. To read, it sends one byte of
anything and then clocks the word out, and again for each further word. The register is
read as that byte begins. The last bit the chip sends during that byte is bit 16 of the
register, which for a FIFO says whether a word was there. Words of 16 bits carry the low
half of a register; written, the high half is zero.

So a program of 256 words is loaded in one transaction: the command `0xA400` and then
the words.

## Encoding

An instruction is 32 bits. Bits 31-27 are the opcode and bits 7-0 the duration: 0 for
none, 1-251 a number of ticks, 252-255 the register `x`, `y`, `isr`, `osr`. Registers
are numbered in that order, from 0.

| Opcode | Instruction | Fields (bits) |
| --- | --- | --- |
| 0 | `nop` | |
| 1 | `nop for N`, N over 251 | N in 23-8, where 0 is 65536. No duration field |
| 2 | `li` | `rd` 26-25, constant 24-9 |
| 3 | arithmetic | which 26-23 (add, sub, and, or, xor, shl, shr: 0-6), `rd` 22-21, `rs` 20-19, constant operand 18, constant 17-8 or `rt` 9-8 |
| 4 | `set` | pin 26-23, level 22-21 (0, 1, z, t: 0-3) |
| 5 | `out` | pin 26-23, number of bits less one 22-19, `msb` 18 |
| 6 | `in` | The same |
| 7 | `jmp` | target 17-8 |
| 8 | `br` | condition 26-24 (eq, ne, ltu, geu, z, nz: 0-5), `ra` 23-22, `rb` 21-20, target 17-8 |
| 9 | `djnz` | `ra` 23-22, target 17-8 |
| 10 | `jpin`, `jnpin` | pin 26-23, level 22, target 17-8 |
| 11 | `jev`, `jnev` | level 22, target 17-8 |
| 12 | `use` | clock 26-24, restart 23 |
| 13 | `cfgw` | register 23-22, address 15-8 |
| 14 | `cfgr` | The same |
| 15 | `push` | register 23-22 |
| 16 | `pull` | register 23-22 |
| 17 | `rebase` | |
| 18 | `halt` | No duration field |
| 19 | `jpull`, `jnpull`, `jpush`, `jnpush` | push 23, level 22, target 17-8 |
| 20 | `jal` | `rd` 23-22, target 17-8 |
| 21 | `jr` | `rs` 23-22 |
| 22 | `ld` | `rd` 23-22, `ra` 21-20, `+` 19 |
| 23 | `st` | `rs` 23-22, `ra` 21-20, `+` 19 |
| 24 | `start`, `stop` | which thread (N) 26-24, start 23, target 17-8 |
| 25-31 | No instruction | |

Targets are 10 bits and the memory has 256 words, so addresses repeat every 256. Bits an
instruction does not use are ignored.
