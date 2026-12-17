#import "@preview/klaro-ifsc-sj:0.1.0": report
#import "@preview/codelst:2.0.2": sourcecode
#set text(lang: "pt")
#set page(
  footer: "Engenharia de Telecomunicações - IFSC-SJ",
)

#show: doc => report(
  title: "Laboratório de Condutividade",
  subtitle: "Química",
  authors: ("Bernardo Souza Muniz, Eduardo Gerber Filho e Ygor Vinicius Martins",),
  date: "4 de Setembro de 2026",
  doc,
)

= Questão 1 
\
*Porque a água da rede pública de abastecimento tem maior condutividade elétrica que a água destilada?*
\

A água destilada passa um por um processo de purificação chamado de destilação, aonde é separada dos sais minerais (cálcio, magnésio e sódio, que formam íons na água), gases e demais produtos que antes estavam dissolvidos. Em contrapartida, a água da rede pública contém sais minerais e íons dissolvidos.

Como a condutividade elétrica na água depende da presença de partículas carregadas (íons) para que a corrente consiga ser transportada, a água da rede pública tende a ter maior condutividade elétrica quando comparada com a água destilada.

= Questão 2 
\
*É sabido que o cloreto de sódio no estado sólido comporta-se como isolante elétrico. 
\
\
(i) Explique esta observação sabendo que o mesmo é representado, através de modelos, como Na#super[+]Cl#super[-] (sólido). 
*

Quando o NaCl está no estado sólido, ele forma uma estrutura cristalina bem definida. O sódio ($"Na"^+$ ) e o Cloreto ($"Cl"^-$), que são os cátions e os ânions da estrutura, estão presos de maneira fixa no sólido por conta de forças eletrostáticas causadas pela atração de cargas opostas. 

Dessa forma, por mais que existam partículas carregadas na estrutura, elas não possuem mobilidade e consequentemente não há movimentação de elétrons ou íons. Como a condução elétrica depende da existência de carga livres para se mover e no NaCl sólido nem os íons nem os elétrons têm essa mobilidade, o cloreto de sódio no estado sólido não é condutor elétrico.
\
\
*(ii) Explique, usando equações de reações e as teorias de ligação e estrutura química, a condutividade elétrica e o processo químico que ocorre quando se dissolve cloreto de sódio em água.*
\

Ao adicionar água no sólido de NaCl com presença de cátions ($"Na"^+$ ) e ânions ($"Cl"^-$) é possível dissolver a estrutura que fixava as partículas com carga e não permitia a movimentação de elétrons. Quando a água entra em contato com o NaCl sólido, ocorre uma equação de *dissociação iônica*:
\

$ "NaCl(s)" -->^("H"_2"O") "Na"^+ "(aq)" + "Cl"^- "(aq)" $
\ 
Na molécula de $"H"_2"O"$, o oxigênio é parcialmente negativo e o hidrogênio é parcialmente negativo. Quando entra em contato com o NaCl, as moléculas de água orientam o oxigênio em direção aos cátions ($"Na"^+$ ) e os hidrogênios em direção ao ânions ($"Cl"^-$).
\
\
Por conta da atração devido a diferença de polaridade, as moléculas que antes estavam presa na superfície são separadas do sólido.

Com isso, as moléculas com carga positiva e negativa passam a ter livre mobilidade quando entram em contato com $"H"_2"O"$ e consequentemente consegue conduzir eletricidade.

\
*(iii) Que espécies iônicas podem ser encontradas na água do mar?*
\

A composição química da água salgada do mar de qualquer região do planeta tem 6 íons principais: Sódio ($"Na"^2$), Cloreto ($"Cl"^‑$), Magnésio ($"Mg"^(2+)$), Sulfato ($"SO"_4^(2‑)$), Cálcio ($"Ca"^(2+)$) e Potássio ($K^+$). Tais íons representam cerca de $99.2%$ da composição química total de íons.

Podem ser citados como íons minoritários (compondo cerca de $0.8%$ dos íons de água do mar) os seguintes elementos: Bicarbonato ($"HCO"_3^-$), Brometo ($"Br"^-$), Boratos: $"H"_3"BO"_3$ e $"B(OH)"_4^-$, Estrôncio $("Sr"^(2+))$ e Fluoreto $("F"^-)$ 
= Questão 3 
\
*Que espécies químicas estão presentes em soluções de NaOH e HCl 0,1 mol $"L"^(-1)$? Escreva equações iônicas para descrever as reações que produzem tais espécies.*

- *Solução de NaOH 0,1 mol $"L"^(-1)$:*
A equação iônica que descreve a solução é a seguinte:
\ 
$ 
"NaOH(s)" -->^("H"_2"O") "Na"^+ "(aq)" + "OH"^- "(aq)"
$
Com a dissociação completa, podemos ver as seguintes espécies de moléculas:
- Na⁺(aq): cátion sódio, hidratado
- OH⁻(aq): ânion hidróxido, hidratado
\

- *Solução de HCl 0,1 mol $"L"^(-1)$:*
A equação iônica que descreve a solução é a seguinte:
$
"HCl(g)" + "H"_2"O(l)" --> "H"_3"O"^+ "(aq)" + "Cl"^- "(aq)"
$
Com a equaçãoi completa, podemos ver as seguintes espécies de moléculas:

- H₃O⁺(aq): íon hidrônio
- Cl⁻(aq): ânion cloreto, hidratado

#pagebreak()
= Questão 4 
\
*Como você classificaria os álcoois etanol e propanol: eletrólitos fortes, fracos ou não eletrólitos? Considere as condutividades registradas para os álcoois puros e dissolvidos em água e justifique sua resposta.*
\
\
Os dados experimentais obtidos foram:
#align(center)[
  #table(
    columns: 2,
    inset: 6pt,
    align: (left, right),
    [*Substância*], [*Condutividade*],
    [Etanol puro], [5,22 mS/cm],
    [Etanol em água], [3,27 mS/cm],
    [Propanol puro], [3,00 mS/cm],
    [Propanol em água], [7,69 mS/cm],
  )
]

Tanto o etanol quanto o propanol são classificados como *não eletrólitos*, pois são compostos moleculares que, quando dissolvidos em água, permanecem predominantemente na forma de moléculas e não sofrem ionização significativa.

  #v(0.5em)

- *Para o etanol:*


    $
    "C"_2"H"_5"OH""(aq)" -> "C"_2"H"_5"OH""(aq)"
    $


- *Para o propanol:*

    $
    "C"_3"H"_7"OH""(aq)" -> "C"_3"H"_7"OH""(aq)"
    $

  

Assim, não há formação significativa de íons responsáveis pela condução elétrica. Os valores registrados experimentalmente não são, por si só, suficientes para classificar os álcoois como eletrólitos, pois a condutividade medida pode também sofrer influência da água, de impurezas e das condições experimentais.
\
\
*Portanto:*

  #align(center)[
    #rect(inset: 8pt)[Etanol: não eletrólito]
  
  #v(4pt) // Controla o espaçamento vertical entre as caixas
  
  #rect(inset: 8pt)[Propanol: não eletrólito]
  ]

#pagebreak()
  
= Questão 5
\ 
*Descreva e explique, em forma de texto e também usando equações de reações químicas, as propriedades de condutividade elétrica do ácido acético glacial e do mesmo dissolvido em água. Você classificaria o ácido acético como eletrólito forte, fraco ou não eletrólito?*
\

O ácido acético, de fórmula $"CH"_3"COOH"$, é uma substância molecular. No estado glacial, apresenta baixa disponibilidade de íons livres e, portanto, apresenta baixa condutividade elétrica.
\
\
Quando dissolvido em água, ocorre uma ionização parcial do ácido acético:

$
"CH"_3"COOH"("aq") + H_2O(l) <==> H_3O^+("aq") + "CH"_3"COO"^-("aq")
$

Os íons $H_3O^+$ e $"CH"_3"COO"^-$ são responsáveis pelo transporte de carga elétrica na solução. Entretanto, a ionização não ocorre completamente, permanecendo grande parte das moléculas na forma de $"CH"_3"COOH"$.

Dessa forma, o ácido acético conduz eletricidade em solução aquosa, mas sua condutividade é menor que a de um eletrólito forte de concentração comparável.
\
\
Portanto, o ácido acético é classificado como *eletrólito fraco*.

#pagebreak()

= Questão 6 
#linebreak()
*Você classificaria a sacarose como eletrólito forte, fraco ou não eletrólito? Justifique usando seus dados e as teorias de ligação e estrutura molecular.*

No experimento foram utilizados 0,58 mg de sacarose dissolvidos em água destilada, a uma temperatura de 17,7 °C. A condutividade medida foi de 37,98 µS/cm.

A sacarose, de fórmula $C_12H_22O_11$, é uma substância molecular formada predominantemente por ligações covalentes. Ao ser dissolvida em água, suas moléculas são dispersas no solvente, mas não sofrem dissociação ou ionização significativa em íons:

$
"C"_12"H"_22"O"_11(s) arrow "C"_12"H"_22"O"_11("aq")
$

Diferentemente de um composto iônico, a dissolução da sacarose não produz espécies carregadas em quantidade significativa. Portanto, ela não fornece íons livres suficientes para promover a condução elétrica da solução.

Embora tenha sido registrada uma condutividade de 37,98 µS/cm, esse valor não caracteriza a sacarose como eletrólito. A leitura experimental pode ser influenciada pela própria água, por impurezas e pelas condições de medição.

\
Portanto, a sacarose é classificada como *não eletrólito*.

  #pagebreak()

= Questão 7 
\
*Comparando os dados obtidos para as medidas de condutividade de ácido acético glacial, ácido acético em propanol e ácido acético em água, explique a influência dos solventes nas propriedades químicas dos sistemas e descreva suas respectivas representações através de equações químicas.*
\
\

Antes de abordarmos a questão em si, vamos dispor os dados relevantes para esta que forma obtidas ao decorrer dos experimentos realizados em laboratório:

#table(
  columns: 3,
  align: center + horizon, 

  [*Mistura*], [*Condutividade[S/$"cm"$]*], [*Temperatura [°C]*],
  [30 ml de Ácido acético 17 mol $"L"^(-1)$], [9,02 $mu$], [18,4],
  [15 ml de Ácido acético 17 mol $"L"^(-1)$ \ em 15 ml de Propanol ],[6,9 $mu$],[17,3],
  [15 ml de Ácido acético 17 mol $"L"^(-1)$ \ em 15 ml de água],[950 $mu$],[18,0]
)

Agora, precisamos definir como estes solventes afetam nossas medidas, principalmente a condutividade. Mas afinal de contas, o que é um solvente?

Solventes são componentes químicos que possuem capacidade para dissolver outras substâncias com o objetivo de formar soluções homogêneas. Esses componentes apresentam diversas características, a mais importante para a nossa análise sendo a polaridade. Tanto a água quanto o propanol utilizados em nosso experimento se caracterizam como polares próticos. Estes que são ideias para dissolver elementos como o ácido também utilizado em nosso experimento. 

Por fim, vamos expressar sua equação química, de forma simplificada, o ácido acético (Ácido) acaba doando seu hidrogênio para o propanol e para a água (Base), isso seguindo a ideia da Teoria ácido-base de Brønsted-Lowry. Logo:


- *Caso 15 ml de Ácido acético 17 mol $"L"^(-1)$ em 15 ml de Propanol:*
$ 
"CH"_3"COOH" + C_3H_8O <=> "CH"_3"COO"^- + C_3H_9O^+ 
$

- *Caso 15 ml de Ácido acético 17 mol $"L"^(-1)$ em 15 ml de água:*

$ 
"CH"_3"COOH" + H_2O <=> "CH"_3"COO"^- + H_3O^+ 
$

*Baseado em:*
- https://pt.khanacademy.org/science/quimica-ensino-medio/x57f96b935ba57f4b:untitled-48/x57f96b935ba57f4b:acidos-e-bases-de-arrhenius-e-de/a/bronsted-lowry-acid-base-theory
- https://www.abq.org.br/rqi/2014/762/RQI-762-pagina42-Artigo-Tecnico.pdf
- https://www.youtube.com/watch?v=ANkYqQsMZy0
- https://solven.com.br/mercado/o-uso-de-solventes-na-industria-quimica/


#pagebreak()
= Questão 8 

#pagebreak()

= Questão 9 
\
*Explique, usando equações de reações químicas e as teorias de ligação e de força de eletrólitos, as diferenças de condutividade elétrica observadas para os reagentes em separado e para os produtos formados nas reações 16 (HCl + NaOH) e 17 (ácidos acético e amônia em solução).*

Antes de abordarmos a questão em si, vamos dispor os dados obtidos nos experimentos 16 e 17:

#table(
  columns: 3,
  align: center + horizon, 

  [*Substância*], [*Condutividade[S/$"cm"$]*], [*Temperatura [°C]*],
  [15 ml de HCl 0,01 mol $"L"^(-1)$ em \ 15 ml de NaOH 0,01 mol $"L"^(-1)$], [2,83 m], [19,8],
  [15 ml de ácido acético 0,1 mol $"L"^(-1)$ \ em 15 ml $"NH"_3$ 0,1 mol $"L"^(-1)$],[4,72 m],[20,7],
  [15 ml de HCl 0,01 mol $"L"^(-1)$],[3,79 m],[-],
  [NaOH 0,01 mol $"L"^(-1)$],[6,5 m],[19,6],
  [15 ml de ácido acético 0,1 mol $"L"^(-1)$],[537 $mu$],[-],
  [15 ml $"NH"_3$ 0,1 mol $"L"^(-1)$],[682,0 $mu$],[20,2]
)

Com relações as equações químicas, estas vão seguir a mesma ideia da questão 7. Ou seja, os ácido irão doar seu atómos de hidrogênio (H). Portanto:

- *Item 16:*

$
"HCl" + "NaOH" <=> "NaCl" + "H"_2"O"
$

Obs: HCl doa seu hidrogênio, se junta ao NaOH formando $"H"_2"O"$, por conta do HCl ficar negativo e o NaOH positivo (Por conta da doação), eles se atraem, formando NaCl

- *Item 17:*

$
"CH"_3"COOH" + "NH"_3 <=> "CH"_3"COO"^- + "NH"_4^+
$

Em teoria, o item 16 deveria possuir uma maior condutividade, por conta tanto do NaCl quanto o $"H"_2"O"$ (Base e ácido fortes), entretanto por conta da diferença de concentração, isto é, o item 17 possui uma concentração de 0,1 mol, enquanto o item 16 possui uma concentração de 0,01 mol. Por conta disso, o item 16 apresentando elementos que são bases e ácidos fortes, o ácido e base do item 17 superam na questão de condutividade por conta de sua concentração molar.
\
\
*Baseado em:* 
- https://www.youtube.com/watch?v=hLPwoX2uohE
- https://www2.ufjf.br/nupis/files/2017/06/aula-conduto.pdf
- https://pt.khanacademy.org/science/quimica-ensino-medio/x57f96b935ba57f4b:untitled-48/x57f96b935ba57f4b:acidos-e-bases-de-arrhenius-e-de/a/bronsted-lowry-acid-base-theory

#pagebreak()

= Questão 10
\
*Sabendo que em condições levemente ácidas (pH entre 3 e 4) o íon Fe(III) é uma espécie responsável por condutividade elétrica elevada em solução aquosa, construa uma discussão a realização da reação 18 (Fe(III) + OH) ressaltando a formação de hidróxidos insolúveis de Fe(III) e explicando o perfil da curva de condutividade _versus_ volume de NaOH registrada na Figura 1.*

#figure(
  figure(
    image("qst10_grafico.png"),
    numbering: none,
    caption: [Elaborado pelo autor]
  ),
  caption: figure.caption([Condutividade em relação ao volume de NaOH], position: top)
)

Foi possível reparar tanto no experimento quanto pelo gráfico, que a nossa mistura estava tendendo a se estabilize por volta do valor de 23,27. Tendo em vista que a queda de condutividade progressivamente diminuía, assim evidenciando que esta estava por se estabilizar. 
