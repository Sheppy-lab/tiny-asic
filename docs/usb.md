# A low-speed USB device

`hw/programs/usb_device.s` turns the chip into the timed half of a low-speed USB device
(1.5 Mbit/s: keyboards, mice, small HID gadgets). There is no USB circuit on the chip.
The program uses what every other program uses: clocks that an edge on a pin can put
right, an instruction that reads a pin on a clock's tick, a CRC object, memory cells and
the FIFOs to the host.

What has been shown, and what has not:

- In simulation a model of a PC finds the device, gives it an address, reads its
  descriptors, configures it as a keyboard, reads key reports and sets its lights. The
  PC model keeps to the timing of the USB specification and checks every answer cycle
  by cycle.
- The same sessions run on the hardware description, compared with the reference model
  after every cycle, and one exchange runs on the generated Verilog through the chip's
  pins.
- A USB host that somebody else wrote, an open-source core for FPGAs, finds the device
  in simulation, sets it up as a keyboard and shows the keys that were typed. See
  [Against a host that somebody else wrote](#against-a-host-that-somebody-else-wrote).
- It has **not** been connected to a real PC. The signalling on the wires (voltage
  levels, edge rates, the pull-up resistor) and the habits of real host controllers are
  untested. See [What is not covered](#what-is-not-covered).

## Who does what

USB asks two different things of a device. Some must happen within a few bit times:
recognising a packet, checking it, and answering ACK, NAK or data 2 to 6.5 bit times
after it ends. The rest can take milliseconds: deciding what the answer to a request is.
The chip does the first kind and leaves the second to the microcontroller on its host
link.

| The chip (three threads) | The microcontroller |
| --- | --- |
| Finds the sync pattern and follows the sender's clock | Reads the request that arrived |
| Undoes NRZI and takes out stuffed bits | Decides what to answer (descriptors, reports) |
| Checks the address and endpoint of tokens | Writes the answer's bytes into memory cells |
| Checks the CRC-16 of data | Writes the device's address when the host assigns one |
| Answers ACK, NAK, STALL or data, on time | Reacts to a bus reset |
| Sends again what the host did not acknowledge | |
| Adds the CRC-16 to data it sends | |
| Notices a bus reset or a silent bus | |

The microcontroller never has to be on time. While it is busy the chip answers NAK,
which tells the host to ask again.

## The three threads

| Thread | Does | Schedule |
| --- | --- | --- |
| `bus` | Receives every packet and sends every answer | Every second slot |
| `crc` | Adds the CRC to a packet the microcontroller has written | Any |
| `watch` | Reports a bus with no traffic | Any |

and what they are given:

| Object | Set up as | For |
| --- | --- | --- |
| Clock `c0` (RXC) | One bit time; every edge of D- sets it to half a bit | Ticks in the middle of each received bit |
| Clock `c1` (TXC) | One bit time | The bits sent |
| Clock `c2` (WDC) | 1.2 ms; every edge of D- sets it to 0 | Ticks only when D- has been still for 1.2 ms |
| CRC `crc0` | Polynomial 0xA001, follows the `in` of thread `bus` | Checks received data |
| CRC `crc1` | Polynomial 0xA001 | The CRC of data to send |

A bit time is 32 cycles of a 48 MHz clock. With a 50 MHz clock it is 33 cycles, which
makes the device 1 % fast; a low-speed device may be 1.5 % off. Both are tested.

## Receiving

The line rests at J (D- high). A packet begins with the pattern K J K J K J K K, and
then every bit is either a change of the line (a 0) or none (a 1).

Clock RXC does the clock recovery. It counts a bit time, and every edge on D- sets its
count to half a bit, so it ticks in the middle of each bit and is put right by each
change the sender makes. The thread reads the line on each tick.

The loop that reads bits exists twice, once for "the line was at J" and once for "the
line was at K". In each, one `jpin` asks whether the line has changed, and the `in` that
follows reads the pin that is high if it has not, so the bit that `in` shifts in is the
data bit itself and the CRC object, which follows `in`, sees the data and not the line
states.

Three registers are counters and one is a pointer:

| Register | Holds |
| --- | --- |
| `x` | 7, less the 1s since the last 0. A 0 after six 1s was put in by the sender and is dropped; a seventh 1 is an error |
| `y` | Bits still to come in this byte |
| `isr` | The bits read |
| `osr` | The memory cell the next byte goes to |

A whole byte is stored in a memory cell. The longest path between two bits (the one that
stores a byte) is 12 instructions; with every second slot the thread runs 16 in a bit
time. A `rebase` at the head of the loop says that if the thread does arrive late, it
should look at the line then and not a bit later, so an edge that is early or late by
more than the specification allows costs nothing.

When both lines are low the packet is over, and the thread decides what it was:

- **A token** (SETUP, IN, OUT). The two bytes after the PID hold the address, the
  endpoint and their CRC-5. The thread compares them as one word with two words the
  microcontroller keeps up to date, one for each endpoint. That is the address check,
  the endpoint check and the CRC check in one comparison.
- **Data.** Accepted if the CRC object holds the value that a CRC always leaves after
  data followed by its own CRC, and if a SETUP or OUT token for this device came just
  before. The eight bytes go to the cells the microcontroller reads, the microcontroller
  is told, and the answer is ACK.
- **A handshake.** An ACK from the host after data the device sent: the packet is
  marked as delivered and the microcontroller is told.

Anything else, including a packet with a bad CRC, gets no answer. The host then sends it
again, as the specification intends.

## Answering

The answer begins five ticks of RXC after the tick that found the end of the packet:
3.6 bit times after the lines went back to J at the end of the host's packet (the
specification allows 2 to 6.5).
The thread then moves to clock TXC, which it restarts, so that every bit it sends is
exactly a bit time long whatever the host's clock is.

A packet to send is a row of memory cells, a byte in each under a marker bit, and a 0 to
end. The send loop shifts bits out of `osr`, toggles both lines for a 0, counts 1s in
`isr` and puts in a 0 after six. It ends with both lines low for two bit times, J for
one, and lets go.

## The cells the microcontroller uses

Their numbers come from the labels of the program (`asm.exe -listing`).

| Label | Cells | Meaning |
| --- | --- | --- |
| `tok` | 2 | The two bytes after the PID in a token for this device, for endpoint 0 and endpoint 1. Rewritten when the host assigns an address |
| `buf` | 4 | The eight bytes of the last SETUP or OUT data accepted |
| `stat` | 1 | Not 0 while `buf` holds something the microcontroller has not dealt with: the token's PID and the number of bytes. Until the microcontroller writes 0, endpoint 0 answers NAK |
| `ep0` | 14 | A packet for the host to collect from endpoint 0: a cell that is not 0 when the packet may go, then the PID, up to eight bytes and the CRC |
| `ep1` | 14 | The same for endpoint 1 (key reports) |

and the words the threads send it:

| From | Word | Meaning |
| --- | --- | --- |
| `bus` | `stat`'s value | Data arrived: read `buf` |
| `bus` | The cell number of `ep0` or `ep1` | The host has acknowledged that packet |
| `crc` | Any | The CRC has been added to the packet it was asked about |
| `watch` | 0 | Both lines low for 1.2 ms: a bus reset |
| `watch` | 2 | The lines idle for 1.2 ms: the host has gone quiet |

To send a packet the microcontroller writes the PID and the data, sends thread `crc` the
number of the packet's first cell, waits for its word, and writes 1 to the first cell.
From then on the chip sends the packet whenever the host asks, until the host
acknowledges it.

`hw/spec_test/usb_bench.ml` has a microcontroller written this way (module `Mcu`), for a
keyboard. It is about 300 lines and is the model for real firmware.

## Tests

| Where | What |
| --- | --- |
| `hw/spec_test/usb.ml` | The tests' own description of USB: NRZI, bit stuffing, CRC-5, CRC-16, packets. Checked against the CRC examples in the USB documents. It does not use the chip's CRC objects |
| `hw/spec_test/usb_bench.ml` | A PC that keeps the specification's timing and checks each answer cycle by cycle (every bit the same length, the end of packet, the delay before the answer), and the microcontroller |
| `hw/spec_test/test_usb.ml` | The reference model: a full session; the limits of timing; what goes wrong on a bus |
| `hw/test/test_usb_hw.ml` | The hardware description given the inputs of two sessions, about 400,000 cycles each, and compared with the model after every cycle |
| `test/test.py`, `test_usb_device` | The generated Verilog, through the pins and the SPI link: a request, the ACK, the answer with its CRC. The layout workflow runs the same test on the gate-level netlist |
| `hw/cosim/` | The device against a host that somebody else wrote, and two of those sessions on the hardware description; see [below](#against-a-host-that-somebody-else-wrote). Not part of `make test`: it needs that host's sources and Verilator |

The timing test runs a session (addressing, a descriptor of eight packets, eight bytes
to the device with stuffed bits, key reports) under each of these, and every one passes
with no packet sent twice:

| Condition | The specification asks for |
| --- | --- |
| The PC 1.75 % slower or faster than the chip | 1.5 % for the device and 0.25 % for the host |
| Each edge of the PC up to 3.65 cycles early or late, alone and with the clock error | 152 ns between two edges, which is 7.3 cycles |
| The PC answering 2 bit times after a packet, and 7.5 | Both |
| The microcontroller making an access every 24 cycles, and every 5000 | |
| A 50 MHz clock, 33 cycles to a bit, with jitter and clock error | |

With twice the jitter a device has to accept, a few bits are read late and still read
right; in one of three such runs one packet had to be sent again.

The error test sends, among others: data with a damaged bit, an IN whose ACK is lost,
a new SETUP in the middle of a request, packets for other addresses and endpoints, data
with no token, an ACK from nowhere, a packet of 40 bytes, seven 1s in a row, a packet
cut off in the middle of a byte, a packet that does not end, a request the device does
not support (answered STALL), a bus reset, and four milliseconds of silence. After each
the device answers the next request correctly.

## Against a host that somebody else wrote

The PC in the tests above and the device were written together, from one reading of the
USB specification. A mistake in that reading would be in both, and no test would show
it. So the device is also run against a host that was not written for this project:
[usb_hid_host](https://github.com/nand2mario/usb_hid_host) by nand2mario (Apache-2.0), a
USB host for FPGAs that reads keyboards, mice and gamepads.

Its sources are not in this repository. `hw/cosim/build_host.sh` turns a checkout of
it, unchanged, into a library with Verilator, and `hw/cosim/usb_cosim.ml` joins that to
the reference model of the chip, which runs `usb_device.s` with the microcontroller of
the tests. The two sides meet only on the two wires. Each has its own clock. A wire is
at the level of whichever side drives it, and otherwise where the resistors pull it: D+
low and D- high.

The test program asks neither side what it meant to send. It reads every packet off the
wires itself and prints the exchange. Twenty milliseconds after the host says that it
has a keyboard, the keyboard types "Hello": ten reports, a key down and a key up for
each letter. A run passes only if the host shows exactly those ten reports, the two
sides never drive the wires at once, and no thread of the chip stops.

The host has two engines, and both were used:

- **The full engine** is a small processor running the core's own program, with a
  48 MHz clock. It does what a PC does: it resets the bus for 50 ms, reads the first
  eight bytes of the device descriptor, resets again, assigns address 1, reads the
  device and configuration descriptors, chooses the configuration, sets the idle rate
  and the boot protocol, and then asks for keys every 10 ms. That is 27 transactions
  before it asks for the first key.
- **The minimal engine** is fixed microcode with a 12 MHz clock. It is a rougher host:
  it reads 24 bytes of the configuration descriptor and resets the bus without ending
  that request, sends its next request 1 ms after assigning the address, and after a
  NAK asks again six bit times later.

| The host's engine | Setting | Set up after | Key reports shown | The device answered after | Answers of NAK |
| --- | --- | --- | --- | --- | --- |
| Full | The chip at 50 MHz, 33 cycles to a bit | 281.6 ms | 10 of 10 | 3.57 bit times | 2 |
| Full | The chip at 48 MHz, 32 cycles to a bit | 281.6 ms | 10 of 10 | 3.59 | 2 |
| Full | The host's clock 0.25 % slow | 282.3 ms | 10 of 10 | 3.56 | 2 |
| Full | The host's clock 0.25 % fast | 280.9 ms | 10 of 10 | 3.58 | 2 |
| Full | The microcontroller makes an access every 50 µs, not every 4 | 288.5 ms | 10 of 10 | 3.57 | 22 |
| Minimal | The chip at 50 MHz | 304.3 ms | 10 of 10 | 3.57 | 9 |
| Minimal | The chip at 48 MHz | 304.3 ms | 10 of 10 | 3.59 | 10 |
| Minimal | The microcontroller makes an access every 50 µs | 306.9 ms | 10 of 10 | 3.57 | 74 |

In all eight, every packet on the wires could be read, the device answered every
request meant for it, and no thread was late. A run is about 0.4 s of bus time: 20
million cycles of the chip's clock.

The start of the exchange with the full engine, as the test program prints it:

```
  100.054 ms  bus reset: both wires low for 50.0 ms
  180.496 ms  SETUP to address 0, endpoint 0 | DATA0 80 06 00 01 00 00 08 00 | device: ACK
  180.885 ms  IN to address 0, endpoint 0 | device: DATA1 12 01 10 01 00 00 00 08 | ACK
  181.375 ms  OUT to address 0, endpoint 0 | DATA1 | device: ACK
  181.527 ms  bus reset: both wires low for 49.5 ms
  261.445 ms  SETUP to address 0, endpoint 0 | DATA0 00 05 01 00 00 00 00 00 | device: ACK
  261.825 ms  IN to address 0, endpoint 0 | device: DATA1 | ACK
  266.448 ms  SETUP to address 1, endpoint 0 | DATA0 80 06 00 01 00 00 12 00 | device: ACK
  ...
  281.642 ms          the host says: a keyboard, set up
  289.259 ms  IN to address 1, endpoint 1 | device: NAK   [2 times]
  309.254 ms  IN to address 1, endpoint 1 | device: DATA0 02 00 0b 00 00 00 00 00 | ACK
  309.467 ms          the host reports the keys: 02 0b 00 00 00 00 00
```

What it found:

- **In the chip's program: nothing.** It ran against both engines as it was.
- **In the microcontroller of the tests:** the full engine asks a keyboard for the boot
  protocol, and the microcontroller answered that request with STALL. The host carried
  on, but a keyboard that says it works before the PC's system has started has to
  accept it. It now does, and answers three more requests that a PC may make: for the
  protocol, the idle rate and the device's status.
- **In the keyboard's descriptor:** it said that the keyboard can wake a sleeping PC,
  which the program cannot do. Found while reading the descriptors for this test, and
  corrected.
- The minimal engine shows a report of no keys at the end of each of the two empty
  packets that end its requests, before any key is pressed. That is its own habit and
  not something the device sends.

To run it, with Verilator 5 and this project's OCaml tools installed (a few minutes on
four processors):

```sh
git clone https://github.com/nand2mario/usb_hid_host
hw/cosim/run.sh usb_hid_host
```

The results above are with that repository at commit `37fa8f2`.

The chip in these runs is the reference model. So two of them, the first and the sixth
of the table, also wrote down what the chip got in every cycle: the two wires, and each
access of the microcontroller. `hw/cosim/replay.exe` gave the same to the hardware
description next to a second copy of the model, as `test_usb_hw.ml` does, and compared
every register after every cycle:

| Session | Cycles | Cycles in which the chip drove the wires | Hardware and model |
| --- | --- | --- | --- |
| The full engine, the chip at 50 MHz | 20,224,678 | 77,352, as in the run with the host | Agree throughout |
| The minimal engine, the chip at 50 MHz | 21,458,121 | 52,569, as in the run with the host | Agree throughout |

Each replay takes a little over twenty minutes.

What this does not show. It is still simulation, of logic levels only. The host is a
core for FPGAs, not the controller and operating system of a PC, which ask more. The
generated Verilog and the netlist of the layout have not been given these sessions: at
the speed of those simulators 20 million cycles take too long.

## What is not covered

- **The wires.** USB low speed is 3.3 V signalling with a 1.5 kΩ pull-up from D- to
  3.3 V, and its edges should take 75 to 300 ns. The chip's pins are ordinary CMOS
  outputs with fast edges. Devices that bit-bang USB from a microcontroller pin work
  this way in practice, usually with series resistors of a few tens of ohms, but this
  design has not been tried on a real port.
- **Real hosts.** The PC in the tests does what the specification says, and one host
  by another author has been tried in simulation. The host controllers and operating
  systems of real PCs have habits of their own.
- **The data toggle of OUT packets** is not checked by the chip. The microcontroller
  sees the PID in `stat` and can drop a repeat.
- **Endpoint 1 only sends.** A device with an OUT endpoint other than 0 needs a change
  to the program.
- **Suspend and resume.** The `watch` thread reports the idle bus; signalling a remote
  wake-up is not written.
- **Packets of more than eight data bytes**, which low speed does not have.

The program is 222 of the memory's 256 words. A second USB function does not fit beside
it, but threads for other protocols do, in the 34 words left or with programs loaded
when needed.
