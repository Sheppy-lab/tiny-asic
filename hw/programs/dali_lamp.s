; A lamp on a DALI bus: the two-wire bus that dims the lights of office buildings.
;
; DALI sends 1200 bits a second in Manchester code. The bus is high when nothing is sent,
; and every bit has an edge in its middle: a 1 is low and then high, a 0 high and then
; low. A controller sends a start bit (a 1), an address byte and a data byte, highest bit
; first, and then leaves the bus high for two bit times. A lamp that is asked a question
; answers with a start bit and one byte, between 5.5 and 10.5 ms later.
;
; This program is the lamp. It takes frames sent to its own address or to every lamp:
;
;   address byte            data byte
;   0AAAAAA0 or 11111110    a level, 0 to 254: the lamp goes to it. 255: stay as you are
;   0AAAAAA1 or 11111111    a command:
;                             0x00  off
;                             0x05  to the highest level
;                             0x06  to the lowest level
;                             0x91  is a lamp there?    It answers 0xff.
;                             0xa0  what is your level? It answers with the level.
;
; AAAAAA is the lamp's address, which the host writes to the cell `address`. Frames for
; other lamps, other commands, and frames that are not followed by a quiet bus are
; left alone.
;
; Two threads. The host starts one at gear; it starts the next thread at lamp. That one
; switches the pin LAMP on for `level` ticks out of every 255: a light as bright as the
; level says.
;
; Clocks: EDGE ticks on every edge of RX, and by itself when there has been none for a
; bit time and a half. T34 ticks every three quarters of a bit time and TE every half
; bit time (416.7 us). PWM ticks 255 times in a period of the lamp.
; Before starting, the host sets TX high (out_set): every output is low after reset.

.def RX    ui3                    ; the bus
.def TX    uo4                    ; low pulls the bus low
.def LAMP  uo5
.def EDGE  c0
.def T34   c1
.def TE    c2
.def PWM   c3

gear:   start self+1, lamp
listen: use   EDGE, restart
        rebase
quiet:  nop              for 1    ; sleep until the bus has been still for a bit time
        jev   quiet               ;   and a half
start:  nop              for 1    ; then until it moves: a frame starts
        jnev  start
        li    x, 16      for 1    ; the next edge is in the middle of the start bit
next:   use   T34, restart
        jnev  listen     for 1    ; (no edge: no frame.) Three quarters of a bit after an
        use   EDGE, restart       ;   edge in the middle of a bit is the first half of
        in    RX, 1, msb for 1    ;   the next bit: the bus is the opposite of that bit.
        djnz  x, next             ;   Then sleep until the edge in its middle
        use   T34, restart
        jnev  listen     for 1    ; three quarters of a bit after the last bit's edge
        use   EDGE, restart       ;   the bus must be high,
        jnpin RX, listen for 1
        use   TE, restart         ;   and it must stay still for a bit time and a half
        jev   listen     for 2

        li    y, 0xFFFF
        xor   isr, isr, y         ; the frame: address byte, data byte
        shr   x, isr, 9           ; who it is for
        li    y, @address
        ld    y, y
        br    eq x, y, mine
        li    y, 0x7F             ; every lamp
        br    ne x, y, listen
mine:   and   x, isr, 0x100       ; a level, or a command?
        and   isr, isr, 255
        brnz  x, command
        li    y, 255
        br    eq isr, y, listen
set:    li    y, @level
        st    isr, y
        jmp   listen

command:
        brz   isr, set            ; 0x00: off
        sub   x, isr, 5
        brz   x, highest
        sub   x, isr, 6
        brz   x, lowest
        sub   x, isr, 0x91
        brz   x, yes
        sub   x, isr, 0xA0
        brnz  x, listen
        li    y, @level
        ld    isr, y
        jmp   answer
highest:
        li    isr, 254
        jmp   set
lowest: li    isr, 1
        jmp   set

; The answer goes out a half bit at a time: first the opposite of the bit, then the bit.
yes:    li    isr, 255
answer: xor   osr, isr, 255       ; the opposite of a start bit and the byte,
        shl   osr, osr, 7         ;   at the top of osr
        li    x, 9       for 10   ; 6.9 ms after the middle of the frame's last bit
send:   out   TX, 1, msb for 1
        set   TX, t      for 1
        djnz  x, send
        set   TX, 1      for 4    ; two bit times of quiet bus
        jmp   listen

; ---- The thread that is the lamp --------------------------------------------------------

lamp:   use   PWM
cycle:  li    y, @level
        ld    x, y                ; the level, 0 to 254
        li    y, 255
        sub   y, y, x
        brz   x, dark
        set   LAMP, 1    for x
dark:   set   LAMP, 0    for y
        jmp   cycle

address: .data 0
level:  .data 0
