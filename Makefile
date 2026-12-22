# Common tasks. Needs the OCaml and Python tools described in README.md.

HW        := hw

# Use dune from PATH if it is there, otherwise from the opam switch named "hw".
ifeq ($(shell command -v dune),)
DUNE      := OPAMROOTISOK=1 opam exec --switch=hw -- dune
else
DUNE      := dune
endif
GENERATE  := $(HW)/_build/default/bin/generate.exe
ASM       := $(HW)/_build/default/bin/asm.exe
REGMAP    := $(HW)/_build/default/bin/regmap.exe
USBVEC    := $(HW)/_build/default/bin/usb_vectors.exe
VERILOG   := src/project.v
PROGRAMS  := $(wildcard $(HW)/programs/*.s)
HEX       := $(patsubst $(HW)/programs/%.s,test/programs/%.hex,$(PROGRAMS))
REGISTERS := test/registers.py
USB       := test/usb_vectors.py

.PHONY: all generated verilog programs registers usb-vectors
.PHONY: check-generated check-verilog check-programs check-registers check-usb-vectors
.PHONY: test test-hw test-rtl test-rtl-dead-blocks layout clean

all: generated test

$(GENERATE) $(ASM) $(REGMAP) $(USBVEC): FORCE
	$(DUNE) build --root $(HW) bin/generate.exe bin/asm.exe bin/regmap.exe bin/usb_vectors.exe

# Files generated from the sources in hw/ and committed, because the Tiny Tapeout flow and
# the chip-level tests run without OCaml.
generated: verilog programs registers usb-vectors

# The Verilog that the Tiny Tapeout flow turns into a layout.
verilog: $(GENERATE)
	$(GENERATE) > $(VERILOG)

# The example programs, assembled, for the chip-level tests to load.
programs: $(HEX)

test/programs/%.hex: $(HW)/programs/%.s $(ASM)
	@mkdir -p test/programs
	$(ASM) $< > $@

# The chip's registers and pins, for the chip-level tests.
registers: $(REGMAP)
	$(REGMAP) > $(REGISTERS)

# Packets and settings for the chip-level test of the USB device.
usb-vectors: $(USBVEC)
	$(USBVEC) $(HW)/programs/usb_device.s > $(USB)

# Fail if the committed generated files are out of date with the sources.
check-generated: check-verilog check-programs check-registers check-usb-vectors

check-verilog: $(GENERATE)
	$(GENERATE) | diff -u $(VERILOG) -

check-programs: $(ASM)
	@for s in $(PROGRAMS); do \
	  $(ASM) $$s | diff -u test/programs/$$(basename $$s .s).hex - || exit 1; \
	done

check-registers: $(REGMAP)
	$(REGMAP) | diff -u $(REGISTERS) -

check-usb-vectors: $(USBVEC)
	$(USBVEC) $(HW)/programs/usb_device.s | diff -u $(USB) -

test: test-hw test-rtl test-rtl-dead-blocks

# Hardcaml tests: cycle-accurate simulation in OCaml.
test-hw:
	$(DUNE) build --root $(HW) @runtest

# Chip-level tests: cocotb drives the generated Verilog in Icarus Verilog.
# (Tiny Tapeout's test/Makefile finds its files through $PWD, hence `cd` rather than -C.)
test-rtl:
	cd test && $(MAKE) -B
	cd test && python3 -m cocotb_tools.check_results results.xml

# The same, on a chip whose memory blocks do not work: programs in the flip-flop words of
# the program memory must still run.
test-rtl-dead-blocks:
	cd test && $(MAKE) -B BLOCKS=dead
	cd test && python3 -m cocotb_tools.check_results results.xml

# Lay out the chip on this machine, as the gds workflow does in CI (see tools/harden.sh).
layout:
	tools/harden.sh

clean:
	$(DUNE) clean --root $(HW)
	cd test && $(MAKE) clean

FORCE:
