# Example programs

Every program here is in `hw/programs/`, assembled into `test/programs/*.hex`, and has a
test in `hw/spec_test/` that runs it on the reference model against a model of whatever
is on the other end of the wires: a sensor, a monitor, a PC. The tests print what they
saw, and the printout is part of the test, so the output quoted below is checked on
every run.

| Program | Words | What it is | What it shows of the machine |
| --- | --- | --- | --- |
| [`uart_tx.s`](../hw/programs/uart_tx.s) | 11 | UART transmitter | A duration on every instruction: bits exactly a bit time long |
| [`uart_rx.s`](../hw/programs/uart_rx.s) | 11 | UART receiver | A clock that ticks on a pin's edge, a second restarted at that edge |
| [`uart_rx_auto.s`](../hw/programs/uart_rx_auto.s) | 25 | UART receiver that finds the speed | A clock that measures; a program that sets its own clock; a clock that edges put right |
| [`uart_tx_crc.s`](../hw/programs/uart_tx_crc.s) | 20 | Modbus-style frames with CRC-16 | A CRC object that follows the bits a thread sends; a subroutine |
| [`spi_master.s`](../hw/programs/spi_master.s) | 18 | SPI master, mode 0 | Shifting a byte out and one in on the same clock |
| [`i2c_master.s`](../hw/programs/i2c_master.s) | 30 | I2C master | Open-drain pins; a clock that stops while a pin is low gives clock stretching for free |
| [`onewire_master.s`](../hw/programs/onewire_master.s) | 31 | 1-Wire master | Microsecond time slots on one open-drain pin; a CRC-8 from the same CRC object |
| [`onewire_sensor.s`](../hw/programs/onewire_sensor.s) | 56 | The chip as a 1-Wire temperature sensor | An answer that is on the wire three cycles after the master's edge; a clock object that ticks only when the wire has been low for 300 us; a CRC object that follows what a thread sends |
| [`ps2_keyboard.s`](../hw/programs/ps2_keyboard.s) | 73 | The chip as a PS/2 keyboard | A clock the chip makes itself, in both directions; a byte that the PC stops half way is sent again; the parity bit from a CRC object |
| [`ws2812.s`](../hw/programs/ws2812.s) | 10 | Addressable LEDs | Three instructions for a bit at 800 kHz |
| [`shift_out.s`](../hw/programs/shift_out.s) | 7 | Serial output | One program, three behaviours, by changing what its clock is |
| [`vga.s`](../hw/programs/vga.s) | 85 | A picture on a VGA monitor | One thread drawing 640 by 480 at 60 Hz from a bitmap in memory cells |
| [`usb_device.s`](../hw/programs/usb_device.s) | 222 | Low-speed USB device | Three threads; clock recovery, bit stuffing, CRC and answers on time. See [usb.md](usb.md) |
| [`spi_memory.s`](../hw/programs/spi_memory.s) | 71 | SPI memory chip (25xx commands) | The chip as the device: one thread starts and stops another on chip select |
| [`i2c_memory.s`](../hw/programs/i2c_memory.s) | 59 | I2C memory chip (24Cxx) | A clock object that ticks on START and STOP, and nothing else |
| [`uart_spi_bridge.s`](../hw/programs/uart_spi_bridge.s) | 93 | UART to SPI bridge | Three threads that hand bytes to each other through memory cells; no host |
| [`can_node.s`](../hw/programs/can_node.s) | 223 | A node on a CAN bus: it receives, acknowledges and sends | Stuff bits, CRC-15 and the answer given inside the frame, at up to 1 Mbit/s; giving way, in the middle of a bit, to a frame that goes first; a table of what to do next, in memory cells |
| [`dali_lamp.s`](../hw/programs/dali_lamp.s) | 71 | A lamp on a DALI lighting bus | Manchester code followed edge by edge; a wait for an edge with a timeout; a lamp dimmed by a second thread whose durations come from a register |
| [`ir_remote.s`](../hw/programs/ir_remote.s) | 79 | An infrared remote control and its receiver | A clock object as the 38 kHz carrier, switched by a thread; a receiver that never looks at its pin, only at how often a clock ticks by itself between two edges |
| [`logic_analyser.s`](../hw/programs/logic_analyser.s) | 23 | A logic analyser with a trigger | Samples taken on a clock's tick exactly, into memory cells; a second thread that stops the first; no protocol at all |
| [`tune.s`](../hw/programs/tune.s) | 31 | A tune on a loudspeaker | A clock object as the oscillator; the program rewrites its period while it runs |
| [`selftest.s`](../hw/programs/selftest.s) | 127 | The chip tests itself | A program that sets up its own clocks; a clock driving a pin and a second clock timing it |
| [`memory.s`](../hw/programs/memory.s) | 13 | Memory test | Memory cells as data |

Five of them (LEDs, UART both ways, SPI, I2C) also run together, each on its own thread
and clocks, on the hardware description: `hw/test/test_together.ml`.

## A picture on a monitor

`vga.s` is one thread and one clock. The clock ticks every 16 cycles, which is 8 pixels
at 640 by 480, and a line of the picture is a row of instructions with durations: the
sync pulse for 12 ticks, nothing for 6, picture for 80, nothing for 2. The text is a
bitmap in memory cells, shifted out a bit to a tick; the colour bars are three bits to
three pins at once.

The test is a model of a monitor. It checks the length and spacing of every sync pulse
over three frames and that nothing is drawn outside the picture, then prints what the
colour pins drew, one character to a block of 8 pixels, with the number of lines that
look the same:

```
 32  ................................................................................
 16  .G...G.GGGGG.G.....G......GGG..............G...G..GGG..GGGG..G.....GGGG....G....
 32  .G...G.G.....G.....G.....G...G.............G...G.G...G.G...G.G.....G...G...G....
 16  .GGGGG.GGGG..G.....G.....G...G.............G.G.G.G...G.GGGG..G.....G...G...G....
 16  .G...G.G.....G.....G.....G...G...GG........G.G.G.G...G.G.G...G.....G...G...G....
 16  .G...G.G.....G.....G.....G...G...G.........GG.GG.G...G.G..G..G.....G...G........
 16  .G...G.GGGGG.GGGGG.GGGGG..GGG...G..........G...G..GGG..G...G.GGGGG.GGGG....G....
 32  ................................................................................
304  WWWWWWWWWWYYYYYYYYYYCCCCCCCCCCGGGGGGGGGGMMMMMMMMMMRRRRRRRRRRBBBBBBBBBB..........
```

The pins are those of Tiny Tapeout's VGA adapter on the bidirectional port.

## A receiver that finds the sender's speed

`uart_rx_auto.s` is given no baud rate. One clock counts cycles and remembers its count
at every edge of the line, so after the first start bit the program reads the bit time
from that clock's capture register and writes it to the limit register of a second
clock. Every later edge of the line sets that second clock to the middle of a bit, so
the receiver follows a sender whose clock drifts.

```
9600 baud                 5208 cycles to a bit: found  5208, received "AT+HELLO\r"
115200 baud                434 cycles to a bit: found   434, received "AT+HELLO\r"
250000 baud                200 cycles to a bit: found   200, received "AT+HELLO\r"
a speed of no standard     333 cycles to a bit: found   333, received "AT+HELLO\r"
1200 baud                41667 cycles to a bit: found 41667, received "AT+HELLO\r"
```

## A sensor on one wire

`onewire_master.s` resets a 1-Wire bus, writes and reads bytes in time slots of 66
microseconds, and leaves the CRC-8 to a CRC object set up with the polynomial 0x8C. The
test's sensor is modelled on the DS18B20 and notes any slot whose timing its data sheet
would not allow.

```
serial number: 28 4a 91 07 d6 01 3c 49
scratchpad: 91 01 4b 46 7f ff 0f 10 25
temperature: 25.0625 degrees
```

## The chip as a sensor on that wire

The other end of the same bus is harder, and it is what an emulator is for. The master
starts every bit by pulling the wire low, and a device with a 0 to send must be holding
the wire low itself within a few microseconds. `onewire_sensor.s` is a DS18B20
temperature sensor as a master sees it.

A thread cannot react to an edge in a few cycles if it first has to notice the edge.
Here it does not have to. It gives the bit to `out` before the edge comes, and sleeps:

```
sbit:   use   FALL
        rebase
        nop              for 1    ; sleep until the master starts a bit, with the answer
        use   US, restart         ;   ready:
        out   WIRE, 1    for 30   ;   a 0 holds the wire low for 30 us from the edge
        set   WIRE, 1    for 1
```

Clock `FALL` ticks on the falling edge of the wire. The `out` waits for that tick, so
the hardware changes the pin on the edge itself: the test measures 3 cycles, 60 ns,
from the master's edge to the sensor's.

A reset is the wire held low for 480 us, and it can come at any moment. A second thread
waits for it on a clock object set to count only while the wire is low, and to start
again at every falling edge: it ticks when the wire has been low for 300 us and at no
other time. That thread stops the first one wherever it is, sends the presence pulse
and starts it again. The CRC at the end of each answer comes from a CRC object that
follows the bits the thread sends, and the host changes the temperature by writing one
word of memory.

```
reset: the sensor answers 32 us after the master lets go, for 120 us
serial number: 28 4a 91 07 d6 01 3c 49, CRC right
scratchpad: 91 01 4b 46 7f ff 0f 10 25, CRC right: 25.0625 degrees
scratchpad: 58 ff 4b 46 7f ff 0f 10 ac, CRC right: -10.5000 degrees
to send a 0 the sensor has the wire low 3 cycles after the master's edge at most, for 30 to 30 us
```

The master in that test is written from the data sheet's timing, and is also run as
fast as the data sheet allows. In a second test the master is this chip: the 1-Wire
master program above on a third thread, with its pin moved to the next one by the
thread's pin offset, and the two pins tied together. It reads 25.0625 degrees from the
sensor next to it, on the hardware description as well as the model.

## The chip as a keyboard on a PS/2 port

`ps2_keyboard.s` is what a PC sees on its keyboard port: two open-drain wires, a clock
of about 12 kHz that the keyboard makes in both directions, and bytes with a start bit,
a parity bit and a stop bit. The host sends the thread scan codes and it types them.

The PC can stop the keyboard at any moment by holding the clock low, and a byte that it
stops half way has to be sent again, whole. So before every bit the keyboard has to
look at the clock it has just let go of. A bit is five instructions:

```
sbit:   out   DATA, 1             ; the data changes while the clock is high,
        jnpin CLK, stopped for 1  ;   which it should be now: if not, the PC stops us
        set   CLK, 0     for 2
        set   CLK, 1     for 1
        djnz  x, sbit
```

The look and the change of the data happen at the same deadline, a quarter of a clock
period after the clock was let go. The byte stays in a memory cell until its last bit
is out, so that after `stopped` the thread finds it there and starts it again.

When the PC lets the clock go with the data held low, it has a byte for the keyboard:
the thread makes ten clocks and reads a bit in each, holds the data low for an eleventh
to say that it has the byte, passes it to the host, and answers as a keyboard does. The
parity bit, in both directions, is the lowest bit of a CRC object with the polynomial
1, which follows the bits the thread sends and reads.

```
the PC got: 1c f0 1c 32
forty more, typed at odd moments: all right
the clock: 12.5 kHz; the data changes at least 20 us before the clock falls
the keyboard's clock: low for at least 40 us, high for at least 40 us

the PC sends ed (set the lights): taken; the keyboard answers fa; the host gets ed
the PC sends 04 (Caps Lock on): taken; the keyboard answers fa; the host gets 04
the PC sends ff (reset): taken; the keyboard answers fa aa; the host gets ff
the PC sends f3 (with the wrong parity): taken; the keyboard answers fe; the host gets nothing

stopped five bits into 5a, then let go: the PC got 5a 29
stopped three bits into 1c to send f2: taken; the PC got fa 1c; the host gets f2
```

With the USB device further down, that is two kinds of keyboard from one chip.

## The chip as a memory chip

The programs above are the master's side of their protocols. `spi_memory.s` and
`i2c_memory.s` are the other side: the chip answers a master the way a small serial
EEPROM does, with 128 bytes kept in memory cells. The host loads the program and starts
it; after that every byte is handled on the chip. The bytes are what the cells held
before: the chip's memory is not cleared by reset.

The device's side is the harder one, because the master decides when things happen.
It can raise chip select in the middle of a byte. It can send a START in the middle of
a transfer. A thread in the middle of a byte is waiting for its next clock edge and
cannot be told. So each program has two threads: one waits for the event and, when it
comes, starts the other from the top with `start`, or stops it with `stop`.

For I2C the event is "SDA changes while SCL is high". That is one clock object: it
counts the edges of SDA and is gated by SCL, so it ticks on START and STOP and on
nothing else, and the thread that watches is nine instructions long.

```
written:             AAAAAAAAAAAAA
read back:           "Hello, I2C!"
another chip's address:      ---
```

The tests are models of the master. They write and read back, give up transfers half
way through a byte, send a START in the middle of a byte the chip is sending, and then
check that the next transfer is answered correctly. They also run each program at
rising speeds. The fastest clock at which every byte was right and no thread was late:

| | One slot in eight | Every second slot |
| --- | --- | --- |
| SPI memory | 400 kHz | 1.4 MHz |
| I2C memory | 400 kHz | 1.5 MHz |

A session with each also runs on the hardware description next to the model
(`hw/test/test_memory_chips_hw.ml`), and the SPI one through the chip's pins on the
generated Verilog (`test_spi_memory` in `test/test.py`).

## A bridge, and five threads at once

`uart_spi_bridge.s` joins two protocols with no host in between. Bytes from a PC's
serial port go out to an SPI slave, and the slave's bytes go back to the PC. The slave
is selected when the first byte of a burst arrives and deselected when the serial line
has been quiet for a while, so a burst of bytes is one SPI transaction.

It is three threads: a UART receiver, an SPI master and a UART transmitter. They pass
bytes through two rings of 16 memory cells. The thread that puts a byte in writes the
cell and then moves a counter on by one; the thread that takes bytes out compares that
counter with its own.

```
        li    y, @a_put
        ld    x, y                ; where the next byte goes
        add   x, x, @a_ring
        st    isr, x+             ; the byte is in the ring, but nobody knows yet
        sub   x, x, @a_ring       ; one on, and round from 15 to 0
        and   x, x, 15
        jnpin RX, rx              ; a bad stop bit: the byte is dropped
        st    x, y                ; a good one: now it is there for the taking
```

The last test puts the SPI memory program behind the bridge, on two more threads of
the same chip, wired to the bridge through the pins. Neither program is changed for it:
the memory's threads are given a clock offset, so the clocks it calls `c0` and `c1` are
clock objects 4 and 5. A PC then writes the memory and reads it back through its serial
port:

```
program memory in use: 228 of 256 words
the PC got: ff ff ff ff ff ff ff ff ff ff ff 62 72 69 64 67 65 ff 00
            ...........bridge..
(threads_that_were_late ())
```

That is five threads and three protocols (UART both ways, SPI as master, SPI as
device), with the host doing nothing after it has started them. A shorter session runs
on the hardware description next to the model: 91,628 cycles, every register equal.

The rings hold 16 bytes, so the PC must not get further ahead than that; real bridge
chips have the same limit and the same answer, which is to wait for the reply.

## A node on a CAN bus

CAN is the bus in every car. A receiver has work to do on every bit: after five bits
the same the sender puts in one of the other kind, which the receiver must take out;
the frame ends in a 15-bit CRC; and if the CRC is right the receiver must pull the bus
low for exactly one bit, the acknowledge slot, two bits after the CRC. A sender that
sees no acknowledgement sends the frame again, for ever. So a node cannot leave any of
this to its host.

`can_node.s` has a thread that does it. Its clock ticks three quarters of the way
through each bit, and every falling edge on the bus puts the clock right, which is how
CAN nodes stay in step. For each bit the thread feeds a CRC object, adds the bit to
the field it is collecting, and looks at the last five bits:

```
bit:    in    RX, 1, msb for 1
        cfgw  CRC.feed, isr
        and   y, isr, 1
        shl   osr, osr, 1
        or    osr, osr, y
        add   y, isr, 1           ; the last five bits the same, 00000 or 11111: a
        and   y, y, 30            ; stuff bit comes next. One more than either has
        brz   y, stuff            ; bits 1 to 4 all zero, and nothing else has
next:   shr   y, osr, 15
        brz   y, bit
        st    osr, x+             ; a field is complete: into the record with it;
        ld    y, x+               ; the cell after it says what to do next
        jr    y
```

The last three lines are the frame's whole structure. A frame goes into a record of
memory cells, and after each field's cell is a cell with the address of the code for
what follows: three flag bits after the identifier, the length after those, a byte
after the length. The length is looked up in a table that says how many cells to move
on, so a frame with two bytes skips six bytes' worth of cells and arrives at the same
"now the CRC" cell as a frame with eight. Four records make a ring, and a frame that
checks out is left there for the host.

The test is a transmitter built from the standard, on a bus that is low if either side
pulls it low. It notes every cycle in which the chip pulls the bus low:

```
555 [01 02 03 04 05 06 07 08]
    acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 555 [01 02 03 04 05 06 07 08]
321 remote, length 4
    acknowledged, bus held low from 0.03 to 1.03 of the slot; the host has 321 remote, length 4
2aa [11 22], sent with a wrong CRC
    not acknowledged, bus left alone; counted as an error
010 [00 33], sent with a stuff bit missing
    not acknowledged, bus left alone; counted as an error
```

How fast depends on the thread's share of the schedule. The chip's clock is 50 MHz, so
50 cycles in a bit is 1 Mbit/s, the fastest CAN there is:

```
cycles in a bit       400  200  100   80   60   50   48   44   40
one slot in 8          ok   ok    -    -    -    -    -    -    -
one slot in 4          ok   ok   ok   ok    -    -    -    -    -
one slot in 2          ok   ok   ok   ok   ok   ok   ok   ok   ok
```

A sender whose clock is 1.5 % fast or slow is followed without an error over forty
frames.

A second thread sends. The host writes a frame into memory cells and starts it; the
thread waits for the bus to be free, then sends the frame with its stuff bits and its
CRC. On a CAN bus any node may start when the bus is free, and if two start in the
same bit the frame with the lower identifier must get through undamaged. So the thread
reads the bus back in the middle of every bit it sends:

```
sbit:   shr   y, osr, 15          ; the bit that goes out next
        out   TX, 1, msb for 2    ; at the start of the bit
        cfgw  CRCT.feed, y
        in    RX, 1, msb for 2    ; in the middle of it: what the bus is
        xor   y, y, isr
        and   y, y, 1
        brnz  y, lost             ; not what was sent
```

If the bus is low where it sent high, another node is sending a frame that goes
first. The thread lets go before the next bit, the listening thread acknowledges the
other frame like any other, and the sender tries again when the bus is free. The test
puts a second node on the bus that starts in the same bit as the chip, and a third
that only listens:

```
the chip sends 345 [11], another node 344 [22 33]
    the other node sent its frame to the end, and it was acknowledged
    a third node heard: 344 [22 33]; 345 [11]
    the chip's host has 344 [22 33]
the chip sends 0ff [44], another node 100 [55]
    the other node gave way at bit 3
    a third node heard: 0ff [44]
```

With nobody else on the bus the chip sends its frame again and again, as the standard
says, until a node appears and acknowledges it. Sending works up to 625 kbit/s;
listening and acknowledging up to 1 Mbit/s. Both run on the hardware description next
to the model.

What it leaves out: extended frames (29-bit identifiers) are left alone, and where
the standard has a node shout down a bad frame with an error flag, this one stays
silent and counts it. On the board it needs a CAN transceiver between the bus and the
two pins.

## A lamp on a lighting bus

DALI is the two-wire bus that dims the lights of office buildings. It sends 1200 bits
a second in Manchester code: every bit has an edge in its middle, rising for a 1 and
falling for a 0, and a receiver takes its timing from those edges. A sender may be
10 % fast or slow.

`dali_lamp.s` is a lamp on that bus. Its receiver is a loop of five instructions that
follows the code edge by edge:

```
next:   use   T34, restart
        jnev  listen     for 1    ; (no edge: no frame.) Three quarters of a bit after an
        use   EDGE, restart       ;   edge in the middle of a bit is the first half of
        in    RX, 1, msb for 1    ;   the next bit: the bus is the opposite of that bit.
        djnz  x, next             ;   Then sleep until the edge in its middle
```

Clock `EDGE` is set to tick on every edge of the bus, and by itself when there has
been no edge for a bit time and a half. `jnev` tells the two apart, so a frame that
stops in the middle, or a spike on the bus, sends the thread back to wait for a quiet
bus and it is in step again for the next frame.

The lamp takes frames sent to its own address or to every lamp: a level to go to,
off, highest, lowest, and two questions, which it answers on the bus in the same code
6.5 to 6.9 ms later, where the standard allows 5.5 to 10.5. A second thread, which the
first one starts, is the lamp itself: it switches a pin on for `level` ticks out of
every 255, with `set LAMP, 1 for x`, a duration taken from a register.

```
0a 80  lamp 5: level 128                  no answer
       level 128, the lamp is on  50.2% of the time
0b a0  lamp 5: your level?                answers 80, 6.5 ms after the frame's last rising edge
0d a0  lamp 6: your level?                no answer
ff a0  every lamp: your level?            answers 11, 6.5 ms after the frame's last rising edge
```

The controller in the test is written from the standard and reads the answers off the
bus by its own clock. Senders 10 % fast and 10 % slow are followed, frames of 24 bits
(which newer devices on the bus send to each other) and half frames are left alone,
and the program runs on the hardware description next to the model for 630,000 cycles.
On the board it needs the usual DALI interface circuit: the bus is at 16 V.

## An infrared remote control

A remote control sends bursts of light that flickers at 38 kHz, and the lengths of the
gaps between the bursts are the bits. `ir_remote.s` is both ends, in the code most
remotes use.

To send, a clock object makes the 38 kHz on the LED's pin by itself, and a thread
switches it on and off:

```
sbit:   jev   light               ; when the gap before this bit is over
light:  li    y, ON
        cfgw  CARRIER.out, y
        nop              for 1
        jev   gap
gap:    li    y, 0
        cfgw  CARRIER.out, y
```

The receiver gets a level from an infrared receiver module, low while there is light.
From the end of one burst to the end of the next is 2 units of time for a 0, 4 for a 1
and 9 at the start of a frame. Its clock object is set to tick when a burst ends, and
by itself 1.64 units after its last tick. So the thread never looks at the pin: it
counts how often the clock ticks by itself before the next burst ends. Once is a 0,
twice a 1, five times the start of a frame, and anything else is not a frame.

```
bit:    nop              for 1
        jev   idle                ; a burst ended before the clock ticked: no bit
        nop              for 1
        jev   zero                ; after one tick: a 0
        nop              for 1
        jnev  idle                ; not after two either: no bit
```

The test measures every burst and gap on the LED against the standard (none is off
by more than 0.02 units, and the light flickers at 38.1 kHz), plays frames to the
receiver from a remote that is 8 % slow or fast, and lets the chip's remote send to
the chip's receiver through a model of the receiver module:

```
sent address 04, command 08: received fb04 f708
sent address a5, command 5a: received 5aa5 a55a
```

## A logic analyser

Not every job is a protocol. `logic_analyser.s` turns the chip into a small logic
analyser: eight pins sampled at a steady rate, a trigger, and what the pins did before
the trigger as well as after it.

One thread samples, round and round a ring of 256 samples in memory cells:

```
pair:   in    PINS, 8    for 1
        in    PINS, 8    for 1
        st    isr, y+             ; the earlier of the two is in the low half
mark:   st    y, osr
        djnz  x, pair
```

`in` looks at the pins on the tick of the clock, whenever the thread's turn comes, so
the samples are evenly spaced to the cycle. A second thread sleeps on a clock object
that the host has set to tick on the edge it wants of the pin it wants. When that
comes it counts as many more ticks as the host asked for, stops the sampler with
`stop`, and tells the host.

The test moves the eight pins at random, pulls the trigger, and then compares the ring
with what the pins were, sample for sample:

```
a sample every  16 cycles, 100 wanted after the trigger: all 256 samples are the pins as they were: 155 before the trigger, 101 after
a sample every   8 cycles, 251 wanted after the trigger: all 256 samples are the pins as they were: 3 before the trigger, 253 after
```

A sample every 8 cycles is 6.25 million samples a second. The test also puts the
trigger at every moment of the sampler's loop, with three ways of sharing the slots
between the two threads: 1,148 captures, all of them right.

## A tune

A clock object can drive a pin by itself: the pin changes level on every tick. That
makes it an oscillator, and a program that writes the clock's limit changes its pitch.
`tune.s` plays the first line of the Ode to Joy that way, from a table of pitches and
lengths in memory cells:

```
next:   ld    y, x+               ; its pitch
        ld    isr, x+             ; its length
        brz   isr, again
        cfgw  NOTE.limit, y
        li    y, ON
        cfgw  NOTE.out, y
        nop              for isr
        jev   quiet               ; when the note is over
```

The thread counts the lengths in ticks of a second clock. The test listens to the pin
and works out each note from the time between its edges:

```
 659.2 Hz  E5, 0.0 cents off  for 380 ticks
 659.2 Hz  E5, 0.0 cents off  for 380 ticks
 698.5 Hz  F5, 0.0 cents off  for 380 ticks
 784.0 Hz  G5, 0.0 cents off  for 380 ticks
```

The lowest note a clock object can make is 381 Hz, since its limit is 16 bits.

## The chip tests itself

`selftest.s` is the first program to run on a new chip, with nothing connected to it.
The host loads it, starts one thread and reads one word back. The program makes eight
checks and stops at the first that fails:

| | Check | How |
| --- | --- | --- |
| 1 | Arithmetic | Seven operations on two numbers, the result compared with a constant |
| 2 | Memory | Sixteen cells written and read back |
| 3 | The pins | Two patterns driven on the eight bidirectional pins and read back through the pins' own pads |
| 4 | Shifting | Sixteen bits out of one pin and back in |
| 5 | A CRC object | It follows those sixteen bits; the program compares its value with their CRC-16 |
| 6 | Two clock objects | One drives a pin by itself, an edge every 100 cycles. The other is a stopwatch between that pin's edges, and must read exactly 99 |
| 7 | Edges and timeouts | The thread waits for an edge and is told it was one; the first clock is stopped, and the next wait ends by timeout |
| 8 | A second thread | Started by this one with `start`; it writes a cell that this one then reads |

The program sets up the three clock objects it uses with `cfgw`, so the host has
nothing to configure. On the Tiny Tapeout demo board the seven-segment display is on
the output pins, and the program uses it: the decimal point while it runs, then P or F.
The test prints the display:

```
passed, after 3506 cycles
 _
|_|
|
```

The tests then break something and run it again. One pin held low, two pins joined,
and a clock that is one cycle out:

```
check 3 failed: got 52a5, wanted 5aa5, after 1378 cycles
check 3 failed: got 1a85, wanted 5aa5, after 1378 cycles
check 6 failed: got 0064, wanted 0063, after 2834 cycles
 _
|_
|
```

The same program runs on the hardware description next to the model, and through the
real SPI link in the chip-level simulation, which GitHub repeats on the gates of the
finished layout.

## The moves the programs are made of

The programs above are put together from a few moves, each of two to five instructions.

**A bit of exact length.** A duration on the instruction that changes the pin.

```
        out   TX, 1      for 1    ; uart_tx.s: one tick is one bit
```

**Sleep until an edge, then count from it.** A clock object that ticks on the pin's
edge wakes the thread, and `use ..., restart` starts another clock counting from that
same cycle.

```
        use   EDGE
        rebase
        nop              for 1    ; uart_rx.s: sleep until the start bit's edge
        use   HALF, restart       ; half bit times, counted from the edge
        li    x, 8       for 3    ; one and a half bits on: the middle of the first bit
```

**Look at a pin at exact moments.** A look (`in`, `jpin`, `jnpin`) sees the pins as they
were on the deadline, and a duration on the look itself sets the next deadline.

```
bit:    in    RX, 1      for 2    ; uart_rx.s: a sample every bit time
low:    jnpin WIRE, low  for 2    ; onewire_sensor.s: every 2 us, has the master let go?
```

**Wait for an edge, but not for ever.** A clock object can tick on an edge and also by
itself when none has come for a set time. `jev` tells which it was.

```
quiet:  nop              for 1    ; dali_lamp.s: until the bus has been still for a bit
        jev   quiet               ;   time and a half
```

**Answer an edge within a few cycles.** Give the answer to `out` before the edge comes
and sleep on a clock that ticks on it. The hardware changes the pin on the tick: 3
cycles after the edge in `onewire_sensor.s`.

**A pin held for a length of time.** A clock object that counts only while the pin is
low, and starts again at each falling edge, ticks when the pin has been low for that
long and at no other time: the reset pulse in `onewire_sensor.s`.

**Do something on a deadline with an instruction that does not wait.** `cfgw`, `st`,
`push`, `start` and `stop` run as soon as the thread gets to them. A look in front of
them makes the thread wait for the deadline first.

```
        nop              for 16   ; ir_remote.s: 9 ms of light,
        jev   dark                ;   and when they are over
dark:   li    y, 0
        cfgw  CARRIER.out, y      ;   the carrier goes off
```

**Begin at a moment nobody chose.** After a wait for the host or for a pin, `rebase`
starts time again, and `use ..., restart` puts the first tick a whole period away.

```
        use   Q, restart          ; ps2_keyboard.s: quarters of a clock period, from now
        rebase
```

**One thread switches another.** `start` and `stop`: chip select in `spi_memory.s`,
START and STOP in `i2c_memory.s`, the reset pulse in `onewire_sensor.s`, the trigger in
`logic_analyser.s`. The thread that is interrupted has no code for it.

**A checksum without code.** A CRC object follows the bits a thread shifts in or out:
CRC-16 in `uart_tx_crc.s` and `usb_device.s`, CRC-15 in `can_node.s`, CRC-8 in
`onewire_sensor.s`, and with the polynomial 1 a parity bit in `ps2_keyboard.s`.

**Bytes from thread to thread.** Memory cells: two rings of 16 in `uart_spi_bridge.s`,
a frame for the sending thread in `can_node.s`, a ring of 256 samples in
`logic_analyser.s`.

## How fast

The chip's clock is 50 MHz and a thread runs at most one instruction every two cycles,
so how fast a protocol can go depends on how many instructions a bit takes and on the
thread's share of the schedule. These are the fastest speeds at which the tests above
found every bit right and no thread late:

| Program | Fastest | The thread's share of the slots |
| --- | --- | --- |
| UART transmitter | 1.35 Mbaud (37 cycles a bit), next to two other UARTs | A third |
| SPI master | 3.6 MHz; 830 kHz | Every slot; one in eight |
| SPI memory chip | 1.4 MHz; 400 kHz | Every second slot; one in eight |
| I2C memory chip | 1.5 MHz; 400 kHz | Every second slot; one in eight |
| CAN, receiving and acknowledging | 1.25 Mbit/s; 250 kbit/s | Every second slot; one in eight |
| CAN, sending | 625 kbit/s | Every second slot, the receiver on the others |
| USB device | 1.5 Mbit/s, which is what low-speed USB is | Every second slot for the thread on the bus |
| Addressable LEDs | 800 kbit/s, which is what they take | Every slot |
| VGA | 640 by 480 at 60 Hz, in blocks of 8 pixels | Every second slot |
| Logic analyser | 6.25 million samples a second | Every second slot |
| 1-Wire sensor | The answer is on the wire 3 cycles after the master's edge | One in eight |
| A clock object driving a pin | 25 MHz | No thread at all |

Timing does not depend on the share: a UART's waveform is the same, cycle for cycle,
whether its thread has every second slot or one in sixteen. The share only decides
whether the thread gets its instructions done before each deadline.

## One program, any clock

`shift_out.s` sends bits on ticks of a clock and says nothing about what a tick is. The
test runs the same seven words three ways by changing only the clock's set-up: divided
from the chip's clock it is a transmitter at a fixed rate; ticking on the edges of an
input pin it is a device clocked by the other side; counting only while a pin is high
it is a transmitter that can be paused.

## A program for each thread, or one for many

A thread has an offset for the clocks it names and one for its pins, set by the host. So
one copy of `uart_tx.s` in memory runs as three transmitters on three pins at three
speeds (`test_uart.ml`), and the programs above, all written for clock `c0` and up, run
side by side.
