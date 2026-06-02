#let portfolio_report(
  title: "",
  subtitle: "",
  module: "",
  author: "HAJJI IMRANE",
  date: datetime.today().display("[day] [month repr:long] [year]"),
  body
) = {
  // Configuration globale de la page
  set page(
    paper: "a4",
    margin: (x: 2.5cm, y: 3cm),
    header: locate(loc => {
      if loc.page() > 1 {
        align(right, text(8pt, fill: luma(120), [#author — #module]))
        line(length: 100%, stroke: 0.5pt + luma(200))
      }
    }),
    footer: locate(loc => {
      if loc.page() > 1 {
        line(length: 100%, stroke: 0.5pt + luma(200))
        grid(
          columns: (1fr, 1fr),
          align(left, text(8pt, fill: luma(120), "Portfolio de Compétences ISIBD")),
          align(right, text(10pt, weight: "bold", fill: rgb("#005b96"), str(loc.page())))
        )
      }
    })
  )

  // Typographie moderne (sans-serif)
  set text(
    font: ("Inter", "Helvetica", "Arial"),
    size: 11pt,
    lang: "fr",
    fill: rgb("#2d3436")
  )
  
  // Paramétrage des paragraphes
  set par(justify: true, leading: 0.7em)

  // Style des titres
  show heading: it => block(bottom: 0.8em)[
    #set text(fill: rgb("#005b96"), weight: "bold", font: ("Montserrat", "Helvetica"))
    #if it.level == 1 {
      line(length: 100%, stroke: 2pt + rgb("#005b96"))
      v(0.3em)
      text(size: 18pt, it.body)
      v(0.5em)
    } else if it.level == 2 {
      text(size: 14pt, it.body)
    } else {
      text(size: 12pt, it.body)
    }
  ]

  // === PAGE DE GARDE ===
  page(margin: 0cm)[
    // Bandeau supérieur
    #place(top + left, rect(width: 100%, height: 35%, fill: rgb("#005b96"))[
      #align(center + horizon)[
        #text(size: 24pt, weight: "black", fill: white, title)\
        #v(1em)
        #text(size: 16pt, weight: "regular", fill: rgb("#dff9fb"), subtitle)
      ]
    ])
    
    #v(45%)
    
    // Informations
    #align(center)[
      #block(width: 80%, inset: 2em, radius: 1em, stroke: 1pt + rgb("#005b96"))[
        #text(size: 14pt, weight: "bold", fill: rgb("#2d3436"), "Auteur :")\
        #text(size: 16pt, fill: rgb("#005b96"), author)\
        #v(1em)
        #text(size: 12pt, weight: "bold", "Module :")\
        #text(size: 14pt, module)\
        #v(1em)
        #text(size: 10pt, fill: luma(100), "Date de génération : " + date)
      ]
      
      #v(3em)
      #text(size: 12pt, style: "italic", "Rapport généré dans le cadre du portfolio de compétences ISIBD S8")
    ]
  ]

  // Table des matières
  pagebreak()
  outline(title: "Sommaire", depth: 3, indent: true)
  pagebreak()

  // Corps du document
  body
}

// Fonction personnalisée pour les focus/notes
#let focus_box(title: "Focus", color: rgb("#005b96"), body) = {
  block(
    fill: color.lighten(90%),
    stroke: (left: 4pt + color),
    inset: 1em,
    width: 100%,
    radius: (right: 4pt)
  )[
    #text(weight: "bold", fill: color, title)
    #v(0.5em)
    #body
  ]
}
