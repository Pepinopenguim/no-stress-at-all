#import "slides/unb-slide-template.typ": *
// Se cetz não estiver disponível, comente a linha abaixo e
// substitua bc-figure / abnt-contours por imagens equivalentes.
#import "conteúdo/helpers.typ": bc-figure

#show emph: it => {
  text(unb-azul, weight: "bold", it.body)
}

#show: unb-slides.with(
    título: "Modelagem Numérica da Punção em Lajes de Concreto Armado",
    subtítulo: none,
    autor: "Vítor Luís Costa Azevedo",
)


// ============================================================
// SUMÁRIO
// ============================================================
#slide(none)[
  // Para sumário automático, troque o bloco abaixo por:
  // #outline(title: [Sumário])
  #text(size: 24pt, weight: "bold")[Sumário]
  #v(0.8cm)
  #grid(
    columns: (1cm, 1fr),
    row-gutter: 0.5cm,
    [*1.*], [Introdução — Contextualização e Lacuna],
    [*2.*], [Metodologia — Quatro Etapas],
    [*3.*], [Resultados Esperados — Critérios de Sucesso],
  )
]

// ============================================================
// INTRODUÇÃO
// ============================================================
#slide-seção([Introdução], subtítulo: "Contextualização e Lacuna")

// ❱❱❱  Por que punção importa
#slide-duas-colunas([Punção em Lajes Lisas], proporção: (1fr, 1fr))[
  // ESQUERDA
  Lajes lisas são *eficientes*:
      - _Menor_ tempo de execução;
      - _Redução_ de formas e materiais;
      - _Maior_ número de pavimentos.

      #v(0.2cm)

      Porém, a punção é:
      - Ruptura _frágil_, sem aviso;
      - _Colapso progressivo_ possível.
][
  // DIREITA
  #figure(
        image("figuras/wolverhampton-alt.jpg", width: 100%),
        caption: [Pipers Row, 1997]
      )
]

// ❱❱❱  Mecanismo
#slide([Mecanismo da Punção])[
  #grid(
    columns: (1.1fr, 1fr),
    column-gutter: 1.5cm,
    [
      *Sob carregamento crescente:*
      - Estado triaxial de tensões
      - Fissura inclinada inicia
      - Forma-se o _tronco de cone_

      #v(0.4cm)

      *Modo misto na fissura:*
      - Abertura (Modo I)
      - Cisalhamento (Modo II)

      #v(0.4cm)

      Ângulo típico: _25° a 30°_
    ],
    [
      #figure(
        image("figuras/tronco_puncao.png", width: 100%),
        caption: [Tronco de punção]
      )
    ],
  )
]

#import "conteúdo/helpers.typ": bc-figure, abnt-contours, aci-contours, euro-contours
// ❱❱❱  Por que é difícil prever
#slide([Por que é Difícil Prever])[
  #grid(
    columns: (.7fr, 1.4fr),
    column-gutter: 1cm,
    [
      *Normas divergem:*
      - ABNT: perímetro a $2d$
      - EC2 (2023): $0.5 d_v$
      - ACI: $d slash 2$

      #v(0.5cm)

      *Modelos numéricos:*
      - Sensíveis à malha
      - Sensíveis ao constitutivo
      - Difícil captura do pós-pico
    ],
    [
      #abnt-contours()
    ],
  )
]

// ❱❱❱  A LACUNA (slide-chave)
#slide([A Lacuna])[
  #block(height: 7cm, width: 100%)[
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 2.5cm,
      [
        *Dano contínuo (prática):*
        - CDP (ABAQUS)
        - Genikomsou 2015
        - Milligan 2020
        - Palhares 2022
        - _Uso consolidado_
      ],
      [
        *Elementos coesivos:*
        - Interfaces de materiais
        - Xu 2025 (aço–UHPC)
        - Liu 2022 (concreto–concreto)
        - Gudzulic 2025 (vigas)
        - _Uso consolidado_
      ],
    )
    #place(bottom , dy: 0cm)[
      #box(
        fill: rgb("#fef3c7"),
        stroke: rgb("#f59e0b"),
        inset: 10pt,
        radius: 4pt,
      )[
        #text(size: 13pt)[
          *Interseção vazia:* coesivos na fissura de punção
        ]
      ]
    ]
  ]
]

// ❱❱❱  Objetivos
#slide([Objetivos])[
  *Objetivo central:* modelar punção com MEF + coesivos

  #v(0.6cm)

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    row-gutter: 0.8cm,
    box(stroke: 0.6pt, inset: 10pt, radius: 3pt, width: 100%, fill: luma(250))[
      *I — Malha*\ Convergência de resultados
    ],
    box(stroke: 0.6pt, inset: 10pt, radius: 3pt, width: 100%, fill: luma(250))[
      *II — Fissuração*\ Padrão e ângulo do cone
    ],
    box(stroke: 0.6pt, inset: 10pt, radius: 3pt, width: 100%, fill: luma(250))[
      *III — Armadura*\ Tensões e aderência
    ],
    box(stroke: 0.6pt, inset: 10pt, radius: 3pt, width: 100%, fill: luma(250))[
      *IV — Parâmetros*\ $f_t$, $G_F$, $phi$, $zeta$
    ],
  )
]

// ============================================================
// METODOLOGIA
// ============================================================
#slide-seção("Metodologia", subtítulo: "Quatro Etapas Complementares")

// ❱❱❱  Objeto de estudo
#slide([Objeto de Estudo])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    [
      #figure(
        image("figuras/geometria_base.pdf", width: 100%),
        caption: [Quarto de laje com simetria]
      )
    ],
    [
      *Palhares 2018 / Lima 2021:*
      - Laje: $2500 times 2500 times 180$ mm
      - Pilar: $300 times 300$ mm
      - $rho approx 0.92%$
      - Sem armadura de cisalhamento

      #v(0.4cm)

      *Benchmark duplo:*
      - Experimental (Palhares, Lima)
      - Numérico CDP (Palhares 2022)
    ],
  )
]

// ❱❱❱  Etapas
#slide([Etapas da Pesquisa])[
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 0.3cm,
    box(stroke: 0.6pt, inset: 8pt, width: 100%)[*I*\ Malha],
    box(stroke: 0.6pt, inset: 8pt, width: 100%)[*II*\ Fissuração],
    box(stroke: 0.6pt, inset: 8pt, width: 100%)[*III*\ Aderência],
    box(stroke: 0.6pt, inset: 8pt, width: 100%)[*IV*\ Sensibilidade],
  )

  #v(0.8cm)

  *Três momentos dos dados:*
  - _Calibração_: literatura + diretrizes
  - _Validação_: Palhares 2018, Lima 2021
  - _Sensibilidade_: variação paramétrica
]

// ❱❱❱  Materiais
#slide([Modelos Constitutivos])[
  #grid(
    columns: (1.2fr, 1fr),
    column-gutter: 1cm,
    [
      *Concreto (volume):* elástico linear
      - $E_c = 21.55$ GPa, $nu = 0.2$

      #v(0.3cm)

      *Coesivo:* Mohr–Coulomb + Hordijk
      - $f_t = 1.8$ MPa, $G_F = 0.134$ kN/m
      - $tan phi approx 1.43$, $zeta = 5$

      #v(0.3cm)

      *Aço:* Von Mises elastoplástico
    ],
    [
      #figure(
        image("figuras/amolecimento_hordjark.png", width: 100%),
        caption: [Amolecimento de Hordijk]
      )
    ],
  )
]

// ❱❱❱  Coesivos
#slide([Elementos Coesivos])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    [
      #figure(
        image("figuras/interface_element.png", width: 100%),
        caption: [Elemento de 8 nós, espessura nula]
      )
    ],
    [
      *Por que se adequam:*
      - Fissura _discreta_, não difusa
      - Modo misto (I + II)
      - Amolecimento explícito ($G_F$)
      - Menor sensibilidade à malha

      #v(0.5cm)

      $ sqrt(tau_s^2 + tau_t^2) + (sigma_n - sigma_max) tan(phi) = 0 $
    ],
  )
]

// ❱❱❱  Armadura
#slide([Modelagem da Armadura])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    [
      #figure(
        image("figuras/modelos_barras_semi-embutido.png", width: 100%),
        caption: [Elemento discreto acoplado]
      )
    ],
    [
      *Elemento barra–sólido:*
      - Sem compatibilidade de malha
      - Aderência distribuída
      - Ganchos em "U" representáveis

      #v(0.5cm)

      *Aderência:* CEB / fib (4 trechos)
    ],
  )
]

// ❱❱❱  Malha
#slide([Estratégia de Malha])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    [
      #figure(
        image("figuras/M200R7.pdf", width: 100%),
        caption: [Malha M200–R7]
      )
    ],
    [
      *Duas variáveis:*
      - $s$: tamanho base
      - $s_r$: refino local

      #v(0.3cm)

      #table(
        columns: (1fr, 1fr, 1fr),
        align: center,
        inset: 4pt,
        stroke: none,
        table.hline(),
        table.header([*Caso*], [*$s$ (mm)*], [*$s_r$ (mm)*]),
        table.hline(stroke: 0.4pt),
        [M100-R3], [100], [33],
        [M100-R5], [100], [20],
        [M200-R3], [200], [67],
        [M200-R7], [200], [29],
        table.hline(),
      )
    ],
  )
]

// ❱❱❱  CC e solução
#slide([Condições de Contorno])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 1cm,
    [
      #figure(
        bc-figure(0.005cm),
        caption: [BCs aplicadas]
      )
    ],
    [
      *Regiões:*
      - Base: $u_x = u_y = u_z = 0$
      - Topo: $u_x = u_y = 0$
      - Simetria: $u_x = 0$, $u_y = 0$
      - Placas: $u_z = -25$ mm

      #v(0.4cm)

      *Solução numérica:*
      - Newton–Raphson
      - Passo automático
      - Runge–Kutta (Ralston)
    ],
  )
]

// ============================================================
// RESULTADOS ESPERADOS
// ============================================================
#slide-seção("Resultados Esperados", subtítulo: "Critérios de Sucesso")

// ❱❱❱  Métricas e expectativas
#slide([Métricas e Expectativas])[
  #align(right)[
    #box(
      fill: rgb("#fef3c7"),
      inset: 6pt,
      radius: 4pt,
    )[
      #text(size: 9pt, weight: "bold")[Critérios, não resultados]
    ]
  ]
  #v(0.2cm)

  #table(
    columns: (0.3fr, 2fr),
    stroke: none,
    inset: 6pt,
    table.hline(),
    table.header([*Obj.*], [*Expectativa*]),
    table.hline(stroke: 0.4pt),
    [I], [$K_0$ pouco sensível; $P_(max)$ estabiliza],
    [II], [Fissura diagonal 25°–45° explícita],
    [III], [Escoamento da armadura próximo ao pilar],
    [IV], [$f_t$ e $G_F$ dominantes; $phi$ secundário],
    table.hline(),
  )
]

// ❱❱❱  Contribuições e limitações
#slide([Contribuições e Limitações])[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 1cm,
    [
      *Contribuições:*
      - Fluxo aberto (Julia/Serendip)
      - Fissura explícita 3D
      - Ranking de parâmetros
    ],
    [
      *Limitações:*
      - Concreto homogêneo
      - Fissura só nos coesivos
      - Sem efeito de pino
      - Aderência simplificada
    ],
    [
      *Próximos passos:*
      - Validação experimental
      - Comparação com CDP
      - Calibração final
    ],
  )
]

#slide-final(mensagem: "Obrigado!", contato: "vitor.azevedo@aluno.unb.br")