#!/bin/sh
# The USB device against a USB host that somebody else wrote: builds that host from a
# checkout of https://github.com/nand2mario/usb_hid_host (Apache-2.0; tried at commit
# 37fa8f2) and runs usb_cosim.exe against it in several settings.
#   run.sh CHECKOUT [OUT_DIR]
# Needs Verilator 5, a C++ compiler and this project's OCaml tools (dune) on the PATH.
# Prints the whole exchange of the first setting and the summary of each, and fails if
# any setting fails.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
hw=$(dirname "$here")
core=$1
out=${2:-$hw/_build/usb_host}
mkdir -p "$out"
"$here"/build_host.sh "$core" "$out"
"$here"/build_host.sh "$core" "$out" minimal
(cd "$hw" && dune build cosim/usb_cosim.exe)
cosim=$hw/_build/default/cosim/usb_cosim.exe
names=""
run() {
  name=$1
  library=$2
  shift 2
  names="$names $name"
  echo "$*" > "$out/$name.flags"
  "$cosim" -host "$out/$library" -hw "$hw" -limit-ms 1000 "$@" > "$out/$name.log" 2>&1 &
}
run chip_50_mhz libusb_host.so -chip-mhz 50
run chip_48_mhz libusb_host.so -chip-mhz 48 -quiet
run host_clock_slow libusb_host.so -chip-mhz 50 -host-slower-ppm 2500 -quiet
run host_clock_fast libusb_host.so -chip-mhz 50 -host-faster-ppm 2500 -quiet
run slow_microcontroller libusb_host.so -chip-mhz 50 -spi-cycles 2500 -quiet
run minimal_engine libusb_host_minimal.so -chip-mhz 50 -host-mhz 12 -quiet
wait
failed=0
for name in $names; do
  echo "==== $name: $(cat "$out/$name.flags")"
  cat "$out/$name.log"
  echo
  if [ "$(tail -n 1 "$out/$name.log")" != PASS ]; then failed=1; fi
done
exit $failed
