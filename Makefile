# Common tasks. Needs the OCaml and Python tools described in README.md.

HW        := hw

# Use dune from PATH if it is there, otherwise from the opam switch named "hw".
ifeq ($(shell command -v dune),)
DUNE      := OPAMROOTISOK=1 opam exec --switch=hw -- dune
else
DUNE      := dune
endif
GENERATE  := $(HW)/_build/default/bin/generate.exe
VERILOG   := src/project.v

.PHONY: all verilog check-verilog test test-hw test-rtl clean

all: verilog test

$(GENERATE): FORCE
	$(DUNE) build --root $(HW) bin/generate.exe

# Regenerate the Verilog that the Tiny Tapeout flow turns into a layout.
verilog: $(GENERATE)
	$(GENERATE) > $(VERILOG)

# Fail if the committed Verilog is out of date with the Hardcaml sources.
check-verilog: $(GENERATE)
	$(GENERATE) | diff -u $(VERILOG) -

test: test-hw test-rtl

# Hardcaml tests: cycle-accurate simulation in OCaml.
test-hw:
	$(DUNE) build --root $(HW) @runtest

# Chip-level tests: cocotb drives the generated Verilog in Icarus Verilog.
# (Tiny Tapeout's test/Makefile finds its files through $PWD, hence `cd` rather than -C.)
test-rtl:
	cd test && $(MAKE) -B
	cd test && python3 -m cocotb_tools.check_results results.xml

clean:
	$(DUNE) clean --root $(HW)
	cd test && $(MAKE) clean

FORCE:
