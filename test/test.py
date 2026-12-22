# SPDX-License-Identifier: Apache-2.0
"""Chip-level tests: run against the generated Verilog (RTL) and the gate-level netlist.

The test plays the host: it talks to the chip over SPI as described in hw/spec/spi.ml,
using the registers of hw/spec/host.ml. Their addresses and bits come from registers.py,
which `make generated` writes from those files.
"""

import os
from pathlib import Path

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge, Timer, with_timeout

import usb_vectors as usb

from registers import (
    CLOCK_COUNTS_EDGES,
    CLOCK_CTRL,
    CLOCK_ENABLE,
    CLOCK_FALLING,
    CLOCK_HZ,
    CLOCK_LIMIT,
    CLOCK_OUT,
    CLOCK_OUT_ENABLE,
    CLOCK_PHASE,
    CLOCK_PIN_SHIFT,
    CLOCK_REGS,
    CLOCK_RISING,
    CRC,
    CRC_CTRL,
    CRC_FOLLOW_OUT,
    CRC_POLY,
    CRC_REGS,
    CRC_THREAD_SHIFT,
    FIFO,
    FIFO_VALID,
    PROGRAM,
    PROGRAM_FLOP_WORDS,
    PROGRAM_WORDS,
    SPI_CS_N_PIN,
    SPI_INCREMENT,
    SPI_MISO_PIN,
    SPI_MOSI_PIN,
    SPI_NARROW,
    SPI_READ_TURNAROUND_BYTES,
    SPI_SCK_PIN,
    SLOT,
    SPI_WRITE,
    STATUS_ENABLED,
    STATUS_FAULT,
    STATUS_HALTED,
    STATUS_OVERRUN,
    THREAD_BASE,
    THREAD_BASE_CLOCK_SHIFT,
    THREAD_CTRL,
    THREAD_FLUSH,
    THREAD_RUN,
)

CLOCK_NS = 1e9 / CLOCK_HZ
UART_TX = 4  # uo_out, where the example program transmits

# `make BLOCKS=dead` simulates a chip whose memory blocks give nothing but unknown
# values. Programs in the first PROGRAM_FLOP_WORDS words, which are flip-flops, must
# still run; tests that need the blocks are skipped.
BLOCKS_DEAD = os.environ.get("BLOCKS") == "dead"


def program(name):
    """The words of an assembled example program (test/programs/*.hex)."""
    lines = (Path(__file__).parent / "programs" / f"{name}.hex").read_text().splitlines()
    return [int(line, 16) for line in lines if not line.startswith("#")]


class Host:
    """The host's end of the SPI link, bit-banged on the chip's pins."""

    def __init__(self, dut, half_period=4):
        self.dut = dut
        self.half_period = half_period  # clock cycles the SPI clock spends high, and low
        self.ui = 1 << SPI_CS_N_PIN

    def _set(self, pin, level):
        self.ui = (self.ui & ~(1 << pin)) | (level << pin)
        self.dut.ui_in.value = self.ui

    async def _wait(self):
        await ClockCycles(self.dut.clk, self.half_period)

    async def transfer(self, data):
        """One transaction: sends the bytes of [data], returns the bytes received."""
        received = bytearray()
        self._set(SPI_CS_N_PIN, 0)
        await self._wait()
        for byte in data:
            value = 0
            for bit in range(7, -1, -1):
                self._set(SPI_MOSI_PIN, (byte >> bit) & 1)
                await self._wait()
                level = str(self.dut.uo_out.value[SPI_MISO_PIN])
                assert level in "01", f"SPI data out is {level}"
                value = (value << 1) | int(level)
                self._set(SPI_SCK_PIN, 1)
                await self._wait()
                self._set(SPI_SCK_PIN, 0)
            received.append(value)
        await self._wait()
        self._set(SPI_CS_N_PIN, 1)
        await self._wait()
        return bytes(received)

    @staticmethod
    def _command(write, narrow, increment, addr):
        command = addr | (write and SPI_WRITE) | (narrow and SPI_NARROW)
        return (command | (increment and SPI_INCREMENT)).to_bytes(2, "big")

    async def write(self, addr, words, narrow=False, increment=False):
        size = 2 if narrow else 4
        data = b"".join(word.to_bytes(size, "big") for word in words)
        await self.transfer(self._command(True, narrow, increment, addr) + data)

    async def read(self, addr, count=1, narrow=False, increment=False):
        size = 2 if narrow else 4
        # Each word is preceded by a byte during which the chip fetches it.
        step = SPI_READ_TURNAROUND_BYTES + size
        received = await self.transfer(
            self._command(False, narrow, increment, addr) + bytes(count * step)
        )
        words = []
        for index in range(count):
            end = 2 + (index + 1) * step
            words.append(int.from_bytes(received[end - size : end], "big"))
        return words

    async def load(self, words, at=0):
        await self.write(PROGRAM + at, words, increment=True)

    async def configure_clock(self, clock, period):
        base = CLOCK_REGS * clock
        await self.write(base + CLOCK_LIMIT, [period - 1], narrow=True)
        await self.write(base + CLOCK_PHASE, [0], narrow=True)
        await self.write(base + CLOCK_CTRL, [CLOCK_ENABLE], narrow=True)

    async def start(self, thread, pc=0):
        await self.write(THREAD_CTRL + thread, [THREAD_RUN | THREAD_FLUSH | pc], narrow=True)

    async def start_keeping_fifos(self, thread, pc=0):
        await self.write(THREAD_CTRL + thread, [THREAD_RUN | pc], narrow=True)

    async def status(self, thread):
        return (await self.read(THREAD_CTRL + thread, narrow=True))[0]


def level(dut, pin):
    """An output pin as "0", "1" or "X"."""
    return str(dut.uo_out.value[pin])


async def uart_receive_byte(dut, bit_ns, pin=UART_TX):
    """Receive one 8N1 frame from the UART pin, sampling in the middle of each bit."""
    while level(dut, pin) != "0":  # wait for the start bit
        await dut.uo_out.value_change
    await Timer(bit_ns * 1.5, unit="ns", round_mode="round")
    byte = 0
    for i in range(8):
        bit = level(dut, pin)
        assert bit in "01", f"TX is {bit} during data bit {i}"
        byte |= int(bit) << i
        await Timer(bit_ns, unit="ns", round_mode="round")
    assert level(dut, pin) == "1", "missing stop bit"
    return byte


async def receive(dut, count, bit_ns, pin=UART_TX):
    # Every output is low from reset until a program sets it: wait for the idle level.
    while level(dut, pin) != "1":
        await dut.uo_out.value_change
    return bytes([await uart_receive_byte(dut, bit_ns, pin) for _ in range(count)])


async def start_chip(dut):
    cocotb.start_soon(Clock(dut.clk, CLOCK_NS, unit="ns").start())
    host = Host(dut)
    dut.ena.value = 1
    dut.ui_in.value = host.ui
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 5)
    return host


@cocotb.test()
async def test_uart_transmit(dut):
    """Load the UART transmitter over SPI, run it, and send it bytes to transmit."""
    host = await start_chip(dut)
    assert dut.uio_oe.value == 0, "no pin is driven before a program says so"

    words = program("uart_tx")
    await host.load(words)
    assert await host.read(PROGRAM, len(words), increment=True) == words

    bit_cycles = 32
    await host.configure_clock(0, bit_cycles)
    await host.start(0)

    message = b"Hi!"
    receiver = cocotb.start_soon(
        with_timeout(receive(dut, len(message), bit_cycles * CLOCK_NS), 5, "ms")
    )
    await host.write(FIFO + 0, list(message), narrow=True)
    received = await receiver
    dut._log.info("received %r", received)
    assert received == message

    status = await host.status(0)
    assert status & STATUS_ENABLED
    assert not status & (STATUS_HALTED | STATUS_FAULT | STATUS_OVERRUN)


@cocotb.test(skip=BLOCKS_DEAD)
async def test_crc_object_offsets_and_clock_pin(dut):
    """A frame with its CRC from a CRC object, on a thread with offsets; a clock's own pin."""
    host = await start_chip(dut)
    await host.load(program("uart_tx_crc"))
    # The program names pin uo4, clock c0 and CRC object 0. Thread 1 runs it one pin and
    # two clocks further on: uo5 and c2.
    thread, pin, clock = 1, UART_TX + 1, 2
    bit_cycles = 64  # the thread has one slot in eight: up to 7 instructions between bytes
    await host.configure_clock(clock, bit_cycles)
    await host.write(THREAD_BASE + thread, [1 | (clock << THREAD_BASE_CLOCK_SHIFT)], narrow=True)
    await host.write(CRC + CRC_POLY, [0xA001], narrow=True)
    await host.write(
        CRC + CRC_CTRL, [CRC_FOLLOW_OUT | (thread << CRC_THREAD_SHIFT)], narrow=True
    )
    # Clock 5 drives uo6 by itself, changing its level every 3 cycles.
    await host.configure_clock(5, 3)
    await host.write(CLOCK_OUT + 5, [CLOCK_OUT_ENABLE | (8 + UART_TX + 2)], narrow=True)
    await host.start(thread)

    frame = bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x0A])  # a Modbus request
    receiver = cocotb.start_soon(
        with_timeout(receive(dut, len(frame) + 2, bit_cycles * CLOCK_NS, pin), 10, "ms")
    )
    words = [len(frame)] + list(frame)
    await host.write(FIFO + thread, words[:4], narrow=True)
    sent = 4
    while sent < len(words):  # the FIFO holds four words
        await ClockCycles(dut.clk, bit_cycles * 10)
        await host.write(FIFO + thread, words[sent : sent + 1], narrow=True)
        sent += 1
    received = await receiver
    dut._log.info("received %s", received.hex(" "))
    assert received == frame + bytes([0xC5, 0xCD]), "the frame, then its Modbus CRC"
    assert not await host.status(thread) & (STATUS_FAULT | STATUS_OVERRUN)

    # The other CRC object was not touched.
    assert (await host.read(CRC + CRC_REGS, narrow=True))[0] == 0

    # The clock's pin: 3 cycles high, 3 cycles low.
    square = UART_TX + 2
    while level(dut, square) != "0":
        await ClockCycles(dut.clk, 1)
    while level(dut, square) != "1":
        await ClockCycles(dut.clk, 1)
    seen = ""
    for _ in range(12):
        seen += level(dut, square)
        await ClockCycles(dut.clk, 1)
    assert seen == "111000111000", f"clock 5 on its pin: {seen}"


async def count_down(dut, at):
    """A thread counts down from 5, sending each number to the host, then halts."""
    host = await start_chip(dut)
    # li x, 5 / loop: push x / djnz x, loop / halt
    loop = at + 1
    await host.load([0x10000A00, 0x78000000, 0x48000000 | (loop << 8), 0x90000000], at=at)
    await host.start(2, pc=at)
    await ClockCycles(dut.clk, 200)

    words = await host.read(FIFO + 2, count=7)
    numbers = [word & 0xFFFF for word in words if word & FIFO_VALID]
    assert numbers == [5, 4, 3, 2, 1]
    assert words[5:] == [0, 0], "an empty FIFO reads as zero"

    status = await host.status(2)
    assert status & STATUS_HALTED and not status & STATUS_FAULT


@cocotb.test()
async def test_thread_to_host(dut):
    """A program in the words that are flip-flops."""
    assert 4 <= PROGRAM_FLOP_WORDS
    await count_down(dut, at=0)


@cocotb.test(skip=BLOCKS_DEAD)
async def test_program_across_stores(dut):
    """A program whose first half is in flip-flops and whose second half is in the blocks."""
    await count_down(dut, at=PROGRAM_FLOP_WORDS - 2)


async def write_and_read_cells(dut, host, first, count):
    """Runs memory.s on thread 2: it writes [count] memory cells and reads them back."""
    await host.load(program("memory"))
    await host.write(FIFO + 2, [first, count, 100], narrow=True)
    await host.start_keeping_fifos(2)
    values = []
    for _ in range(40):
        await ClockCycles(dut.clk, 50)
        words = await host.read(FIFO + 2, count=4)
        values += [word & 0xFFFF for word in words if word & FIFO_VALID]
        if len(values) >= count:
            break
    assert values == [100 + 3 * index for index in range(count)], f"cells from {first}"
    status = await host.status(2)
    assert status & STATUS_HALTED and not status & STATUS_FAULT


@cocotb.test()
async def test_memory_cells_in_flip_flops(dut):
    """A thread writes and reads memory cells in the words that are flip-flops."""
    host = await start_chip(dut)
    # memory.s is 13 words, which is cells 0 to 25.
    assert len(program("memory")) == 13 and 16 <= PROGRAM_FLOP_WORDS
    await write_and_read_cells(dut, host, first=26, count=6)


@cocotb.test(skip=BLOCKS_DEAD)
async def test_memory_cells_in_blocks(dut):
    """A thread writes and reads memory cells in the blocks, and across the two stores."""
    host = await start_chip(dut)
    last = 2 * PROGRAM_WORDS
    await write_and_read_cells(dut, host, first=2 * PROGRAM_FLOP_WORDS - 2, count=6)
    await write_and_read_cells(dut, host, first=last - 6, count=6)
    # Both halves of a word are written separately: the host sees the two cells in one word.
    word = (await host.read(PROGRAM + PROGRAM_WORDS - 1))[0]
    assert word == (115 << 16) | 112, f"the last word is {word:#x}"


@cocotb.test(skip=BLOCKS_DEAD)
async def test_program_memory(dut):
    """Words written all over the program memory read back, each from its own address."""
    host = await start_chip(dut)
    # Every address bit set alone, within the flip-flops and within the blocks.
    flops = [0, 1, 2, 4, 8, PROGRAM_FLOP_WORDS - 1]
    first = PROGRAM_FLOP_WORDS
    blocks = [first, first + 1, first + 2, first + 4, first + 8, 32, 64, 128, PROGRAM_WORDS - 1]

    def word(address):  # different at every address, in both halves of the word
        return (0x9E3779B1 * (address + 1)) & 0xFFFFFFFF

    for address in flops + blocks:
        await host.write(PROGRAM + address, [word(address)])
    for address in flops + blocks:
        assert (await host.read(PROGRAM + address))[0] == word(address), f"word {address}"
    # The memory repeats.
    assert (await host.read(PROGRAM + PROGRAM_WORDS + first))[0] == word(first)


class UsbWires:
    """The two wires of a low-speed USB port, on the chip's pins uio[0] (D+) and uio[1]
    (D-). Whoever drives them sets their levels: the chip, or the PC that this test
    plays, or neither, and then the lines rest at J."""

    LEVELS = {"J": 0b10, "K": 0b01, "0": 0b00}
    BIT_NS = 1e9 / 1.5e6

    def __init__(self, dut):
        self.dut = dut
        self.pc = None  # what the PC drives now: "J", "K", "0" or nothing
        self.chip = []  # what the chip drove in each clock cycle
        cocotb.start_soon(self._run())

    async def _run(self):
        states = {"10": "J", "01": "K", "00": "0"}
        while True:
            await FallingEdge(self.dut.clk)
            drives = str(self.dut.uio_oe.value)[-2:]
            assert drives in ("00", "11"), f"the chip drives one line of two: {drives}"
            chip = states[str(self.dut.uio_out.value)[-2:]] if drives == "11" else None
            assert chip is None or self.pc is None, "the chip and the PC both drive"
            self.chip.append(chip)
            self.dut.uio_in.value = self.LEVELS[chip or self.pc or "J"]

    async def idle(self, bits):
        await Timer(bits * self.BIT_NS, unit="ns", round_mode="round")

    async def send(self, packet):
        """The PC sends a packet, then leaves the lines alone for two bit times."""
        for state in packet:
            self.pc = state
            await self.idle(1)
        self.pc = None
        await self.idle(2)

    async def answer(self):
        """What the chip sends next, a character for each of its bit times: nothing if
        it has not begun within the 18 bit times a PC waits."""
        for _ in range(18 * usb.BIT_CYCLES):
            if self.chip[-1] is not None:
                break
            await ClockCycles(self.dut.clk, 1)
        else:
            return ""
        first = len(self.chip) - 1
        while self.chip[-1] is not None:
            await ClockCycles(self.dut.clk, 1)
        driven = self.chip[first:-1]
        assert len(driven) % usb.BIT_CYCLES == 0, f"it drove the lines for {len(driven)} cycles"
        bits = [driven[i : i + usb.BIT_CYCLES] for i in range(0, len(driven), usb.BIT_CYCLES)]
        assert all(len(set(bit)) == 1 for bit in bits), "the lines changed inside a bit time"
        await self.idle(2)
        return "".join(bit[0] for bit in bits)


def cells_as_words(cells):
    """Memory cells, two to a program word, the first in the low half."""
    cells = list(cells) + [0] * (len(cells) % 2)
    return [cells[i] | (cells[i + 1] << 16) for i in range(0, len(cells), 2)]


@cocotb.test(skip=BLOCKS_DEAD)
async def test_usb_device(dut):
    """A low-speed USB device (usb_device.s): the PC asks for the device descriptor and
    gets it. The test plays the PC on the two wires and the microcontroller on the SPI
    link. The packets come from the OCaml tests' own description of USB.

    This is one exchange, to show the chip as built doing it through its pins. What can
    go wrong on a bus, and the timing a device must accept, are tested on the same
    hardware description in hw/test/test_usb_hw.ml and hw/spec_test/test_usb.ml, which
    simulate a hundred times faster."""
    host = await start_chip(dut)
    wires = UsbWires(dut)
    await host.load(program("usb_device"))
    for addr, value in usb.SET_UP:
        await host.write(addr, [value], narrow=True)
    await wires.idle(8)

    async def event(thread):
        """The next word from a thread, waiting for it."""
        while True:
            word = (await host.read(FIFO + thread))[0]
            if word & FIFO_VALID:
                return word & 0xFFFF

    # The request: a SETUP token, then its eight bytes. The chip checks the address and
    # the CRC and answers ACK by itself.
    await wires.send(usb.SETUP)
    await wires.send(usb.REQUEST)
    assert await wires.answer() == usb.ACK
    # Until the microcontroller has dealt with the request, the chip answers "not yet".
    await wires.send(usb.IN)
    assert await wires.answer() == usb.NAK

    # The microcontroller is told, and finds the request in the memory cells.
    assert [await event(usb.BUS_THREAD)] == usb.REQUEST_EVENT
    words = await host.read(PROGRAM + usb.BUF // 2, count=2, increment=True)
    request = [(word >> shift) & 0xFF for word in words for shift in (0, 8, 16, 24)]
    assert request == usb.REQUEST_BYTES, f"the request arrived as {bytes(request).hex(' ')}"
    # It writes the answer, has the crc thread add the CRC, and lets the packet go.
    await host.write(PROGRAM + usb.EP0 // 2, cells_as_words(usb.ANSWER_CELLS), increment=True)
    await host.write(FIFO + usb.CRC_THREAD, [usb.EP0])
    await event(usb.CRC_THREAD)
    await host.write(PROGRAM + usb.EP0 // 2, cells_as_words([1, usb.ANSWER_CELLS[1]]))
    await host.write(PROGRAM + usb.STAT // 2, [0])

    # The PC asks again and gets the answer, CRC and all, and acknowledges it.
    await wires.send(usb.IN)
    assert await wires.answer() == usb.ANSWER
    await wires.send(usb.ACK)
    # The microcontroller is told that the packet arrived.
    assert await event(usb.BUS_THREAD) == usb.EP0

    for thread in (usb.BUS_THREAD, usb.CRC_THREAD, usb.WATCH_THREAD):
        status = await host.status(thread)
        assert status & STATUS_ENABLED
        assert not status & (STATUS_OVERRUN | STATUS_FAULT | STATUS_HALTED), hex(status)
    dut._log.info("the device descriptor: %s", bytes(usb.ANSWER_BYTES).hex(" "))


class SpiMaster:
    """An SPI master on the bidirectional pins, for the chip as an SPI device (mode 0).

    The pins are those of hw/programs/spi_memory.s."""

    CS, SCK, MOSI, MISO = 4, 5, 6, 7

    def __init__(self, dut, half_period=25):
        self.dut = dut
        self.half_period = half_period
        self.pins = 1 << self.CS
        dut.uio_in.value = self.pins

    def _set(self, pin, level):
        self.pins = (self.pins & ~(1 << pin)) | (level << pin)
        self.dut.uio_in.value = self.pins

    async def _wait(self, cycles=None):
        await ClockCycles(self.dut.clk, cycles or self.half_period)

    def miso(self):
        """The level of MISO, or None if the chip is not driving it."""
        if str(self.dut.uio_oe.value[self.MISO]) != "1":
            return None
        return int(str(self.dut.uio_out.value[self.MISO]))

    async def transfer(self, data, receive=0, give_up_after_bits=None):
        """Sends [data], then clocks [receive] bytes out of the chip and returns them."""
        self._set(self.CS, 0)
        await self._wait()
        received = []
        bits = 0
        for index, byte in enumerate(list(data) + [0] * receive):
            value = 0
            for bit in range(7, -1, -1):
                if bits == give_up_after_bits:
                    break
                bits += 1
                self._set(self.MOSI, (byte >> bit) & 1)
                await self._wait()
                level = self.miso()
                if index >= len(data):
                    assert level is not None, "the chip is not driving MISO"
                    value = (value << 1) | level
                self._set(self.SCK, 1)
                await self._wait()
                self._set(self.SCK, 0)
            if index >= len(data):
                received.append(value)
        await self._wait()
        self._set(self.CS, 1)
        await self._wait(4 * self.half_period)
        assert self.miso() is None, "the chip still drives MISO when it is not selected"
        return bytes(received)


@cocotb.test(skip=BLOCKS_DEAD)
async def test_spi_memory(dut):
    """The chip as an SPI memory: one thread starts and stops another (start, stop)."""
    host = await start_chip(dut)
    master = SpiMaster(dut)
    await host.load(program("spi_memory"))
    both_edges = CLOCK_ENABLE | CLOCK_COUNTS_EDGES | CLOCK_RISING | CLOCK_FALLING
    for clock, pin in ((0, SpiMaster.SCK), (1, SpiMaster.CS)):
        base = CLOCK_REGS * clock
        await host.write(base + CLOCK_LIMIT, [0], narrow=True)
        await host.write(base + CLOCK_CTRL, [both_edges | (pin << CLOCK_PIN_SHIFT)], narrow=True)
    # The thread that talks gets every second slot, the one that watches chip select the
    # others.
    await host.write(SLOT, [(slot + 1) % 2 for slot in range(16)], narrow=True, increment=True)
    await host.start(0)
    await ClockCycles(dut.clk, 40)

    await master.transfer([0x06])  # WREN
    assert await master.transfer([0x05], receive=1) == bytes([0x02])  # RDSR: writing allowed
    await master.transfer([0x02, 0x7E, 0xC3, 0x5A, 0x99])  # WRITE at 126: goes round to 0
    assert await master.transfer([0x05], receive=1) == bytes([0x00])
    # A read the master gives up in the middle of the address, then a whole one. Only
    # cells that were written are read: the memory is not cleared, and in this
    # simulation a cell nobody wrote is unknown.
    await master.transfer([0x03, 0x7E], give_up_after_bits=11)
    assert await master.transfer([0x03, 0x7E], receive=3) == bytes([0xC3, 0x5A, 0x99])
    # Without WREN nothing is written.
    await master.transfer([0x02, 0x7E, 0x11])
    assert await master.transfer([0x03, 0x7E], receive=1) == bytes([0xC3])

    for thread in (0, 1):
        status = await host.status(thread)
        assert not status & (STATUS_OVERRUN | STATUS_FAULT), f"thread {thread}: {status:#x}"


async def pads(dut):
    """The bidirectional pins as their own pads show them: a pin that the chip drives
    reads as what it drives, and one that it does not reads high."""
    while True:
        await FallingEdge(dut.clk)
        out, drives = str(dut.uio_out.value), str(dut.uio_oe.value)
        levels = ["1" if drive != "1" else level for level, drive in zip(out, drives)]
        assert all(level in "01" for level in levels), f"the chip drives {out} on {drives}"
        dut.uio_in.value = int("".join(levels), 2)


@cocotb.test(skip=BLOCKS_DEAD)
async def test_selftest(dut):
    """The chip tests itself: arithmetic, memory, pins, clocks, a CRC object, a second thread."""
    host = await start_chip(dut)
    cocotb.start_soon(pads(dut))
    await host.load(program("selftest"))
    await host.start(0)
    await ClockCycles(dut.clk, 4000)  # the program takes about 3500 cycles

    words = await host.read(FIFO, count=4)
    result = [word & 0xFFFF for word in words if word & FIFO_VALID]
    assert result == [0], f"check that failed, what it got, what it wanted: {result}"
    for thread in (0, 1):
        status = await host.status(thread)
        assert status & STATUS_HALTED, f"thread {thread} has not finished: {status:#x}"
        assert not status & (STATUS_FAULT | STATUS_OVERRUN), f"thread {thread}: {status:#x}"
    assert dut.uio_oe.value == 0, "the pins are let go at the end"
    # The demo board's display, less segment d, which is the host's MISO: a P.
    assert int(dut.uo_out.value) & 0xF7 == 0x73, f"the display: {dut.uo_out.value}"

