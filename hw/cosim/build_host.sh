#!/bin/sh
# Builds the USB host for hw/bin/usb_cosim.ml out of a checkout of
# https://github.com/nand2mario/usb_hid_host (Apache-2.0; tried at commit 37fa8f2).
#   build_host.sh CHECKOUT OUT_DIR [minimal]
# With "minimal", the core's other engine: fixed microcode for low-speed keyboards, 12 MHz.
# Needs Verilator 5 and a C++ compiler. Writes OUT_DIR/usb_host (or usb_host_minimal).
set -eu
core=$(cd "$1" && pwd)
out=$(mkdir -p "$2" && cd "$2" && pwd)
here=$(cd "$(dirname "$0")" && pwd)
if [ "${3:-}" = minimal ]; then minimal=1; name=usb_host_minimal; else minimal=0; name=usb_host; fi
serv=$core/third_party/serv/rtl
verilator --cc --exe --build -j 4 -O3 --x-assign 0 --x-initial 0 -Wno-fatal -Wno-lint -Wno-style \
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
  "$here"/host_main.cpp --Mdir "$out/obj_$name" -o "$out/$name"
echo "built $out/$name"
