 .ORG 0x0000
 RJMP setup

 .ORG 0x002
 RJMP isr_int0
 
 .ORG 0x0020
  RJMP isr_tc0b

.ORG 0x0034
       
setup:    
    ; Configura a PD2 como entrada com o pull-up ativo
    cbi DDRD, PD2
    sbi PORTD, PD2

    ; Inicializa o SSD ---------------------------------------------------
    sbi DDRC, PC4	    ; Configura PC5 (segmento G) como saida ...
    sbi PORTC, PC4	    ; ... e apaga 
    sbi DDRC, PC5	    ; Configura PC6 (DP) como saida ...
    sbi PORTc, PC5	    ; ... e apaga 
    ldi R17,0xFF	  
    out DDRB, R17	    ; configura PBx como saida ...
    out PORTB, R17	    ; ... e apaga os segmentos do display
    ; --------------------------------------------------------------------
    
    ldi R16, 0b0000_0010
    sts EICRA, R16
    sbi EIMSK, int0

    
    ldi R17, 0b00000101 ;TC0 com prescaler de 1024, a 16 MHz gera
    out TCCR0B, R17 ; uma interrup¸c~ao a cada 16,384 ms
    LDI R17, 1
    sts TIMSK0, R17
    
    sei ; habilita as interrup¸c~oes globais
    
   
    clr r16
    clr r17

main:
    rjmp main    
    
	
;---------------------------------------------------------------------------
; SUB-ROTINA: Decodifica um valor de 0 a 15 passado como parametro no R16 e 
;             escreve em um display anodo comum com a seguinte ligacao:
; Seguimento:  G   F  ...  A
; Pino:       PB2 PC5 ... PC0
;---------------------------------------------------------------------------
ssd_decode:
  push ZH            ; Guarda contexto
  push ZL        
  push r0        
  in r0,SREG   
  push r0      

  ldi  ZH,HIGH(Tabela<<1) 
  ldi  ZL,LOW(Tabela<<1)  
  add  ZL,R16             
  brcc le_tab             
  inc  ZH    

le_tab:     
  lpm  R0,Z      ; Le tabela de decoficacao

  sbi PORTC, PC4 ; Escreve G
  sbrs R0, 6
  cbi PORTC, PC4

  out PORTB, R0  ; Escreve A .. F      

  pop r0         ; Recupera contexto
  out SREG, r0
  pop r0
  pop ZL
  pop ZH    

  ret

;---------------------------------------------------------------------------
;   Tabela p/ decodificar o display: como cada endereco da memoria flash e 
; de 16 bits, acessa-se a parte baixa e alta na decodificacao
;---------------------------------------------------------------------------
Tabela: .dw 0x7940, 0x3024, 0x1219, 0x7802, 0x1800, 0x0308, 0x2146, 0x0E06
;             1 0     3 2     5 4     7 6     9 8     B A     D C     F E  
;===========================================================================

 
 
 
 
;===========================================================================
;Rotina para resetar imediatamente ao pressionar o botão
;===========================================================================
isr_int0:
    ;salva contexto
    push r16
    in r16, SREG
    push r16
    
    sbic PIND, PD2 ;Pula se PIND.2 == 0 (Pressionado)
    rjmp check_nao_press ;Se não pressionado, vai checar o outro botão
    
    rjmp check_press
    
check_press:
    ldi r16,0 ;carrega um novo valor no r16
    rcall ssd_decode ;atualiza o valor do r16 no ssd
    rjmp fim_int0
    
check_nao_press:
    rjmp fim_int0
    
fim_int0:
    ;salva contexto
    pop r16
    out SREG,r16
    pop r16
    reti

    
;===========================================================================
;Rotina para atrasar a escrita no SSD a cada 2s
;===========================================================================
isr_tc0b:
    push r16
    push r17
    in r16, SREG ;contexto salvo no r16
    push r16
    
    inc r17
    cpi r17, 124 ;124 * 16,384 = 2031,616ms
    BRNE fim
    
    rcall ssd_decode
    inc r16 ;incrementa o r16 depois de contar 124 vezes na interrupção - aprox = 2s
    cpi r16, 10 ; verifica se o r16 é igual a 10
    brne fim;vá parafim se a comparação não for igual
    clr r16 ;se for igual zera o r16

fim:
    ;salva contexto
    pop r16
    out SREG, r16
    pop r17
    pop r16
    reti