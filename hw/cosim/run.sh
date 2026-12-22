#!/bin/sh
# The USB device against a USB host that somebody else wrote: builds that host from a
# checkout of https://github.com/nand2mario/usb_hid_host (Apache-2.0; tried at commit
# 37fa8f2) and runs usb_cosim.exe against it in several settings.
#   run.sh CHECKOUT [OUT_DIR]
# Needs Verilator 5, a C++ compiler and this project's OCaml tools (dune) on the PATH.
# Prints each setting's log (the first and the sixth with everything that went over the
# wires), then one line for each, and fails if any setting fails.
#
# Two settings also write down what the chip got in every cycle. To give the same to the
# hardware, next to the model (a little over twenty minutes for each):
#   _build/default/cosim/replay.exe OUT_DIR/chip_50_mhz.inputs
#   _build/default/cosim/replay.exe OUT_DIR/minimal_engine.inputs
set -eu
here=$(cd "$(dirname "$0")" && pwd)
hw=$(dirname "$here")
core=$1
out=${2:-$hw/_build/usb_host}
mkdir -p "$out"
"$here"/build_host.sh "$core" "$out"
"$here"/build_host.sh "$core" "$out" minimal
(cd "$hw" && dune build cosim/usb_cosim.exe cosim/replay.exe)
cosim=$hw/_build/default/cosim/usb_cosim.exe
names=""
run() {
  name=$1
  library=$2
  shift 2
  names="$names $name"
  echo "$*" > "$out/$name.flags"
  (
    start=$(date +%s)
    "$cosim" -host "$out/$library" -hw "$hw" -limit-ms 1000 "$@" > "$out/$name.log" 2>&1 || true
    echo $(($(date +%s) - start)) > "$out/$name.seconds"
  ) &
}
# The host's full engine: a small processor and its program, with a 48 MHz clock.
run chip_50_mhz libusb_host.so -chip-mhz 50 -record "$out/chip_50_mhz.inputs"
run chip_48_mhz libusb_host.so -chip-mhz 48 -quiet
run host_clock_slow libusb_host.so -chip-mhz 50 -host-slower-ppm 2500 -quiet
run host_clock_fast libusb_host.so -chip-mhz 50 -host-faster-ppm 2500 -quiet
run slow_microcontroller libusb_host.so -chip-mhz 50 -spi-cycles 2500 -quiet
# Its minimal engine: fixed microcode for low-speed keyboards, with a 12 MHz clock.
run minimal_engine libusb_host_minimal.so -chip-mhz 50 -host-mhz 12 -record "$out/minimal_engine.inputs"
run minimal_engine_chip_48_mhz libusb_host_minimal.so -chip-mhz 48 -host-mhz 12 -quiet
run minimal_engine_slow_microcontroller libusb_host_minimal.so -chip-mhz 50 -host-mhz 12 \
  -spi-cycles 2500 -quiet
wait
for name in $names; do
  echo "==== $name: $(cat "$out/$name.flags")"
  cat "$out/$name.log"
  echo
done
failed=0
echo "==== in short"
for name in $names; do
  result=$(tail -n 1 "$out/$name.log")
  if [ "$result" != PASS ]; then result=FAIL; failed=1; fi
  printf '%-38s %s  (%s s)\n' "$name" "$result" "$(cat "$out/$name.seconds")"
  grep -h "set up after\|did NOT\|key reports\|Before any key\|The device answered\|answers of\|did not answer\|cut short\|both sides\|only one wire\|both wires\|gives up" \
    "$out/$name.log" | sed 's/^ */    /'
done
exit $failed
