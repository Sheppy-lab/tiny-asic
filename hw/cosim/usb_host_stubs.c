/* Loads the library that build_host.sh makes and calls into it. */
#include <dlfcn.h>
#include <stddef.h>

#include <caml/fail.h>
#include <caml/mlvalues.h>

static int (*tick)(int);
static int (*report)(int);

value usb_host_open(value path) {
  void *library = dlopen(String_val(path), RTLD_NOW);
  if (library == NULL) caml_failwith(dlerror());
  tick = (int (*)(int))dlsym(library, "usb_host_tick");
  report = (int (*)(int))dlsym(library, "usb_host_report");
  if (tick == NULL || report == NULL) caml_failwith("not a library made by build_host.sh");
  return Val_unit;
}

value usb_host_tick(value in) { return Val_long(tick(Long_val(in))); }
value usb_host_report(value index) { return Val_long(report(Long_val(index))); }
