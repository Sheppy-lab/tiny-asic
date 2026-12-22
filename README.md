![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/hardcaml/badge.svg)

# Protocol emulator

A reprogrammable chip for speaking serial protocols, designed in
[Hardcaml](https://github.com/janestreet/hardcaml) for Jane Street's
[protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)
and fabricated through [Tiny Tapeout](https://tinytapeout.com) on IHP's 130 nm CMOS5L process.

**Status:** the machine is complete enough to speak real protocols. Eight threads share one
processor; eight programmable clock objects give them their time; pin changes land on exact clock
cycles; two CRC objects, 512 memory cells and an SPI link to a host do the rest. Programs live in a
memory of 256 instructions, held in two of IHP's memory blocks; the first 16 are kept in flip-flops
as well, so that a small program runs even if the blocks do not work on the real chip. The hardware
is tested cycle by cycle against a reference model.

Twenty-three example programs run on it, each tested against a model of what is on the other end
of the wires: UART (one that finds the sender's speed by itself), SPI and I2C from both sides
(as a master, and as a memory chip that a master reads and writes), a UART to SPI bridge, 1-Wire
from both sides (as a master, and as a temperature sensor that answers within three clock
cycles), a PS/2 keyboard that the PC can stop and command, addressable LEDs, a picture on a VGA
monitor, a low-speed USB device that a simulated PC finds and uses as a keyboard (and so
does a USB host core by another author, in simulation), a CAN node
that receives, acknowledges and sends frames and gives way to a frame that goes first, a
dimmable lamp on a DALI lighting bus, an infrared remote control and its receiver, a logic
analyser with a trigger, a tune on a loudspeaker, and a self-test that the chip runs on itself.

- [Project datasheet](docs/info.md)
- [Architecture](docs/architecture.md): how the hardware keeps exact time for eight threads on one processor, and why it is shaped this way
- [Verification](docs/verification.md): what is checked, how, what the checks found, and what they do not cover
- [Reference](docs/reference.md): time, instructions, assembler, clock and CRC objects, registers, the SPI link
- [Example programs](docs/examples.md)
- [The USB device](docs/usb.md)

## Layout

| Path | What it is |
| --- | --- |
| `hw/spec/` | The definition of the machine, in plain OCaml: instruction set (`isa.ml`), configuration registers (`cfg.ml`), host registers (`host.ml`), SPI protocol (`spi.ml`), assembler (`asm.ml`) and a cycle-accurate reference model (`model.ml`). |
| `hw/spec_test/` | Tests of the above. |
| `hw/programs/` | Protocol programs in assembly; see [docs/examples.md](docs/examples.md). Each names its pins and clocks with `.def`; the assembler's `-def` option overrides them, and each thread has an offset for its pins and clocks, so that several programs, or several copies of one, run side by side. |
| `hw/src/` | The hardware, written in Hardcaml (OCaml). |
| `hw/test/` | Tests that run the hardware and the reference model side by side and compare every register after every clock cycle. `test_together.ml` runs five of the programs at once: LEDs, UART both ways, SPI and I2C, each against a model of its device. |
| `hw/mutation/` | Mutation testing: plants small bugs in the hardware and reports those no test notices. |
| `hw/cosim/` | The USB device against a USB host that somebody else wrote, built from its sources with Verilator; see [docs/usb.md](docs/usb.md#against-a-host-that-somebody-else-wrote). |
| `hw/bin/` | Commands: the Verilog generator, the assembler, and the generators of the files the chip-level tests read. |
| `src/project.v` | Verilog generated from `hw/`. This is what gets manufactured. Do not edit it by hand. |
| `src/sram_bb.v` | Declares IHP's memory block, which `project.v` uses twice. Its layout comes from the PDK. |
| `src/config.json` | Settings for the Tiny Tapeout layout flow (LibreLane). |
| `librelane_plugin_sram_pdn.py`, `odb_stripes.py`, `src/pdn_cfg.tcl` | The layout step that connects the memory blocks to power, from [Tiny Tapeout's example](https://github.com/TinyTapeout/ttihp-cmos5l-sram-example) of this block. |
| `test/` | Chip-level tests: cocotb plays the host over SPI against the Verilog, before and after layout. `test/programs/` holds the assembled example programs, `test/registers.py` the register addresses and `test/usb_vectors.py` the packets of the USB test, all generated. `test/sram_model/` holds IHP's simulation model of the memory block, and a stand-in for a block that does not work. |
| `info.yaml`, `docs/info.md` | Tiny Tapeout project description and datasheet. |

## Building and testing

```sh
make generated  # regenerate src/project.v and the files in test/ that come from hw/
make test-hw    # OCaml tests: instruction set, reference model, hardware against the model
make test-rtl   # chip-level cocotb tests on the generated Verilog
make test-rtl-dead-blocks   # the same with the memory blocks giving nothing: small programs still run
make layout     # lay the chip out on this machine (needs nix; see tools/harden.sh)

hw/_build/default/bin/asm.exe -listing hw/programs/uart_tx.s   # the assembler
```

Pushing to GitHub runs the same tests, and the Tiny Tapeout `gds` workflow builds the layout,
runs the manufacturing prechecks and repeats the chip-level tests on the gate-level netlist. That
takes several hours on GitHub's two-core machines, most of it routing the wires; `make layout`
does the layout part on this machine.

### Tools

- OCaml 5.4.1 with Jane Street's preview packages (Hardcaml `v0.18~preview.133.03+642`):

  ```sh
  opam switch create hw ocaml-base-compiler.5.4.1
  opam repo add janestreet "git+https://github.com/janestreet/opam-repository.git#87ecbc30f3d92fc813c83c76a8f0155f83e8e8c3"
  opam install dune hardcaml ppx_hardcaml hardcaml_waveterm core core_unix ppx_jane jane_rope
  ```

- Icarus Verilog, and the Python packages in `test/requirements.txt` (cocotb).
