// Grade curricular - Engenharia de Telecomunicações - IFSC SJ (PPC 2024)
// Gerar a imagem: typst compile --format png --ppi 200 grade-curricular.typ

#set page(width: auto, height: auto, margin: 20pt, fill: rgb("#1b1b1b"))
#set text(font: ("Segoe UI", "Arial"), size: 8.5pt, weight: "bold", lang: "pt")

// Categorias (cor, nome na legenda)
#let cat = (
  geral: (rgb("#ff9a2e"), "Engenharia geral"),
  ead: (rgb("#ffe0b8"), "Engenharia geral (EaD)"),
  eletr: (rgb("#ffe83d"), "Eletrônica"),
  digital: (rgb("#d9a066"), "Sistemas digitais e embarcados"),
  soft: (rgb("#6aa84f"), "Desenvolvimento de software"),
  redes: (rgb("#4ce04c"), "Redes de dados"),
  radio: (rgb("#b18cff"), "Rádio transmissão"),
  sinais: (rgb("#33e0e0"), "Processamento de sinais e comunicação"),
  proj: (rgb("#a6a6a6"), "Projetos e atividades"),
  opt: (rgb("#e6e6e6"), "Optativas"),
)

#let dark = rgb("#2e2e2e")
#let empty = rgb("#262626")
#let light-text = rgb("#f2f2f2")

// Grade: (fase, carga horária, disciplinas da coluna EaD + 6 colunas do turno normal)
#let grade = (
  ("1ª", 420, (
    ("Engenharia, sociedade e cidadania", "ead"),
    ("Cálculo I", "geral"),
    ("Comunicação e expressão", "geral"),
    ("Geometria analítica", "geral"),
    none,
    ("Programação I", "soft"),
    ("Projeto integrador I", "proj"),
  )),
  ("2ª", 420, (
    ("Desenho técnico", "ead"),
    ("Cálculo II", "geral"),
    ("Física I", "geral"),
    ("Álgebra linear", "geral"),
    ("Eletrônica digital I", "digital"),
    ("Programação II", "soft"),
    none,
  )),
  ("3ª", 440, (
    ("Mecânica dos sólidos", "ead"),
    ("Sequências e séries", "geral"),
    ("Física III", "geral"),
    ("Cálculo numérico", "geral"),
    ("Eletrônica digital II", "digital"),
    ("Programação orientada a objetos", "soft"),
    ("Circuitos elétricos I", "eletr"),
  )),
  ("4ª", 440, (
    ("Administração para engenharia", "ead"),
    ("Cálculo III", "geral"),
    ("Física II", "geral"),
    ("Estatística e probabilidade", "geral"),
    ("Arquitetura e organização de computadores", "digital"),
    ("Sinais e sistemas", "sinais"),
    none,
  )),
  ("5ª", 440, (
    ("Fenômenos de transporte", "ead"),
    ("Circuitos elétricos II", "eletr"),
    ("Eletromagnetismo", "radio"),
    ("Laboratório de circuitos elétricos", "eletr"),
    ("Processamento de sinais digitais", "sinais"),
    ("Redes de computadores I", "redes"),
    ("Sistemas operacionais", "soft"),
  )),
  ("6ª", 420, (
    ("Projeto integrador II", "proj"),
    ("Química geral", "geral"),
    ("Meios de transmissão guiados", "radio"),
    ("Eletrônica I", "eletr"),
    ("Processos estocásticos", "sinais"),
    ("Sistemas distribuídos", "soft"),
    none,
  )),
  ("7ª", 440, (
    ("Ciência e tecnologia dos materiais", "ead"),
    ("Atividades de extensão I", "proj"),
    ("Antenas e propagação", "radio"),
    ("Eletrônica II", "eletr"),
    ("Microcontroladores", "digital"),
    ("Sistemas de comunicação", "sinais"),
    ("Redes de computadores II", "redes"),
  )),
  ("8ª", 400, (
    ("Economia para engenharia", "ead"),
    ("Atividades de extensão II", "proj"),
    ("Comunicações sem fio", "radio"),
    ("Circuitos de radiofrequência", "eletr"),
    ("Sistemas embarcados", "digital"),
    ("Unidade curricular optativa I", "opt"),
    ("Unidade curricular optativa II", "opt"),
  )),
  ("9ª", 280, (
    none,
    ("Projeto integrador III", "proj"),
    ("Sistemas de telecomunicações", "radio"),
    ("Engenharia e sustentabilidade", "geral"),
    ("Metodologia de pesquisa", "geral"),
    ("Unidade curricular optativa III", "opt"),
    none,
  )),
  ("10ª", 320, (
    none,
    ("Atividades complementares", "proj"),
    ("Estágio", "proj"),
    ("Projeto final de curso", "proj"),
    none,
    none,
    none,
  )),
)

#let box-cell(body, fill: dark, color: black, size: 8.5pt, caps: true) = block(
  width: 100%,
  height: 100%,
  fill: fill,
  radius: 3pt,
  inset: (x: 5pt, y: 3pt),
  align(center + horizon, text(fill: color, size: size, if caps { upper(body) } else { body })),
)

#let header(body) = box-cell(body, color: light-text, size: 9pt, caps: false)

#let subject(item) = if item == none {
  box-cell([], fill: empty)
} else {
  let (name, key) = item
  box-cell(name, fill: cat.at(key).first())
}

#let fase(n) = box-cell([#n \ fase], fill: dark, color: light-text)

#let col-fase = 52pt
#let col-ch = 46pt
#let col-uc = 140pt
#let gap = 3pt

// Título
#align(center)[
  #text(size: 17pt, fill: white)[GRADE CURRICULAR — ENGENHARIA DE TELECOMUNICAÇÕES — IFSC SJ]
  #v(-6pt)
  #text(size: 10pt, fill: rgb("#a0a0a0"), weight: "semibold")[PPC 2024]
]

#v(4pt)

// Legenda
#align(center, block(width: 7 * col-uc + 6 * gap)[
  #align(center, text(size: 11pt, fill: white)[LEGENDA])
  #v(-4pt)
  #grid(
    columns: (1fr,) * 5,
    rows: 34pt,
    gutter: gap,
    ..cat.values().map(((c, name)) => box-cell(name, fill: c, size: 8pt))
  )
])

#v(8pt)

// Grade
#grid(
  columns: (col-fase, col-ch) + (col-uc,) * 7,
  rows: (26pt,) + (50pt,) * grade.len(),
  gutter: gap,
  header[FASE],
  header[CH],
  header[EaD],
  grid.cell(colspan: 6, header[TURNO NORMAL]),
  ..grade
    .map(((n, ch, ucs)) => (
      fase(n),
      box-cell([#ch h], fill: dark, color: light-text, caps: false),
      ..ucs.map(subject),
    ))
    .flatten(),
)
