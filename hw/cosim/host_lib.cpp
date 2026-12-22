// A USB host that somebody else wrote, unchanged, one clock tick at a time, as a library
// for usb_cosim.ml: nand2mario's usb_hid_host (https://github.com/nand2mario/usb_hid_host,
// Apache-2.0), turned into C++ by Verilator. See build_host.sh.
#include "Vusb_hid_host.h"
#include "verilated.h"

static VerilatedContext* context;
static Vusb_hid_host* host;
static int report[7];

extern "C" {

// One tick of the host's clock. In: bit 0 is D+ as the host sees it, bit 1 is D-, bit 2
// is "not reset". Out:
//   bit 0 D+, bit 1 D-, bit 2 the host drives the two wires,
//   bit 3 a keyboard report came (read it with usb_host_report),
//   bit 4 something is plugged in, bit 5 the host gave up on the device,
//   bits 10-8 the kind of device found (1 is a keyboard), bit 11 it is set up.
int usb_host_tick(int in) {
  if (!host) {
    context = new VerilatedContext;
    host = new Vusb_hid_host{context};
    host->pad_rumble = 0;
  }
  host->usb_dp_i = in & 1;
  host->usb_dm_i = (in >> 1) & 1;
  host->usbrst_n = (in >> 2) & 1;
  host->usbclk = 1;
  host->eval();
  int out = host->usb_dp_o | host->usb_dm_o << 1 | host->usb_oe << 2 | host->kbd_report << 3 |
            host->root_attached << 4 | host->conerr << 5 | host->dev_type << 8 |
            (host->dev_connected & 1) << 11;
  if (host->kbd_report) {
    report[0] = host->kbd_modifiers;
    report[1] = host->kbd_key1;
    report[2] = host->kbd_key2;
    report[3] = host->kbd_key3;
    report[4] = host->kbd_key4;
    report[5] = host->kbd_key5;
    report[6] = host->kbd_key6;
  }
  host->usbclk = 0;
  host->eval();
  return out;
}

// Byte i of the last keyboard report: the modifier keys, then six keys.
int usb_host_report(int i) { return report[i]; }

}
