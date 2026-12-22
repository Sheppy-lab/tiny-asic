// Runs a USB host that somebody else wrote, unchanged, one clock tick at a time, for
// hw/bin/usb_cosim.ml: nand2mario's usb_hid_host (https://github.com/nand2mario/usb_hid_host,
// Apache-2.0), turned into C++ by Verilator.
//
// For every tick of the host's clock one byte comes in on standard input:
//   bit 0  D+ as the host sees it     bit 1  D- as the host sees it     bit 2  not reset
// and two go out on standard output:
//   first   bit 0 D+, bit 1 D-, bit 2 the host drives the two wires, bit 3 a keyboard
//           report (seven more bytes follow: the modifier keys and six keys),
//           bit 4 something is plugged in, bit 5 the host gave up on the device
//   second  bits 2-0 the kind of device found (1 is a keyboard), bit 3 it is set up,
//           bit 4 it is a full-speed device
#include <cstdio>
#include <unistd.h>

#include "Vusb_hid_host.h"
#include "verilated.h"

int main(int argc, char** argv) {
  VerilatedContext context;
  context.commandArgs(argc, argv);
  Vusb_hid_host host{&context};
  host.pad_rumble = 0;
  unsigned char in;
  unsigned char out[9];
  while (read(0, &in, 1) == 1) {
    host.usb_dp_i = in & 1;
    host.usb_dm_i = (in >> 1) & 1;
    host.usbrst_n = (in >> 2) & 1;
    host.usbclk = 1;
    host.eval();
    out[0] = host.usb_dp_o | host.usb_dm_o << 1 | host.usb_oe << 2 | host.kbd_report << 3 |
             host.root_attached << 4 | host.conerr << 5;
    out[1] = host.dev_type | (host.dev_connected & 1) << 3 | host.dev_fs << 4;
    ssize_t count = 2;
    if (host.kbd_report) {
      out[2] = host.kbd_modifiers;
      out[3] = host.kbd_key1;
      out[4] = host.kbd_key2;
      out[5] = host.kbd_key3;
      out[6] = host.kbd_key4;
      out[7] = host.kbd_key5;
      out[8] = host.kbd_key6;
      count = 9;
    }
    if (write(1, out, count) != count) return 1;
    host.usbclk = 0;
    host.eval();
  }
  host.final();
  return 0;
}
