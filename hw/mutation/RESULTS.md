# Mutation testing results

`mutate.py` plants one small bug at a time in the hardware sources and runs the tests. A
planted bug that no test notices ("survives") is either a hole in the tests or a change
that makes no difference to what the hardware does.

## Run of 2026-12-22, on the final hardware (commit 624e1fa), with the tests of commit 1bdcc37

521 planted bugs in `clock_unit`, `crc_unit`, `word_fifo`, `thread_unit`, `execute`,
`engine`, `machine`, `spi_host` and `tt_top`. 16 did not compile. Of the 505 that did,
the OCaml tests caught 496.

| File | Caught | Survived | Did not compile |
|---|---|---|---|
| `clock_unit.ml` | 32 | 0 | 0 |
| `crc_unit.ml` | 14 | 0 | 0 |
| `word_fifo.ml` | 15 | 0 | 0 |
| `thread_unit.ml` | 41 | 0 | 0 |
| `execute.ml` | 210 | 0 | 10 |
| `engine.ml` | 158 | 0 | 2 |
| `machine.ml` | 4 | 4 | 0 |
| `spi_host.ml` | 22 | 2 | 3 |
| `tt_top.ml` | 0 | 3 | 1 |

The nine survivors:

- `machine.ml`, four: the memory blocks' enable pin tied low, their read enable no longer
  the opposite of write, their delay pin tied low, and their clock no longer inverted.
  `tt_top.ml`, three: the reset's polarity, and the two ends of the two flip-flops that
  release the reset. **Out of the OCaml tests' reach, and caught one level up.** The
  OCaml simulation stands in its own description for the memory blocks and resets the
  registers directly, so it never sees these wires. The chip-level tests do, with IHP's
  model of the block and a reset pin. Each of the seven was planted by hand, the Verilog
  generated again and a chip-level test run on it: `test_memory_cells_in_blocks` fails
  for three of the block's four, IHP's model itself stops the simulation for the delay
  pin, and `test_uart_transmit` fails for all three in the reset.
- `spi_host.ml`, two: the value the input synchronisers take on reset. **No difference
  in behaviour**, as in the first run below.

So every planted bug is either caught by a test or makes no difference.

## Run of 2026-12-20, on commit e23418d

371 planted bugs in `clock_unit`, `word_fifo`, `thread_unit`, `execute`, `engine`,
`spi_host` and `tt_top`. 15 did not compile. Of the 356 that did, the tests caught 352.

| File | Caught | Survived | Did not compile |
|---|---|---|---|
| `clock_unit.ml` | 26 | 0 | 0 |
| `word_fifo.ml` | 15 | 0 | 0 |
| `thread_unit.ml` | 30 | 0 | 0 |
| `execute.ml` | 176 | 2 | 10 |
| `engine.ml` | 86 | 0 | 1 |
| `spi_host.ml` | 18 | 2 | 3 |
| `tt_top.ml` | 1 | 0 | 1 |

The four survivors:

- `execute.ml`: accepting the first undefined ALU function code as valid, and the same
  for the first undefined branch condition. **A hole in the tests**: the random programs
  only contained instructions the assembler can produce. Closed by `test_decode.ml`, which
  runs every opcode with every function code through hardware and model, and by adding
  words that are no instruction to the random programs. Both planted bugs are caught now.
- `spi_host.ml`: the value the input synchronisers take on reset, for chip select and for
  clock and data. **No difference in behaviour**: for the two cycles in which the reset
  value is visible, the other synchroniser's reset value keeps the link from seeing a
  clock edge, and when chip select then reads as inactive the link returns to the same
  state. The values are kept as they are because idle levels are the natural choice.
