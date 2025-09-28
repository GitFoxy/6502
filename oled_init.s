OLEDC = $5000
OLEDD = $5001

PORTB = $6000
PORTA = $6001
DDRB = $6002
DDRA = $6003

    .org $8000

reset:
    lda #%11111111  ; Set PORTB pins as output
    sta DDRB

    lda #$a8    ; Set MUX Ratio
    sta OLEDC
    lda #$3f    ; MUX Ratio
    sta OLEDC

    lda #$d3    ; Set Display Offset
    sta OLEDC
    lda #$00    ; Display Offset
    sta OLEDC

    lda #$40    ; Set Display Start Line
    sta OLEDC

    lda #$a1    ; Set Segment re-map ?
    sta OLEDC

    lda #$c8    ; Set COM Scan Direction ?
    sta OLEDC

    lda #$da    ; Set COM Pins hardware config
    sta OLEDC
    lda #$12    ; COM Pins hardware config ???
    sta OLEDC

    lda #$81    ; Set Contrast Control
    sta OLEDC
    lda #$7f    ; Contrast Control
    sta OLEDC

    lda #$a4    ; Disable Entire Display On
    sta OLEDC

    lda #$a6    ;Set Normal Display
    sta OLEDC

    lda #$d5    ; Set Clock Divide Ratio
    sta OLEDC
    lda #$80    ; Clock Divide Ratio
    sta OLEDC

    lda #$8d    ; Set Charge Pump
    sta OLEDC
    lda #$14    ; Enable Charge Pump
    sta OLEDC

    lda #$af    ; Display On
    sta OLEDC

loop:
    jmp loop

    .org $fffc
    .word reset
