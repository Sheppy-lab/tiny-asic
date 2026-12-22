; 1-Wire master: the bus of Dallas/Maxim temperature sensors and serial-number chips.
;
; One open-drain pin (set its bit in the open-drain register) with a pull-up resistor.
; Clock TICK ticks every 3 us: 150 cycles of a 50 MHz clock. Every bit is a time slot of
; 22 ticks that the master starts by pulling the line low:
;
;   to write a 1   low for 1 tick, then let go
;   to write a 0   low for 20 ticks, then let go
;   to read        write a 1, and look 4 ticks after the start of the slot: a device
;                  that sends a 0 holds the line low until then
;
; The host sends a word for each thing to do, and gets a word back for each:
;
;   0x000         reset the bus. Back comes 0 if a device answered, 1 if none did.
;   0x200 + byte  write the byte, lowest bit first. Back comes the byte as it was on
;                 the line: write 0xff to read a byte.
;   0x300 + byte  the same, but first start the CRC again.
;
; CRC object CRC, set up with the polynomial 0x8c and following this thread's "in",
; works out the CRC-8 that ends what a device sends: it is 0 after an answer that
; arrived whole. The host reads it when it has read the answer.

.def WIRE  uio0
.def TICK  c0
.def CRC   crc0

next:   pull  osr
        use   TICK, restart       ; if the host kept us waiting, time starts again here,
        rebase                    ; with a whole tick
        li    isr, 0
        shr   x, osr, 9
        brnz  x, byte

; Reset: low for 480 us. A device answers by pulling the line low a little later.
        set   WIRE, 0    for 160
        set   WIRE, 1    for 23
        in    WIRE, 1    for 137  ; 69 us after letting go
        shr   isr, 15
        jmp   done

byte:   and   x, osr, 0x100
        brz   x, bits
        li    x, 0
        cfgw  CRC.value, x
bits:   li    x, 8
bit:    and   y, osr, 1
        shr   osr, 1
        brnz  y, one
        set   WIRE, 0    for 4    ; a 0
        in    WIRE, 1    for 16
        set   WIRE, 1    for 2
        djnz  x, bit
        jmp   last
one:    set   WIRE, 0    for 1    ; a 1, or a read
        set   WIRE, 1    for 3
        in    WIRE, 1    for 18
        djnz  x, bit
last:   shr   isr, 8              ; the bits came in at the top, the first one lowest
done:   push  isr
        jmp   next
