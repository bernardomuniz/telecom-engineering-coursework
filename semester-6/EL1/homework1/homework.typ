#import "@preview/klaro-ifsc-sj:0.1.0": report
#import "@preview/codelst:2.0.2": sourcecode
#set text(lang: "pt")
#set page(
  footer: "Engenharia de Telecomunicações - IFSC-SJ",
)

// Vírgula decimal nas equações: escreva 0.4 dentro de $...$ e o PDF mostra 0,4
#show math.equation: it => {
  show regex("\d+\.\d+"): num => {
    show ".": "," + h(0pt)
    num
  }
  it
}

#show: doc => report(
  title: "Amplificador não inversor com 741 em +14V",
  subtitle: "Eletrônica I",
  authors: ("Bernardo Souza Muniz e Eduardo Gerber Filho.",),
  date: "27 de Novembro de 2026",
  doc,
)
= Introdução

Este trabalho apresenta o projeto e a simulação de um amplificador não inversor com o AmpOp 741, alimentado por fonte simples de +14 V e com acoplamento CA. A alimentação vem de um regulador série básico, formado por um transistor NPN de passagem, um 741 como amplificador de erro e um diodo zener como referência.



O documento apresenta o dimensionamento do amplificador, a descrição do regulador, a lista de materiais e o fechamento e, por fim, as simulações no PSIM do amplificador isolado e do amplificador alimentado pelo regulador.

#pagebreak()

= Parte 1 - Amplificador

O amplificador é um não inversor com um único AmpOp 741, alimentado por fonte simples de +14 V. A figura a seguir mostra o circuito com os valores adotados:

#figure(
  figure(
    rect(image("pictures/esquematico-amplificador.png", width: 100%)),
    numbering: none,
    caption: [Esquema do amplificador não inversor com 741 em +14 V]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)
\
A função de cada componente:

- *$R_s$:* resistência interna do gerador (dado do problema, não é montada);
- *$C_"in"$:* capacitor de acoplamento de entrada; bloqueia a componente CC e forma um polo passa-altas com a resistência de entrada;
- *$R_1$, $R_2$ e $C_B$:* divisor resistivo que fixa $V_"ref"$ em metade da alimentação; $C_B$ filtra a ondulação e o ruído da fonte nessa referência;
- *$R_3$:* polariza a entrada não inversora com $V_"ref"$ e define a resistência de entrada do amplificador;
- *$R_f$ e $R_g$:* definem o ganho de tensão na banda média;
- *$C_g$:* em série com $R_g$, torna o ganho CC unitário (saída quiescente em $V_"ref"$) e forma um polo passa-altas;
- *$C_f$:* em paralelo com $R_f$, define o corte superior da banda;
- *$C_"out"$: *capacitor de acoplamento de saída; impede a passagem da componente CC para $R_L$ e forma outro polo passa-altas com ela;
- *Desacoplamento (não desenhado):* capacitor cerâmico de 100 nF entre o pino 7 e o GND, junto ao CI.

#pagebreak()

== Dados de partida

A tabela a seguir reúne as especificações do projeto dadas pelo roteiro de testes: 

#figure(
  figure(
    table(
      columns: 2,
      align: (left + horizon, center + horizon),
      table.header(
        [*Especificação*], [*Valor*],
      ),
      [Topologia do amplificador], [Não inversor, 741, acoplamento CA],
      [Alimentação do amplificador ($V_"CC"$)], [+14 V, fonte simples],
      [Tensão de entrada $v_g$ (pico)], [400 mV],
      [Tensão de saída $v_o$ em $R_L$ (pico)], [5 V],
      [Resistência de carga $R_L$], [820 Ω],
      [Banda passante (−3 dB)], [100 Hz a 10 kHz],
      [Resistência interna do gerador $R_s$], [50 Ω],
      [Tolerância (ganho e cortes)], [±10 %],
    ),
    numbering: none,
    caption: [Especificações do amplificador]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

A tabela a seguir reúne os parâmetros do 741 usados no projeto, retirados da folha de dados do LM741. 

#figure(
  figure(
    table(
      columns: 3,
      align: (left + horizon, center + horizon, center + horizon),
      table.header(
        [*Parâmetro*], [*Condição*], [*Valor*],
      ),
      [Tensão máxima de alimentação], [—], [±18 V],
      table.cell(rowspan: 2)[Excursão de saída em \ relação aos trilhos],
        [$V_S = ±15$ V, $R_L >= 10$ kΩ], [±12 V (mín.) / ±14 V (típ.)],
        [$V_S = ±15$ V, $R_L >= 2$ kΩ], [±10 V (mín.) / ±13 V (típ.)],
      [Faixa de modo comum], [$T_"AMIN" <= T_A <= T_("AMAX")$], [±12 V (mín.) / ±13 V (típ.)],
      [Slew rate], [$T_A = 25 °"C"$, ganho unitário], [0,5 V/µs],
      [Produto ganho-banda], [$T_A = 25 °"C"$], [1,5 MHz],
      [Ganho de tensão em \ malha aberta], [$R_L >= 2$ kΩ], [200 V/mV (típ.)],
      [Corrente de saída \ (curto-circuito)], [$T_A = 25 °"C"$], [25 mA],
      [Corrente quiescente], [$T_A = 25 °"C"$], [1,7 mA (típ.) / 2,8 mA (máx.)],
      
    ),
    numbering: none,
    caption: [Especificações do Amplificador Operacional 741]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)



== Ganho necessário

O ganho de tensão na banda média é a razão entre as amplitudes especificadas de saída e de entrada:

$ 
A_v = v_o / v_g = (5 "V") / (0.4 "V") = 12.5 "V/V" 
$

#pagebreak()
== Viabilidade do 741

*Excursão de saída:* com a saída polarizada em $V_"ref" = 7$ V e amplitude de 5 V de pico:

$ v_"O,máx" = V_"ref" + V_p = 7 + 5 = 12 "V" quad quad v_"O,mín" = V_"ref" - V_p = 7 - 5 = 2 "V" $

A saída precisa chegar a 2 V de cada trilho. Pela folha de dados ($R_L >= 2$ kΩ), a distância típica até o trilho é de 2 V: o 741 atende apenas no valor típico, sem folga, por isso esse é o ponto crítico do projeto.

\
*Slew rate:*

$ "SR"_"mín" = 2 pi f_H V_p = 2 pi dot 10 "kHz" dot 5 "V" = 0.31 "V/µs" < 0.5 "V/µs" $

*Produto ganho-banda:*

$ f_"CL" = "GBW" / A_v = (1.5 "MHz") / 12.5 = 120 "kHz" > 10 "kHz" $

*Corrente de saída:*

$ I_"o,p" = V_p / R_L = (5 "V") / (820 "Ω") = 6.1 "mA" < 25 "mA" $

== Polarização

Com $R_1 = R_2 = 10$ kΩ:

$ V_"ref" = V_"CC" R_2 / (R_1 + R_2) = 14 "V" dot (10 "kΩ") / (20 "kΩ") = 7 "V" $

$ I_"div" = V_"CC" / (R_1 + R_2) = (14 "V") / (20 "kΩ") = 0.7 "mA" $


$ C_B >= 1 / (2 pi (R_1 parallel R_2) f_B) = 1 / (2 pi dot 5 "kΩ" dot 1 "Hz") = 31.8 "µF" quad -> quad C_B = 100 "µF" $

$R_3$ define a resistência de entrada e foi escolhido muito maior que $R_s$:

$ R_"in" approx R_3 = 100 "kΩ" >> R_s = 50 "Ω" $

== Resistores de ganho

Adotando $R_g = 10$ kΩ:

$ A_v = 1 + R_f / R_g quad -> quad R_f = R_g (A_v - 1) = 10 "kΩ" dot (12.5 - 1) = 115 "kΩ" $

Adotou-se o valor comercial $R_f = 110$ kΩ :

$ A = 1 + (110 "kΩ") / (10 "kΩ") = 12 "V/V" $

== Resistência de entrada e efeito de Rs

$ v_"in" / v_g = R_"in" / (R_s + R_"in") = (100 "kΩ") / (100.05 "kΩ") = 0.9995 $

$ v_o / v_g = A dot v_"in" / v_g = 12 dot 0.9995 = 11.99 "V/V" quad (-4 "%") $


== Corte inferior



$ C_"in" = 1 / (2 pi (R_s + R_"in") f_L) = 1 / (2 pi dot 100.05 "kΩ" dot 100 "Hz") = 15.9 "nF" quad -> quad 15 "nF" $

$ C_g >= 1 / (2 pi R_g dot 10 "Hz") = 1 / (2 pi dot 10 "kΩ" dot 10 "Hz") = 1.59 "µF" quad -> quad 22 "µF" $

$ C_"out" >= 1 / (2 pi R_L dot 10 "Hz") = 1 / (2 pi dot 820 "Ω" dot 10 "Hz") = 19.4 "µF" quad -> quad 220 "µF" $

Com os valores comerciais, os polos ficam em:

$ f_"Cin" = 106 "Hz" quad quad f_"Cg" = 0.72 "Hz" quad quad f_"Cout" = 0.88 "Hz" $


== Corte superior

$ C_f = 1 / (2 pi R_f f_H) = 1 / (2 pi dot 110 "kΩ" dot 10 "kHz") = 144.7 "pF" quad -> quad 150 "pF" $

Limite imposto pelo produto ganho-banda com o ganho final:

$ f_"CL" = "GBW" / A = (1.5 "MHz") / 12 = 125 "kHz" $

Como $f_"CL"$ está só 13 vezes acima do corte, os dois efeitos foram calculados juntos, com o ganho em malha fechada do 741:

$ A_f = A_i / (1 + A_i \/ A_"OL") $

O resultado é $f_H = 9.27$ kHz.

== Banda resultante

Combinando os polos inferiores e superiores com os valores comerciais:

#figure(
  figure(
    table(
      columns: 4,
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        [*Parâmetro*], [*Especificado*], [*Calculado*], [*Erro*],
      ),
      [Ganho $v_o \/ v_g$ em 1 kHz], [12,5 V/V], [11,85 V/V], [−5,2 %],
      [Corte inferior], [100 Hz], [103,7 Hz], [+3,7 %],
      [Corte superior], [10 kHz], [9,27 kHz], [−7,3 %],
    ),
    numbering: none,
    caption: [Resposta do amplificador com os valores comerciais]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

Todos os valores ficam dentro da tolerância de ±10 %.


== Consumo do amplificador

Corrente média (com $I_Q$ típica) e de pico (com $I_Q$ máxima):

$ I_"CC,méd" = I_Q + I_"div" + I_"o,p" / pi = 1.7 + 0.7 + 6.1 / pi = 4.3 "mA" $

$ I_"CC,pico" = I_Q + I_"div" + I_"o,p" = 2.8 + 0.7 + 6.1 = 9.6 "mA" $

Com margem de segurança de 2 vezes, a corrente de carga do regulador é:

$ I_"reg" = 2 dot 9.6 "mA" approx 20 "mA" $

== Potências e especificações

$ P = V^2 / R quad ("CC") quad quad quad P = V_p^2 / (2 R) quad ("senoidal") $

#figure(
  figure(
    table(
      columns: 5,
      align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        [*Resistor*], [*Valor*], [*Tensão*], [*Potência*], [*Potência nominal*],
      ),
      [$R_1$], [10 kΩ], [7 V (CC)], [4,9 mW], [1/4 W],
      [$R_2$], [10 kΩ], [7 V (CC)], [4,9 mW], [1/4 W],
      [$R_3$], [100 kΩ], [0,4 V (pico)], [0,8 µW], [1/4 W],
      [$R_f$], [110 kΩ], [4,6 V (pico)], [96 µW], [1/4 W],
      [$R_g$], [10 kΩ], [0,4 V (pico)], [8 µW], [1/4 W],
      [$R_L$], [820 Ω], [5 V (pico)], [15,2 mW], [1/4 W],
    ),
    numbering: none,
    caption: [Potência dissipada nos resistores]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

Todos os resistores podem ser de 1/4 W. No 741:

$ P_"741" = V_"CC" I_Q + V_"CC"^2 / (2 pi^2 R_L) = 14 "V" dot 2.8 "mA" + 12.1 "mW" = 51.3 "mW" $

#pagebreak()

= Parte 2 - Regulador série básico

O regulador fornece a tensão de +14 V que alimenta exclusivamente o amplificador da Parte 1. 

#figure(
  figure(
    rect(image("pictures/esquematico-regulador.png", width: 100%)),
    numbering: none,
    caption: [Esquema do regulador série básico de +14 V]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)
\
A função de cada componente:

- *$Q_1$:* transistor NPN de passagem, em configuração seguidor de emissor (coletor comum), de média potência e com dissipador se o cálculo térmico indicar.
- *$U_2$ (741):* amplificador de erro, alimentado pela tensão não regulada $V_"nr"$.
- *$D_Z$ e $R_Z$:* referência de tensão; $R_Z$ polariza o zener a partir de $V_"nr"$.
- *$R_4$, $P_1$ e $R_5$:* divisor de amostragem da saída; o trimpot $P_1$ permite ajustar a saída em +14 V.
- *$R_B$:* limita a corrente que o 741 fornece à base de $Q_1$.
- *$C_1$ e $C_2$:* respectivamente, capacitor de filtro da entrada não regulada e capacitor de saída, que melhora a estabilidade e a resposta a transitórios.
#pagebreak()

= Parte 3 - Fechamento

== Lista de materiais
Lista de materiais do amplificador:
#figure(
  figure(
    table(
      columns: (auto, auto, auto, auto, auto, 1fr),
      align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
      table.header(
        [*Designação*], [*Valor \ calculado*], [*Valor \ comercial*], [*Tolerância*], [*Potência \ ou tensão*], [*Código \ comercial*],
      ),
      [741], [—], [LM741], [—], [±18 V (máx.)], [LM741CN],
      [$R_1$, $R_2$], [—], [10 kΩ], [1 %], [1/4 W], [marrom-preto-preto \ vermelho-marrom],
      [$R_3$], [≥ 5 kΩ], [100 kΩ], [1 %], [1/4 W], [marrom-preto-preto \ laranja-marrom],
      [$R_f$], [115 kΩ], [110 kΩ], [1 %], [1/4 W], [marrom-marrom \ preto-laranja-marrom],
      [$R_g$], [—], [10 kΩ], [1 %], [1/4 W], [marrom-preto-preto \ vermelho-marrom],
      [$R_L$], [820 Ω], [820 Ω], [1 %], [1/4 W], [cinza-vermelho-preto \ preto-marrom],
      [$C_"in"$], [15,9 nF], [15 nF], [10 %], [63 V], [153K],
      [$C_B$], [≥ 31,8 µF], [100 µF], [20 %], [25 V], [Impresso],
      [$C_g$], [≥ 1,59 µF], [22 µF], [20 %], [25 V], [Impresso],
      [$C_"out"$], [≥ 19,4 µF], [220 µF], [20 %], [25 V], [Impresso],
      [$C_f$], [144,7 pF], [150 pF], [5 %], [50 V], [151J],
      [$C_"desac"$], [—], [100 nF], [10 %], [50 V], [104K],
    ),
    numbering: none,
    caption: [Lista de materiais do amplificador]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

Lista de materiais do regulador:

#figure(
  figure(
    table(
      columns: (auto, auto, auto, auto, 1fr),
      align: (center + horizon, center + horizon, center + horizon, center + horizon, left + horizon),
      table.header(
        [*Designação*], [*Valor*], [*Tolerância*], [*Potência \ ou tensão*], [*Código \ comercial*],
      ),
      [$U_1$], [741], [—], [±18 V (máx.)], [LM741CN],
      [$Q_1$], [NPN de média potência], [—], [80 V / 1,5 A], [BD139],
      [$Z_2$], [7 V], [5 %], [1/2 W], [—],
      [$R_6$], [1 kΩ], [1 %], [1/2 W], [marrom-preto-preto \ marrom-marrom],
      [$R_8$, $R_9$], [10 kΩ], [1 %], [1/4 W], [marrom-preto-preto \ vermelho-marrom],
      [$R_10$], [110 Ω], [1 %], [1/4 W], [marrom-preto-preto \ preto-marrom],
    ),
    numbering: none,
    caption: [Lista de materiais do regulador]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

== Valores recalculados

Tensão de saída do regulador com os valores do esquema:

$ V_o = V_Z (1 + R_8 / R_9) = 7 "V" dot (1 + (10 "kΩ") / (10 "kΩ")) = 14 "V" $

Comparação dos valores recalculados com a especificação:

#figure(
  figure(
    table(
      columns: 4,
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        [*Parâmetro*], [*Especificado \ ou limite*], [*Recalculado*], [*Situação*],
      ),
      [Ganho $v_o \/ v_g$ em 1 kHz], [12,5 V/V ± 10 %], [11,85 V/V (−5,2 %)], [Atende],
      [Amplitude de saída], [5 V ± 10 %], [4,74 V (−5,2 %)], [Atende],
      [Corte inferior], [100 Hz ± 10 %], [103,7 Hz (+3,7 %)], [Atende],
      [Corte superior], [10 kHz ± 10 %], [9,27 kHz (−7,3 %)], [Atende],
      [Saída do regulador], [14 V], [14 V], [Atende],
      [Maior potência em resistor], [250 mW], [15,2 mW ($R_L$)], [Atende],
      [Potência no 741], [500 mW], [51,3 mW], [Atende],
    ),
    numbering: none,
    caption: [Valores recalculados com os componentes comerciais]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

== Hipóteses simplificadoras e margens de segurança

#figure(
  figure(
    table(
      columns: 4,
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        [*Item*], [*Exigido*], [*Adotado*], [*Margem*],
      ),
      [Corrente de carga do regulador], [9,6 mA], [20 mA], [2×],
      [Tensão nominal dos eletrolíticos], [14 V], [25 V], [1,8×],
      [Potência dos resistores], [15,2 mW], [250 mW], [16×],
      [Potência no 741], [51,3 mW], [500 mW], [10×],
      [Corrente de saída do 741], [6,1 mA], [25 mA], [4×],
      [Slew rate], [0,31 V/µs], [0,5 V/µs], [1,6×],
      [Polos secundários do corte inferior], [≤ 10 Hz], [0,72 Hz e 0,88 Hz], [> 10×],
      [Excursão de saída], [2 V do trilho], [2 V (típ.)], [Sem margem],
    ),
    numbering: none,
    caption: [Margens de segurança do projeto]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

= Simulação 

== Amplificador Isolado
=== Resultados experimentais: resposta em frequência

A resposta em frequência foi medida com o osciloscópio, mantendo a carga $R_L$ = 820\Ω conectada à saída. O Canal 1 foi utilizado para medir a tensão do gerador em relação ao terra, e o Canal 2 para medir a tensão sobre $R_L$. Todas as amplitudes registradas nesta etapa são valores pico a pico ($V_"pp"$).


#figure(
  table(
    columns: (1fr, 1.25fr, 1.25fr, 1fr, 1fr),
    align: (center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    table.header(
      [*Frequência (Hz)*], [*Canal 1 (mVpp)*], [*Canal 2 (Vpp)*], [*Ganho (V/V)*], [*Ganho (dB)*],
    ),
      [10], [44,8], [0,512], [11,43], [21,16],
      [20], [46,4], [1,000], [21,55], [26,67],
      [30], [45,6], [1,400], [30,70], [29,74],
      [40], [43,2], [1,760], [40,74], [32,20],
      [50], [42,4], [2,120], [50,00], [33,98],
      [60], [44,8], [2,400], [53,57], [34,58],
      [70], [44,0], [2,580], [58,64], [35,36],
      [80], [44,8], [2,840], [63,39], [36,04],
      [90], [42,4], [3,060], [72,17], [37,17],
      [100], [44,0], [3,240], [73,64], [37,34],
      [200], [44,8], [3,960], [88,39], [38,93],
      [300], [44,8], [4,160], [92,86], [39,36],
      [400], [45,6], [4,240], [92,98], [39,37],
      [500], [43,2], [4,320], [100,00], [40,00],
      [600], [45,6], [4,320], [94,74], [39,53],
      [700], [44,0], [4,320], [98,18], [39,84],
      [800], [44,0], [4,320], [98,18], [39,84],
      [900], [48,8], [4,320], [88,52], [38,94],
      [1000], [43,2], [4,320], [100,00], [40,00],
      [2000], [47,2], [4,240], [89,83], [39,07],
      [3000], [50,4], [4,160], [82,54], [38,33],
      [4000], [49,6], [4,240], [85,48], [38,64],
      [5000], [44,0], [3,920], [89,09], [39,00],
      [6000], [45,6], [3,760], [82,46], [38,32],
      [7000], [48,0], [3,600], [75,00], [37,50],
      [8000], [44,0], [3,360], [76,36], [37,66],
      [9000], [47,2], [3,120], [66,10], [36,40],
      [10000], [47,2], [2,960], [62,71], [35,95],
      [20000], [44,0], [1,600], [36,36], [31,21],
      [30000], [47,2], [1,000], [21,19], [26,52],
  ),
  caption: [Medições experimentais e ganho calculado em cada frequência]
)

#pagebreak()
=== Diagrama de Bode e frequências de corte

O gráfico apresenta o ganho calculado em decibéis em função da frequência, com eixo horizontal logarítmico. A linha de referência de −3 dB foi determinada a partir do ganho médio da banda média.

#figure(
  image("grafico_bode_amplificador.png", width: 110%),
  caption: [Diagrama de Bode de magnitude obtido a partir das medições experimentais]
)

A interpolação entre os pontos medidos adjacentes ao nível de −3 dB resultou em frequência de corte inferior aproximada de $f_L = 85,5$ Hz e frequência de corte superior aproximada de $f_H = 8,77$ kHz. A interpolação foi realizada em escala logarítmica de frequência, coerente com a representação do diagrama de Bode.

#figure(
  table(
    columns: 4,
    align: (left + horizon, center + horizon, center + horizon, center + horizon),
    table.header([*Parâmetro*], [*Especificado*], [*Medido/estimado*], [*Erro relativo*]),
    [Ganho em banda média], [11,85 V/V (cálculo do projeto)], [96,43 V/V], [+713,7 %],
    [Corte inferior], [100 Hz], [85,5 Hz], [-14,5 %],
    [Corte superior], [10 kHz], [8,77 kHz], [-12,3 %],
  ),
  caption: [Comparação entre os resultados calculados e experimentais]
)

#pagebreak()
=== Simulação teórica do Amplificador utilizando PSIM
O amplificador foi simulado no PSIM com $v_g = 400$ mV de pico e alimentação por uma fonte ideal de 14 V, conforme o circuito a seguir:

#figure(
  figure(
    rect(image("pictures/circuito-amp.png", width: 100%)),
    numbering: none,
    caption: [Esquema do amplificador não inversor com 741 em +14 V na plataforma PSIM]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

A tensão sobre $R_L$ é mostrada a seguir. Depois do transitório de energização, causado pela carga dos capacitores, a saída se estabiliza em cerca de 4,75 V de pico:

#figure(
  figure(
    rect(image("pictures/grafico-vrl-amp.png", width: 100%)),
    numbering: none,
    caption: [Tensão na carga RL do amplificador isolado]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

#pagebreak()
A saída do 741, antes de $C_"out"$, varia entre cerca de 2,2 V e 11,8 V, centrada em $V_"ref" = 7$ V e sem ceifamento:

#figure(
  figure(
    rect(image("pictures/grafico-vrl1-amp.png", width: 100%)),
    numbering: none,
    caption: [Tensão na saída do 741 do amplificador isolado]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

O ganho obtido na simulação é:

$ v_o / v_g = (4.75 "V") / (0.4 "V") approx 11.9 "V/V" $

== Simulação teórica do Amplificador e Regulador utilizando PSIM

Em seguida, a fonte ideal de 14 V foi substituída pelo regulador da Parte 2.

#figure(
  figure(
    rect(image("pictures/circuito-amp-reg.png", width: 100%)),
    numbering: none,
    caption: [Esquema do amplificador alimentado pelo regulador na plataforma PSIM]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

#pagebreak()
A tensão sobre $R_L$ ficou igual à do amplificador isolado, com cerca de 4,75 V de pico:

#figure(
  figure(
    rect(image("pictures/grafico-amp-reg-vrl.png", width: 100%)),
    numbering: none,
    caption: [Tensão na carga RL do amplificador alimentado pelo regulador]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

A saída do 741 variou entre cerca de 1,9 V e 11,4 V, sem ceifamento. O nível médio ficou em cerca de 6,7 V, um pouco abaixo dos 7 V da simulação isolada, o que indica que o regulador entregou cerca de 13,3 V ao amplificador ($V_"ref" = V_"CC" \/ 2$):

#figure(
  figure(
    rect(image("pictures/grafico-amp-reg-vrl1.png", width: 100%)),
    numbering: none,
    caption: [Tensão na saída do 741 do amplificador alimentado pelo regulador]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

#pagebreak()
A tabela a seguir resume as duas simulações:

#figure(
  figure(
    table(
      columns: 4,
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      table.header(
        [*Parâmetro*], [*Especificado*], [*Amplificador \ isolado*], [*Amplificador \ + regulador*],
      ),
      [Amplitude em $R_L$], [5 V], [4,75 V], [4,75 V],
      [Ganho $v_o \/ v_g$], [12,5 V/V], [11,9 V/V], [11,9 V/V],
      [Faixa da saída do 741], [—], [2,2 V a 11,8 V], [1,9 V a 11,4 V],
      [Nível médio da saída do 741], [7 V], [7,0 V], [6,7 V],
    ),
    numbering: none,
    caption: [Resumo dos resultados das simulações no PSIM]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)


= Conclusão

O amplificador não inversor com 741 em fonte simples de +14 V atendeu às especificações do projeto. Os cálculos com valores comerciais resultaram em ganho de 11,85 V/V e banda de 103,7 Hz a 9,27 kHz, dentro da tolerância de ±10 %. A simulação no PSIM confirmou o ganho, com cerca de 4,75 V de pico sobre a carga de 820 Ω para 400 mV na entrada.

Alimentado pelo regulador série, o amplificador manteve a mesma tensão na carga, mesmo com a alimentação em cerca de 13,3 V, o que mostra que o conjunto funciona.