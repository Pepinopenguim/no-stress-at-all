// ============================================================================
//  Template de apresentação de slides — Universidade de Brasília
//
//  NORMAS TIPOGRÁFICAS (prática alinhada à ABNT para apresentações):
//    - Títulos de slides : 28 pt (mín. 24 pt)
//    - Corpo do texto    : 18–24 pt (nunca abaixo de 18 pt)
//    - Máximo ~6 linhas por bloco, ~7 palavras por linha (regra 6×7)
//    - Fonte sem serifa (Arial), alto contraste, frases curtas
// ============================================================================

#import "@preview/cetz:0.4.1"

// ---------------------------------------------------------------------------
// ❱❱❱ Identidade visual UnB
// ---------------------------------------------------------------------------

// Azul e verde institucionais (do template de relatório)
#let unb-azul  = rgb("#003366")      // blue.darken(30%)
#let unb-verde  = rgb("#1a5c2e")      // green.darken(30%)

// ❱❱❱ Logo UnB
#let logo-unb = cetz.canvas({
    import cetz.draw: *

    let half = {
        let bzr = ((0, 1.84), (2, 0.9), (1.3, 0.817), (1.55, 0.92))

        merge-path(fill: unb-azul, stroke: 0pt, {
            bezier(..bzr)
            line((), (2, 2), (0, 2), (0, 1.84))
        })

        let bzr = bzr.map(pt => (pt.at(0), pt.at(1) - 0.12))
        bzr.at(0).at(1) = 1.7

        merge-path(fill: unb-verde, stroke: 0pt, {
            bezier(..bzr)
            line((), (2, 0), (0, 0), (0, 1.7))
        })
    }

    half
    set-origin((4.12, 0))
    scale(x: -1)
    half
})

// ---------------------------------------------------------------------------
// ❱❱❱ Parâmetros tipográficos (norma brasileira para slides)
// ---------------------------------------------------------------------------

#let fonte-principal = ("Liberation Sans") // sem serifa — ABNT
#let tamanho-titulo  = 28pt   // título do slide (mínimo 24 pt)
#let tamanho-corpo   = 20pt   // texto corrido (faixa recomendada 18–24 pt)
#let tamanho-secao   = 36pt   // slide de seção
#let tamanho-capa-t  = 32pt   // título da capa

// ---------------------------------------------------------------------------
// ❱❱❱ Função principal
// ---------------------------------------------------------------------------

#let unb-slides(
    título: "Título da Apresentação",
    subtítulo: none,
    autor: none,
    departamento: "DEPARTAMENTO DE ENGENHARIA CIVIL E AMBIENTAL",
    faculdade: "FACULDADE DE TECNOLOGIA",
    universidade: "UNIVERSIDADE DE BRASÍLIA",
    data: datetime.today(),
    numeração: true,
    corpo,
) = {
    // ----- Formato tradicional de PowerPoint -----
    let (largura, altura) = (13.333in, 7.5in)

    set page(
        width: largura,
        height: altura,
        margin: (top: 9mm, bottom: 12mm, left: 8mm, right: 8mm),
        fill: white,
    )

    // ----- Tipografia base (norma brasileira) -----
    set text(font: fonte-principal, size: tamanho-corpo, fill: rgb("#1a1a1a"))
    set par(leading: 1.15em, justify: false)

    // ----- Cabeçalhos enumerados como "títulos de slide" -----
    show heading.where(level: 1): it => block(width: 100%)[
        #set text(size: tamanho-titulo, weight: "bold", fill: unb-azul)
        #it.body
        #v(2mm)
        #line(length: 100%, stroke: 1.5pt + unb-verde)
        #v(4mm)
    ]

    show heading.where(level: 2): it => block[
        #set text(size: 22pt, weight: "bold", fill: unb-verde)
        #it.body
        #v(2mm)
    ]

    show figure.where(kind: table): set figure(supplement: "Tabela")
    show figure.where(kind: table): set figure.caption(position: top)
    show figure.where(kind: image): set figure(supplement: "Figura")

    // ----- Numeração de slides -----
    if numeração {
        set page(footer: context [
            #set text(size: 12pt, fill: gray.darken(20%))
            #set align(right)
            #counter(page).display()
        ])
    }

    // ----- Rodapé institucional -----
    set page(footer: context [
        #place(dy: -8mm, dx: -20mm,
            line(length: 100% + 40mm, stroke: 0.5pt + gray.lighten(50%)))
        #grid(columns: (1fr, auto),
            align(left)[
                #set text(size: 9pt, fill: gray)
                #upper[#universidade · #faculdade]
            ],
            align(right)[
                #set text(size: 11pt, fill: gray.darken(20%))
                #if numeração { counter(page).display() }
            ]
        )
    ])

    // ❱❱❱ CAPA (slide 1)
    [
        #place(box(scale(logo-unb, x: 45mm, y: 27mm, reflow: true)), dx: -15mm, dy: -15mm)
        #place(rect(width: 100% + 40mm, height: 8mm, fill: unb-azul),
               dx: -20mm, dy: altura - 24mm)
        #place(rect(width: 100% + 40mm, height: 3mm, fill: unb-verde),
               dx: -20mm, dy: altura - 16mm)

        #v(3.2cm)

        #align(center)[
            #text(size: tamanho-capa-t, weight: "bold", fill: unb-azul,
                  upper(título))
            #if subtítulo != none {
                v(6mm)
                text(size: 22pt, fill: unb-verde, upper(subtítulo))
            }
        ]

        #v(1cm)

        #align(center)[
            #text(size: 20pt, weight: "bold", upper(autor))
            #v(4mm)
            #text(size: 14pt, fill: gray.darken(30%), upper(departamento))
            #v(1mm)
            #text(size: 14pt, weight: "bold", fill: unb-azul, upper(universidade))
        ]

        #v(1fr)

        #align(center)[
            #text(size: 14pt, fill: gray.darken(30%))[
                BRASÍLIA/DF · #data.display("[month]/[year]")
            ]
        ]
    ]

    pagebreak(weak: true)

    corpo
}

// ---------------------------------------------------------------------------
// ❱❱❱ Slide de seção (divisor)
// ---------------------------------------------------------------------------

#let slide-seção(título, subtítulo: none) = {
    pagebreak(weak: true)
    v(30%)
    align(center)[
        #text(size: tamanho-secao, weight: "bold", fill: unb-azul, upper(título))
        #if (subtítulo != none) {
            v(5mm)
            text(size: 20pt, fill: unb-verde, upper(subtítulo))
        }
    ]
    v(10mm)
    align(center, line(length: 40%, stroke: 2pt + unb-verde))
}

// ---------------------------------------------------------------------------
// ❱❱❱ Slide comum (wrapper semântico)
// ---------------------------------------------------------------------------

#let slide(title, body, outlined: false) = {
  pagebreak(weak: true)
  if (title != none) {
    heading(
      level: 1,
      outlined: outlined,
      title
    )
  }
  body
}

// ---------------------------------------------------------------------------
// ❱❱❱ Slide de duas colunas
// ---------------------------------------------------------------------------

#let slide-duas-colunas(título, esquerda, direita, proporção: (1fr, 1fr)) = {
    pagebreak(weak: true)
    [= #título]
    grid(columns: proporção, gutter: 5mm,
        align(left, esquerda),
        align(left, direita))
}

// ---------------------------------------------------------------------------
// ❱❱❱ Slide de encerramento (agradecimentos / perguntas)
// ---------------------------------------------------------------------------

#let slide-final(mensagem: "Obrigado!", contato: none) = {
    pagebreak(weak: true)
    v(35%)
    align(center)[
        #text(size: tamanho-secao, weight: "bold", fill: unb-azul, upper(mensagem))
        #if contato != none {
            v(8mm)
            text(size: 18pt, fill: gray.darken(30%), contato)
        }
    ]
    v(8mm)
    align(center, line(length: 30%, stroke: 2pt + unb-verde))
}
