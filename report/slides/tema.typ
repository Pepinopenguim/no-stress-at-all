// Tema e componentes da apresentação. Diagramas feitos só com Typst nativo.
#import "unb-slide-template.typ": logo-unb, unb-azul, unb-verde

#let tinta   = rgb("#17202b")
#let suave   = rgb("#5b6673")
#let papel   = rgb("#f3f5f7")
#let borda   = rgb("#c9d1da")
#let destaque = rgb("#b4531f")   // use pouco: só o que importa no slide
#let azul-claro  = rgb("#e6edf5")
#let verde-claro = rgb("#e6f0e9")
#let laranja-claro = rgb("#f8ebe2")

#let tema(título: "", subtítulo: "",autor: "", orientador: "", data: "", bibliografia: none, estilo: none, corpo) = {
  set page(
    width: 12in, height: 7.5in, fill: white,
    margin: (x: 14mm, top: 11mm, bottom: 14mm),
    footer: context {
      let n = counter(page).get().first()
      let total = counter(page).final().first()
      if n > 1 {
        set text(size: 10pt, fill: suave)
        grid(columns: (1fr, auto),
          [#subtítulo], [#n / #total])
        v(1.5mm, weak: true)
        box(width: 100%, height: 2pt, fill: borda,
          place(top + left, rect(width: n / total * 100%, height: 2pt, fill: unb-verde)))
      }
    },
  )
  show strong: it => {
    text(blue.darken(50%), weight: "bold", it.body)
  }
  set text(font: "Liberation Sans", size: 17pt, fill: tinta, lang: "pt")
  set par(leading: 0.65em, justify: false)

  // Capa
  place(top + left, dx: -14mm, dy: -11mm, rect(width: 9mm, height: 7.5in, fill: unb-azul))
  place(top + left, dx: -5mm, dy: -11mm, rect(width: 2.5mm, height: 7.5in, fill: unb-verde))
  pad(left: 8mm)[
    #box(scale(logo-unb, x: 200%, y: 200%, reflow: true))
    #v(1.6cm)
    #text(size: 34pt, weight: "bold", fill: unb-azul, título)
    #v(5mm)
    #text(size: 17pt, fill: suave)[Projeto Final em Engenharia Civil 1]
    #v(1fr)
    #text(size: 18pt, weight: "bold", autor) \
    #text(size: 15pt, fill: suave)[Orientador: #orientador] \
    #v(2mm)
    #text(size: 13pt, fill: suave)[Departamento de Engenharia Civil e Ambiental · Universidade de Brasília · #data]
  ]
  corpo

  pagebreak()

  // ❱❱❱ Bibliografia
  // set heading(numbering: none)
  show heading.where(level:1): it => { 
      it 
  }
  bibliography(bibliografia, style: estilo, title: "Referências Bibliográficas")
}

// Slide: "seção" é o rótulo pequeno; "título" é a afirmação do slide.
#let slide(seção, título, corpo) = {
  pagebreak(weak: true)
  text(size: 11pt, weight: "bold", fill: unb-verde, tracking: 1.2pt, upper(seção))
  v(2mm, weak: true)
  block(width: 100%, below: 6mm, text(size: 25pt, weight: "bold", fill: unb-azul, título))
  corpo
}

#let cartão(título, corpo, cor: unb-azul, fundo: papel, altura: auto) = block(
  width: 100%, height: altura, fill: fundo, inset: 4mm, radius: 2pt,
  stroke: (top: 3pt + cor),
)[
  #text(weight: "bold", fill: cor, título)
  #v(2.5mm, weak: true)
  #set text(size: 15pt)
  #corpo
]

// Frase de fechamento do slide
#let mensagem(corpo, color: laranja-claro, destaque: destaque) = block(
  width: 100%, inset: (x: 4mm, y: 3mm), fill: color,
  stroke: (left: 4pt + destaque),
  text(size: 16pt, corpo),
)

#let número(valor, legenda) = block(width: 100%)[
  #text(size: 23pt, weight: "bold", fill: unb-azul, valor) \
  #text(size: 13pt, fill: suave, legenda)
]

// ---------------- Diagramas com CETz (1 unidade = 1 cm, y para cima) ----------------
#import "@preview/cetz:0.5.1"

#let diagram(body) = align(center, cetz.canvas(length: 1cm, body))

// Caixa centrada em "pos"; "name" dá acesso às âncoras ("a.east", "a.north"...)
#let node(name, pos, size, body, color: unb-azul, fill: azul-claro, text-size: 14pt, radius: 0.1) = {
  let (x, y) = pos
  let (w, h) = size
  cetz.draw.rect(
    (x - w / 2, y - h / 2), (x + w / 2, y + h / 2),
    name: name, fill: fill, stroke: 1.2pt + color, radius: radius,
  )
  cetz.draw.content(pos, box(width: (w - 0.3) * 1cm, align(center, {
    set text(size: text-size)
    set par(leading: 0.5em)
    body
  })))
}

#let note(pos, body, width: 4, text-size: 14pt, color: suave, anchor: "center", align-to: center, angle: 0deg) = {
  cetz.draw.content(pos, anchor: anchor, angle: angle,
    box(width: width * 1cm, align(align-to, text(size: text-size, fill: color, body))))
}

#let edge(..points, color: suave, thickness: 1.4pt, dashed: false) = {
  cetz.draw.line(..points.pos(),
    stroke: (paint: color, thickness: thickness, dash: if dashed { "dashed" } else { none }))
}

// Seta por vários pontos ou âncoras; a ponta fica no último
#let arrow(..points, color: suave, dashed: false) = {
  cetz.draw.line(..points.pos(),
    stroke: (paint: color, thickness: 1.4pt, dash: if dashed { "dashed" } else { none }),
    mark: (end: "triangle", fill: color))
}

#let area(..points, fill: papel, stroke: none) = {
  cetz.draw.line(..points.pos(), close: true, fill: fill, stroke: stroke)
}