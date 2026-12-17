
;Declare três vetores com 8 posições de 8 bits (A1, A2 e A3) e um vetor de 3 posições de 8 bits (A4).
    ;Dica: utilize .DSEG e ".BYTE 8"
;Inicialize os vetores A2 e A3 com os valores de 1 até 8.
    ;Dica: utilize endereçamento indireto com pós incremento.
    ;Dica: Utilize um loop com 8 iterações.
;Some a primeira posição do A2 com a última do A3 e armazene na primeira do A1. Faça isso sucessivamente até que todas as posições sejam operadas.
    ;Dica: utilize endereçamento indireto com pós incremento para acessar o A1 e o A2 e endereçamento indireto com pré decremento para acessar o A3.
    ;Dica: Utilize um loop com 8 iterações.
;Some A2(1) e A3(4), A2(2) e A3(3), A2(6) e A3(7) e salve consecutivamente no A4.
    ;Dica: utilize endereçamento indireto com deslocamento para acessar o A2 e o A3 e endereçamento indireto com pós incremento para acessar o A4.
    ;Dica: Não utilize loop.

.INCLUDE <m328Pdef.inc>

.DSEG
.ORG SRAM_START
;Declare três vetores com 8 posições de 8 bits (A1, A2 e A3) e um vetor de 3 posições de 8 bits (A4).
    ;Dica: utilize .DSEG e ".BYTE 8"
A1: .BYTE 8
A2: .BYTE 8
A3: .BYTE 8
A4: .BYTE 3

.CSEG
.ORG 0x0000
start:
   
    ;Ponteiro X apontando para o inicio de A2
    ldi XL, LOW(A2)
    ldi XH, HIGH(A2)
    ;Ponteiro Y apontando para o inicio de A3
    ldi YL, LOW(A3)
    ldi YH, HIGH(A3)

   
    ldi r16, 1      
    ldi r17, 8     
    
    ldi r18, 1      
    ldi r19, 8    

loop_A2:
    st X+, r16      
    inc r16         
    dec r17        
    brne loop_A2    
    
loop_A3:
    st Y+, r18      
    inc r18         
    dec r19         
    brne loop_A3    

    
    ldi XL, LOW(A2)
    ldi XH, HIGH(A2)
    
    ldi ZL, LOW(A1)
    ldi ZH, HIGH(A1)
    
    ldi r20, 1      
    ldi r21, 8
loop_soma_A2_A3:
    ;Some a primeira posição do A2 com a última do A3 e armazene na primeira do A1. Faça isso sucessivamente até que todas as posições sejam operadas.
    ;Dica: utilize endereçamento indireto com pós incremento para acessar o A1 e o A2 e endereçamento indireto com pré decremento para acessar o A3.
    ;Dica: Utilize um loop com 8 iterações.
   
    ld r16, X+
    ld r18, -Y
    add r16, r18
    st Z+, r16
    inc r20
    dec r21
    brne loop_soma_A2_A3
    
 soma_a4:
    ;Some A2(1) e A3(4), A2(2) e A3(3), A2(6) e A3(7) e salve consecutivamente no A4.
    ;Dica: utilize endereçamento indireto com deslocamento para acessar o A2 e o A3 e endereçamento indireto com pós incremento para acessar o A4.
    ;Dica: Não utilize loop.
    
    ldi YL, LOW(A2)
    ldi YH, HIGH(A2)
    
    ldi ZL, LOW(A3)
    ldi ZH, HIGH(A3)

    
    ldi XL, LOW(A4)
    ldi XH, HIGH(A4)
    
    
    ldd r16, Y+0
    ldd r18, Z+3
    add r16, r18
    st X+, r16
    
    ldd r16, Y+1
    ldd r18, Z+3
    add r16, r18
    st X+, r16
    
    ldd r16, Y+5
    ldd r18, Z+6
    add r16, r18
    st X+, r16
fim:
    rjmp fim        ; trava execução aqui

