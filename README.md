![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/hardcaml/badge.svg)

# Protocol emulator

A reprogrammable chip for speaking serial protocols, designed in
[Hardcaml](https://github.com/janestreet/hardcaml) for Jane Street's
[protocol emulator ASIC competition](https://blog.janestreet.com/protocol-emulator-asic-competition/)
and fabricated through [Tiny Tapeout](https://tinytapeout.com) on IHP's 130 nm CMOS5L process.

**Status:** pipeline test. The design currently prints a greeting over UART, to prove the path
from Hardcaml to a manufacturable layout. The real architecture comes next.

- [Project datasheet](docs/info.md)

## Layout

| Path | What it is |
| --- | --- |
| `hw/` | The hardware, written in Hardcaml (OCaml), with its simulation tests. |
| `src/project.v` | Verilog generated from `hw/`. This is what gets manufactured. Do not edit it by hand. |
| `src/config.json` | Settings for the Tiny Tapeout layout flow (LibreLane). |
| `test/` | Chip-level tests: cocotb drives the Verilog, before and after layout. |
| `info.yaml`, `docs/info.md` | Tiny Tapeout project description and datasheet. |

## Building and testing

```sh
make verilog   # regenerate src/project.v from the Hardcaml sources
make test-hw   # Hardcaml tests (cycle-accurate simulation in OCaml)
make test-rtl  # chip-level cocotb tests on the generated Verilog
```

Pushing to GitHub runs the same tests, and the Tiny Tapeout `gds` workflow builds the layout,
runs the manufacturing prechecks and repeats the chip-level tests on the gate-level netlist.

### Tools

- OCaml 5.4.1 with Jane Street's preview packages (Hardcaml `v0.18~preview.133.03+642`):

  ```sh
  opam switch create hw ocaml-base-compiler.5.4.1
  opam repo add janestreet "git+https://github.com/janestreet/opam-repository.git#87ecbc30f3d92fc813c83c76a8f0155f83e8e8c3"
  opam install dune hardcaml ppx_hardcaml hardcaml_waveterm core ppx_jane jane_rope
  ```

- Icarus Verilog, and the Python packages in `test/requirements.txt` (cocotb).
