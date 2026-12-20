# SPDX-License-Identifier: Apache-2.0
"""Chip-level test: runs against the generated Verilog (RTL) and the gate-level netlist."""

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, Timer, with_timeout

CLOCK_HZ = 50_000_000
BAUD = 115_200
BIT_NS = 1e9 / BAUD
UART_TX_BIT = 4  # uo_out[4], the demo board's UART pin

EXPECTED = b"Hello, Tiny Tapeout!\r\n"


def tx_level(dut):
    """The UART TX pin as "0", "1" or "X"."""
    return str(dut.uo_out.value[UART_TX_BIT])


async def uart_receive_byte(dut):
    """Receive one 8N1 frame from the TX pin, sampling in the middle of each bit."""
    while tx_level(dut) != "0":  # wait for the start bit
        await dut.uo_out.value_change
    await Timer(BIT_NS * 1.5, unit="ns", round_mode="round")
    byte = 0
    for i in range(8):
        level = tx_level(dut)
        assert level in "01", f"TX is {level} during data bit {i}"
        byte |= int(level) << i
        await Timer(BIT_NS, unit="ns", round_mode="round")
    assert tx_level(dut) == "1", "missing stop bit"
    return byte


async def reset(dut):
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 10)
    dut.rst_n.value = 1


@cocotb.test()
async def test_greeting(dut):
    """After reset the chip prints the greeting over UART, then repeats it."""
    cocotb.start_soon(Clock(dut.clk, 1e9 / CLOCK_HZ, unit="ns").start())
    await reset(dut)

    assert tx_level(dut) == "1", "TX must idle high after reset"

    # Two full copies, to check the message restarts cleanly.
    received = bytearray()
    for _ in range(2 * len(EXPECTED)):
        received.append(await with_timeout(uart_receive_byte(dut), 50, "ms"))
    dut._log.info("received %r", bytes(received))
    assert bytes(received) == EXPECTED * 2

    # Nothing else is driven yet.
    assert dut.uio_oe.value == 0
    assert dut.uo_out.value.to_unsigned() & ~(1 << UART_TX_BIT) == 0
