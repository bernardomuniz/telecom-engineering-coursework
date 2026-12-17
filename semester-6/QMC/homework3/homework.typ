#import "@preview/klaro-ifsc-sj:0.1.0": report
#import "@preview/codelst:2.0.2": sourcecode
#set text(lang: "pt")
#set page(
  footer: "Engenharia de Telecomunicações - IFSC-SJ",
)

#show: doc => report(
  title: "Determinação de Oxigênio Dissolvido",
  subtitle: "Química",
  authors: ("Bernardo Souza Muniz, Eduardo Gerber Filho e Ygor Vinicius Martins",),
  date: "03 de Novembro de 2026",
  doc,
)

= Introdução

A presença de oxigênio dissolvido em água é de suma importância para o sustentamento de diversos tipos de organismos. Assim, demonstrando que este parâmetro há uma grande relevância quando abordado temas como sustentação ambiental e preservação do meio ambiente. Tendo em vista que este apresenta dados relevantes quanto a saúde do ecossistema em análise. 

Entretanto, o conceito de oxigênio dissolvido não se restringe somente a termos ambientais, este também se mostra presente em termos de indústria. Mas precisamente na indústria alimentícia, no âmbito de bebidas alcoólicas como a cerveja, valores favoráveis de oxigênio dissolvido contribuem para o crescimento da levedura. Além disso no processamento de verduras e frutas, uma alta concentração pode causar malefícios aos alimentos, como por exemplo: Ranços em gorduras e óleos; Perda de cor; Perda de nutrientes.

Em suma, o oxigênio dissolvido (OD), representa a quantidade de oxigênio dissolvido em um determinado líquido, em nosso caso a água. Sua unidade de medida no sistema internacional de unidades de medida (SI) é de miligramas por litros ($"mg"/"L"$), entretanto há literaturas que abordam como partes por milhão (ppm). 

Os níveis de OD podem ser influenciados por 4 principais fatores:

- *Temperatura:* Por conta da elevação da temperatura, e por consequência da elevação de energia que as moléculas são submetidas, implica em que estas realizem "saltos". Assim, favorecendo a colisão entre as moléculas, no caso as partículas de OD podem ter suas ligações rompidas com a água por conta destas colisões, e portanto influenciando em um decrescimento de OD presente na água. Por consequência, o inverso também é válido, quanto menor a temperatura maior concentração de OD.

- *Pressão:* Quanto menor a pressão que o líquido sofre, menor a concentração de OD disponível. Isso ocorre pois não há pressão que consegue manter o oxigênio distribuído no líquido. Assim  o inverso também é válido, uma maior pressão no líquido implica uma maior concentração de OD.

- *Salinidade:* Maior presença de sal na água expulsa as moléculas de oxigênio. Essa expulsão ocorre pois a atração de cargas entre a água e o sal é maior do que a atração causada pelo oxigênio, fazendo com que desta maneira não haja espaço para o oxigênio.

- *Umidade:* Umidade também causa alterações nos níveis de OD, pois esta influencia na pressão que o líquido sofre. Assim, uma umidade maior implica em uma pressão maior, que por consequência implica em um nível de OD maior.

- *Fotossíntese:* A geração de oxigênio vinda da fotossíntese originada por algas e fitoplânctons contribuem para um aumento dos níveis de OD. Entretanto, é importante destacar-se que muitas vezes quando o ambiente é favorável para a proliferação das algas, uma vez que inevitavelmente as algas tem seu ciclo de vida encerrado, sua decomposição pode acarretar um deficit do nível de oxigênio. 

- *Respiração:* A presença de organismos implica uma diminuição do nível de OD, tendo em vista que estes necessitam realizar a respiração para suas atividades biológicas.
\
Podemo medir o OD de diversas maneiras, como por exemplo:

- Iodometria
- Colorimetria
- Sondas (Métodos eletroanalíticos)

A fins de síntese, colorimetria terá sua abordagem aprofundada pois foi o meio utilizado em laboratório.

O método da colorimetria utiliza como base o conceito de realizar a medição do nível de OD. Assim, ao utilizar reagentes químicos se forma uma determinada cor específica, e com base na intensidade desta cor, somos capazes de identificar o nível de OD. Quanto maior a intensidade, se  deduz uma maior concentração de OD. Ao decorrer deste laboratório, foi utilizado ideias e conceitos do método de titulação de Winkler.


= Metodologia

== Procedimento experimental

A determinação do oxigênio dissolvido foi realizada por meio do método de Winkler, utilizando a modificação com azida sódica. Inicialmente, a amostra de água foi coletada em um frasco de DBO, preenchendo-o completamente para evitar a presença de bolhas de ar. Em seguida, foram adicionados 2 mL de solução de sulfato de manganês e 2 mL de solução alcalina de iodeto-azida. O frasco foi tampado e homogeneizado por inversões sucessivas, permanecendo em repouso por aproximadamente 10 minutos para permitir a formação e a decantação do precipitado.

Após esse período, foram adicionados 2 mL de ácido sulfúrico concentrado, realizando-se nova homogeneização até a dissolução do precipitado. Posteriormente, foram retirados 50 mL da amostra e transferidos para um Erlenmeyer, onde foi realizada a titulação com solução de tiossulfato de sódio 0,010 mol/L até que a solução apresentasse coloração amarelo-clara.

Em seguida, foi adicionado 1 mL de solução de amido como indicador, prosseguindo-se com a titulação até o desaparecimento da coloração azul. O procedimento foi realizado em triplicata, registrando-se os volumes de tiossulfato utilizados antes e depois da adição do indicador, para posterior determinação da concentração de oxigênio dissolvido na amostra.

//OBS: CITAR WINKLER (Basicamente o nome do método que a gente fez

= Resultados e Discussão

O experimento foi realizado em triplicata, gerando assim os seguintes resultados:

#figure(
  figure(
    table(
      align: auto,
      columns: 4,
     [],[*Experimento 1*],[*Experimento 2*],[*Experimento 3*],
    [*1ª adição de tiossulfato (mL)*],[2,2],[2,15],[1,8],
    [*2ª adição de tiossulfato (mL)*],[1,1],[1,5],[1,3],
    [*Total (mL)*], [3,3],[3,65], [3,1]
    ),
    numbering: none,
    caption: [Volume de solução de tiossulfato de sódio consumido por experimento]
  ),
  caption: figure.caption([Elaborada pelo Autor], position: top)
)

#pagebreak()
== Cálculo da concentração de oxigênio dissolvido
Para calcular a concentração de oxigênio dissolvido na amostra, iremos iniciar analisando a equação de reação entre o oxigênio e o Tiossulfato:

$
O_(2("g")) + 4 "Na"_2"S"_2"O"_3_(("aq")) -> 2"Na"_2"S"_4"O"_(6("aq")) + 2"Na"_2"O"_(("aq"))
$

Considerando que a concentração de Tiossulfato de sódio é de 0,01 mol/L, iremos calcular a quantidade de oxigênio dissolvido para cada volume de Tiossulfato adicionado nos experimentos.
\
\
- *Experimento 1:*
$
0,01 "mol/L" --> 1000 "mL"
\
x_1 --> 3,3 "mL"
$

$
x_1 = (3,3 times 0,01)/1000 = 0,000033 "mol de" "Na"_2"S"_4"O"_6 
$

- *Experimento 2:*
$
0,01 "mol/L" --> 1000 "mL"
\
x_2 --> 3,65 "mL"
$

$
x_2 = (3,65 times 0,01)/1000 = 0,0000365 "mol de" "Na"_2"S"_4"O"_6 
$

- *Experimento 3:*
$
0,01 "mol/L" --> 1000 "mL"
\
x_3 --> 3,1 "mL"
$

$
x_3 = (3,1 times 0,01)/1000 = 0,000031 "mol de" "Na"_2"S"_4"O"_6 
$

Com base na reação $(1)$, observamos que cada mol de $"O"_2$ reage com 4 mols de $"Na"_2"S"_2"O"_3$. A partir dessa informação, devemos encontrar a quantidade de mols de $"O"_2$ para cada experimento:
\
\
- *Experimento 1:*
$
1 "mol de" "O"_2 --> 4 "mols de" "Na"_2"S"_2"O"_3
\
x_1 --> 0,000033 "mol"
$

$
x_1 = (0,000033)/4 = 0,00000825 "mol de" "O"_2 
$

#pagebreak()

- *Experimento 2:*
$
1 "mol de" "O"_2 --> 4 "mols de" "Na"_2"S"_2"O"_3
\
x_2 --> 0,0000365 "mol"
$

$
x_2 = (0,0000365)/4 = 0,000009125 "mol de" "O"_2 
$

- *Experimento 3:*
$
1 "mol de" "O"_2 --> 4 "mols de" "Na"_2"S"_2"O"_3
\
x_3 --> 0,000031 "mol"
$

$
x_3 = (0,000031)/4 = 0,00000775 "mol de" "O"_2 
$

Agora iremos converter cada concentração de mols de $"O"_2$ para miligramas:

- *Experimento 1:*
$
m_1 = 0,00000825 "mol" times 32 "g/mol" = 2,64 times 10^(-6) "g" = 0,264 "mg"
$

- *Experimento 2:*
$
m_2 = 0,000009125 "mol" times 32 "g/mol" = 2,92 times 10^(-6) "g" = 0,292 "mg"
$

- *Experimento 3:*
$
m_3 = 0,00000775 "mol" times 32 "g/mol" = 2,48 times 10^(-6) "g" = 0,248 "mg"
$

\
Por fim, iremos realizar a conversão de miligrama para miligrama por litro. Nota-se que essa quantidade de oxigênio estão presentes em 50 mL de água, conforme o enunciado do experimento.
\
\
- *Experimento 1:*
$
0,264 "mg de" "O"_2 --> 50 "mL"
\
C_1 --> 1000 "mL"
$

$
C_1 = (0,264 times 1000)/50 = 5,28 "mg/L de" "O"_2 
$

- *Experimento 2:*
$
0,292 "mg de" "O"_2 --> 50 "mL"
\
C_2 --> 1000 "mL"
$

$
C_2 = (0,292 times 1000)/50 = 5,84 "mg/L de" "O"_2 
$

#pagebreak()
- *Experimento 3:*
$
0,248 "mg de" "O"_2 --> 50 "mL"
\
C_3 --> 1000 "mL"
$

$
C_3 = (0,248 times 1000)/50 = 4,96 "mg/L de" "O"_2 
$

Assim, a concentração média de oxigênio dissolvido em água é calculado a partir da médias entre as 3 amostras obtidas nos cálculos anteriores:

$
overline(C) = (5,28 + 5,84 + 4,96)/3 = 5,36 "mg/L"
$


= Conclusão 
O experimento realizado permitiu a determinação da concentração de oxigênio dissolvido em
uma amostra de água utilizando o método de Winkler. Através das amostras de
tiossulfato de sódio, foi possível calcular a concentração média de oxigênio dissolvido, que
resultou em 5,36 mg/L. A metodologia utilizada demonstrou ser uma ferramenta acessível e eficaz para a determinação da quantidade de oxigênio dissolvido em amostras.

= Referências
\
JAISWAL, Dr. Kajal.* Oxigênio dissolvido: porque é importante e como medi-lo.* 2025. Disponível em: https://www.mt.com/br/pt/home/library/stories/lab-analytical-instruments/dissolved-oxygen-measurement-guide.html. Acesso em: 25 out. 2026.
\
\
BRASIL, Hanna Instruments. *Um Guia para Iniciantes em Medição de Oxigênio Dissolvido.* Disponível em: https://hannainst.com.br/um-guia-para-medicao-de-oxigenio-dissolvido/. Acesso em: 25 out. 2026.
