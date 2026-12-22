# Verification

The chip cannot be changed once it is made, so most of the work in this project is
checking. This page says what is checked, how, what the checks found, and what they
do not cover.

## The method: one definition, checked four ways

`hw/spec/model.ml` is a plain OCaml program that says what every register of the
machine holds after every clock cycle. It is the definition of the machine: the
reference documents describe it, the assembler targets it, and the hardware has to
match it. Everything else is compared with it.

| Level | What runs | Compared with | Tests |
| --- | --- | --- | --- |
| 1. The model | `model.ml` with a program | A model of what is on the other end of the wires: a UART, an SPI device, an I2C device, a PC's USB port | 112, in `hw/spec_test/` |
| 2. The hardware description | The Hardcaml circuit, simulated | The model, on the same inputs: every register, after every cycle | 25, in `hw/test/` |
| 3. The generated Verilog | `src/project.v` with IHP's model of the memory blocks, through the chip's 24 pins | What the programs should do at the pins | 10, in `test/test.py` |
| 4. The layout | The netlist of placed and routed cells, through the pins | The same 10 tests | on GitHub, after each layout |

Run them with `make test` (levels 1 to 3). GitHub runs all four on every push.

The levels answer different questions. Level 1 asks whether the machine as defined can
do a protocol at all, and whether its rules for time say what they should. Level 2
asks whether the circuit is that machine. Levels 3 and 4 ask whether what is sent to
be made is still that circuit.

## Level 1: is the machine right?

**The rules for time, one small test each** (`test_timing.ml`, `test_clocks.ml`).
What happens to a thread that is early, exactly on time, one cycle late, a whole
duration late; an edge that arrives in the cycle a clock ticks; a clock that is
restarted while a thread waits on it. These are the cases where a wrong rule gives a
protocol that works on the bench and fails once a day.

**Each example program, against a model of the other side.** The models are written
from the protocols' specifications, apart from the programs, and check timing as well
as data:

| Program | The other side, and what it checks |
| --- | --- |
| UART | Measures every bit that is sent; the waveform must be the same under every schedule; a receiving thread wired to the sending one |
| UART that finds the speed | Senders from 1,200 to a million baud; a sender whose clock drifts; a sender that changes speed |
| SPI master | A device that answers; the fastest clock at which every byte is right and no thread is late |
| I2C master | A device that holds the clock low; an address nobody answers |
| 1-Wire master | A temperature sensor: its serial number, its temperature and their CRC; an empty bus |
| LED driver | Measures the length of every bit, with a fast host and with a slow one |
| VGA | Measures every sync pulse and every line, and prints the picture |
| USB device | A model of a PC's port: reset, the requests a PC makes to find a keyboard, bad checksums, packets for other devices, clocks 1.75 % apart, jitter. Apart from `make test`, a USB host that somebody else wrote (`hw/cosim/`) |
| SPI memory | A master that also gives up half way through a byte |
| I2C memory | A master that also sends STOP and START in the middle of a byte |
| UART to SPI bridge | A PC's serial port, 3 % fast and 3 % slow, and an SPI slave; then the SPI memory program as the slave, on the same chip |
| CAN node | A transmitter built from the standard, on a bus either side can pull low: frames of every length, a wrong CRC, a missing stuff bit, an extended frame, a clock 1.5 % off; every cycle in which the chip pulls the bus low is noted. For sending: a receiver built from the standard, an empty bus, and a second node that starts a frame in the same bit as the chip |
| DALI lamp | A controller written from the standard, on a bus either side can pull low: levels, commands and questions, for this lamp, another lamp and every lamp; its clock 10 % fast and slow; frames of 24 bits, half a frame, a spike. The answers are read off the bus by the controller's clock, and the time the lamp's pin is on is measured |
| 1-Wire sensor | A master with the data sheet's timing, and the fastest the data sheet allows: reset, serial number, temperature, a reset in the middle, a command the sensor does not know. It measures how soon after its edge the sensor has the wire low. Then the chip's own 1-Wire master on another thread and pin, the two pins tied together |
| PS/2 keyboard | A PC's keyboard port written from the standard, on two wires either side can pull low: it checks start, parity and stop of every byte, measures the clock and how long the data is steady before it falls, sends commands (one with the wrong parity), and holds the clock low in the middle of a byte |
| Infrared remote | A watcher on the LED that measures every burst and gap and the flicker's frequency; a remote written from the standard, 8 % slow and fast, a key held down, a frame cut off; and a model of a receiver module between the chip's remote and the chip's receiver |
| Logic analyser | Eight pins that change at random and a trigger at a moment the test chooses; the ring is then compared, sample for sample, with what the pins were. The trigger is put at every moment of the sampler's loop, with three ways of sharing the slots: 1,148 captures |
| Tune | A listener on the loudspeaker's pin that works out each note's pitch from the time between its edges, and its length |
| Self-test | A chip with nothing wrong; then a pin held low, a pin held high, two pins joined, a clock one cycle out: the program must name the check that fails |

**Checksums against published values** (`test_crc.ml`). The CRC objects compute nine
CRCs whose results for the text `123456789` are published, among them USB's two,
CAN's and the ones on SD cards.

**The assembler** (`test_isa.ml`). Random instructions are encoded, decoded and
printed, and what is printed is assembled again: each step must give back what the
one before started with.

## Level 2: is the circuit that machine?

The hardware description's registers are records with the same fields as the model's.
A test harness (`hw/test/lockstep.ml`) gives both the same pin levels and the same
accesses from the host in every cycle, and stops at the first cycle in which any
register differs, naming the register.

**Random programs** (`test_random.ml`). 60 runs of 4,000 cycles. Each run has random
programs on all eight threads, random clock settings, random levels on the pins and a
host that reads and writes random registers at random moments. The generator is
tilted towards collisions: threads write the clock objects other threads are waiting
on, the host restarts threads in the middle of instructions.

A random test is only as good as what it happens to reach. So the model notes each
interesting thing it does, 76 kinds in all, and the test prints how often each
happened:

```
deadline: on time, the next duration starts      6242
duration: just in time, in the deadline's own cycle      98
clock: re-aligned in the cycle of a tick, which is dropped   17819
crc: a bit from a thread lost to the host's write       2
fetch: dropped, a thread restarts or stops the thread      47
```

A line that reads 0 is a case no test reaches. There are none. The table is part of
the test's expected output, so a change that makes a case unreachable shows up as a
failed test.

**Every instruction word** (`test_decode.ml`). Every opcode with every function code,
defined or not, through hardware and model: 2,048 words, 500 of which are no
instruction. Such a word must stop its thread with the fault flag and change nothing
else.

**Whole programs** (`test_lockstep.ml`, `test_together.ml`, `test_usb_hw.ml`,
`test_memory_chips_hw.ml`, `test_selftest_hw.ml`, `test_can_hw.ml`, `test_dali_hw.ml`,
`test_logic_analyser_hw.ml`, `test_tune_hw.ml`, `test_ir_hw.ml`,
`test_onewire_sensor_hw.ml`, `test_ps2_hw.ml`). The example programs run on the hardware next to the
model, with the same models of the other side as at level 1: UART, SPI, I2C and the
LEDs, then all of those at once on one chip, then the USB device being found by its
PC, then the SPI and I2C memories, then the bridge with the SPI memory behind it:
five threads at once, then the self-test, then the CAN node: listening at 1 Mbit/s,
and sending against a node that goes first, then the DALI lamp, the logic analyser,
the tune, the infrared remote, the 1-Wire master reading the 1-Wire sensor on one
chip, and the PS/2 keyboard typing and being reset by its PC.

**Two sessions with a USB host that somebody else wrote** (`hw/cosim/replay.ml`; not
part of `make test`). The chip's inputs in every cycle of those sessions, recorded
while the model ran against that host, given to the hardware next to the model: 20.2
and 21.5 million cycles, and no difference. See
[docs/usb.md](usb.md#against-a-host-that-somebody-else-wrote).

**The SPI link** (`test_chip.ml`). Random transactions at random clock speeds,
including ones that are cut off in the middle.

## Levels 3 and 4: is what gets made that circuit?

`test/test.py` talks to the chip only through its pins, as the microcontroller on the
demo board will: it loads programs over SPI and watches the pins. It runs on the
generated Verilog with IHP's own simulation model of the memory blocks, which the
OCaml tests do not have. Ten tests: a UART transmission measured bit by bit, CRC
objects with a clock that drives a pin, FIFOs, the program memory read back in
full, memory cells in the flip-flops and in the blocks, the USB device answering the
packets a PC sends, the SPI memory, and the chip's self-test.

On GitHub the same tests run again on the netlist that comes out of the layout, with
the cells' real simulation models (`gds.yaml`). That catches what synthesis or layout
could break and what an RTL simulation cannot see, such as a register without a reset.

**With the memory blocks dead.** The tests run once more with the blocks replaced by
ones that give only unknown values. Programs in the first 16 words, which are also
kept in flip-flops, must still run. This is the fallback if the blocks do not work on
the real chip.

## Mutation testing: are the tests any good?

`hw/mutation/mutate.py` plants one small bug at a time in the hardware description
(swaps an operator, drops a negation, swaps 0 and 1) and runs the tests. A bug
that no test notices is either a hole in the tests or a change that makes no
difference.

The first run, on 20 December, caught 352 of 356 planted bugs. All four that survived
were looked at:

- Two were a hole. The hardware could have accepted an undefined ALU function or
  branch condition as a valid one, and no test would have seen it, because the random
  programs only contained instructions the assembler can produce. `test_decode.ml` was
  written to close it, and words that are no instruction were added to the random
  programs.
- Two change the value the SPI inputs' synchronisers take on reset, which cannot be
  seen from outside.

The run on the final hardware, on 22 December, planted 505 bugs that compile. The
OCaml tests (levels 1 and 2) caught 496. Of the nine left:

- Seven are in wires that the OCaml simulation never sees: the pins of the memory
  blocks, for which it has its own description, and the reset, which it applies to
  the registers directly. The chip-level tests (level 3) do see them. Each of the
  seven was planted by hand and a chip-level test run on it, and all seven fail.
- Two are the synchronisers' reset values again.

So every planted bug is now either caught or makes no difference. Details are in
[`hw/mutation/RESULTS.md`](../hw/mutation/RESULTS.md).

## What the checks found

| Found by | What |
| --- | --- |
| Writing the SPI master | `rebase` with a deadline pending did nothing, so a thread that had waited for the host was marked late at some clock speeds and not at others. The rule was changed. |
| Writing protocols against the model | A thread that finished in the very cycle of its deadline was marked late. Fixing it took the SPI master's fastest clock from 18 to 14 cycles for a bit. |
| The same | An edge that re-aligned a clock in the cycle its count wrapped made it tick as well, so a receiver sampled twice around one edge. |
| Mutation testing | The hole in instruction decoding above. |
| Reading the memory blocks' model | A block that writes does not read; the OCaml description of the blocks did. Nothing used the word, but the description was made exact so that the tests would fail if anything ever did. |
| Writing the SPI and I2C memory examples | A thread was started on clock 0 whatever clock offset the host had given it. |
| Timing reports from the layout | A memory block takes 5 ns to read, and the paths that follow had 2.9 ns to spare. So the blocks are clocked on the falling edge. |

| Running the USB device against a host that somebody else wrote | Nothing in the chip or its program. The stand-in for the microcontroller refused a request that such a keyboard has to accept, and the keyboard's descriptor claimed an ability the program does not have. See [docs/usb.md](usb.md#against-a-host-that-somebody-else-wrote). |

The first three are defects in the rules, not in the circuit: hardware and model
agreed, and both were wrong. Only writing real protocols finds those, which is why
there are twenty-three example programs and not three.

## The layout

GitHub's workflow makes the layout on every push that changes the hardware, and the
tools then check:

| Check | Result for the current layout |
| --- | --- |
| Timing at three corners (slow: 1.08 V, 125 °C; typical; fast: 1.32 V, -40 °C) | Met at 50 MHz, with 0.73 ns to spare at the slow corner. Hold is met at all three with the flow's allowance of 0.25 ns for an uncertain clock, and by 0.01 ns more at the fast corner, which is the tightest |
| Layout against netlist (LVS) | Match |
| Antenna rules | No violations |
| Design rules, and Tiny Tapeout's precheck | Passed |
| Slew and capacitance limits | Met |
| The chip-level tests on the netlist of the layout (the cells' logic, without their delays) | Pass |

## What is not verified

- **Nothing has run on an FPGA or on silicon.** Everything above is simulation.
- **USB against a real PC.** The PC is a model written from the specification. One
  host by another author, an open-source core for FPGAs, has also found the device and
  read its keys, in simulation. Real PCs differ in timing and in the order of their
  requests. The electrical side (3.3 V levels on the pins, the 1.5 kΩ pull-up, cable)
  is outside the chip and not simulated.
- **The memory blocks on silicon.** They are simulated with IHP's model. If they fail,
  programs of up to 16 words still run.
- **Inputs that change at the clock edge.** Every input passes two flip-flops before
  it is used, which is the usual protection; it is not simulated.
- **Speeds above 50 MHz**, and the chip's behaviour outside the three corners.
