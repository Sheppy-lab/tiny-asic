; UART transmitter that ends every frame with a CRC-16, as Modbus RTU does.
;
; The host pushes the number of bytes in the frame, then the bytes. The chip sends them,
; then the two bytes of their CRC, low byte first. Clock c0 ticks once per bit time.
;
; The CRC costs the program nothing per bit. Before starting the thread, the host sets up
; CRC object 0: polynomial 0xA001, and to follow the bits this thread sends with out.

.def TX   uo4
.def BIT  c0
.def CRC  crc0

        use   BIT
        set   TX, 1      for 1    ; idle level, for at least one bit time
frame:  li    x, 0xffff
        cfgw  CRC.value, x        ; every frame starts a new CRC
        pull  y                   ; number of bytes in the frame
byte:   pull  osr
        use   BIT, restart        ; the bit clock starts counting at the start bit
        rebase                    ; if we had to wait for the host, time restarts here
        jal   isr, send
        djnz  y, byte
        cfgr  osr, CRC.value      ; the CRC of the data bits sent so far
        jal   isr, send           ; its low byte
        jal   isr, send           ; and its high byte, which is what is left in osr
        jmp   frame

send:   set   TX, 0      for 1    ; start bit
        li    x, 8
bit:    out   TX, 1      for 1    ; data bits, least significant first
        djnz  x, bit
        set   TX, 1      for 1    ; stop bit
        jr    isr
