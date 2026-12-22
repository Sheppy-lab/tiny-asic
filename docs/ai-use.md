# Use of AI, and credits

## Use of AI

This project was made by one person working with an AI coding assistant: Claude, from
Anthropic, through Claude Code. The assistant wrote almost all of the text in this
repository. This page says who did what, so that a reader can judge the work for what
it is.

**The author** chose the goal and made the decisions:

- to enter the contest, on Tiny Tapeout, in Hardcaml, coming from a computer science
  degree with no earlier hardware description experience;
- that time should be a first-class thing in the machine. The author's suggestion that
  operations could each run for a stated number of cycles of a chosen clock became the
  duration field on every instruction and the clock objects;
- at each step, between alternatives the assistant laid out with their costs: clock
  objects with durations and not a divider for each thread; program memory in two
  memory blocks with the first words in flip-flops as well; clocking the blocks on the
  falling edge; low-speed USB as the goal that sets the chip's limits; which additions
  were worth their area;
- that the design should be attacked: the author proposed having several AI agents
  look for protocols the chip could not do, and the defects and gaps that survey found
  were fixed or are listed as limits.

**The assistant** proposed architectures and explained their trade-offs, and wrote the
reference model, the Hardcaml circuit, the assembler, the tests, the example programs,
the layout settings and these documents. It ran the simulations and the layout tools
and read their reports. Every commit it made is marked with a `Co-Authored-By` line.

**Why the result can be trusted anyway.** Code from an assistant can be wrong in ways
that read well, so the project leans on checks that do not depend on anyone's reading:

- the hardware is compared with an independent model on every register in every
  cycle, on random programs, with a count of which cases the random tests reach;
- each protocol is tested against a model of the other side written from the
  protocol's specification, not from the program;
- checksums are checked against published values;
- bugs are planted in the hardware on purpose to see whether the tests notice;
- the layout is checked by Tiny Tapeout's own tools on GitHub.

[verification.md](verification.md) has the details, including the defects these checks
found in the assistant's own work, and what remains unchecked. Nothing has run on real
hardware yet.

## Credits

| What | From | Licence |
| --- | --- | --- |
| Repository layout, `test/tb.v`, GitHub workflows | Tiny Tapeout's project template | Apache-2.0 |
| `librelane_plugin_sram_pdn.py`, `odb_stripes.py`, `src/pdn_cfg.tcl`, `src/sram_bb.v` | Tiny Tapeout's example of using IHP's memory block, itself based on Ken Pettit's [PRISM](https://github.com/kdp1965/ihp-um-janestreet-prism) | Apache-2.0 |
| `test/sram_model/RM_IHPSG13_*.v` | IHP-Open-PDK, unmodified; used for simulation only | Apache-2.0 |
| Hardcaml | Jane Street | MIT |
| Layout | LibreLane, OpenROAD, Yosys and the IHP SG13CMOS5L open PDK | |

The idea of small programs that move bits with exact timing, with a delay on each
instruction, is that of the RP2040 microcontroller's programmable I/O.
[architecture.md](architecture.md) says where this design goes a different way.
