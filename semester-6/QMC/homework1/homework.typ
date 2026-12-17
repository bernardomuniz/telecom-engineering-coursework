#import "@preview/klaro-ifsc-sj:0.1.0": report
#import "@preview/codelst:2.0.2": sourcecode
#set text(lang: "pt")
#set page(
  footer: "Engenharia de Telecomunicações - IFSC-SJ",
)

#show: doc => report(
  title: "Porcentagem de Álcool na gasolina",
  subtitle: "Química",
  authors: ("Bernardo Souza Muniz, Eduardo Gerber Filho e Ygor Vinicius Martins",),
  date: "12 de Agosto de 2026",
  doc,
)

= Introdução

Dos produtos derivados através do processamento do petróleo, cerca de 15% do refinamento, destaca-se a gasolina. Tendo em vista que esta é utilizada nos mais diversos tipos de veículos, tais como os automóveis e aviões por exemplo. Tais transportes utilizam a gasolina como combustível por conta da natureza de seus motores, neste caso os motores de combustão interna, onde seu funcionamento se dá principalmente por conta de pequenas explosões que movem o pistão do motor.

A escolha particular da gasolina como combustível se dá por conta de 3 fatores principais:

1. Ponto de Ebulição relativamente baixo
2. Alta liberação de energia em sua combustão
3. Preço economicamente viável

Sua composição se dá através da mistura de hidrocarbonetos, em que estes por sua vez possuem de 6 a 10 carbonos em suas fórmula estruturais. 

A qualidade deste combustível é medida através do quão bem a gasolina pode resistir a compressão, etapa do motor de combustão interna, sem que esta sofra com a explosão. Para realizar-se a medição desta resistência, foi criado o índice de octanagem, em que este utiliza como parâmetros o isoctano e o n-heptano. O isoctano tem sua explosão no momento ideal, assim recebendo seu índice de octanagem com o valor 100, por outro lado o n-heptano recebe o valor 0. Ou seja, isoctano se trata do elemento mais resistente a compressão, enquanto o n-heptano se trata do menos resistente à compressão.

Assim, quando queremos aumentar a resistência da gasolina, acrescentamos compostos como o MTBE e o etanol. Entretanto, há uma regularização em como estes componentes são misturados na gasolina, em que uma gasolina de boa qualidade deve atender as especificações pré estabelecidas pela Resolução ANP nº 807/2020. Atualmente o percentual de etanol anidro permitido na composição da gasolina é de 32%. 

Caso uma unidade de abastecimento apresente especificações que não se enquadram no que é pré estabelecido, pode-se classificar 2 situações, a gasolina pode ser classificada como combustível não conforme, ou no pior dos casos como adulteração.

No caso de combustível não conforme, em geral se dá por conta de falhas na produção, armazenamento ou manuseio errôneo, e até mesmo a evaporação da gasolina, onde são casos acidentais e episódicos. Já a adulteração é constatada como crime, tendo em vista que esta é realizada de maneira proposital visando um maior lucro, no Brasil desde Janeiro de 2002 essa prática vem sido combatida através do Programa de Marcação Compulsória de Produtos, regulamentado atualmente pela Resolução ANP nº 902/2022. 

Sabendo das regulamentações a cerca do percentual de etanol permitido na gasolina, foi proposto pelo docente realizar uma experiência prática com o fim de realizar a medição do percentual de álcool presente na gasolina de um posto genérico. E através dessa medição realizar-se os devidos julgamentos a cerca de sua qualidade.
#pagebreak()

Este percentual será determinado através da seguinte equação:

$

V%_("álcool") = (V_("álcool")/V_("i_gasolina"))

$

Onde cada uma destas variáveis representam o seguinte aspecto:

- *$V%_("álcool")$:* Volume percentual de álcool presente na gasolina

- *$V_("álcool")$:* Volume inicial do álcool

- *$V_("i gasolina"):$* Volume inicial da gasolina

#pagebreak()

= Metodologia
Para realização do experimento, foram utilizados os seguintes materiais:
-  Proveta de 100 mL
- 100 mL de gasolina
- 100 mL de água

== Procedimento experimental

Para realizar o procedimento de experimentação do teor de álcool na gasolina, foram realizados duas aferições. Os passos são listados a seguir:\

+ Foi adicionado 50 mL de gasolina e 50 mL de água a uma proveta de 100 mL.

+ A proveta foi agitada até a formação de uma única fase líquida. Em seguida, o sistema permaneceu em repouso até a separação das duas fases, tornando-as visíveis como camadas distintas.

+ A porcentagem de álcool foi calculada a partir da leitura direta dos volumes de cada fase na escala graduada da proveta.

= Resultados e Discussão
A porcentagem de álcool foi calculada pela razão entre o volume de álcool extraído e o volume inicial de gasolina, multiplicada por 100. O resultado das duas amostras após seguir os passos do procedimento experimental está presente na Figura 1.

#figure(
  figure(
    rect(image("Screenshot_1.png", width:82%)),
    numbering: none,
    caption: [Resultado das amostras]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

== Resultado da amostra 1
Na primeira aferição (proveta da esquerda presente na Figura 1) foi registrado um volume de $67$ mL na fase inferior que contém a mistura de água com álcool extraído.
\
\
Calculando o volume de álcool:
$
V_("álcool") = V_("mistura") - V_("água") = 67 "mL" - 50 "mL" = 17 "mL"
$
O cálculo da porcentagem de álcool na primeira amostra resultou em:
$
V_1 = (17 "mL")/(50 "mL") times 100 = 34%
$

== Resultado da amostra 2
Na segunda aferição (proveta da direita presente na Figura 1) foi registrado um volume de $65$ mL na fase inferior que contém a mistura de água com álcool extraído.
\
\
Calculando o volume de álcool:
$
V_("álcool") = V_("mistura") - V_("água") = 65 "mL" - 50 "mL" = 15 "mL"
$
O cálculo da porcentagem de álcool na segunda amostra resultou em:
$
V_2 = (15 "mL")/(50 "mL") times 100 = 30%
$
== Cálculo da média das amostras
Com base nos valores obtidos nas amostras 1 e 2, foi realizado o cálculo da média da porcentagem de álcool:

$
overline(X) = (34 + 30)/2 = 32%
$
== Tabela de resultados
Foi elaborada uma tabela com os valores de porcentagem encontrados pelos demais grupos participantes do experimento. A média dos valores foi calculada para cada amostra a partir dos resultados de cada grupo.

#figure(
  figure(
    table(
      align: auto,
      columns: 3,
      [*Aferição*], [*Amostra 1*], [*Amostra 2 *],
      [I], [30%], [28%],
      [II], [34%], [30%],
      [III], [30%], [26%],
    ),
    numbering: none,
    caption: [Percentual de álcool medido nos postos A e B]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

- *Amostra 1*:
$
overline(X)_1 = (30  + 34 + 30)/3  approx 31.4 %
$
- *Amostra 2*:
$
overline(X)_2 = (28  + 30 + 26)/3  =  28 %
$

== Discussão


Analisando os dados coletados na Tabela 1, a Amostra 1 apresentou uma média geral de aproximadamente 31,4%, valor que se muito aproximado ao percentual exigido por lei, indicando que o combustível fornecido por este posto está em conformidade com as normas da ANP (considerando a margem de erro inerente à aferição visual). Em contrapartida, a Amostra 2 registrou uma média de 28%, revelando uma divergência considerável em relação ao padrão ideal de 32%.

Agora, quando abordamos os valores coletados nos experimentos obtidos individualmente, sem realizarmos as médias dos valores, percebe-se que na amostra 1 houve um teor de 34% de álcool. Entretanto, isso não significa necessariamente que o posto de onde a gasolina foi coletada adulterou o combustível.

Retomando os questionamentos estabelecidos na introdução, as inadequações nos combustíveis podem ter origens acidentais ou criminosas. Como a adulteração intencional geralmente visa aumentar o volume de álcool (por ser mais barato) para maximizar o lucro de forma ilícita, o teor inferior encontrado na Amostra 2 sugere tratar-se de um combustível "não conforme" em vez de "adulterado". Essa não conformidade pode ser reflexo de evaporação natural do álcool presente no líquido, tempo e condições de armazenamento do combustível no posto e até falhas no manuseio.

O primeiro motivo a ser apontado, seria por pequenas margens de erro que ocorrem no manuseio do álcool, isto é, por acidente a quantidade máxima passou levemente do permitido pela ANP, implicando em uma possível falha na produção e manuseio errôneo. Outro ponto seria por conta da evaporação inadequada, tendo em vista que a gasolina começa a evaporar por volta dos 50°C, enquanto o álcool inicia sua evaporação a 70°C.

Concomitantemente,outro possível motivo que pode ter causado esse valor seria por conta de erros de medição realizados ao decorrer do experimento. Estes erros podendo ser tanto na realização da mistura entre água e gasolina, ou seja, o volume das substâncias na proveta não era igual ao descrito. 

No momento da coleta da medição através das marcações da proveta, a superfície de líquidos no recipiente pode assumir a forma de "menisco", evento que ocorre devido a atração do líquido pelo vidro. Portanto, para realizar a medição correta, deve-se olhar para a parte inferior do menisco, caso contrário estará sendo realizada uma medição errônea.
#pagebreak()
= Conclusão 
#linebreak()
O experimento cumpriu o objetivo proposto de determinar o teor de álcool o presente em diferentes amostras de gasolina comercial, utilizando o método prático de separação de fases por adição de água. A partir dos testes realizados pela equipe, foi possível avaliar a qualidade dos combustíveis testados em relação ao limite regulatório de 32% estipulado pela legislação abordada. A metodologia demonstrou ser uma ferramenta acessível e eficaz para a inspeção da qualidade dos combustíveis utilizados no cotidiano.

= Referências


FOGAÇA, Jennifer Rocha Vargas.* Gasolina.* Disponível em: https://www.manualdaquimica.com/combustiveis/gasolina.htm. Acesso em: 12 ago. 2026.
\
\
ASSIS, Mariana. *Conselho aprova aumento de etanol na gasolina de 30% para 32% em meio à escalada da guerra no Oriente Médio.* Disponível em: https://g1.globo.com/economia/noticia/2026/07/14/conselho-aprova-aumento-de-etanol-na-gasolina-de-30percent-para-32percent.ghtml. Acesso em: 12 ago. 2026.
\
\
*Gasolina.* Disponível em https://www.gov.br/anp/pt-br/assuntos/producao-de-derivados-de-petroleo-e-processamento-de-gas-natural/producao-de-derivados-de-petroleo-e-processamento-de-gas-natural/gasolina. Acesso em 12 de ago. 2026.
\
\
FOGAÇA, Jennifer Rocha Vargas. *Determinação do teor de álcool na gasolina.* Disponível em: https://mundoeducacao.uol.com.br/quimica/determinacao-teor-alcool-na-gasolina.htm. Acesso em: 12 ago. 2026.
\
\
ONSV, Portal. *O combustível pode evaporar com o veículo estacionado?* Disponível em: https://www.onsv.org.br/comunicacao/blog/o-combustivel-pode-evaporar-com-o-veiculo-estacionado. Acesso em: 19 ago. 2026.
\
\
ALVES, Líria. *De olho no menisco*. Disponível em: https://educador.brasilescola.uol.com.br/estrategias-ensino/de-olho-no-menisco.htm. Acesso em: 19 ago. 2026.