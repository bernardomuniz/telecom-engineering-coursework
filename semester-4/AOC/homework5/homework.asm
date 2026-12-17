.equ LED_PIN = 5
.equ BTN_PIN = 2

.dseg
.org 0x0100
contagem: .byte 1
intervalo: .byte 1

.cseg
.org 0x0000
    rjmp setup

.org 0x0002
    rjmp isr_int0

.org 0x0020
    rjmp isr_tc0b

setup:
    ldi r16, high(RAMEND)
    out SPH, r16
    ldi r16, low(RAMEND)
    out SPL, r16

    sbi DDRB, LED_PIN
    cbi PORTB, LED_PIN

    cbi DDRD, BTN_PIN
    sbi PORTD, BTN_PIN

    ldi r16, 0
    sts contagem, r16
    ldi r16, 31
    sts intervalo, r16

    ldi r16, 0b00000101
    out TCCR0B, r16

    ldi r16, 0b00000001
    sts TIMSK0, r16

    ldi r16, 0b00000010
    out EICRA, r16

    ldi r16, 0b00000001
    out EIMSK, r16

    sei

main:
    rjmp main

isr_tc0b:
    push r16
    in r16, SREG
    push r16

    lds r16, contagem
    lds r17, intervalo

    inc r16
    sts contagem, r16

    cp r16, r17
    brne isr_tc0_fim

    sbi PINB, LED_PIN

    ldi r16, 0
    sts contagem, r16

isr_tc0_fim:
    pop r16
    out SREG, r16
    pop r16

    reti

isr_int0:
    push r16
    in r16, SREG
    push r16

    lds r16, intervalo

    ldi r17, 7
    cp r16, r17
    brne decrementa

    ldi r16, 31
    rjmp salva_intervalo

decrementa:
    subi r16, 6

salva_intervalo:
    sts intervalo, r16

    ldi r16, 0
    sts contagem, r16

    pop r16
    out SREG, r16
    pop r16

    reti