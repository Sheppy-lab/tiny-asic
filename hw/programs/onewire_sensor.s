; The chip as a 1-Wire temperature sensor: what a master sees is a DS18B20.
;
; On a 1-Wire bus the master starts every bit by pulling the wire low, and a device that
; has a 0 to send must be holding the wire low itself a few microseconds later. A reset
; is the wire held low for 480 us; a device answers it with a pulse of its own.
;
; Two threads. The host starts one at watch. It sleeps on clock RESET, which is set up
; to count only while the wire is low and to start again at every falling edge: so it
; ticks when the wire has been low for 300 us, which only a reset is. The thread then
; stops the other thread wherever it is, waits for the master to let go, answers with
; the presence pulse and starts the other thread at command.
;
; That thread takes the master's commands:
;
;   0x33  read ROM: it sends the sensor's serial number, 7 bytes and their CRC
;   0xCC  skip ROM: the next byte is a command for the sensor
;   0xBE  read scratchpad: it sends 8 bytes, the temperature first, and their CRC
;
; and halts on any other, until the next reset. To send a bit it sleeps until the
; master's falling edge with the bit already given to `out`: the wire is low within
; three cycles of the edge. The CRCs come from a CRC object that follows what the
; thread sends.
;
; The host sets the temperature by writing the word at `scratchpad`: the low byte in
; its lower half and the high byte in its upper half, in sixteenths of a degree.
;
; Clocks: RESET as above. FALL ticks on every falling edge of the wire. US ticks every
; microsecond. CRC object CRC: polynomial 0x8C, following the second thread's `out`.
; The wire's pin is open-drain (set its bit in the open-drain register).

.def WIRE  uio0
.def RESET c0
.def FALL  c1
.def US    c2
.def CRC   crc0

watch:  use   RESET
        rebase
        nop              for 1    ; sleep until the wire has been low for 300 us
        use   US
low:    jnpin WIRE, low  for 2    ; every 2 us: has the master let go?
        stop  self+1
        nop              for 28   ; 30 us after it has,
        set   WIRE, 0    for 120  ;   the presence pulse
        set   WIRE, 1    for 1
        start self+1, command
        jmp   watch

; ---- The thread that talks ------------------------------------------------------------

command:
        li    x, 8
rbit:   use   FALL
        rebase
        nop              for 1    ; sleep until the master starts a bit
        use   US, restart
        nop              for 30   ; 30 us into it,
        in    WIRE, 1             ;   a wire that is still low is a 0
        djnz  x, rbit
        shr   isr, isr, 8
        sub   y, isr, 0xCC
        brz   y, command
        li    x, 7
        li    y, @rom
        sub   osr, isr, 0x33
        brz   osr, send
        li    x, 8
        li    y, @scratchpad
        sub   osr, isr, 0xBE
        brz   osr, send
        halt

; Sends x bytes from the cells at y, and then their CRC.
send:   li    isr, 0
        cfgw  CRC.value, isr
byte:   ld    osr, y+
again:  li    isr, 8
sbit:   use   FALL
        rebase
        nop              for 1    ; sleep until the master starts a bit, with the answer
        use   US, restart         ;   ready:
        out   WIRE, 1    for 30   ;   a 0 holds the wire low for 30 us from the edge
        set   WIRE, 1    for 1
        sub   isr, isr, 1
        brnz  isr, sbit
        brz   x, sent             ; that was the CRC
        djnz  x, byte
        cfgr  osr, CRC.value      ; after the last byte, the CRC
        jmp   again
sent:   halt

rom:    .data 0x28, 0x4A, 0x91, 0x07, 0xD6, 0x01, 0x3C, 0
scratchpad:
        .data 0x91, 0x01, 0x4B, 0x46, 0x7F, 0xFF, 0x0F, 0x10
