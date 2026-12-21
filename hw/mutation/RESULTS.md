# Mutation testing results

`mutate.py` plants one small bug at a time in the hardware sources and runs the tests. A
planted bug that no test notices ("survives") is either a hole in the tests or a change
that makes no difference to what the hardware does.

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
