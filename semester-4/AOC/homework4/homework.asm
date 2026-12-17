
.INCLUDE <m328Pdef.inc>

.DSEG
.ORG SRAM_START
A: .BYTE 1
B: .BYTE 1
C: .BYTE 1

.CSEG
.ORG 0x0000
    RJMP start

start:
   
    LDI R16, (1 << DDB0)
    OUT DDRB, R16

    LDI R16, 0
    OUT DDRD, R16
    LDI R16, (1 << PD3)
    OUT PORTD, R16

   
    LDI XL, LOW(A)
    LDI XH, HIGH(A)

    LDI R16, 0
    ST X, R16

loop_botaopressionado:
    SBIC PIND, PD3       
    RJMP botaopressionado
    LDI R16, 0
    ST X, R16
    OUT PORTB, R16
    RJMP loop_botaopressionado

botaopressionado:
    LD R16, X
    INC R16
    ST X, R16
    OUT PORTB, R16
    RCALL delay200ms
    RJMP loop_botaopressionado

delay200ms:
    LDI R18, 8
outer:
    LDI R19, 255
mid:
    LDI R20, 255
inner:
    NOP
    DEC R20
    BRNE inner
    DEC R19
    BRNE mid
    DEC R18
    BRNE outer
    RET
