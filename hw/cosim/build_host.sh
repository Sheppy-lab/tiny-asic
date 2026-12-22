#!/bin/sh
# Builds the USB host for usb_cosim.ml, as a library, out of a checkout of
# https://github.com/nand2mario/usb_hid_host (Apache-2.0; tried at commit 37fa8f2).
#   build_host.sh CHECKOUT OUT_DIR [minimal]
# With "minimal", the core's other engine: fixed microcode for low-speed keyboards, with
# a 12 MHz clock. Needs Verilator 5 and a C++ compiler.
# Writes OUT_DIR/libusb_host.so, or OUT_DIR/libusb_host_minimal.so.
set -eu
core=$(cd "$1" && pwd)
out=$(mkdir -p "$2" && cd "$2" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
if [ "${3:-}" = minimal ]; then minimal=1; name=usb_host_minimal; else minimal=0; name=usb_host; fi
serv=$core/third_party/serv/rtl
obj=$out/obj_lib$name
mkdir -p "$obj"
verilator --cc --build -j 4 -O3 -CFLAGS "-fPIC -O2" --x-assign 0 --x-initial 0 \
  -Wno-fatal -Wno-lint -Wno-style \
  --top-module usb_hid_host -GMINIMAL=$minimal \
  "-GINIT_HEX=\"$core/rtl/usb_hid_host_fw.hex\"" \
  "-GMIN_ROM_HEX=\"$core/rtl/usb_hid_host_min_rom.hex\"" \
  -DINIT_BRAM_HEX -DSERV_CLEAR_RAM \
  "$serv"/serv_aligner.v "$serv"/serv_alu.v "$serv"/serv_bufreg.v "$serv"/serv_bufreg2.v \
  "$serv"/serv_compdec.v "$serv"/serv_csr.v "$serv"/serv_ctrl.v "$serv"/serv_debug.v \
  "$serv"/serv_decode.v "$serv"/serv_immdec.v "$serv"/serv_mem_if.v "$serv"/serv_rf_if.v \
  "$serv"/serv_rf_ram.v "$serv"/serv_rf_ram_if.v "$serv"/serv_state.v "$serv"/serv_top.v \
  "$serv"/serv_rf_top.v \
  "$core"/rtl/serv_8bit_bram.v "$core"/rtl/usb_sie_phy.v "$core"/rtl/host_out_regs.v \
  "$core"/rtl/uart_tx_mini.v "$core"/rtl/usb_hid_host_min.v "$core"/rtl/usb_hid_host.v \
  --Mdir "$obj" > "$obj/build.log" 2>&1 || { cat "$obj/build.log"; exit 1; }
root=$(verilator --getenv VERILATOR_ROOT)
g++ -shared -fPIC -O2 -I"$obj" -I"$root/include" "$here"/host_lib.cpp \
  "$obj"/libVusb_hid_host.a "$obj"/libverilated.a -pthread -latomic -o "$out/lib$name.so"
echo "built $out/lib$name.so"
