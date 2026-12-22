; Writes a run of memory cells and reads them back: a test of the memory as data.
;
; The host sends three words: the number of the first cell, how many cells, and the value
; for the first cell. Each cell after it gets 3 more. The program then reads the cells
; back and sends what it finds to the host.
;
; A cell is half a word of the program memory, so the program can write over itself: it
; is 13 words long, which is cells 0 to 25.

        pull  y                   ; number of the first cell
        pull  isr                 ; how many cells
        pull  osr                 ; value for the first cell
        mov   x, isr
write:  st    osr, y+             ; write the cell and move on to the next
        add   osr, 3
        djnz  x, write
        sub   y, y, isr           ; back to the first cell
        mov   x, isr
read:   ld    osr, y+
        push  osr
        djnz  x, read
        halt
