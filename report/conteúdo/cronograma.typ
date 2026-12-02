
#import "@preview/timeliney:0.4.0"
#set text(size: 8pt)
#let crono = timeliney.timeline(
    show-grid: true,
    spacing: 4pt,
    line-style: (stroke: 4pt + red),
    grid-style: (stroke: (dash: "dashed", thickness: 0.3pt, paint: luma(66.67%))),
    {
    import timeliney: *
    let unb-azul  = rgb("#003366")      // blue.darken(30%)
    let unb-verde  = rgb("#1a5c2e")      // green.darken(30%)


    // 0 = 1/fev/2027; 1.5 ≈ 15/mar; 4.0 = 1/jun; 5.55 ≈ 17/jul
    headerline(group(([*2027*], 6)))
    headerline(
        group([Fev], [Mar], [Abr]),
        group([Mai], [Jun], [Jul]),
    )

    taskgroup(title: [*Revisão*], style: (stroke: 2pt + unb-verde), {
        task([Revisão bibliográfica complementar], (0, 1.0),
        style: (stroke: 8pt + unb-azul))
        task([Simulações iniciais exploratórias], (0.5, 1.5),
        style: (stroke: 8pt + unb-azul))
    })

    taskgroup(title: [*Desenvolvimento da pesquisa*],
        style: (stroke: 2pt + unb-verde), {
        task([Implementação do modelo de referência], (1.5, 2.8),
        style: (stroke: 8pt + unb-azul))
        task([Análise de convergência], (2.3, 2.7),
        style: (stroke: 8pt + unb-azul))
        task([Estudo de convergência de malha], (2.7, 3.3),
        style: (stroke: 8pt + unb-azul))
        task([Análise de fissuração e aderência], (3.1, 3.6),
        style: (stroke: 8pt + unb-azul))
        task([Análise de sensibilidade paramétrica], (3.4, 4.3),
        style: (stroke: 8pt + unb-azul))
    })

    taskgroup(title: [*Elaboração da dissertação*],
        style: (stroke: 2pt + unb-verde), {
        
        task([Atualização da metodologia], (2.5, 3.8),
        style: (stroke: 8pt + unb-azul))
        task([Redação dos resultados], (3.4, 4.6),
        style: (stroke: 8pt + unb-azul))
        task([Revisão e formatação final], (4.6, 5.3),
        style: (stroke: 8pt + unb-azul))
    })

    milestone(
        at: 0,
        align(center, [01/02/2027])
    )
    

    milestone(
        at: 1.5,
        style: (stroke: ( dash: "dashed")),
        align(center, [Início das aulas])
    )



    // Submissão para a banca: uma semana antes (≈ 7 dias ≈ 0.23 mês)
    milestone(
        at: 5.32,
        style: (stroke: (dash: "dashed")),
        align(center, [Submissão\ para a banca]),
    )
    },
)

#crono