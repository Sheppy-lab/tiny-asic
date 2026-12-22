; The chip as a PS/2 keyboard: what a PC sees on its keyboard port.
;
; Two wires, clock and data, both open-drain with pull-ups. The keyboard makes the clock,
; about 12 kHz, in both directions. A byte is a start bit (0), 8 bits lowest first, a
; parity bit that makes the number of 1s odd, and a stop bit (1).
;
; Keyboard to PC: the data changes while the clock is high and the PC takes it when the
; clock falls. The PC can hold the clock low to stop the keyboard; a byte that it stops
; half way is sent again, whole, when it lets go.
;
; PC to keyboard: the PC holds the clock low, pulls the data low and lets the clock go.
; The keyboard then clocks ten bits in, the PC changing the data while the clock is low,
; and answers with one more clock in which it holds the data low itself.
;
; One thread, started at idle. The host sends it scan codes to type, a byte to a word.
; Every byte from the PC goes to the host (if it has room) and is answered as a keyboard
; answers: 0xFA, "understood"; after the command 0xFF, reset, also 0xAA, "self-test
; passed"; and 0xFE, "say again", if the parity was wrong.
;
; Clock Q ticks every 20 us: a quarter of a clock period. CRC object PAR, polynomial 1,
; follows what the thread reads and sends: with that polynomial its lowest bit is the
; parity. Both pins are open-drain (set their bits in the open-drain register).

.def CLK   uio0
.def DATA  uio1
.def Q     c0
.def PAR   crc0

idle:   use   Q
        rebase
poll:   nop              for 1
        jnpin CLK, held           ; the PC holds the clock low
        li    y, @answer
        ld    osr, y
        brnz  osr, say            ; an answer to the PC goes first,
        li    y, @typing
        ld    osr, y
        brnz  osr, say            ; then a byte that the PC stopped half way,
        jnpull poll               ; then a new one from the host,
        pull  osr
        or    osr, osr, 0x100     ; which is kept in the cell until it has gone out whole
        st    osr, y

; ---- A byte to the PC: the low 8 bits of osr; y is the cell it is kept in ---------------

say:    li    x, 1
        cfgw  PAR.value, x        ; begun at 1, the object ends at the odd parity bit
        shl   osr, osr, 1         ; the start bit, 0, goes first
        li    x, 9
        li    isr, 2
        use   Q, restart          ; quarters counted from now
        rebase
sbit:   out   DATA, 1             ; the data changes while the clock is high,
        jnpin CLK, stopped for 1  ;   which it should be now: if not, the PC stops us
        set   CLK, 0     for 2
        set   CLK, 1     for 1
        djnz  x, sbit
        cfgr  osr, PAR.value      ; then two more: the parity bit and the stop bit, 1
        or    osr, osr, 2
        li    x, 2
        djnz  isr, sbit
        li    osr, 0              ; gone: the cell is free
        st    osr, y
        jmp   poll

stopped:
        rebase
        set   DATA, 1
held:   nop              for 1    ; until the PC lets the clock go
        jnpin CLK, held
        jpin  DATA, poll          ; and if it holds the data low, it has a byte for us

; ---- A byte from the PC -----------------------------------------------------------------

        li    y, 0
        cfgw  PAR.value, y
        li    x, 10               ; 8 bits, parity, stop
        use   Q, restart
        rebase
        nop              for 2    ; the clock stays high for half a period first
rbit:   set   CLK, 0     for 2    ; clock low: the PC puts the next bit on the wire
        set   CLK, 1     for 1
        in    DATA, 1    for 1    ; read in the middle of clock high
        djnz  x, rbit
        set   DATA, 0    for 1    ; the eleventh clock, with the data held low: taken
        set   CLK, 0     for 2
        set   CLK, 1     for 1
        set   DATA, 1    for 2
        li    osr, 0x1FE          ; "say again", unless the byte is good:
        cfgr  y, PAR.value        ;   the parity of data, parity and stop bit is even,
        and   y, y, 1
        brnz  y, reply
        shr   y, isr, 15          ;   and the stop bit is 1
        brz   y, reply
        shr   isr, isr, 6
        and   isr, isr, 255
        li    osr, 0x1FA          ; "understood"
        jnpush full
        push  isr
full:   sub   isr, isr, 0xFF      ; a reset: what was being typed is forgotten, and
        brnz  isr, reply          ;   after the answer comes "self-test passed"
        li    y, @typing
        li    isr, 0x1AA
        st    isr, y
reply:  li    y, @answer
        st    osr, y
        jmp   poll

answer: .data 0
typing: .data 0
