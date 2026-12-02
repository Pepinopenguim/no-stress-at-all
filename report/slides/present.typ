#import "tema.typ": *
#import "../conteúdo/helpers.typ": prose

#show: tema.with(
  título: [Modelagem numérica da punção em lajes de concreto armado com elementos finitos],
  subtítulo: [Modelagem numérica da punção em lajes de concreto armado com elementos finitos],
  autor: "Vítor Luís Costa Azevedo",
  orientador: "Raul Durand Farfan",
  data: "12/2026",
  bibliografia: "../ref.bib",
  estilo: "../abnt-2023.csl"
)

// ============================================================ 0. Intro
#slide([Contexto Atual], [Mais de 30 anos de pesquisa em punção na UnB])[
  #grid(rows: 3, gutter: 1cm)[
    #diagram({
      note((0,0), text([1994], size: 10mm))
      cetz.draw.circle((0,-1), radius: .2, fill: unb-azul)
      note((10,0), text([2003-2013], size: 10mm))
      cetz.draw.circle((10,-1), radius: .2, fill: unb-azul)
      note((20,0), text([2018-2021], size: 10mm))
      cetz.draw.circle((20,-1), radius: .2, fill: unb-azul)
      cetz.draw.line((0,-1),(20,-1), fill: unb-azul)
    })
  ][
    #grid(columns: 3, gutter: 0.3cm)[
      #cartão([Prof. Guilherme Sales], [
        - Convidado para implantar o Programa de Mestrado em Estruturas da UnB;
        - Inaugurou a linha de pesquisa em punção de lajes lisas;
        - Professor efetivo desde 1993.
      ])
    ][
      #cartão([Progresso e Destaque Nacional], [
        - Destaque para os temas
          - *Protensão*
          - *Pilar de Borda*
          - *Armadura de Cisalhamento*
          - *Momentos Desbalanceados*
      ])
    ][
      #cartão([Estudos de Armaduras de Punção], [
        - #prose(<palhares2018>)
        - #prose(<Lima2021>)
          - Melhor tese de doutorado (IBRACON)
        - #prose(<Palhares_2022>)
        
      ])
    ]
  ][
    #cartão(none, [*LABEST* - Laboratório de Estruturas: Coordenado pelo prof. Marcos Honorato, possui capacidade para ensaios em escalas reais \
    *GETEC* - Grupo de Estudos de Tecnologias da Engenharia Civil: Focado na extensão e apoio aos pesquisadores pela Graduação])
  ]
]

// ============================================================ 1. Problema
#slide("O problema", [A punção rompe a ligação laje-pilar de forma frágil])[
  #figure(
    caption: [Formação do tronco de cone de punção ao redor do pilar. @palhares2018],
    image("../figuras/tronco_puncao.png", height: 60%)
  )
  #grid(columns: (1fr,) * 3, column-gutter: 4mm,
    cartão("Sem aviso", altura: 3.2cm)[Ruptura súbita, com pouca ou nenhuma ductilidade.],
    cartão("Efeito em cadeia", altura: 3.2cm)[A redistribuição de esforços pode levar ao colapso progressivo.],
    cartão("Difícil de prever", altura: 3.2cm)[Concreto não linear e estado triaxial de tensões na ligação.],
  )
]
 
// ============================================================ 2. Abordagem
#slide("Justificativa", [Elementos coesivos: Discretização da descontinuidade])[
  #place(dy: 2cm)[
    #grid(columns: (1fr, 1fr), column-gutter: 5mm,
    cartão("Dano contínuo", cor: suave, altura: 6.6cm)[
      - Fissuração distribuída no volume
      - Difícil separar dano difuso da fissura crítica
      - Sensível à malha
      - Pode ter instabilidade no pós-pico
    ],
    cartão("Elementos coesivos", cor: unb-verde, fundo: verde-claro, altura: 6.6cm)[
      - Interface entre volumes
      - Fissura explícita, em modo misto (I + II)
      - Representação mais exata do Amolecimento
      - A malha ainda influi, sobretudo no caminho da fissura
    ],
  )
  #mensagem[*Pergunta da pesquisa:* os elementos coesivos reproduzem o *comportamento* e a *fissuração* de uma laje lisa sob punção simétrica?]
  ]
]
#slide("Justificativa", [Elementos coesivos: Discretização da descontinuidade])[
  #place(center, figure(
    caption: [Representação das fissuras por (a) modelo distribuido @Palhares_2022 e (b) Modelo discreto @Durand_2021_3D.],
    grid(
    columns: (1fr, 1fr), column-gutter: 2mm,
      image("../figuras/dano_representacao.png", width: 80%),
      image("../figuras/coesivos_representacao.png"),
      [(a)],[(b)]
    ),
  ), dy: 3cm)
]

 
// ============================================================ 3. Lacuna
#slide("Estado da arte", highlight()[Na punção, predominam os modelos contínuos])[
  #diagram({
  node("continuum", (3.4, 7.0), (6.8, 3.6), color: suave, fill: papel,
    [*Punção + dano contínuo* \ CDP (ABAQUS) e banda de fissuras (ATENA) \ _ex._: #prose(<Genikomsou_2015>)#[;] #prose(<Milligan_2020>)])
  node("cohesive", (3.4, 1.8), (6.8, 3.6), color: suave, fill: papel,
    [*Elementos coesivos* \ interfaces, aderência e fratura em vigas \ _ex.: Xu; Liu; Gudžulić_])
  node("ours", (16.9, 4.4), (11.4, 3.6), color: unb-verde, fill: verde-claro, text-size: 17pt,
    [*Este trabalho* \ coesivos para formar a própria fissura diagonal de punção \ + interface barra-sólido, sem compatibilizar malhas])
  arrow("continuum.east", (9.2, 7.0), (9.2, 4.9), (11.2, 4.9))
  arrow("cohesive.east", (9.2, 1.8), (9.2, 3.9), (11.2, 3.9))
})
  #v(4mm)
  #mensagem[Nos estudos revisados, ochas coesivos aparecem em geral em interfaces específicas, não para modelar a fissura diagonal da punção.]
]


// ============================================================ 4. Metodologia
#slide("Metodologia", [Avaliar a eficiência do método e definir parâmetros para próximas simulações])[
  #set text(size: 15pt)
  #align(center + horizon)[
    #table(
      columns: (0.35fr, 1.15fr, 2.15fr, 1.55fr),
      align: (center, left, left, left),
      inset: 5pt,
      stroke: none,
      table.hline(),
      table.header(
        [*Obj.*], [*Foco*], [*Casos / variáveis*], [*Justificativa*],
      ),
      table.hline(stroke: 0.8pt),

      text(weight: "bold")[I],
      [Convergência da malha],
      [M100/M200 × R3/R5/R7],
      [A curva carga-deslocamento, a carga de pico e o deslocamento no pico convergem?],
      table.hline(stroke: 0.4pt),

      text(weight: "bold")[II],
      [Fissuração],
      [Modelo de referência + variantes da etapa II],
      [O modelo reproduz a evolução das fissuras, a fissura diagonal e o tronco de punção?],
      table.hline(stroke: 0.4pt),

      text(weight: "bold")[III],
      [Armadura e aderência],
      [Modelo de referência],
      [As tensões axiais são compatíveis com os resultados experimentais?],
      table.hline(stroke: 0.4pt),

      text(weight: "bold")[IV],
      [Sensibilidade],
      [$f_t$, $G_F$, $phi$ e $zeta$ em torno da referência, com malha da etapa I],
      [Qual a influência dos parâmetros ($f_t$, $G_F$, $phi$ e $zeta$) nos resultados?],
      table.hline(),
    )
  ]
]
 
// ============================================================ 5. Estratégia
#slide("Metodologia", [Quatro etapas, cada uma respondendo a um objetivo])[
  #diagram({
  let stages = (
    ("s1", 2.35, [*I. Convergência* \ 6 malhas], [malha adotada nas etapas seguintes]),
    ("s2", 8.3, [*II. Fissuras* \ comparação com ensaios], [mapas de abertura e ângulo da fissura]),
    ("s3", 14.25, [*III. Armadura* \ tensões e aderência], [campos de tensão nas barras]),
    ("s4", 20.2, [*IV. Sensibilidade* \ $f_t$, $G_F$, $phi$, $zeta$], [ranking dos parâmetros]),
  )
  for (name, x, body, output) in stages {
    node(name, (x, 4.5), (4.7, 3.0), body)
    arrow(name + ".south", (x, 1.7))
    note((x, 1.5), output, width: 4.7, text-size: 13pt, anchor: "north")
  }
  for (a, b) in (("s1", "s2"), ("s2", "s3"), ("s3", "s4")) {
    arrow(a + ".east", b + ".west")
  }
})
  #v(3mm)
  #text(weight: "bold", fill: unb-azul)[Como os dados são usados]
  #diagram({
  node("calibration", (3.3, 0), (6.6, 2.5), color: unb-verde, fill: verde-claro,
    [*Calibração* \ ensaios de materiais e diretrizes de Durand])
  node("validation", (11.3, 0), (6.6, 2.5), color: destaque, fill: laranja-claro,
    [*Validação* \ sem novo ajuste de parâmetros])
  node("sensitivity", (19.3, 0), (6.6, 2.5), color: unb-verde, fill: verde-claro,
    [*Sensibilidade* \ variações em torno do modelo calibrado])
  arrow("calibration.east", "validation.west")
  arrow("validation.east", "sensitivity.west")
})
]
 
// ============================================================ 6. Objeto de estudo
#slide("Objeto de estudo", [Laje de referência ensaiada na UnB])[
  #grid(columns: (1fr, 10.4cm), column-gutter: 6mm,
    [
      #v(2cm)
      #grid(columns: (1fr, 1fr), row-gutter: 7mm, column-gutter: 3mm,
        número[2500 × 2500][laje em planta (mm)],
        número[180][espessura (mm), $d approx 144$],
        número[300 × 300][pilar central (mm)],
        número[\~0,92%][taxa de armadura de flexão],
        número[8][placas de carga, a 1124 mm do centro],
        número[0][armadura de cisalhamento],
      )
      #v(6mm)
      #text(size: 14pt, fill: suave)[Ensaios: #prose(<palhares2018>) e #prose(<Lima2021>). \ Referência numérica: #prose(<Palhares_2022>), ABAQUS/CDP.]
    ],
    [
      #figure(
        caption: [Vista em Planta da Laje estudada @Lima2021],
        image("../figuras/lima_palhares_laje.png")
      )
    ],
  )
]

#import "../conteúdo/helpers.typ": 
#slide("Objeto de estudo", [Laje de referência ensaiada na UnB])[
  #v(1cm)
  #grid(columns: (1fr, 10.4cm), column-gutter: 6mm,
    [
      #figure(
        caption: [Desforma da Laje @palhares2018],
        image("../figuras/foto-laje-desforma.png", width: 80%)
      )
    ],
    [
      #figure(
        caption: [Sistema de Ensaio adotado nas pesquisas de #prose(<palhares2018>) e #prose(<Lima2021>)],
        image("../figuras/foto-sistema-de-ensaio.png", height: 60%)
      )
    ],
  )
]
 
// ============================================================ 7. Pipeline
#slide("Ferramentas", [Fluxo Programático])[
  #let h1text(body) = text(weight: "bold", size: 16pt)[#body]
  #let box_size = (7.5, 3.5)
  #diagram({
  node("geometry", (3.2, 6.8), box_size, [
    #h1text()[Geometria] \ 
    Blocos e caminhos de armadura 
    `GeoModel` (Serendip)
  ])
  node("mesh", (11.3, 6.8),  box_size, [
    #h1text()[Malha de volume] \
    
    Gmsh + OpenCASCADE \
    Refino na ligação
    ])
  node("interfaces", (19.4, 6.8),  box_size, color: destaque, fill: laranja-claro,
    [#h1text()[Elementos coesivos] \
    
    Aplicado entre todos os volumes adjacentes])
  node("analysis", (19.4, 2.0),  box_size, [
    #h1text()[Análise não linear] \ 
    Serendip \ Controle de deslocamento
  ])
  node("viewer", (11.3, 2.0),  box_size, [
    #h1text()[Visualização] \
    ParaView (`.vtu`) \ Deslocamento, Tensão, Dano
  ])
  node("compare", (3.2, 2.0),  box_size, color: unb-verde, fill: verde-claro,
    [#h1text()[Análise e Comparação] \ Pós-processamento  \ Comparação c/ pesquisas de referência])
  let flow = ("geometry.east", "mesh.west", "mesh.east", "interfaces.west",
    "interfaces.south", "analysis.north", "analysis.west", "viewer.east", "viewer.west", "compare.east")
  for (a, b) in flow.chunks(2) {
    arrow(a, b)
  }
})
  #v(4mm)
  #mensagem[A fissura pode surgir em qualquer interface: *onde* ela abre depende do estado de tensões. A malha só define os caminhos possíveis.]
]
 
// ============================================================ 8. Materiais
#slide("Modelos constitutivos", [A não linearidade do concreto fica concentrada nas interfaces])[
  #diagram({
  node("cohesive", (11.3, 4.45), (6.8, 2.7), color: destaque, fill: laranja-claro, text-size: 16pt,
    [*Elemento coesivo* \ Mohr-Coulomb com amolecimento (Hordijk)])
  node("bulk", (3.1, 7.7), (6.2, 2.4), [*Concreto (volume)* \ elástico linear])
  node("plates", (19.5, 7.7), (6.2, 2.4), [*Placas de carga* \ elásticas, $E = 900$ GPa])
  node("rebar", (3.1, 1.2), (6.2, 2.4), [*Armadura* \ Von Mises, elastoplástico perfeito])
  node("bond", (19.5, 1.2), (6.2, 2.4), [*Interface aço-concreto* \ aderência-deslizamento \ (CEB/fib)])
  arrow("bulk.east", ("bulk.east", "-|", "cohesive.north"), "cohesive.north")
  note((8.4, 8.1), [separado por], width: 3)
  arrow("rebar.east", "bond.west")
  note((11.3, 1.6), [ligada ao concreto por], width: 6)
})
  #v(4mm)
  #mensagem[Volume elástico + fratura discreta evita *contar a não linearidade duas vezes*.]
]
 
// ============================================================ 9. Lei coesiva
#slide("Elemento coesivo 3D", [A fissura abre quando as tensões atingem Mohr-Coulomb])[
  #grid(columns: (11cm, 1fr), column-gutter: 5mm,
    diagram({
      //axis
      arrow((0.4, 1.5), (10.6, 1.5), color: tinta)
      arrow((7.4, 1.0), (7.4, 8.0), color: tinta)
      note((10.5, 1.05), [$sigma_n$], width: 1, text-size: 16pt)
      note((7.6, 8.0), [$sqrt(tau_s^2 + tau_t^2)$], width: 3.2, text-size: 15pt, anchor: "west", align-to: left)
      
      // inclinação = tan 55° ≈ 1,43
      edge((5.31, 7.5), (9.5, 1.5), color: unb-azul, thickness: 2.5pt)
      edge((3.21, 7.5), (7.4, 1.5), color: destaque, thickness: 2pt, dashed: true)
      arrow((8.2, 3.9), (6.2, 3.9), color: destaque)
      note((9.5, 1.05), [$sigma_"máx"$], width: 1.2, text-size: 14pt, color: unb-azul)
      note((2.05, 5.9), [fissura aberta: \ $sigma_"máx" -> 0$], width: 3.5, text-size: 14pt, color: destaque)
      note((5.4, 0.3), [Esquema: a superfície translada com o dano], width: 10)
    }),
    place(bottom)[
      $ f(sigma, sigma_max, tau_max) = tau_max + (sigma_n - sigma_"máx") tan phi = 0 $
      #v(3mm)
      #set text(size: 15pt)
      #table(columns: (1fr, auto), stroke: (x: none, y: 0.5pt + borda), inset: 2.6mm,
        [Resistência à tração $f_t$], [1,8 MPa],
        [Energia de fratura $G_F$], [0,134 kN/m],
        [$tan phi$, com $phi = 55 degree$], [≈ 1,43],
        [Fator elástico $zeta$], [5],
      )
      #v(3mm)
      $sigma_"máx"$ parte de $f_t$ e cai conforme cresce a abertura plástica $u_p$.
    ],
  )
]
 
// ============================================================ 10. Parâmetros
#slide("Propriedades", [Parâmetros do modelo de referência])[
  #set text(size: 23pt)
  #let tab(..c) = table(columns: (1fr, auto), stroke: (x: none, y: 0.5pt + borda), inset: 2.4mm, ..c)
  #grid(columns: (1fr, 1fr), gutter: 5mm,
    cartão("Concreto (volume)", altura: 4.6cm, tab([$E_c$], [21,551 GPa], [$nu$], [0,2])),
    cartão("Armadura", altura: 4.6cm, tab(
      [ϕ16: $E_s$ | $f_y$], [196,9 GPa | 549 MPa],
      [ϕ10: $E_s$ | $f_y$], [126,6 GPa | 515 MPa],
    )),
    cartão("Aderência: tensões", altura: 5.4cm, tab([$tau_(b,"máx")$], [13,7 MPa], [$tau_(b f)$], [5,5 MPa], [$alpha$], [0,58])),
    cartão("Aderência: deslizamentos", altura: 5.4cm, tab([$s_1$], [1 mm], [$s_2$], [1,1 mm], [$s_3$], [16 mm])),
  )
]
 
// ============================================================ 11. Solução
#slide("Análise não linear", [A carga é aplicada por deslocamento, com passo adaptativo])[
  #diagram({
  node("increment", (10.3, 10.9), (8, 1.4), [Impor incremento de $u_z$ nas placas])
  node("update", (10.3, 8.7), (8, 1.4), [Atualizar tensões nos materiais])
  node("residual", (10.3, 6.5), (8, 1.4), [Calcular resíduo $R = f_"ext" - f_"int"$])
  node("check", (10.3, 4.25), (6, 1.5), color: destaque, fill: laranja-claro, radius: 0.7,
    [*Convergiu?* \ tolerância de 1 kN])
  node("iterate", (18.8, 4.25), (5.2, 1.5), color: suave, fill: papel, [Iterar novamente])
  node("reduce", (18.8, 1.55), (5.2, 1.5), color: suave, fill: papel, [Reduzir o passo])
  node("accept", (10.3, 1.55), (8, 1.7), color: unb-verde, fill: verde-claro,
    [Aceitar o passo; ampliá-lo se a resposta for suave])
 
  arrow("increment.south", "update.north")
  arrow("update.south", "residual.north")
  arrow("residual.south", "check.north")
  // não: nova iteração ou redução do passo
  arrow("check.east", "iterate.west")
  arrow("iterate.north", ("iterate.north", "|-", "update.east"), "update.east")
  arrow("iterate.south", "reduce.north")
  arrow("reduce.east", (22.2, 1.55), (22.2, 10.9), "increment.east")
  // sim
  arrow("check.south", "accept.north")
  arrow("accept.west", (4.6, 1.55), (4.6, 10.9), "increment.west")
 
  note((14.75, 4.6), [não], width: 2)
  note((19.0, 2.9), [excedeu o limite], width: 3, anchor: "west", align-to: left)
  note((10.5, 2.95), [sim], width: 1.5, anchor: "west", align-to: left)
  note((2.25, 6.5), [próximo incremento, até $u_z = -25$ mm], width: 4.1)
})
  #text(size: 13pt, fill: suave)[100 incrementos nominais · saída a cada 2 (50 quadros) · mesmas configurações em todas as simulações]
]
 
// ============================================================ 12. Contorno
#slide("Condições de contorno", [O modelo repete as restrições do ensaio])[
  #grid(columns: (1fr, 1fr), gutter: 5mm,
    cartão("Base do pilar", altura: 4.4cm)[$u_x = u_y = u_z = 0$ \ Fixação na mesa de ensaio.],
    cartão("Topo do pilar", altura: 4.4cm)[$u_x = u_y = 0$ \ Quadro de reação. $u_z$ livre, diferente de Palhares (2022).],
    cartão("Planos de simetria", altura: 4.4cm)[$u_x = 0$ em $x = 0$ \ $u_y = 0$ em $y = 0$],
    cartão("Placas de carga", cor: destaque, fundo: laranja-claro, altura: 4.4cm)[$u_z = -25$ mm, incremental \ Permite capturar o ramo descendente.],
  )
]
 
// ============================================================ 13. Malhas
#slide("Estudo de convergência", [Seis malhas separam o efeito global do refino local])[
  #grid(columns: (1fr, 10cm), column-gutter: 5mm,
    [
      #set text(size: 15pt)
      #table(columns: (1fr, 1fr, 1fr), align: center + horizon, inset: 3mm,
        stroke: 0.6pt + borda,
        fill: (x, y) => if y == 0 or x == 0 { azul-claro },
        [], [*$s = 100$*], [*$s = 200$*],
        [*R3* \ $s_r = s\/3$], [33,3 mm \ ≈ 33 mil nós], [66,7 mm \ 9 057 nós],
        [*R5* \ $s_r = s\/5$], [20,0 mm \ ≈ 43 mil nós], [40,0 mm \ 10 401 nós],
        [*R7* \ $s_r = s\/7$], [14,3 mm \ ≈ 54 mil nós], [28,6 mm \ 12 947 nós],
      )
      #v(4mm)
      *Critério de escolha:* carga de pico, rigidez inicial, pós-pico e cone de punção, ponderados pelo tempo de processamento.
    ],
    figure(image("../figuras/M200R7.pdf", width: 100%), caption: [Malha M200-R7], numbering: none),
  )
]
 
// ============================================================ 14. Esperado: global
#slide("Resultados esperados", [Esperamos pico estável antes de o pós-pico convergir])[
  #grid(columns: (1fr, 1fr), gutter: 5mm,
    cartão("I · Malha", altura: 5.2cm)[
      - $K_0$ pouco sensível ao refino
      - $P_"máx"$ estável a partir de R5
      - Pós-pico e energia ainda sensíveis
    ],
    cartão("II · Fissuração", altura: 5.2cm)[
      - Radiais, depois circunferenciais, depois a diagonal
      - Tronco entre 25° e 45°
    ],
    cartão("III · Armadura", altura: 5.2cm)[
      - Escoamento perto do pilar
      - Concentração de aderência e perda nas regiões fissuradas
    ],
    cartão("IV · Influência esperada", cor: destaque, fundo: laranja-claro, altura: 5.2cm)[
      #align(center, text(size: 22pt)[$f_t > G_F > phi > zeta$])
      No pós-pico, $G_F$ deve assumir a liderança.
    ],
  )
]
 
// ============================================================ 15. Limitações
#slide("Limitações", [Limitações])[
  #set text(size: 16pt)
  #table(columns: (1fr, 1.2fr), inset: 4mm, stroke: (x: none, y: 0.6pt + borda),
    table.header(text(weight: "bold", fill: unb-azul)[Simplificação], text(weight: "bold", fill: unb-azul)[Consequência]),
    [Volume elástico em compressão], [Efeito esperado mínimo],
    [Concreto homogêneo e isotrópico], [Heterogeneidade não representada],
    [Barras sem efeito de pino explícito], [Elementos de viga seriam alternativa, com risco de rigidez artificial],
    [Aderência sem variação do confinamento], [Pode ter impacto relevante na resposta],
    [Parâmetros do concreto da literatura], [Sem calibração específica para este caso],
  )
]
 
// ============================================================ Final
#slide("Encerramento", [O que este trabalho pretende responder])[
  #v(5mm)
  #text(size: 22pt)[Os elementos coesivos conseguem prever a *resistência*, mostrar a *fissura* e representar a *armadura* de uma laje lisa sob punção?]
  #v(1fr)
  #align(center)[
    #text(size: 38pt, weight: "bold", fill: unb-azul)[Obrigado!] \
    #text(size: 18pt, fill: suave)[Perguntas?]
  ]
  #v(1fr)
]

#slide(none, none)[
  
  #v(1fr)
  #align(left)[
    #text(size: 24pt, weight: "bold", fill: unb-azul)[Destaca-se que foi utilizada Inteligência Articial Generativa exclusivamente para:] \
    #text(size: 18pt, fill: suave)[
      - Revisão Gramatical;
      - Preparação do template de Apresentação.
    ]
  ]
  #v(1fr)
]
 
