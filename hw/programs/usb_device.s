; A low-speed USB device: everything between the two wires and a microcontroller.
;
; The chip does what has to happen on time: it finds each packet, takes out the stuffed
; bits, checks addresses and CRCs, and answers within a few bit times with ACK, NAK or
; the data the microcontroller has left ready. The microcontroller does what can wait:
; it reads the requests that arrived and decides what to say next. They share the
; memory cells below, and the microcontroller reads and writes them over the host link.
;
; Three threads:
;   bus    receives and answers. It needs every second slot of the schedule.
;   crc    adds the CRC to a packet the microcontroller has written. Any slots will do.
;   watch  reports a bus with no traffic: a reset, or the host gone quiet.
;
; Clocks, for a chip clock of 48 MHz (32 cycles to a bit):
;   RXC  period 32, set to 16 by every edge of D-: it ticks in the middle of each bit
;   TXC  period 32
;   WDC  period 57600 (1.2 ms), set to 0 by every edge of D-
; CRC objects, both with the polynomial 0xA001:
;   CRC  follows the bits the bus thread reads with "in"
;   CRCT fed by the crc thread

.def DP   uio0
.def DM   uio1
.def RXC  c0
.def TXC  c1
.def WDC  c2
.def CRC  crc0
.def CRCT crc1

; ---- Cells -------------------------------------------------------------------------
; The packet being received, a byte to a cell, in the cell's high half (the low half is
; the byte before). Cell 0 is the PID.
rx:     .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
; What the bus thread is waiting for: the PID of a SETUP or OUT token that was for us
; (its data comes next), or the cell of a packet it has sent and not yet seen
; acknowledged. Its own.
state:  .data 0, 0
; The two bytes that follow the PID in a token for us, for endpoint 0 and endpoint 1:
; address, endpoint and their CRC. The microcontroller writes them when the host gives
; the device an address; these are for address 0.
tok:    .data 0x1000, 0xa080
; The data of the last SETUP or OUT packet accepted, two bytes to a cell.
buf:    .data 0, 0, 0, 0
; Not 0: buf holds something the microcontroller has not dealt with: the token's PID in
; the high half, the number of bytes in the low half (counting the PID and the CRC).
; While it is not 0, endpoint 0 answers NAK to IN and OUT. The microcontroller writes 0
; when it is ready to go on.
stat:   .data 0, 0
; A packet to send for each endpoint. The first cell is not 0 when the packet may go
; out; the bus thread makes it 0 when the host has acknowledged the packet. Then the
; packet: the PID, the data and the CRC, each byte under a marker bit (0x100), then 0.
ep0:    .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
ep1:    .data 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
; The two answers that need nothing from the microcontroller.
ack:    .data 0x1d2, 0
nak:    .data 0x15a, 0

; ---- Thread: bus -------------------------------------------------------------------
bus:    use   RXC
        set   DP, z
        set   DM, z
wait:   rebase
; The idle line is J: D- high, D+ low. A packet starts with K J K J K J K K.
idle:   jnpin DP, idle  for 1
s1:     jpin  DP, s1    for 1
s2:     jnpin DP, s2    for 1
        jnpin DP, s2    for 1    ; K twice: the bits of the packet follow
        li    x, 6
        li    y, 8
        li    osr, 0
        jmp   kn
; The bits. A 0 is sent as a change of the line and a 1 as none, so there are two
; copies of this: one for the line at J, one for the line at K. In each, "in" reads the
; pin that is high if the line stayed and low if it changed, which is the bit itself.
;   x    7, less the number of 1s since the last 0. After six 1s the sender puts in a 0
;        that is not data.
;   y    bits still to come in this byte
;   osr  the cell the byte goes to
; "rebase" makes it harmless if a byte's extra work runs into the next bit: the line is
; then looked at late in the bit, not a bit later.
jc:     djnz  y, jn
        brz   osr, jpid
        li    y, 12
        br    geu osr, y, bad    ; longer than any packet for a low-speed device
jst:    st    isr, osr+
        li    y, 8
jn:     rebase
        jpin  DP, jz             ; the line went to K: a 0
        jnpin DM, eop            ; both lines low: the packet is over
        in    DM, 1     for 1    ; a 1
        djnz  x, jc
        jmp   bad                ; seven 1s
jz:     djnz  x, jz1
        li    x, 7               ; the 0 after six 1s: not data
        jmp   kn        for 1
jz1:    in    DM, 1     for 1    ; a 0
        li    x, 7
kc:     djnz  y, kn
        brz   osr, kpid
        li    y, 12
        br    geu osr, y, bad
kst:    st    isr, osr+
        li    y, 8
kn:     rebase
        jpin  DM, kz             ; the line went to J: a 0
        jnpin DP, eop
        in    DP, 1     for 1    ; a 1
        djnz  x, kc
        jmp   bad
kz:     djnz  x, kz1
        li    x, 7
        jmp   jn        for 1
kz1:    in    DP, 1     for 1    ; a 0
        li    x, 7
        jmp   jc
; The first byte is the PID. The CRC of a data packet covers what comes after it.
jpid:   li    y, 0xffff
        cfgw  CRC.value, y
        jmp   jst
kpid:   li    y, 0xffff
        cfgw  CRC.value, y
        jmp   kst
; Not a packet we can read: wait for it to end.
bad:    jpin  DP, bad1
        jnpin DM, wait
bad1:   nop   for 1
        jmp   bad

; The end of a packet. From here to the start of an answer there are five bit times.
eop:    sub   y, y, 8
        brnz  y, wait            ; not a whole number of bytes
        li    isr, @state
        ld    x, isr             ; x: what we were waiting for
        st    y, isr             ; nothing now, unless this packet says so (y is 0)
        ld    isr, y             ; the PID
        shr   isr, 8
        and   y, isr, 3          ; its last two bits say what kind of packet it is
        djnz  y, eop1
; A token (01): is it for us?
        li    y, 3
        br    ne osr, y, wait
        li    y, 2
        ld    y, y               ; the two bytes after the PID
        li    osr, @tok
        ld    x, osr+
        br    eq x, y, tok0
        ld    x, osr
        br    ne x, y, wait      ; for some other device
        li    y, 0x69            ; endpoint 1 only sends
        br    ne isr, y, wait
        li    y, @ep1
        jmp   in
tok0:   li    y, 0x69
        br    eq isr, y, in0
        li    y, @state          ; SETUP or OUT: remember it, the data comes next
        st    isr, y
        jmp   wait
in0:    li    y, @stat
        ld    x, y
        brnz  x, no              ; the microcontroller is not ready
        li    y, @ep0
in:     ld    x, y+
        brz   x, no              ; nothing to send
        sub   x, y, 1
        li    isr, @state
        st    x, isr             ; next we expect the host's ACK
        jmp   tx
; A handshake (10). Only ACK is sent to a device, after data from it.
eop1:   djnz  y, eop2
        li    y, 0xd2
        br    ne isr, y, wait
        and   y, x, 1
        brnz  y, wait            ; we were waiting for data, not for this
        brz   x, wait
        li    y, 0
        st    y, x               ; the packet has arrived: it is not sent again
        jnpush wait
        push  x                  ; tell the microcontroller which
        jmp   wait
; Data (11). Damaged data gets no answer, and the host sends it again.
eop2:   djnz  y, wait
        cfgr  y, CRC.value
        li    isr, 0xb001        ; what a CRC that follows its data always leaves
        br    ne y, isr, wait
        li    y, 0x2d
        br    ne x, y, out
        li    y, 11              ; after SETUP: eight bytes, and never refused
        br    eq osr, y, take
        jmp   wait
out:    li    y, 0xe1
        br    ne x, y, wait      ; no token for us came before it
        li    y, @stat
        ld    isr, y
        brnz  isr, no            ; the last data has not been dealt with
take:   shl   x, 8
        or    x, x, osr
        li    y, @buf
        li    isr, 2
copy:   ld    osr, isr           ; cells 2, 4, 6 and 8 hold the eight bytes
        st    osr, y+
        add   isr, isr, 2
        sub   osr, isr, 10
        brnz  osr, copy
        st    x, y               ; stat, the cell after buf
        jnpush yes
        push  x
yes:    li    y, @ack
        jmp   tx
no:     li    y, @nak

; Send the packet whose PID is in cell y. Each cell holds up to 15 bits, the first to
; go in bit 0, with one more 1 above them; a cell of 0 ends the packet.
tx:     nop   for 5
        use   TXC, restart       ; a bit clock of our own from the first bit on
        set   DP, 0
        set   DM, 1              ; from J
        li    isr, 6
        li    osr, 0x180         ; K J K J K J K K
bit:    and   x, osr, 1
        shr   osr, 1
        brnz  x, one
        set   DP, t              ; a 0: the line changes
        set   DM, t
        li    isr, 7
one:    djnz  isr, more for 1
        set   DP, t              ; six 1s have gone: a 0 that is not data
        set   DM, t
        li    isr, 6
        nop   for 1
more:   sub   x, osr, 1
        brnz  x, bit             ; more than the marker is left
        ld    osr, y+
        brnz  osr, bit
        set   DP, 0              ; the end: both lines low for two bit times,
        set   DM, 0
        nop   for 2
        set   DM, 1              ; J for one,
        nop   for 1
        set   DP, z              ; and the lines are the host's again
        set   DM, z
        use   RXC
        jmp   idle

; ---- Thread: crc -------------------------------------------------------------------
; The microcontroller writes a packet's PID and data, then sends this thread the number
; of the cell before the PID. The thread puts the CRC of the data after it and sends a
; word back. The microcontroller then lets the packet go, by writing its first cell.
crc:    pull  y
        add   y, y, 2            ; the CRC does not cover the PID
        li    x, 0xffff
        cfgw  CRCT.value, x
cbyte:  ld    osr, y+
        brz   osr, cend
cbit:   cfgw  CRCT.feed, osr     ; bit 0
        shr   osr, 1
        sub   x, osr, 1
        brnz  x, cbit
        jmp   cbyte
cend:   cfgr  x, CRCT.value
        li    osr, 0xffff
        xor   x, x, osr          ; the CRC goes out inverted, low byte first
        sub   y, y, 1            ; in place of the 0 that ended the data
        and   osr, x, 0xff
        or    osr, osr, 0x100
        st    osr, y+
        shr   x, 8
        or    x, x, 0x100
        st    x, y+
        li    x, 0
        st    x, y+
        push  y
        jmp   crc

; ---- Thread: watch -----------------------------------------------------------------
; WDC only ticks when D- has not changed for 1.2 ms. The host changes it at least every
; millisecond while the device is in use, so a tick is news: the levels of the lines go
; to the microcontroller. 0 is a bus reset; 2, the idle line, is the host gone quiet.
watch:  use   WDC
wd:     nop   for 1
        li    isr, 0
        in    DP, 2 msb
        push  isr
        jmp   wd
