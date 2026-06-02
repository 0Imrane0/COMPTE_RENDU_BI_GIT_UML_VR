// ════════════════════════════════════════════════════════════════
// RAPPORT BI — COMPTES RENDUS DES TD & TP
// Auteur  : HAJJI IMRANE
// Module  : Business Intelligence — ISIBD S8
// Date    : 31 Mai 2026
// ════════════════════════════════════════════════════════════════

#import "@preview/cetz:0.4.2"

// ────────────────────────────────────────────────────────────────
// 1. DESIGN SYSTEM
// ────────────────────────────────────────────────────────────────

#let primary     = rgb(14, 58, 94)       // bleu profond académique
#let secondary   = rgb(26, 111, 181)     // bleu vif
#let accent      = rgb(215, 158, 49)     // doré académique
#let surface     = rgb(247, 249, 252)    // fond léger
#let border-clr  = rgb(219, 225, 232)    // gris subtil
#let dark        = rgb(25, 33, 43)       // texte principal
#let muted       = rgb(92, 100, 110)     // texte secondaire
#let success     = rgb(34, 139, 94)      // vert validation
#let light-blue  = rgb(238, 244, 250)    // fond info

// ────────────────────────────────────────────────────────────────
// 2. PAGE & TEXT SETTINGS
// ────────────────────────────────────────────────────────────────

#set text(size: 10.5pt, fill: dark, lang: "fr")
#set heading(numbering: "1.")
#set par(justify: true, leading: 0.7em)

#set page(
  width: 21cm,
  height: 29.7cm,
  margin: (top: 2.2cm, bottom: 2cm, left: 2.2cm, right: 2.2cm),
)

// ────────────────────────────────────────────────────────────────
// 3. COMPOSANTS RÉUTILISABLES
// ────────────────────────────────────────────────────────────────

// ── Info Card ──
#let info-card(title, body) = {
  rect(
    width: 100%,
    fill: white,
    stroke: 1pt + border-clr,
    radius: 8pt,
    inset: 0.85em,
  )[
    #text(size: 11pt, weight: "bold", fill: primary)[#title]
    #v(0.12cm)
    #text(size: 9.5pt)[#body]
  ]
}

// ── Cover Field (compact, fixed width) ──
#let cover-field(title, value) = {
  rect(
    width: 7cm,
    fill: white,
    stroke: 1pt + border-clr,
    radius: 8pt,
    inset: 0.75em,
  )[
    #text(size: 11pt, weight: "bold", fill: primary)[#title]
    #v(0.12cm)
    #text(size: 10pt)[#value]
  ]
}

// ── Key Concept Box ──
#let concept-box(title, body) = {
  rect(
    width: 100%,
    fill: light-blue,
    stroke: 1.2pt + secondary,
    radius: 8pt,
    inset: 0.9em,
  )[
    #text(size: 10.5pt, weight: "bold", fill: primary)[#title]
    #v(0.15cm)
    #body
  ]
}

// ── Highlight Box (doré) ──
#let highlight-box(body) = {
  rect(
    width: 100%,
    fill: rgb(255, 248, 230),
    stroke: 1.2pt + accent,
    radius: 8pt,
    inset: 0.9em,
  )[
    #body
  ]
}

// ── Competence Box (primaire plein) ──
#let competence-box(title, body) = {
  rect(
    width: 100%,
    fill: primary,
    stroke: none,
    radius: 8pt,
    inset: 1em,
  )[
    #text(size: 11pt, weight: "bold", fill: white)[#title]
    #v(0.15cm)
    #text(size: 9.5pt, fill: white)[#body]
  ]
}

// ── Section Divider ──
#let part-divider(num, title, subtitle) = {
  pagebreak()
  v(6cm)
  align(center)[
    #rect(
      width: 80%,
      fill: primary,
      radius: 12pt,
      inset: 1.5em,
    )[
      #text(size: 14pt, weight: "bold", fill: accent)[PARTIE #num]
      #v(0.3cm)
      #text(size: 22pt, weight: "bold", fill: white)[#title]
      #v(0.2cm)
      #text(size: 11pt, fill: rgb(200, 215, 230))[#subtitle]
    ]
  ]
  v(1cm)
}

// ════════════════════════════════════════════════════════════════
// PAGE DE GARDE
// ════════════════════════════════════════════════════════════════

#page(margin: (top: 1.5cm, bottom: 1.5cm, left: 2cm, right: 2cm), numbering: none)[

  // ── Logos ──
  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 1.2cm,
      [
        #rect(
          width: 7cm,
          height: 2.4cm,
          fill: white,
          stroke: 1pt + border-clr,
          radius: 10pt,
          inset: 0.6em,
        )[
          #v(0.22cm)
          #align(center)[#image("logos/logoensab.png", width: 3.5cm)]
        ]
      ],
      [
        #rect(
          width: 7cm,
          height: 2.4cm,
          fill: white,
          stroke: 1pt + border-clr,
          radius: 10pt,
          inset: 0.6em,
        )[
          #v(0.12cm)
          #align(center)[#image("logos/Universite-Hassan-1logo.png", width: 3.8cm)]
        ]
      ],
    )
  ]

  #v(0.8cm)

  // ── Titre principal ──
  #align(center)[
    #rect(
      width: 100%,
      fill: primary,
      radius: 12pt,
      inset: 1.2em,
    )[
      #align(center)[
        #text(size: 28pt, weight: "bold", fill: white)[Comptes Rendus]
        #v(0.15cm)
        #text(size: 17pt, weight: "bold", fill: accent)[Business Intelligence]
        #v(0.25cm)
        #text(size: 10.5pt, fill: rgb(200, 215, 230))[
          Rapport de synthèse des travaux dirigés et pratiques
        ]
        #v(0.05cm)
        #text(size: 10.5pt, fill: rgb(200, 215, 230))[
          Entrepôt de données · ETL/SSIS · Power BI
        ]
      ]
    ]
  ]

  #v(0.7cm)

  // ── Informations académiques ──
  #align(center)[
    #grid(
      columns: (auto, auto),
      column-gutter: 0.8cm,
      row-gutter: 0.6cm,
      [#cover-field([Filière], [Ingénierie des Systèmes d'Informations et Big Data])],
      [#cover-field([Semestre], [S8 — Année universitaire 2025/2026])],
      [#cover-field([Module], [Business Intelligence])],
      [#cover-field([Encadrant], [Prof. Hrimech])],
    )
  ]

  #v(0.45cm)

  // ── Étudiant ──
  #align(center)[
    #rect(
      width: 60%,
      fill: surface,
      stroke: 1.5pt + accent,
      radius: 10pt,
      inset: 1em,
    )[
      #align(center)[
        #text(size: 10pt, fill: muted)[Réalisé par]
        #v(0.15cm)
        #text(size: 14pt, weight: "bold", fill: primary)[HAJJI IMRANE]
      ]
    ]
  ]

  #v(0.6cm)

  // ── Périmètre ──
  #rect(
    width: 100%,
    fill: light-blue,
    stroke: 1pt + border-clr,
    radius: 8pt,
    inset: 0.8em,
  )[
    #align(center)[
      #text(size: 9.5pt, fill: muted)[
        Ce rapport couvre l'intégralité des travaux dirigés (TD1 à TD4) et des travaux pratiques (TP0, TP SSIS, TP Power BI) réalisés dans le cadre du module.
      ]
    ]
  ]

  #v(1fr)

  // ── Date ──
  #align(center)[
    #text(size: 10pt, style: "italic", fill: muted)[31 Mai 2026]
  ]
]

// ════════════════════════════════════════════════════════════════
// SOMMAIRE
// ════════════════════════════════════════════════════════════════

#set page(numbering: "1")

#pagebreak()

#align(center)[
  #text(size: 20pt, weight: "bold", fill: primary)[Sommaire]
]

#v(0.6cm)

#outline(title: none, indent: 1.5em, depth: 3)

// ════════════════════════════════════════════════════════════════
// RÉSUMÉ EXÉCUTIF
// ════════════════════════════════════════════════════════════════

#pagebreak()

= Résumé exécutif

Ce rapport rassemble les comptes rendus de l'ensemble des travaux dirigés et pratiques réalisés dans le cadre du module de Business Intelligence. Il respecte la progression du cours : conception de l'entrepôt de données, alimentation par une chaîne ETL sous SSIS, puis restitution des indicateurs dans Power BI afin de transformer les données en lecture décisionnelle.

#v(0.3cm)

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.55cm,
  [
    #info-card(
      [1. Entrepôt de données],
      [
        — Modélisation en étoile \
        — Faits, dimensions et hiérarchies \
        — Cas médical, voyage et hôtellerie
      ],
    )
  ],
  [
    #info-card(
      [2. ETL et SSIS],
      [
        — Extraction, transformation et chargement \
        — Gestion des erreurs et automatisation \
        — Alimentation de l'entrepôt BikeStore
      ],
    )
  ],
  [
    #info-card(
      [3. Power BI],
      [
        — Tableaux de bord interactifs \
        — Mesures DAX et modélisation \
        — Lecture métier rapide et exploitable
      ],
    )
  ],
)

#v(0.4cm)

#concept-box([Comment lire ce rapport])[
  Chaque grande partie commence par une mise en contexte théorique, puis un compte rendu détaillé de chaque exercice avec les schémas, les solutions proposées et les enseignements retenus. Les captures et figures sont intégrées directement dans le corps du texte pour relier chaque explication à une preuve visuelle. Une synthèse transversale conclut l'ensemble en reliant les trois grandes phases du cycle décisionnel.
]

= Cadre méthodologique du rapport

== Organisation générale

#table(
  columns: (0.8fr, 1.6fr, 2.2fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Bloc], text(fill: white, weight: "bold")[Finalité], text(fill: white, weight: "bold")[Productions attendues],
  [Partie I], [Conceptualiser le modèle décisionnel], [Schémas dimensionnels, identification des faits/dimensions, hiérarchies d'analyse],
  [Partie II], [Industrialiser l'alimentation], [Chaînes ETL SSIS, transformations, chargements contrôlés et reproductibles],
  [Partie III], [Restituer et interpréter], [Mesures DAX, tableaux de bord interactifs, lecture métier des résultats],
)

#v(0.2cm)

== Structure standard des comptes rendus

#concept-box([Grille de lecture appliquée à chaque TD/TP])[
  1. *Objectif* : problématique et périmètre de la séance \
  2. *Démarche* : modélisation, transformations ou construction des visuels \
  3. *Résultat* : schéma, table, capture ou sortie exploitable \
  4. *Enseignement* : apport méthodologique et articulation avec la suite du module
]


// ════════════════════════════════════════════════════════════════
// PARTIE I — ENTREPÔT DE DONNÉES
// ════════════════════════════════════════════════════════════════

#part-divider("I", "Entrepôt de données", "Modélisation dimensionnelle et schémas en étoile")

= Introduction générale

La Business Intelligence, ou informatique décisionnelle, occupe une place structurante dans les systèmes d'information contemporains. Sa finalité ne se limite pas au stockage des données : elle vise leur transformation en informations exploitables pour l'analyse, le pilotage des activités et l'aide à la décision. Dans un environnement marqué par l'accroissement continu des volumes, la valeur d'un système BI dépend de sa capacité à organiser, fiabiliser et restituer les données avec clarté.

Ce compte rendu suit la progression pédagogique du module : conception de l'entrepôt de données, alimentation au moyen d'une chaîne ETL sous SSIS, puis restitution décisionnelle dans Power BI. Cette organisation rend explicite le cycle complet de la donnée, depuis les sources transactionnelles jusqu'aux tableaux de bord à destination des décideurs.

#v(0.2cm)

#concept-box([Cycle analytique en BI])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.8cm,
    [
      #text(size: 9.5pt)[
        *1. Définir la question* \
        — Quel enseignement analytique recherchons-nous ? \
        — Quels indicateurs clés mesurer ?

        *2. Identifier les données* \
        — Sources pertinentes ? \
        — Granularité requise ?

        *3. Modéliser* \
        — Schéma étoile \
        — Dimensions et faits
      ]
    ],
    [
      #text(size: 9.5pt)[
        *4. Charger (ETL)* \
        — Extraction, transformation \
        — Chargement dans l'entrepôt de données

        *5. Calculer* \
        — Mesures et indicateurs clés \
        — Agrégations

        *6. Visualiser et décider* \
        — Tableaux de bord interactifs \
        — Actions métier
      ]
    ],
  )
]

#v(0.2cm)

Les différents TD et TP convergent vers une même démarche méthodologique. En premier lieu, la formalisation du besoin métier conditionne la qualité du modèle. En second lieu, la distinction entre données opérationnelles et données décisionnelles structure les choix d'architecture. Enfin, l'intégration doit préserver la qualité des données tout en maintenant une lecture claire pour l'utilisateur final. C'est cette logique d'ensemble que le présent rapport met en évidence.

== Composantes d'une solution BI

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Composante], text(fill: white, weight: "bold")[Rôle],
  [Données sources], [Systèmes transactionnels (OLTP) : bases relationnelles, fichiers Excel, CSV],
  [ETL (SSIS)], [Extraction, transformation et chargement des données vers l'entrepôt de données],
  [Entrepôt de données], [Stockage optimisé pour l'analyse, organisé en schéma dimensionnel],
  [Modèle de données], [Relations, hiérarchies, dimensions conformes],
  [Power BI], [Tableaux de bord interactifs, visualisations, mesures DAX],
  [Analyse], [Indicateurs clés, tendances et enseignements analytiques pour la prise de décision],
)

// ────────────────────────────────────────────────────────────────

#pagebreak()

= Entrepôt de données — Concepts et architecture

Avant d'aborder les outils, le cours a souligné la logique métier qui fonde l'entrepôt de données. Un entrepôt de données est un système *orienté sujet*, *intégré*, *historisé* et *non volatil*. Il consolide des données issues de sources hétérogènes afin de répondre à des questions analytiques, et non à des opérations transactionnelles quotidiennes. Cette distinction justifie le recours à un modèle multidimensionnel, généralement organisé autour d'une table de faits et de dimensions.

L'intérêt de cette approche apparaît rapidement : les requêtes gagnent en lisibilité, les agrégations en efficacité et les indicateurs en interprétabilité. Au lieu d'explorer un schéma fortement normalisé, l'utilisateur mobilise un vocabulaire métier explicite : ventes, clients, produits, dates, régions et canaux.

== OLTP vs OLAP

#table(
  columns: (0.7fr, 1.5fr, 1.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Critère], text(fill: white, weight: "bold")[OLTP (Transactionnel)], text(fill: white, weight: "bold")[OLAP (Analytique / DW)],
  [Objectif], [Opérations quotidiennes], [Analyses et reporting],
  [Optimisé pour], [Insertions / Mises à jour], [Lectures / Requêtes complexes],
  [Données], [Détaillées, temps réel], [Agrégées + détails, batch],
  [Structure], [Normalisée (3NF)], [Dénormalisée (étoile)],
  [Volume], [Modéré], [Très volumineux],
  [Utilisateurs], [Opérateurs, applications], [Analystes, décideurs],
)

== Schéma étoile _(Star Schema)_

Le schéma en étoile constitue l'architecture de référence des entrepôts de données. Il est apprécié pour sa lisibilité, sa robustesse et ses performances en analyse.

#concept-box([Principes du schéma étoile])[
  — *Table de faits* : au centre, contient les mesures quantitatives (quantité, montant, profit) \
  — *Dimensions* : autour, petites tables descriptives (Date, Produit, Client, Géographie) \
  — *Clés étrangères* : les dimensions sont reliées à la table de faits par des clés de référence \
  — *Avantage principal* : structure lisible, requêtes performantes et interprétation intuitive
]

#v(0.2cm)

#figure(
  caption: [Schéma étoile — diagramme vectoriel],
  cetz.canvas({
    import cetz.draw: *

    // Fait central
    rect((0, 0), (4.5, 1.4), stroke: 1.2pt + primary, fill: light-blue, radius: 0.15)
    content((2.25, 0.7), text(size: 9pt, weight: "bold", fill: primary)[FACT\_SALES])

    // DIM_DATE (haut)
    rect((0.5, 2.6), (4, 3.8), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((2.25, 3.2), text(size: 8pt, weight: "bold")[DIM\_DATE])

    // DIM_CLIENT (gauche)
    rect((-5, 0.1), (-1.5, 1.3), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((-3.25, 0.7), text(size: 8pt, weight: "bold")[DIM\_CLIENT])

    // DIM_PRODUIT (droite)
    rect((6, 0.1), (9.5, 1.3), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((7.75, 0.7), text(size: 8pt, weight: "bold")[DIM\_PRODUIT])

    // DIM_MAGASIN (bas)
    rect((0.5, -2.4), (4, -1.2), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((2.25, -1.8), text(size: 8pt, weight: "bold")[DIM\_MAGASIN])

    // Lignes de connexion
    line((2.25, 1.4), (2.25, 2.6), stroke: 0.8pt + muted)
    line((0, 0.7), (-1.5, 0.7), stroke: 0.8pt + muted)
    line((4.5, 0.7), (6, 0.7), stroke: 0.8pt + muted)
    line((2.25, 0), (2.25, -1.2), stroke: 0.8pt + muted)
  }),
)

== Hiérarchies dans les dimensions

Les hiérarchies permettent les opérations de _drill-down_ et de _roll-up_ dans les outils décisionnels :

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.7cm,
  [
    #highlight-box()[
      #text(size: 9.5pt, weight: "bold", fill: primary)[Hiérarchie géographique]
      #v(0.1cm)
      #text(size: 9.5pt)[
        Pays → Région → Ville → Client
      ]
    ]
  ],
  [
    #highlight-box()[
      #text(size: 9.5pt, weight: "bold", fill: primary)[Hiérarchie temporelle]
      #v(0.1cm)
      #text(size: 9.5pt)[
        Année → Trimestre → Mois → Jour
      ]
    ]
  ],
)

#v(0.1cm)

Cette structuration est essentielle, car elle facilite le passage d'un niveau d'observation fin vers un niveau agrégé. Chaque dimension décrit une facette complémentaire d'un même phénomène métier.

// ────────────────────────────────────────────────────────────────

#pagebreak()

= Applications — Travaux dirigés

Cette section regroupe les TD réalisés en classe. Chaque compte rendu suit la même logique : clarification de l'objectif, explicitation de la démarche, présentation du résultat technique, puis synthèse des enseignements.

#v(0.15cm)

= TD1 — Consultations médicales

== Objectif

Le premier TD introduit la modélisation dimensionnelle à partir d'un cas représentatif : le suivi des consultations médicales à l'échelle d'un territoire. Les données initiales sont réparties entre trois relations opérationnelles : `PERSONNE`, `MEDECIN` et `CONSULTATION`. L'objectif consiste à produire une vue analytique permettant d'examiner le volume de consultations et les montants associés selon plusieurs axes d'analyse.

== Identification du fait et des mesures

Le premier réflexe consiste à identifier le fait principal. Ici, l'évènement d'affaires est la consultation elle-même, car c'est elle qui génère la mesure que l'on souhaite analyser. La table de faits est construite autour de chaque consultation, avec une clé technique et des clés étrangères vers les dimensions.

#concept-box([Modèle proposé — TD1])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.8cm,
    [
      #text(size: 9.5pt)[
        *FAIT\_Consultations* \
        — Patient\_ID #h(0.5em) (FK) \
        — Medecin\_ID #h(0.3em) (FK) \
        — Date\_ID #h(1em) (FK) \
        — NbConsultations #h(0.2em) (mesure) \
        — Duree\_Consultation (mesure) \
        — Frais #h(2.2em) (mesure)
      ]
    ],
    [
      #text(size: 9.5pt)[
        *Dimensions* \
        — DIM\_Patient : ID, Nom, Âge, Sexe, Adresse \
        — DIM\_Medecin : ID, Nom, Spécialité, Tél \
        — DIM\_Date : Date, Jour, Mois, Trimestre, Année
      ]
    ],
  )
]

== Analyse des hiérarchies

La dimension temporelle est la plus structurante dans ce cas. Elle autorise un passage progressif du jour au mois, puis au trimestre et à l'année. Cette hiérarchie soutient les analyses en _drill-down_ et en _roll-up_. Par ailleurs, la spécialité du médecin constitue un attribut analytique déterminant pour segmenter l'activité.

#figure(
  caption: [Figure 1 — Schéma étoile du TD1 (consultations médicales)],
  cetz.canvas({
    import cetz.draw: *

    rect((0.5, 0.1), (5.7, 1.6), stroke: 1.2pt + primary, fill: light-blue, radius: 0.12)
    content((3.1, 0.85), text(size: 9pt, weight: "bold", fill: primary)[FAIT\_CONSULTATION])

    rect((1.1, 3.1), (5.1, 4.3), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((3.1, 3.7), text(size: 8pt, weight: "bold")[DIM\_DATE])

    rect((-3.9, 0.2), (-0.6, 1.4), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((-2.25, 0.8), text(size: 8pt, weight: "bold")[DIM\_PATIENT])

    rect((6.8, 0.2), (10.1, 1.4), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((8.45, 0.8), text(size: 8pt, weight: "bold")[DIM\_MEDECIN])

    rect((1.1, -2.5), (5.1, -1.3), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((3.1, -1.9), text(size: 8pt, weight: "bold")[DIM\_SPECIALITE])

    line((3.1, 1.6), (3.1, 3.1), stroke: 0.8pt + muted)
    line((0.5, 0.85), (-0.6, 0.85), stroke: 0.8pt + muted)
    line((5.7, 0.85), (6.8, 0.85), stroke: 0.8pt + muted)
    line((3.1, 0.1), (3.1, -1.3), stroke: 0.8pt + muted)
  }),
)

== Enseignement

Ce TD montre qu'un entrepôt de données ne se réduit pas à la duplication des tables sources. Il exige la reformulation du besoin métier, le choix d'un grain cohérent, l'identification des mesures pertinentes et l'organisation rigoureuse des axes d'analyse. Même dans un cas de taille modeste, cette méthode met en évidence la logique propre au décisionnel.

// ────────────────────────────────────────────────────────────────

#pagebreak()

= TD2 — Agence de voyage _(7 dimensions)_

== Objectif

Le deuxième TD s'ouvre sur une comparaison structurante entre base de données opérationnelle et entrepôt de données. Une base opérationnelle est conçue pour les transactions quotidiennes : forte normalisation, fréquence élevée des insertions et des mises à jour, représentation de l'état courant du système. À l'inverse, l'entrepôt de données est orienté vers l'analyse : il consolide les données, préserve l'historique et facilite les requêtes complexes.

Trois différences ressortent particulièrement :

+ *Le but* : l'opérationnel sert à faire fonctionner l'activité ; le décisionnel sert à l'observer.
+ *La structure* : l'opérationnel privilégie la normalisation ; l'entrepôt de données mobilise la dénormalisation au service de l'analyse.
+ *La temporalité* : une base opérationnelle gère l'instant présent ; l'entrepôt conserve les traces du passé.

== Démarche de modélisation

Le cas de l'agence de voyage demande de proposer un modèle complet. Le fait principal est la vente ou la réservation, avec des mesures comme le nombre de ventes et le montant total.

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Dimension], text(fill: white, weight: "bold")[Contenu et attributs],
  [Destination], [Pays, Région, Ville, Type (plage, montagne), Catégorie d'hôtel],
  [Date d'achat], [Année, Trimestre, Mois, Jour, Saison],
  [Date de départ], [Année, Trimestre, Mois, Jour],
  [Forfait], [Type (Luxe, Standard, Économique), Durée],
  [Client], [Nom, Segment, Pays d'origine],
  [Canal de vente], [Agence, Web, Téléphone],
  [Paiement], [Visa, Chèque, Espèces],
)

#v(0.2cm)

#concept-box([Architecture — FAIT\_Voyages])[
  #text(size: 9.5pt)[
    *Clés étrangères* : Destination\_ID, DateAchat\_ID, DateDepart\_ID, Forfait\_ID, Client\_ID, Canal\_ID, Paiement\_ID \
    *Mesures* : NbVoyages, Revenue, Profit, MontantRemise
  ]
]

== Résultat technique : table d'agrégation

Pour faciliter les analyses les plus fréquentes, une table de faits agrégés regroupe les ventes par mois, destination, canal de vente et mode de paiement :

#rect(fill: surface, stroke: 0.8pt + border-clr, radius: 6pt, inset: 0.8em)[
  #raw(block: true, lang: "sql",
"CREATE TABLE F_VENTES_AGG AS
SELECT
  d.annee, d.mois,
  dest.categorie_destination,
  ch.categorie_canal,
  pay.categorie_paiement,
  COUNT(*)            AS nb_ventes,
  SUM(f.montant_vente) AS montant_total
FROM F_VENTES f
JOIN DIM_DATE d        ON f.date_key = d.date_key
JOIN DIM_DESTINATION dest ON f.destination_key = dest.destination_key
JOIN DIM_CANAL ch      ON f.canal_key = ch.canal_key
JOIN DIM_PAIEMENT pay  ON f.paiement_key = pay.paiement_key
GROUP BY d.annee, d.mois,
  dest.categorie_destination,
  ch.categorie_canal,
  pay.categorie_paiement;"
  )
]

#v(0.2cm)

#figure(
  caption: [Figure 2 — Schéma en étoile du TD2 (agence de voyage à 7 dimensions)],
  cetz.canvas({
    import cetz.draw: *

    rect((1.4, 0.1), (6.6, 1.8), stroke: 1.2pt + primary, fill: light-blue, radius: 0.12)
    content((4, 0.95), text(size: 8.7pt, weight: "bold", fill: primary)[FAIT\_VOYAGES])

    rect((2.2, 3.4), (5.8, 4.5), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((4, 3.95), text(size: 7.8pt, weight: "bold")[DIM\_DATE\_ACHAT])

    rect((2.2, -2.6), (5.8, -1.5), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((4, -2.05), text(size: 7.8pt, weight: "bold")[DIM\_DATE\_DEPART])

    rect((-2.8, 0.3), (0.4, 1.4), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((-1.2, 0.85), text(size: 7.8pt, weight: "bold")[DIM\_CLIENT])

    rect((7.6, 0.3), (10.8, 1.4), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((9.2, 0.85), text(size: 7.8pt, weight: "bold")[DIM\_DESTINATION])

    rect((-2.2, -2.1), (0.9, -1.0), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((-0.65, -1.55), text(size: 7.8pt, weight: "bold")[DIM\_CANAL])

    rect((7.1, -2.1), (10.2, -1.0), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((8.65, -1.55), text(size: 7.8pt, weight: "bold")[DIM\_PAIEMENT])

    rect((3.0, 5.6), (5.0, 6.7), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((4.0, 6.15), text(size: 7.8pt, weight: "bold")[DIM\_FORFAIT])

    line((4, 1.8), (4, 3.4), stroke: 0.8pt + muted)
    line((4, 0.1), (4, -1.5), stroke: 0.8pt + muted)
    line((1.4, 0.95), (0.4, 0.85), stroke: 0.8pt + muted)
    line((6.6, 0.95), (7.6, 0.85), stroke: 0.8pt + muted)
    line((1.8, 0.3), (0.1, -1.0), stroke: 0.8pt + muted)
    line((6.2, 0.3), (8.6, -1.0), stroke: 0.8pt + muted)
    line((4, 4.5), (4, 5.6), stroke: 0.8pt + muted)
  }),
)

== Enseignement

L'apport principal de ce TD est méthodologique. Il apprend à distinguer les besoins transactionnels des besoins analytiques, puis à construire un modèle aligné sur la lecture métier. Cette étape est déterminante, car les séquences suivantes du module s'appuient sur ce cadre.

// ────────────────────────────────────────────────────────────────

#pagebreak()

= TD3 — Magasins de données (data marts) : hôtels et restaurants

== Objectif

Le troisième TD repose sur un scénario plus complet : chaîne hôtelière, réservations, restauration interne et avis clients externes. L'objectif est de concevoir *deux magasins de données (data marts) distincts* : l'un consacré à la performance hôtelière, l'autre à la performance de la restauration. Cette séparation illustre qu'un même univers métier peut se décliner en plusieurs vues décisionnelles selon la nature des questions posées.

== Démarche 1 — Modèle hôtellerie

L'évènement d'affaires principal est la réservation ou le séjour. Les mesures attendues sont le nombre de réservations, le revenu généré, la durée moyenne du séjour et le niveau d'occupation.

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.6cm,
  [
    #concept-box([FAIT\_Reservations])[
      #text(size: 9pt)[
        — Hotel\_ID #h(1.2em) (FK) \
        — Guest\_ID #h(1em) (FK, partagée) \
        — Date\_ID #h(1.2em) (FK, partagée) \
        — Room\_Type\_ID (FK) \
        \
        *Mesures :* \
        Nuits, Revenue, Occupancy
      ]
    ]
  ],
  [
    #concept-box([FAIT\_Commandes])[
      #text(size: 9pt)[
        — Restaurant\_ID (FK) \
        — Guest\_ID #h(1em) (FK, partagée) \
        — Date\_ID #h(1.2em) (FK, partagée) \
        — MenuItem\_ID #h(0.3em) (FK) \
        \
        *Mesures :* \
        Quantité, Revenue, Note
      ]
    ]
  ],
)

== Démarche 2 — Modèle restauration

L'évènement principal devient la commande ou la vente au restaurant. Les dimensions naturelles sont la date, le restaurant, l'article commandé, la catégorie d'article, la région et le profil client. Ce modèle permet d'identifier les établissements les plus contributeurs, les plats les plus vendus et la relation entre notation client et rentabilité.

== Dimensions conformes

Un point central de cet exercice réside dans la présence de *dimensions communes*. La date, la localisation et certains attributs client peuvent être partagés entre les deux data marts. Le principe des dimensions conformes est fondamental en BI : il permet de comparer des indicateurs issus de plusieurs domaines sans compromettre la cohérence du modèle.

#highlight-box()[
  #text(size: 9.5pt, weight: "bold", fill: primary)[Dimensions partagées]
  #v(0.1cm)
  #text(size: 9.5pt)[
    — *DIM\_Guest* : informations client communes aux deux marts \
    — *DIM\_Date* : hiérarchie temporelle identique \
    — *DIM\_Location* : géographie partagée (ville, état, pays)
  ]
]

#v(0.2cm)

#figure(
  caption: [Figure 3 — Constellation de faits (data marts hôtels et restaurants)],
  cetz.canvas({
    import cetz.draw: *

    rect((0.1, 0.2), (4.2, 1.8), stroke: 1.1pt + primary, fill: light-blue, radius: 0.12)
    content((2.15, 1.0), text(size: 8.3pt, weight: "bold", fill: primary)[FAIT\_RESERVATIONS])

    rect((6.1, 0.2), (10.2, 1.8), stroke: 1.1pt + primary, fill: light-blue, radius: 0.12)
    content((8.15, 1.0), text(size: 8.3pt, weight: "bold", fill: primary)[FAIT\_COMMANDES])

    rect((3.1, 3.4), (7.2, 4.6), stroke: 1pt + success, fill: rgb(241, 252, 245), radius: 0.1)
    content((5.15, 4.0), text(size: 8pt, weight: "bold", fill: success)[DIM\_DATE (partagée)])

    rect((3.1, -2.8), (7.2, -1.6), stroke: 1pt + success, fill: rgb(241, 252, 245), radius: 0.1)
    content((5.15, -2.2), text(size: 8pt, weight: "bold", fill: success)[DIM\_GUEST (partagée)])

    rect((-3.2, 0.5), (-0.4, 1.5), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((-1.8, 1.0), text(size: 7.6pt, weight: "bold")[DIM\_HOTEL])

    rect((0.6, -1.9), (3.4, -0.9), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((2.0, -1.4), text(size: 7.6pt, weight: "bold")[DIM\_ROOM\_TYPE])

    rect((10.8, 0.5), (13.6, 1.5), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((12.2, 1.0), text(size: 7.6pt, weight: "bold")[DIM\_RESTAURANT])

    rect((6.9, -1.9), (9.9, -0.9), stroke: 0.9pt + secondary, fill: surface, radius: 0.1)
    content((8.4, -1.4), text(size: 7.6pt, weight: "bold")[DIM\_MENU\_ITEM])

    line((2.15, 1.8), (4.55, 3.4), stroke: 0.8pt + muted)
    line((8.15, 1.8), (5.75, 3.4), stroke: 0.8pt + muted)
    line((2.15, 0.2), (4.55, -1.6), stroke: 0.8pt + muted)
    line((8.15, 0.2), (5.75, -1.6), stroke: 0.8pt + muted)
    line((0.1, 1.0), (-0.4, 1.0), stroke: 0.8pt + muted)
    line((2.15, 0.2), (2.0, -0.9), stroke: 0.8pt + muted)
    line((10.2, 1.0), (10.8, 1.0), stroke: 0.8pt + muted)
    line((8.15, 0.2), (8.4, -0.9), stroke: 0.8pt + muted)
  }),
)

== Enseignement

Ce TD confirme qu'un modèle pertinent ne dépend pas uniquement de la structure des données, mais d'abord de la lecture métier. Deux data marts peuvent coexister dans un même projet dès lors qu'ils répondent à des finalités distinctes et qu'ils s'appuient sur des dimensions compatibles.

// ────────────────────────────────────────────────────────────────

= TD4 — Consolidation des notions

== Objectif

Le dernier TD joue un rôle de consolidation. Même concis, il réactive les notions structurantes du module : choix du grain, distinction faits/dimensions, hiérarchies d'analyse et agrégations pertinentes. Cette récurrence méthodologique facilite l'appropriation durable des concepts.

== Transition vers la mise en œuvre ETL

Cette phase prépare directement le passage à l'ETL. Dès lors que le modèle est correctement défini, l'organisation de l'extraction, de la transformation et du chargement devient nettement plus maîtrisable. Le TD4 constitue ainsi une transition naturelle entre la théorie de l'entrepôt de données et sa mise en œuvre technique.

== Enseignement

La consolidation opérée dans ce TD formalise le passage d'un raisonnement conceptuel à une logique d'implémentation. Elle garantit la cohérence entre la définition des indicateurs, l'architecture dimensionnelle et les futures chaînes d'alimentation.

#highlight-box()[
  #text(size: 9.5pt, weight: "bold", fill: primary)[Bilan de la Partie I]
  #v(0.1cm)
  #text(size: 9.5pt)[
    Toute cette première partie a donné une base solide : partir du besoin métier, formuler les questions d'analyse, construire un schéma en étoile cohérent et prévoir les niveaux d'agrégation. C'est la colonne vertébrale de tout projet décisionnel.
  ]
]


// ════════════════════════════════════════════════════════════════
// PARTIE II — ETL & ALIMENTATION DU DW
// ════════════════════════════════════════════════════════════════

#part-divider("II", "ETL et SSIS", "Extraction, transformation et chargement des données")

= Processus ETL — Concepts

Une fois le modèle défini, l'entrepôt doit être alimenté avec des données fiables et cohérentes. Tel est le rôle du processus ETL (_Extract, Transform, Load_). Cette étape est déterminante : un schéma de qualité reste insuffisant si l'intégration des données est imparfaite. L'ETL permet précisément de collecter les données issues de sources hétérogènes, de les contrôler, de les enrichir puis de les charger dans un format exploitable.

== Les trois phases

#concept-box([Extract — Transform — Load])[
  #grid(
    columns: (1fr, 1fr, 1fr),
    column-gutter: 0.5cm,
    [
      #text(size: 9pt)[
        *EXTRACT* \
        — Fichiers : Excel, CSV, XML \
        — Bases : SQL Server, Oracle \
        — Web Services : APIs \
        — Lire depuis les sources
      ]
    ],
    [
      #text(size: 9pt)[
        *TRANSFORM* \
        — Nettoyage : doublons, NULL \
        — Enrichissement : jointures \
        — Validation : contraintes \
        — Calculs dérivés
      ]
    ],
    [
      #text(size: 9pt)[
        *LOAD* \
        — Mode FULL : tout charger \
        — Mode INCRÉMENTAL \
        — Mode UPSERT \
        — Dimensions puis faits
      ]
    ],
  )
]

== Pipeline ETL

#figure(
  caption: [Pipeline ETL — diagramme vectoriel],
  cetz.canvas({
    import cetz.draw: *

    // Sources
    rect((0, 0), (3, 1.4), stroke: 0.9pt + muted, fill: surface, radius: 0.1)
    content((1.5, 0.7), text(size: 8.5pt, weight: "bold")[Sources])

    // Staging
    rect((4.2, 0), (7.2, 1.4), stroke: 0.9pt + muted, fill: surface, radius: 0.1)
    content((5.7, 0.7), text(size: 8.5pt, weight: "bold")[Staging])

    // Transform
    rect((8.4, 0), (11.4, 1.4), stroke: 0.9pt + secondary, fill: light-blue, radius: 0.1)
    content((9.9, 0.7), text(size: 8.5pt, weight: "bold", fill: primary)[Transform])

    // DW
    rect((12.6, 0), (15.6, 1.4), stroke: 1.2pt + primary, fill: light-blue, radius: 0.1)
    content((14.1, 0.7), text(size: 8.5pt, weight: "bold", fill: primary)[entrepôt de données])

    // Flèches
    line((3, 0.7), (4.2, 0.7), stroke: 0.8pt + muted, mark: (end: ">"))
    line((7.2, 0.7), (8.4, 0.7), stroke: 0.8pt + muted, mark: (end: ">"))
    line((11.4, 0.7), (12.6, 0.7), stroke: 0.8pt + muted, mark: (end: ">"))
  }),
)

== SSIS — SQL Server Integration Services

Dans le module, l'ETL a été mis en œuvre avec SSIS, l'outil d'intégration de Microsoft SQL Server. SSIS se prête particulièrement aux projets BI, car il combine visualisation des flux, orchestration et automatisation des traitements.

#concept-box([Architecture d'un package SSIS])[
  #text(size: 9.5pt)[
    Un *package SSIS* est une unité de travail autonome qui contient : \
    — *Flux de contrôle* (_Control Flow_) : séquencement des tâches (conditions, boucles) \
    — *Flux de données* (_Data Flow_) : acheminement des données de la source vers la destination \
    — *Gestionnaires d'évènements* (_Event Handlers_) : traitement des erreurs, journalisation, notifications
  ]
]

#v(0.2cm)

== Transformations SSIS principales

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Transformation], text(fill: white, weight: "bold")[Description et usage],
  [Source], [Lire depuis un fichier Excel, CSV ou une base SQL Server],
  [Sort], [Trier les données selon une ou plusieurs colonnes],
  [Derived Column], [Ajouter des colonnes calculées ou reformater des données],
  [Lookup], [Enrichir les données avec une table de référence (jointure)],
  [Conditional Split], [Filtrer et brancher les données selon des conditions],
  [Foreach Loop], [Itérer sur un ensemble de fichiers ou de lignes],
  [Destination], [Charger les données transformées vers une table SQL cible],
)

// ────────────────────────────────────────────────────────────────

#pagebreak()

= Applications — Travaux pratiques SSIS

Cette section rassemble les ateliers pratiques d'intégration. Les TPs présentent la montée en complexité entre la prise en main de SSIS, la consolidation multi-fichiers et l'alimentation complète d'un entrepôt décisionnel.

#v(0.15cm)

= TP0 — Débuter avec SSIS

== Objectif

Le premier atelier pratique introduit la logique d'un package SSIS. Un package constitue une unité de travail autonome, exécutable manuellement ou de manière planifiée. Il comprend généralement un _Control Flow_, chargé de l'ordonnancement des tâches, et un _Data Flow_, qui transporte les données de la source vers la destination au travers de transformations successives.

Le TP a permis de construire un package complet : création des connexions, configuration des composants et exécution du flux de données. Cette étape inaugurale est décisive, car elle installe la logique opérationnelle des pipelines décisionnels.

== Exercices réalisés

#grid(
  columns: (1fr, 1fr),
  column-gutter: 0.6cm,
  row-gutter: 0.6cm,
  [
    #info-card([Exercice 1 — Charger depuis Excel])[
      1. Créer une source Excel \
      2. Configurer la destination SQL Server \
      3. Mapper les colonnes \
      4. Exécuter le package et valider
    ]
  ],
  [
    #info-card([Exercice 2 — Transformations])[
      1. Sort : trier les données \
      2. Derived Column : calculs \
      3. Conditional Split : filtrage \
      4. Gestion des erreurs
    ]
  ],
)

#v(0.3cm)

#info-card([Exercice 3 — Lookup])[
  Enrichir les données avec une table de lookup : \
  — Source principale : données de ventes \
  — Table lookup : table Produits \
  — Joindre sur Product\_ID \
  — Gérer les non-correspondances (_no match_) \
  — Modes de cache : Full, Partial, None
]

#v(0.3cm)

Plusieurs notions opérationnelles ont été mobilisées. Les colonnes dérivées permettent de créer de nouveaux attributs ou de reformater les valeurs avant insertion. Les scripts SQL servent à préparer les tables cibles ou à cadrer une extraction. Les _Event Handlers_ assurent la gestion des incidents d'exécution. Enfin, la boucle _Foreach_ facilite le chargement automatisé de collections de fichiers.

#figure(
  image("images/fig04_tp0_package_ssis.png", width: 100%),
  caption: [Figure 4 — Capture TP0 : package SSIS (Control Flow et connexions)],
)

#v(0.12cm)

#concept-box([Lecture de la capture])[
  La capture met en évidence l'environnement SSIS sous Visual Studio et confirme les étapes de configuration d'un package ETL de base (connexion, flux, validation). Elle atteste la réalisation effective du TP0.
]

== Enseignement

L'enseignement principal de cet atelier est que l'ETL constitue le lien entre la modélisation multidimensionnelle et la réalité des données sources. Sans cette chaîne d'intégration, l'entrepôt de données demeurerait une construction théorique.

// ────────────────────────────────────────────────────────────────

#pagebreak()

= TP — Consolidation multi-fichiers _(Stocks Kebab)_

== Objectif

Ce TP porte sur la consolidation de douze fichiers Excel mensuels de stocks (`stocks_fin_janvier.xlsx` à `stocks_fin_decembre.xlsx`) en une table de faits unique au sein de l'entrepôt de données.

== Package SSIS de consolidation

#table(
  columns: (0.5fr, 1.5fr, 1fr, 1.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[N°], text(fill: white, weight: "bold")[Étape], text(fill: white, weight: "bold")[Transformation], text(fill: white, weight: "bold")[Résultat],
  [1], [Lire les 12 fichiers Excel], [Foreach Loop Container], [Données brutes mensuelles],
  [2], [Valider la structure], [Vérifier les colonnes], [Données nettoyées],
  [3], [Normaliser les types], [Conversions de données], [Format standard unifié],
  [4], [Consolider], [Union All], [Table FACT\_StockMensuel],
  [5], [Charger dans l'entrepôt], [OLE DB Destination], [Stock chargé],
)

#v(0.2cm)

La boucle _Foreach Loop Container_ de SSIS est idéale pour ce type de traitement : elle itère automatiquement sur tous les fichiers d'un dossier, applique les mêmes transformations et charge les résultats dans une destination unique. Cela rend le processus reproductible et maintenable.

== Enseignement

Ce TP met en évidence un principe clé d'industrialisation : un flux bien conçu doit traiter des volumes récurrents sans intervention manuelle. La consolidation multi-fichiers démontre ainsi la valeur opérationnelle de l'automatisation SSIS.

// ────────────────────────────────────────────────────────────────

#pagebreak()

= TP BI — Création et alimentation de l'entrepôt BikeStore

== Contexte et périmètre

Ce TP passe à un cas complet avec la base `BikeStore`. Cette base opérationnelle est organisée autour de schémas de vente et de production, avec plusieurs tables liées aux magasins, au personnel, aux clients, aux produits, aux commandes et aux stocks. Le premier travail consiste à comprendre la structure source avant de construire l'entrepôt de données `BikeStoresDW`.

#concept-box([Objectif du projet BikeStore])[
  Créer une solution BI complète de bout en bout : \
  1. Modéliser l'entrepôt de données (schéma en étoile) \
  2. Créer le package SSIS (pipeline ETL) \
  3. Charger les données (exécution SSIS) \
  4. Créer les mesures DAX (Power BI) \
  5. Construire les tableaux de bord (Power BI)
]

== Phase 1 — Modélisation

Le modèle décisionnel construit autour de BikeStore repose sur une logique beaucoup plus lisible que celle de la base opérationnelle. Une dimension _Store_ est hiérarchisée en `État → Ville → Store`. Une dimension _Produit_ est détaillée en `Catégorie → Marque → Produit`.

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Source], text(fill: white, weight: "bold")[Contenu],
  [Sales / Order Items], [Transactions, montants, quantités, remises],
  [Customers], [Informations clients, adresses, segments],
  [Products / Categories], [Produits, catégories, sous-catégories, marques, prix],
  [Stores / Staffs], [Magasins, localisation, responsables],
)

#v(0.2cm)

#concept-box([Schéma en étoile — BikeStoresDW])[
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 0.6cm,
    [
      #text(size: 9pt)[
        *FACT\_Sales* \
        — Customer\_ID (FK) \
        — Product\_ID (FK) \
        — Date\_ID #h(1em) (FK) \
        — Store\_ID #h(0.7em) (FK) \
        — Quantity #h(0.9em) (mesure) \
        — Amount #h(1em) (mesure) \
        — Discount #h(0.7em) (mesure) \
        — Profit #h(1.2em) (mesure)
      ]
    ],
    [
      #text(size: 9pt)[
        *Dimensions* \
        — DIM\_Customer : ID, Name, Email, City, State \
        — DIM\_Product : ID, Name, Category, Subcategory, Price \
        — DIM\_Date : Date, Month, Quarter, Year, DayOfWeek \
        — DIM\_Store : ID, Name, City, State, Manager
      ]
    ],
  )
]

#figure(
  image("images/fig05_bikestore_dw_schema.png", width: 100%),
  caption: [Figure 5 — Schéma source BikeStore utilisé pour la conception de l'entrepôt],
)

#v(0.12cm)

#concept-box([Lecture de la capture])[
  Cette vue rappelle la structure relationnelle de la base opérationnelle BikeStore (schémas `sales` et `production`). Elle constitue le point de départ de la modélisation dimensionnelle de l'entrepôt.
]

== Phase 2 — Package SSIS

L'alimentation de l'entrepôt se fait par étapes ordonnées. Il faut d'abord créer la base cible, puis charger les dimensions _avant_ la table de faits. Les dimensions doivent exister préalablement, car les faits les référencent par des clés étrangères.

#table(
  columns: (0.4fr, 1fr, 2fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[N°], text(fill: white, weight: "bold")[Étape], text(fill: white, weight: "bold")[Actions détaillées],
  [1], [Extraction], [Lire les tables Sales, Customers, Products, Stores depuis la base source],
  [2], [Staging], [Stocker les données brutes dans des tables de transit intermédiaires],
  [3], [Validation], [Vérifier les contraintes d'intégrité et détecter les doublons],
  [4], [Transformation], [Créer les clés de substitution et effectuer les calculs dérivés],
  [5], [Chargement des dimensions], [Charger DIM\_Customer, DIM\_Product, DIM\_Date, DIM\_Store],
  [6], [Chargement des faits], [Charger FACT\_Sales avec les clés étrangères vers les dimensions],
)

#v(0.2cm)

Les transformations réalisées pendant le chargement illustrent pleinement le rôle de l'ETL. Dans certains cas, des données normalisées doivent être regroupées pour former une vue métier cohérente. Dans d'autres, il convient d'assainir les libellés, de normaliser les types ou d'enrichir les enregistrements avant insertion.

#figure(
  image("images/fig06_bikestore_ssis_load.png", width: 100%),
  caption: [Figure 6 — Capture SSIS : ordonnancement du chargement de l'entrepôt BikeStore],
)

#v(0.12cm)

#concept-box([Lecture de la capture])[
  Le visuel illustre l'ordre d'exécution des tâches SQL/SSIS avant et pendant les chargements. On y retrouve la logique critique du TP : initialisation, chargement des dimensions, puis alimentation de la table de faits.
]

== Enseignement

Ce TP occupe une place déterminante, car il relie directement la modélisation à l'exécution. Il ne s'agit plus seulement de concevoir un schéma, mais d'implémenter la chaîne qui le rend effectivement exploitable.

#highlight-box()[
  #text(size: 9.5pt, weight: "bold", fill: primary)[Bilan de la Partie II]
  #v(0.1cm)
  #text(size: 9.5pt)[
    Un système BI dépend fortement de la qualité de son intégration. Une donnée mal chargée, mal typée ou mal historisée peut altérer l'ensemble des analyses. SSIS apporte une discipline d'industrialisation : séparation des couches source/transformation/cible, contrôle des erreurs, standardisation des chargements et reproductibilité des flux.
  ]
]


// ════════════════════════════════════════════════════════════════
// PARTIE III — POWER BI & RESTITUTION
// ════════════════════════════════════════════════════════════════

#part-divider("III", "Power BI et restitution", "Visualisation, mesures DAX et tableaux de bord interactifs")

= Architecture Power BI

La dernière étape du cycle BI consiste à rendre les données intelligibles pour l'utilisateur final. Power BI permet de se connecter aux sources, de structurer les relations, de définir les mesures, puis de construire des visualisations interactives. Contrairement à un tableau statique, un rapport Power BI répond simultanément à plusieurs questions analytiques grâce aux filtres, segments et niveaux de détail.

L'enjeu n'est pas uniquement visuel. Un tableau de bord bien conçu permet d'identifier rapidement les tendances, les anomalies, les écarts de performance et les zones de vigilance. Il transforme des données abstraites en information métier directement mobilisable.

== Flux complet

#figure(
  caption: [Architecture Power BI — diagramme vectoriel],
  cetz.canvas({
    import cetz.draw: *

    // Sources de données
    rect((0, 5), (7, 6.2), stroke: 0.9pt + muted, fill: surface, radius: 0.1)
    content((3.5, 5.6), text(size: 8.5pt, weight: "bold")[Sources de données (Excel, SQL, API)])

    // Power BI Desktop
    rect((0, 3), (7, 4.2), stroke: 1pt + secondary, fill: light-blue, radius: 0.1)
    content((3.5, 3.6), text(size: 8.5pt, weight: "bold", fill: primary)[Power BI Desktop (modélisation, DAX)])

    // Power BI Service
    rect((0, 1), (7, 2.2), stroke: 0.9pt + muted, fill: surface, radius: 0.1)
    content((3.5, 1.6), text(size: 8.5pt, weight: "bold")[Power BI Service (cloud)])

    // Tableaux de bord
    rect((0, -1), (7, 0.2), stroke: 1.2pt + primary, fill: light-blue, radius: 0.1)
    content((3.5, -0.4), text(size: 8.5pt, weight: "bold", fill: primary)[Tableaux de bord et rapports interactifs])

    // Flèches
    line((3.5, 5), (3.5, 4.2), stroke: 0.8pt + muted, mark: (end: ">"))
    line((3.5, 3), (3.5, 2.2), stroke: 0.8pt + muted, mark: (end: ">"))
    line((3.5, 1), (3.5, 0.2), stroke: 0.8pt + muted, mark: (end: ">"))
  }),
)

== Modélisation des données dans Power BI

Le modèle de données dans Power BI reprend la logique du schéma en étoile. Les dimensions et les faits sont importés puis reliés par des relations de type un-à-plusieurs (1:N). Cette structure permet la propagation automatique des filtres des dimensions vers la table de faits.

#table(
  columns: (1fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Type], text(fill: white, weight: "bold")[Tables],
  [Dimensions], [Dim\_Customer, Dim\_Product, Dim\_Date, Dim\_Store],
  [Faits], [Fact\_Sales (éventuellement Fact\_Inventory)],
  [Relations], [Clés étrangères — relations 1:N, filtrage croisé automatique],
)

// ────────────────────────────────────────────────────────────────

#pagebreak()

= Mesures DAX _(Data Analysis Expressions)_

Les mesures DAX sont le cœur calculatoire de Power BI. Elles permettent de créer des indicateurs dynamiques qui se recalculent en fonction des filtres appliqués par l'utilisateur.

== Mesures simples

#rect(fill: surface, stroke: 0.8pt + border-clr, radius: 6pt, inset: 0.8em)[
  #raw(block: true, lang: "dax",
"Revenue = SUM(Fact_Sales[Amount])

Profit = SUM(Fact_Sales[Profit])

Quantity = SUM(Fact_Sales[Quantity])

Customer_Count = DISTINCTCOUNT(Fact_Sales[Customer_ID])

Transaction_Count = COUNTA(Fact_Sales[ID])"
  )
]

== Mesures avancées

#rect(fill: surface, stroke: 0.8pt + border-clr, radius: 6pt, inset: 0.8em)[
  #raw(block: true, lang: "dax",
"Profit_Margin_Pct =
    DIVIDE([Profit], [Revenue], 0) * 100

Avg_Order_Value =
    DIVIDE([Revenue], [Transaction_Count])

Profit_YTD =
    TOTALYTD(SUM(Fact_Sales[Profit]), Dim_Date[Date])

Revenue_Premium =
    CALCULATE(
        [Revenue],
        Dim_Customer[Segment] = \"Premium\"
    )

Discount_Rate =
    DIVIDE(SUM(Fact_Sales[Discount]), [Revenue])"
  )
]

== Types de visualisations

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Type de visuel], text(fill: white, weight: "bold")[Cas d'usage],
  [Barres / Colonnes], [Comparaisons entre catégories, produits en tête et en retrait],
  [Lignes], [Tendances temporelles, évolution du CA],
  [Pie / Donut], [Proportions et répartitions (%)],
  [Nuage de points], [Corrélations entre variables (profit vs ventes)],
  [Cartes], [Analyse géographique, ventes par région],
  [Cartes KPI], [Indicateurs clés : Revenue, Profit, AOV],
  [Tables / Matrices], [Détails bruts avec _drill-down_],
)

== Interactivité

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Élément], text(fill: white, weight: "bold")[Fonction],
  [Slicers], [Filtrer par date, région, segment ou catégorie],
  [Filtres de page], [Filtrer au niveau de la page entière],
  [Filtrage croisé], [Interaction automatique entre les visuels],
  [Drill-down], [Navigation dans les hiérarchies (ex : Année → Mois)],
  [Drill-through], [Navigation vers une page de détail spécifique],
  [Bookmarks], [Sauvegarder des vues et créer des présentations],
)

// ────────────────────────────────────────────────────────────────

#pagebreak()

= Applications — Restitution Power BI

Cette section présente la mise en forme finale des données sous Power BI. Elle détaille l'organisation des pages de tableau de bord et les choix de visualisation retenus pour la lecture décisionnelle.

#v(0.15cm)

= TP Power BI — Tableau de bord BikeStore

== Objectif

Les supports Power BI du cours présentent un tableau de bord centré sur les ventes, le chiffre d'affaires, la marge brute et leur répartition par catégorie, par État, par chaîne et par période fiscale. L'ensemble fournit une lecture synthétique de la performance commerciale.

== Tableau de bord 1 — Synthèse exécutive

#info-card([Visuels du tableau de bord principal])[
  — *Cartes KPI* : Revenue, Profit, Customer Count, Average Order Value \
  — *Courbe de tendance* : évolution des ventes dans le temps \
  — *Top produits* : histogramme des produits les plus vendus \
  — *Carte géographique* : répartition des ventes par magasin
]

== Tableau de bord 2 — Performance géographique

#info-card([Visuels de la page géographique])[
  — *Carte* : chiffre d'affaires par région et par État \
  — *Tableau* : métriques de performance par ville \
  — *Segments* (_slicers_) : filtre par plage de dates, magasin, catégorie
]

== Tableau de bord 3 — Analyse produits

#info-card([Visuels de l'analyse produits])[
  — *Répartition par catégorie* : diagramme circulaire \
  — *Top / Bottom* : histogrammes des meilleurs et des moins performants \
  — *Rentabilité* : nuage de points profit vs ventes \
  — *Tendances* : courbe par sous-catégorie
]

#v(0.3cm)

Les pages du TP illustrent l'usage des filtres et des _slicers_ pour naviguer dans les données. L'utilisateur peut sélectionner une chaîne, une région, une période ou une catégorie, puis observer immédiatement l'effet sur les résultats. Cette interactivité apporte une profondeur d'analyse nettement supérieure à celle d'un export tabulaire statique.

#v(0.2cm)

#figure(
  image("images/fig07_powerbi_dashboard_principal.png", width: 100%),
  caption: [Figure 7 — Tableau de bord Power BI : vue de synthèse],
)

#v(0.2cm)

#figure(
  image("images/fig08_powerbi_visualisations_detail.png", width: 100%),
  caption: [Figure 8 — Tableau de bord Power BI : vue détaillée et filtres],
)

#v(0.2cm)

== Enseignement

L'enseignement principal de cette partie est le suivant : la valeur d'un projet BI ne réside pas seulement dans les données stockées, mais dans leur capacité à produire un récit analytique intelligible. Power BI remplit précisément cette fonction de mise en sens visuelle. Les données préparées en amont par l'entrepôt et l'ETL acquièrent ainsi une portée directement exploitable par le métier.

#highlight-box()[
  #text(size: 9.5pt, weight: "bold", fill: primary)[Bilan de la Partie III]
  #v(0.1cm)
  #text(size: 9.5pt)[
    Grâce à Power BI, le cycle BI s'achève par une interface claire, dynamique et orientée décision. La logique de stockage devient alors une logique d'interprétation. Cette dernière étape matérialise de manière concrète l'utilité du travail accompli dans les phases précédentes.
  ]
]


// ════════════════════════════════════════════════════════════════
// SYNTHÈSE TRANSVERSALE
// ════════════════════════════════════════════════════════════════

#pagebreak()

= Synthèse transversale

L'un des apports majeurs de ce module réside dans la progression logique entre les différentes séances. Les TD ont construit la vision conceptuelle, les TP ont transformé cette vision en solution technique, et Power BI a rendu les résultats directement lisibles. La réussite d'un projet BI ne dépend pas d'une compétence isolée, mais de l'articulation cohérente de compétences complémentaires.

== Chronologie des apprentissages

#table(
  columns: (0.4fr, 1fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[N°], text(fill: white, weight: "bold")[Séance], text(fill: white, weight: "bold")[Apprentissage principal],
  [1], [TD1], [Logique du schéma en étoile à partir d'un cas concret (consultations médicales)],
  [2], [TD2], [Différences OLTP/OLAP, modèle riche à 7 dimensions (agence de voyage)],
  [3], [TD3], [Constellation de faits, data marts distincts avec dimensions conformes],
  [4], [TD4], [Consolidation méthodologique, transition vers l'implémentation],
  [5], [TP0], [Prise en main SSIS, packages, flux de données, transformations],
  [6], [TP Kebab], [Consolidation multi-fichiers avec Foreach Loop Container],
  [7], [TP BikeStore], [Création et alimentation complète d'un entrepôt de données, pipeline ETL de bout en bout],
  [8], [TP Power BI], [Tableaux de bord interactifs, mesures DAX, restitution décisionnelle],
)

== Compétences acquises

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 0.5cm,
  [
    #competence-box([Modélisation])[
      ✓ Schéma étoile vs flocon \
      ✓ Dimensions vs faits \
      ✓ Hiérarchies et _drill-down_ \
      ✓ Granularité des données \
      ✓ Constellations de faits
    ]
  ],
  [
    #competence-box([ETL / SSIS])[
      ✓ Pipeline _Extract-Transform-Load_ \
      ✓ Packages SSIS et flux de contrôle \
      ✓ Transformations de flux de données \
      ✓ Gestion des erreurs \
      ✓ Chargement full vs incrémental
    ]
  ],
  [
    #competence-box([Power BI])[
      ✓ Modélisation des données \
      ✓ Mesures DAX avancées \
      ✓ Visualisations interactives \
      ✓ Tableaux de bord professionnels \
      ✓ Filtrage et _drill-down_
    ]
  ],
)


// ════════════════════════════════════════════════════════════════
// CONCLUSION
// ════════════════════════════════════════════════════════════════

#pagebreak()

= Conclusion

== Synthèse du parcours

Ce module de Business Intelligence a proposé une progression cohérente, allant de la conception d'un entrepôt de données à la visualisation finale sous Power BI. Les TD ont permis d'acquérir les principes de la modélisation multidimensionnelle (faits, dimensions, hiérarchies, agrégations). Les TP ont ensuite montré la traduction technique de ces principes au moyen de SSIS et de l'organisation des flux de données.

L'enseignement central est que la BI ne constitue pas un simple assemblage d'outils, mais une manière structurée de penser le système d'information sous l'angle de l'analyse. Une démarche décisionnelle efficace repose sur l'alignement de quatre niveaux : question métier, modèle de données, intégration fiable et restitution intelligible. Lorsque cet alignement est assuré, l'information devient pleinement exploitable.

== Outils et technologies utilisés

#table(
  columns: (1.2fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Technologie], text(fill: white, weight: "bold")[Rôle dans le projet],
  [SQL Server], [Base de données OLTP source et entrepôt de données cible],
  [SSIS], [Orchestration ETL : extraction, transformation, chargement],
  [Power BI Desktop], [Modélisation des données, mesures DAX, visualisations],
  [DAX], [Langage de mesures pour les indicateurs calculés],
  [Excel / CSV], [Sources de données brutes pour les exercices],
)

== Recommandations pour approfondir

#concept-box([Pistes d'approfondissement])[
  — *Slowly Changing Dimensions (SCD)* : gérer les changements historiques dans les dimensions \
  — *Optimisations* : indexation, partitionnement, vues matérialisées \
  — *BI en temps réel* : streaming de données avec Azure Stream Analytics \
  — *Apprentissage automatique* : prédictions intégrées dans Power BI \
  — *BI cloud* : Power BI Premium, Azure Synapse Analytics, Fabric
]

== Points clés à retenir

#competence-box([Les 5 leçons essentielles])[
  1. La modélisation est cruciale : elle conditionne tout le reste du projet \
  2. L'ETL doit être robuste, maintenable et reproductible \
  3. Les tableaux de bord doivent être simples, clairs et orientés action \
  4. La documentation facilite la maintenance et l'évolution \
  5. L'itération et les tests valident la qualité de la solution
]

== Remerciements

Je remercie sincèrement le Professeur Hrimech pour son encadrement et la qualité de ses enseignements tout au long de ce module, aussi bien sur le plan théorique que pratique. Ce rapport synthétise l'ensemble du travail réalisé dans les travaux dirigés, les travaux pratiques et le projet d'intégration BikeStore.

#v(1.5cm)

#align(right)[
  #rect(
    fill: surface,
    stroke: 1pt + border-clr,
    radius: 8pt,
    inset: 0.8em,
  )[
    #text(size: 10pt, style: "italic", fill: muted)[
      HAJJI IMRANE \
      31 Mai 2026
    ]
  ]
]


// ════════════════════════════════════════════════════════════════
// ANNEXES
// ════════════════════════════════════════════════════════════════

#pagebreak()

#align(center)[
  #rect(
    width: 60%,
    fill: primary,
    radius: 10pt,
    inset: 0.8em,
  )[
    #align(center)[
      #text(size: 18pt, weight: "bold", fill: white)[Annexes]
    ]
  ]
]

#v(0.8cm)

== Annexe A — Glossaire BI

#table(
  columns: (1fr, 3fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Terme], text(fill: white, weight: "bold")[Définition],
  [OLTP], [_Online Transaction Processing_ — Système transactionnel pour les opérations quotidiennes],
  [OLAP], [_Online Analytical Processing_ — Système analytique pour le décisionnel],
  [ETL], [_Extract-Transform-Load_ — Pipeline d'intégration de données],
  [DW], [_Data Warehouse_ — Entrepôt de données orienté analyse],
  [SSIS], [_SQL Server Integration Services_ — Outil ETL de Microsoft],
  [DAX], [_Data Analysis Expressions_ — Langage de mesures de Power BI],
  [KPI], [_Key Performance Indicator_ — Indicateur clé de performance],
  [FK / PK], [_Foreign Key / Primary Key_ — Clé étrangère / Clé primaire],
  [SCD], [_Slowly Changing Dimension_ — Gestion des changements dans les dimensions],
  [Star Schema], [Schéma en étoile — Architecture standard de l'entrepôt de données],
  [Data mart], [Sous-ensemble thématique d'un entrepôt de données],
)

== Annexe B — Inventaire des figures intégrées

#table(
  columns: (0.5fr, 2fr, 2.5fr, 1fr),
  stroke: 0.6pt + border-clr,
  inset: 0.55em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold", size: 9pt)[Fig.], text(fill: white, weight: "bold", size: 9pt)[Nom de fichier], text(fill: white, weight: "bold", size: 9pt)[Contenu exact], text(fill: white, weight: "bold", size: 9pt)[Source],
  [1], [`(vectoriel intégré)`], [Schéma étoile des consultations médicales], [TD1],
  [2], [`(vectoriel intégré)`], [Schéma étoile de l'agence de voyage (7 dimensions)], [TD2],
  [3], [`(vectoriel intégré)`], [Constellation : data marts hôtels et restaurants], [TD3],
  [4], [`images/fig04_tp0_package_ssis.png`], [Package SSIS — Control Flow et connexions], [TP0.pdf],
  [5], [`images/fig05_bikestore_dw_schema.png`], [Schéma source BikeStore pour la modélisation de l'entrepôt], [TP_BI_complet.pdf],
  [6], [`images/fig06_bikestore_ssis_load.png`], [Ordonnancement SSIS du chargement BikeStore], [TP_BI_complet.pdf],
  [7], [`images/fig07_powerbi_dashboard_principal.png`], [Tableau de bord Power BI — vue de synthèse], [TPPBI.pdf],
  [8], [`images/fig08_powerbi_visualisations_detail.png`], [Tableau de bord Power BI — vue détaillée], [TPPBI.pdf],
)

#v(0.3cm)

#concept-box([Conseils pour les captures])[
  — Les figures TD sont construites en vectoriel pour une netteté maximale à l'impression \
  — Les captures TP sont exportées en PNG haute résolution depuis les supports de TP \
  — Les visuels Power BI sont conservés en vue globale puis vue détaillée pour la lecture métier \
  — Tous les assets raster sont centralisés dans le dossier `images/`
]

== Annexe C — Ressources et références

#text(size: 10pt)[
  Fichiers de référence du module :
]

#table(
  columns: (1.5fr, 2.5fr),
  stroke: 0.6pt + border-clr,
  inset: 0.6em,
  fill: (col, row) => if row == 0 { primary } else if calc.odd(row) { surface } else { white },
  text(fill: white, weight: "bold")[Document], text(fill: white, weight: "bold")[Contenu],
  [`cours_BI_.pdf`], [Concepts fondamentaux de la Business Intelligence],
  [`cours/cours_DW.pdf`], [Architecture des entrepôts de données en détail],
  [`TD1 (1).pdf` à `TD4.pdf`], [Énoncés des travaux dirigés],
  [`TP0.pdf`], [Introduction à SSIS],
  [`TP.pdf`, `TP (2).pdf`], [Travaux pratiques SSIS avancés],
  [`TP_BI_complet.pdf`], [TP d'intégration complète BikeStore],
  [`TPPBI.pdf`], [TP Power BI — Tableaux de bord],
  [Datasets], [Kebab, Sales-data, Global Superstore, BikeStore],
)

#v(2cm)

#align(center)[
  #rect(
    fill: surface,
    stroke: 1pt + border-clr,
    radius: 8pt,
    inset: 0.8em,
  )[
    #text(size: 10pt, weight: "bold", fill: primary)[— Fin du rapport —]
  ]
]
