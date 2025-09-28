PORTB = $6000
PORTA = $6001
DDRB = $6002
DDRA = $6003

E =  %01000000
RS = %00100000
RW = %00010000

    .org $8000

reset:
    lda #%11111111  ; Set PORTB pins as output
    sta DDRB

    lda #%00000010   ; Function set, 4-bit mode (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear EW
    sta PORTB

    lda #%00001000   ; Function set, 2-line, 5x8 char (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB


    lda #%00000000   ; Display on (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00001110   ; Display on, cursor on, blink off  (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00000000   ; Display clear (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00000001   ; Display clear (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00000000   ; Entry mode set (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00000110   ; Entry mode set, increment, (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00100100   ; Write (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00101000   ; Write (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

loop:

    lda #%00100100   ; Write (part1)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB

    lda #%00101001   ; Write (part2)
    sta PORTB
    ora #E          ; Set E
    sta PORTB
    eor #E          ; Clear E
    sta PORTB
f


    jmp loop

    .org $fffc
    .word reset
