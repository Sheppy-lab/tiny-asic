; A node on a CAN bus. One thread listens: it takes every standard frame, checks it, and
; acknowledges it as the standard says a receiver must. A second thread sends a frame
; when the host asks, giving way to any frame that has a lower identifier.
;
; Listening: a thread started at listen, and left running. For every bit it takes the
; stuff bits out, feeds a CRC object and collects the frame's fields. A frame whose CRC
; is right is acknowledged in the acknowledge slot and left for the host in a ring of
; four records. Anything else (a wrong CRC, a stuff bit that is missing, an extended
; frame) is not acknowledged; errors are counted in the cell `errors`.
;
; The host reads `put`, the cell number of the record that the next frame will go into,
; and the records before it. A record is 28 cells. Bit 15 of a cell is set once its
; field has arrived:
;
;   cell 0       the identifier, 11 bits
;   cell 2       bit 2: a remote frame
;   cell 4       the length, bits 3-0
;   cells 8-22   the data, a byte in every second cell, the last byte in cell 22
;   cell 24      the CRC, 15 bits
;
; Sending: the host writes the frame into the cells at `frame`, one field to a cell: the
; field's bits from the top of the cell, a 1 after the last of them, zeros below.
;
;   identifier * 16 + 8                             the start bit and the identifier
;   length * 0x200 + 0x100, + 0x8000 if remote      RTR, IDE, r0 and the length
;   byte * 256 + 0x80                               for each byte
;   0
;
; Then it starts the next thread at send. That thread waits until the bus is free and
; sends the frame, with stuff bits and CRC. It reads the bus back in the middle of
; every bit; if the bus is not what it sent, another node is sending a frame that goes
; first, and the thread lets go at once and tries again when the bus is free. It also
; tries again if nobody acknowledges. When the frame is sent and acknowledged the thread
; halts; `tries` counts the attempts that came to nothing.
;
; Clocks: FALL ticks on every falling edge of RX. SMP ticks once in a bit, three
; quarters of the way through it, and every falling edge of RX puts it right: its phase
; register is a quarter of a bit. QUART ticks every quarter of a bit.

.def RX    ui3                    ; from the bus transceiver
.def TX    uo4                    ; to it; high lets the bus go
.def FALL  c0
.def SMP   c1
.def QUART c2
.def CRC   crc0                   ; the listener's
.def CRCT  crc1                   ; the sender's

listen: set   TX, 1
        li    x, 0x4CD1           ; CAN's polynomial
        cfgw  CRC.poly, x

; ---- Between frames: seven bits of quiet bus, then the next falling edge -------------

quiet:  use   SMP
again:  li    y, 7
count:  nop              for 1
        jnpin RX, again
        djnz  y, count
        use   FALL
        rebase
        nop              for 1    ; sleep until the bus goes low: a frame starts
        use   SMP
        nop              for 1    ; from that edge on, time is sample points
        li    y, 0
        cfgw  CRC.value, y
        li    y, @put
        ld    x, y                ; x: where the frame's next field goes
        li    isr, 0xFFFF         ; isr: the bits as they come; the bus was high
        li    osr, 8              ; osr: the field so far, under a marker bit that
        jmp   bit                 ; reaches bit 15 when the field is complete: 12 bits

; ---- Every bit of the frame, up to the end of the CRC -------------------------------

byte:   li    osr, 0x80           ; after the length or a byte: eight bits
bit:    in    RX, 1, msb for 1
        cfgw  CRC.feed, isr
        and   y, isr, 1
        shl   osr, osr, 1
        or    osr, osr, y
        add   y, isr, 1           ; the last five bits the same, 00000 or 11111: a
        and   y, y, 30            ; stuff bit comes next. One more than either has
        brz   y, stuff            ; bits 1 to 4 all zero, and nothing else has
next:   shr   y, osr, 15
        brz   y, bit
        st    osr, x+             ; a field is complete: into the record with it;
        ld    y, x+               ; the cell after it says what to do next
        jr    y

stuff:  in    RX, 1, msb for 1    ; not part of the frame, and not like the five before
        add   y, isr, 1
        and   y, y, 62            ; six the same: the stuff bit is missing
        brz   y, bad
        jmp   next

; ---- What to do after each field ------------------------------------------------------

flags:  li    osr, 0x1000         ; after the identifier: three bits, RTR, IDE and r0
        jmp   bit

length: and   y, osr, 2           ; after those: an extended frame is left alone
        brnz  y, quiet
        shr   y, osr, 2           ; RTR goes in under the marker, to end up as bit 4
        and   y, y, 1
        li    osr, 0x800          ; four bits: the length
        or    osr, osr, y
        jmp   bit

data:   and   y, osr, 31          ; after the length: move on past the cells that a
        add   y, y, @skip         ; short frame does not use, so that the last byte
        ld    y, y                ; always lands in the same cell
        add   x, x, y
        ld    y, x+
        jr    y

crc:    li    osr, 1              ; after the last byte: fifteen bits of CRC
        jmp   bit

end:    cfgr  y, CRC.value        ; after the CRC: the frame and its CRC together give 0
        brnz  y, bad
        li    y, @sending
        ld    y, y
        brnz  y, quiet            ; our own frame: it is for the others to acknowledge
        use   QUART, restart      ; quarters of a bit, from the next sample point
        nop              for 1    ; to the end of the CRC delimiter
        set   TX, 0      for 4    ; the acknowledge slot: low from its start to its end
        set   TX, 1      for 2    ; (time for what follows, before the next sample point)
        ld    x, x                ; the frame is the host's: the next goes into the
        li    y, @put             ; record after it
        st    x, y
        jmp   quiet

bad:    li    y, @errors
        ld    x, y
        add   x, x, 1
        st    x, y
        jmp   quiet

; ---- The thread that sends -------------------------------------------------------------

send:   li    y, 0
        cfgw  CRCT.value, y
        li    y, 0x4CD1
        cfgw  CRCT.poly, y
        li    x, @frame
        li    isr, 0xFFFF         ; isr: the bus as this thread has seen it
        use   SMP
        rebase
free:   li    y, 11               ; eleven bits of quiet bus and the bus is free
wait:   nop              for 1
        jnpin RX, free
        djnz  y, wait
        use   QUART, restart      ; quarters of a bit, from the last sample point:
        rebase
        nop              for 1    ; one more is where a bit starts
        li    y, @sending
        li    osr, 1
        st    osr, y              ; the listener must not acknowledge this frame

field:  ld    osr, x+             ; the next field
        brz   osr, sum            ; 0: the data is over
sbit:   shr   y, osr, 15          ; the bit that goes out next
        out   TX, 1, msb for 2    ; at the start of the bit
        cfgw  CRCT.feed, y
        in    RX, 1, msb for 2    ; in the middle of it: what the bus is
        xor   y, y, isr
        and   y, y, 1
        brnz  y, lost             ; not what was sent
        add   y, isr, 1
        and   y, y, 30
        brz   y, sstuff           ; five the same: a stuff bit, the other way
snext:  shl   y, osr, 1           ; is only the marker left?
        brnz  y, sbit
        jmp   field
sstuff: set   TX, t      for 2
        in    RX, 1, msb for 2
        jmp   snext

sum:    cfgr  osr, CRCT.value     ; the CRC object has the CRC's top bit at the bottom
        li    x, 15
cbit:   and   y, osr, 1
        out   TX, 1      for 2
        in    RX, 1, msb for 2
        xor   y, y, isr
        and   y, y, 1
        brnz  y, lost
        add   y, isr, 1
        and   y, y, 30
        brz   y, cstuff
cnext:  djnz  x, cbit
        set   TX, 1      for 4    ; the CRC delimiter
        nop              for 2    ; to the middle of the acknowledge slot
        jpin  RX, retry           ; the bus is high: nobody heard
        li    y, @sending
        li    x, 0
        st    x, y
        halt                      ; sent, and somebody acknowledged it
cstuff: set   TX, t      for 2
        in    RX, 1, msb for 2
        jmp   cnext

lost:   set   TX, 1      for 1    ; let the bus go, from the end of this bit
retry:  li    y, @sending
        li    x, 0
        st    x, y                ; the listener acknowledges for this node again
        li    y, @tries
        ld    x, y
        add   x, x, 1
        st    x, y
        jmp   send

put:    .data @ring0
errors: .data 0
sending: .data 0
tries:  .data 0
frame:  .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0

; How far to move on after the length: 17 less two for each byte. Lengths over 8 mean 8,
; and a remote frame (16 and up) has no bytes at all.
skip:   .data 17, 15, 13, 11, 9, 7, 5, 3, 1, 1, 1, 1, 1, 1, 1, 1
        .data 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17

; The ring. In each record a field's cell is followed by the address of what to do
; after that field, and the last cell is the next record.
ring0:  .data 0, flags, 0, length, 0, data, 0, byte
        .data 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, crc
        .data 0, end, @ring1
ring1:  .data 0, flags, 0, length, 0, data, 0, byte
        .data 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, crc
        .data 0, end, @ring2
ring2:  .data 0, flags, 0, length, 0, data, 0, byte
        .data 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, crc
        .data 0, end, @ring3
ring3:  .data 0, flags, 0, length, 0, data, 0, byte
        .data 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, byte, 0, crc
        .data 0, end, @ring0
