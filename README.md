![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/hardcaml/badge.svg)

# Protocol emulator

A reprogrammable chip for speaking serial protocols, designed in
[Hardcaml](https://github.com/janestreet/hardcaml) for Jane Street's
[protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)
and fabricated through [Tiny Tapeout](https://tinytapeout.com) on IHP's 130 nm CMOS5L process.

**Status:** early. The machine exists as hardware and runs its first protocol programs: eight
threads sharing one processor, eight programmable clock objects, pin changes that land on exact
clock cycles, and an SPI link to a host. It is tested cycle by cycle against a reference model.
Still to come: the program memory macro (a 64-word stand-in is used for now), faster
bit-level hardware for multi-megabit protocols, more protocols, and the documentation.

- [Project datasheet](docs/info.md)

## Layout

| Path | What it is |
| --- | --- |
| `hw/spec/` | The definition of the machine, in plain OCaml: instruction set (`isa.ml`), configuration registers (`cfg.ml`), host registers (`host.ml`), SPI protocol (`spi.ml`), assembler (`asm.ml`) and a cycle-accurate reference model (`model.ml`). |
| `hw/spec_test/` | Tests of the above. |
| `hw/programs/` | Protocol programs in assembly: UART, SPI master, I2C master, WS2812 LEDs. Each names its pins and clocks with `.def`; the assembler's `-def` option overrides them, so that several programs run side by side on different pins and clocks. |
| `hw/src/` | The hardware, written in Hardcaml (OCaml). |
| `hw/test/` | Tests that run the hardware and the reference model side by side and compare every register after every clock cycle. `test_together.ml` runs five of the programs at once: LEDs, UART both ways, SPI and I2C, each against a model of its device. |
| `hw/mutation/` | Mutation testing: plants small bugs in the hardware and reports those no test notices. |
| `hw/bin/` | Commands: the Verilog generator and the assembler. |
| `src/project.v` | Verilog generated from `hw/`. This is what gets manufactured. Do not edit it by hand. |
| `src/config.json` | Settings for the Tiny Tapeout layout flow (LibreLane). |
| `test/` | Chip-level tests: cocotb plays the host over SPI against the Verilog, before and after layout. `test/programs/` holds the assembled example programs and `test/registers.py` the register addresses, both generated. |
| `info.yaml`, `docs/info.md` | Tiny Tapeout project description and datasheet. |

## Building and testing

```sh
make generated  # regenerate src/project.v, test/programs/*.hex and test/registers.py from hw/
make test-hw    # OCaml tests: instruction set, reference model, hardware against the model
make test-rtl   # chip-level cocotb tests on the generated Verilog
make layout     # lay the chip out on this machine (needs nix; see tools/harden.sh)

hw/_build/default/bin/asm.exe -listing hw/programs/uart_tx.s   # the assembler
```

Pushing to GitHub runs the same tests, and the Tiny Tapeout `gds` workflow builds the layout,
runs the manufacturing prechecks and repeats the chip-level tests on the gate-level netlist. That
takes about an hour, most of it one design-rule check; `make layout` skips that check and gives
area and timing in minutes.

### Tools

- OCaml 5.4.1 with Jane Street's preview packages (Hardcaml `v0.18~preview.133.03+642`):

  ```sh
  opam switch create hw ocaml-base-compiler.5.4.1
  opam repo add janestreet "git+https://github.com/janestreet/opam-repository.git#87ecbc30f3d92fc813c83c76a8f0155f83e8e8c3"
  opam install dune hardcaml ppx_hardcaml hardcaml_waveterm core core_unix ppx_jane jane_rope
  ```

- Icarus Verilog, and the Python packages in `test/requirements.txt` (cocotb).
