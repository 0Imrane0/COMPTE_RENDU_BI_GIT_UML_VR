// ═══════════════════════════════════════════════════════════════
//  COMPTES RENDUS — RAPPORT PROFESSIONNEL ACADÉMIQUE
//  Module : Ingénierie et Maquettes Numériques — ISIBD S8
//  Auteur : HAJJI IMRANE
//  Dernière mise à jour : Mai 2026
// ═══════════════════════════════════════════════════════════════


// ─────────────────────────────────────
//  PALETTE DE COULEURS
// ─────────────────────────────────────

#let c-primary   = rgb("#1B3A5C")   // Bleu marine profond
#let c-secondary = rgb("#2E6DA4")   // Bleu moyen
#let c-accent    = rgb("#C9963B")   // Or / Gold
#let c-text      = rgb("#2C2C2C")   // Noir doux
#let c-muted     = rgb("#6D7D90")   // Gris-bleu
#let c-light-bg  = rgb("#F5F8FC")   // Fond clair
#let c-code-bg   = rgb("#F8F9FA")   // Fond code
#let c-border    = rgb("#D4DEE8")   // Bordure douce
#let c-success   = rgb("#2D8659")   // Vert
#let c-warning   = rgb("#C07D28")   // Orange


// ─────────────────────────────────────
//  CONFIGURATION DE PAGE
// ─────────────────────────────────────

#set page(
  paper: "a4",
  margin: (top: 2.5cm, bottom: 2.2cm, left: 2.5cm, right: 2.5cm),
  numbering: none,
  number-align: center + bottom,
)

#set text(
  font: "Times New Roman",
  size: 11pt,
  fill: c-text,
  lang: "fr",
)

#set par(spacing: 0.7em, justify: true, first-line-indent: 1em)


// ─────────────────────────────────────
//  COMPOSANTS RÉUTILISABLES
// ─────────────────────────────────────

// Boîte d'information (bordure gauche bleue)
#let info_box(content) = block(
  width: 100%,
  fill: rgb("#EDF2F8"),
  stroke: (left: 3.5pt + c-secondary, rest: 0.6pt + rgb("#D0DDE8")),
  radius: (right: 4pt),
  inset: 12pt,
  below: 0.8em,
  above: 0.5em,
)[
  #set par(first-line-indent: 0em)
  #content
]

// Boîte conseil / bonne pratique (bordure gauche verte)
#let tip_box(content) = block(
  width: 100%,
  fill: rgb("#EDF7F0"),
  stroke: (left: 3.5pt + c-success, rest: 0.6pt + rgb("#C8E0D0")),
  radius: (right: 4pt),
  inset: 12pt,
  below: 0.8em,
  above: 0.5em,
)[
  #set par(first-line-indent: 0em)
  #content
]

// Boîte avertissement / défi (bordure gauche orange)
#let warn_box(content) = block(
  width: 100%,
  fill: rgb("#FDF5EC"),
  stroke: (left: 3.5pt + c-warning, rest: 0.6pt + rgb("#E8D8C0")),
  radius: (right: 4pt),
  inset: 12pt,
  below: 0.8em,
  above: 0.5em,
)[
  #set par(first-line-indent: 0em)
  #content
]

// Capture d'écran réelle (dossier captures/)
#let capture(title, description, filename) = figure(
  block(
    width: 100%,
    fill: white,
    stroke: 0.8pt + c-border,
    radius: 6pt,
    inset: 6pt,
  )[
    #image("captures/" + filename, width: 100%)
  ],
  caption: [*#title* — #description],
)

// Classe UML stylée
#let uml_class(name, attributes, methods) = {
  block(stroke: 1.2pt + c-primary, radius: 2pt, clip: true, breakable: false)[
    #block(fill: c-primary, width: 100%, inset: (x: 10pt, y: 6pt))[
      #align(center)[#text(fill: white, weight: "bold", size: 9.5pt)[#name]]
    ]
    #block(inset: (x: 10pt, y: 6pt), width: 100%)[
      #set text(size: 8.5pt, font: "Consolas")
      #set par(first-line-indent: 0em, spacing: 0.4em)
      #attributes
    ]
    #line(length: 100%, stroke: 0.6pt + c-primary)
    #block(inset: (x: 10pt, y: 6pt), width: 100%)[
      #set text(size: 8.5pt, font: "Consolas")
      #set par(first-line-indent: 0em, spacing: 0.4em)
      #methods
    ]
  ]
}

// Ligne dorée décorative
#let gold_rule() = {
  v(0.2cm)
  line(length: 100%, stroke: 1.5pt + c-accent)
  v(0.2cm)
}


// ─────────────────────────────────────
//  RÈGLES D'AFFICHAGE
// ─────────────────────────────────────

#set heading(numbering: "1.1.1")

// Titres de niveau 1 — page break + règle dorée
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  v(0.4cm)
  block(below: 0.5cm)[
    #set text(size: 18pt, weight: "bold", fill: c-primary)
    #it
    #v(-0.15cm)
    #line(length: 100%, stroke: 1.5pt + c-accent)
  ]
}

// Titres de niveau 2
#show heading.where(level: 2): it => {
  v(0.5cm)
  block(below: 0.3cm)[
    #set text(size: 13pt, weight: "bold", fill: c-secondary)
    #it
  ]
}

// Titres de niveau 3
#show heading.where(level: 3): it => {
  v(0.3cm)
  block(below: 0.2cm)[
    #set text(size: 11.5pt, weight: "bold", fill: rgb("#3A6080"))
    #it
  ]
}

// Blocs de code
#show raw.where(block: true): it => {
  set text(size: 9pt, font: "Consolas")
  block(
    width: 100%,
    fill: c-code-bg,
    stroke: 0.7pt + rgb("#DEE2E6"),
    radius: 4pt,
    inset: 10pt,
    below: 0.7em,
    above: 0.5em,
  )[#it]
}

// Liens
#show link: it => {
  text(fill: c-secondary, weight: "semibold")[#it]
}

// TOC — entrées de niveau 1 en gras
#show outline.entry.where(level: 1): it => {
  v(3pt)
  strong(it)
}

// Listes — supprimer l'indentation de première ligne
#show list: set par(first-line-indent: 0em)
#show enum: set par(first-line-indent: 0em)


// ═══════════════════════════════════════════════════════════════
//  PAGE DE GARDE
// ═══════════════════════════════════════════════════════════════

#align(center)[

  #v(0.5cm)

  // Logos côte à côte
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.5cm,
    align(center)[#image("logos/logoensab.png", width: 4cm)],
    align(center)[#image("logos/Universite-Hassan-1logo.png", width: 4cm)],
  )

  #v(1.2cm)

  // Règle dorée décorative
  #line(length: 50%, stroke: 2pt + c-accent)

  #v(1.2cm)

  // Bloc titre principal
  #block(
    width: 90%,
    fill: c-primary,
    radius: 8pt,
    inset: (x: 28pt, y: 22pt),
  )[
    #align(center)[
      #text(size: 30pt, weight: "bold", fill: white, tracking: 1.5pt)[
        COMPTES RENDUS
      ]
      #v(0.25cm)
      #text(size: 14pt, fill: rgb("#A8C8E8"), weight: "semibold")[
        Rapport Structuré des Travaux Dirigés & Pratiques
      ]
      #v(0.15cm)
      #line(length: 30%, stroke: 0.8pt + c-accent)
      #v(0.15cm)
      #text(size: 11pt, fill: rgb("#80AAD0"), style: "italic")[
        Du Versionnement avec Git aux Maquettes Interactives sous Unity VR
      ]
    ]
  ]

  #v(1.8cm)

  // Carte d'informations
  #block(
    width: 72%,
    stroke: (left: 3.5pt + c-accent, rest: 0.7pt + rgb("#D0D8E0")),
    inset: 14pt,
    fill: rgb("#FAFBFD"),
    radius: (right: 6pt),
  )[
    #set text(size: 10.5pt, fill: c-primary)
    #set par(first-line-indent: 0em, spacing: 0.5em)
    #grid(
      columns: (auto, 1fr),
      gutter: 8pt,
      row-gutter: 10pt,
      text(weight: "bold")[Filière :],
      [Ingénierie des Systèmes d'Information et Big Data — S8],
      text(weight: "bold")[Module :],
      [Ingénierie et Maquettes Numériques],
      text(weight: "bold")[Année :],
      [2025 / 2026],
      text(weight: "bold")[Encadrant :],
      [Prof. Hrimech],
      text(weight: "bold")[Étudiant :],
      [HAJJI IMRANE],
    )
  ]

  #v(2.2cm)

  #text(size: 9.5pt, style: "italic", fill: c-muted)[
    ENSA Berrechid — Université Hassan 1#super[er]
  ]
]


// ═══════════════════════════════════════════════════════════════
//  TABLE DES MATIÈRES
// ═══════════════════════════════════════════════════════════════

#pagebreak()
#counter(page).update(1)
#set page(
  numbering: "1",
  header: {
    set text(size: 8pt, fill: c-muted, style: "italic")
    grid(
      columns: (1fr, 1fr),
      align(left)[Comptes Rendus — TD/TP],
      align(right)[ISIBD S8 — 2025/2026],
    )
    line(length: 100%, stroke: 0.3pt + c-border)
  },
)

#v(0.5cm)
#align(center)[
  #text(size: 20pt, weight: "bold", fill: c-primary)[Table des Matières]
]
#v(0.1cm)
#align(center)[#line(length: 25%, stroke: 1pt + c-accent)]
#v(0.6cm)

#outline(
  title: none,
  depth: 3,
  indent: 1.5em,
)


// ═══════════════════════════════════════════════════════════════
//  1. INTRODUCTION GÉNÉRALE
// ═══════════════════════════════════════════════════════════════

= Introduction Générale

Ce rapport rassemble, dans l'ordre pédagogique du module _Ingénierie et Maquettes Numériques_, les comptes rendus des travaux dirigés et pratiques réalisés au cours du semestre 8 de la filière Ingénierie des Systèmes d'Information et Big Data (ISIBD) à l'ENSA Berrechid.

L'objectif de ce document est double. D'une part, il s'agit de présenter de manière structurée les activités réellement menées en séance. D'autre part, il s'agit d'expliciter la progression méthodologique du module : maîtriser le versionnement, formaliser la conception, puis concrétiser cette conception dans des prototypes interactifs.

Cette progression reproduit une chaîne de travail courante en contexte professionnel :

#info_box[
  #set text(size: 10.5pt)
  + *Organiser et tracer* le développement avec Git
  + *Analyser et modéliser* le besoin à l'aide d'UML
  + *Implémenter et évaluer* une maquette interactive sous Unity (3D, AR, VR)
]

La rédaction s'appuie sur les supports de cours, les énoncés de TP, les scripts produits, les schémas réalisés et les captures d'écran associées. Chaque partie suit une logique académique simple : contexte, objectifs, démarche, résultats observables et bilan.


// ═══════════════════════════════════════════════════════════════
//  2. VERSIONNEMENT AVEC GIT
// ═══════════════════════════════════════════════════════════════

= Versionnement avec Git

Le premier bloc du module est consacré à la maîtrise des fondamentaux du versionnement distribué. L'enjeu principal n'est pas la mémorisation de commandes isolées, mais l'acquisition de pratiques de travail fiables : traçabilité des modifications, sécurisation de l'historique et coordination d'équipe.

Le rappel historique (CVS, SVN, puis Git) a permis de situer Git comme un outil d'ingénierie de la collaboration. Dans cette perspective, Git est considéré comme un mécanisme de gouvernance du code source : il facilite les retours arrière, limite les pertes d'information et rend les contributions auditables.


== Session 1 — Prise en Main et Fondamentaux

La phase de prise en main a débuté par les commandes de base. Cette étape est structurante, car la qualité d'un dépôt dépend directement de la discipline appliquée au cycle `add → commit → vérification`. Des commits atomiques et explicitement nommés améliorent la lisibilité technique du projet.

#info_box[
  *Commandes fondamentales maîtrisées :*

  - `git init` — Initialisation d'un nouveau dépôt local
  - `git status` — Vérification de l'état courant du répertoire de travail
  - `git add <fichier>` — Ajout de fichiers à la zone de staging
  - `git commit -m "message"` — Enregistrement d'un snapshot dans l'historique
  - `git log` — Consultation de l'historique des commits
  - `git show` — Affichage détaillé d'un commit spécifique
  - `git config` — Configuration de l'identité utilisateur (nom, e-mail)
]

Cette séquence a également consolidé la distinction entre dépôt local et dépôt distant, ainsi que les mécanismes de synchronisation (`fetch`, `pull`, `push`). La maîtrise de ces opérations constitue la base du travail collaboratif contrôlé.

=== Concepts clés

Le modèle de données de Git repose sur trois espaces principaux :

#figure(
  block(width: 90%, fill: c-light-bg, stroke: 0.7pt + c-border, radius: 6pt, inset: 14pt)[
    #set par(first-line-indent: 0em)
    #set text(font: "Consolas", size: 9pt)
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr),
      gutter: 4pt,
      align(center)[
        #block(fill: rgb("#E3F2FD"), stroke: 0.8pt + rgb("#90CAF9"), radius: 4pt, inset: 8pt, width: 100%)[
          #text(weight: "bold", fill: c-primary, size: 8.5pt)[Working\
          Directory]
        ]
      ],
      align(center + horizon)[#text(size: 12pt, fill: c-muted)[→]],
      align(center)[
        #block(fill: rgb("#FFF3E0"), stroke: 0.8pt + rgb("#FFCC80"), radius: 4pt, inset: 8pt, width: 100%)[
          #text(weight: "bold", fill: c-warning, size: 8.5pt)[Staging\
          Area]
        ]
      ],
      align(center + horizon)[#text(size: 12pt, fill: c-muted)[→]],
      align(center)[
        #block(fill: rgb("#E8F5E9"), stroke: 0.8pt + rgb("#A5D6A7"), radius: 4pt, inset: 8pt, width: 100%)[
          #text(weight: "bold", fill: c-success, size: 8.5pt)[Repository\
          (History)]
        ]
      ],
    )
    #v(0.2cm)
    #table(
      columns: (1fr, auto, 1fr),
      stroke: none,
      inset: (x: 0pt, y: 0pt),
      align(right)[#text(size: 8pt, fill: c-muted)[`git add`]],
      align(center)[#text(size: 9pt, fill: c-muted)[→]],
      align(left)[#text(size: 8pt, fill: c-muted)[`git commit`]],
    )
  ],
  caption: [Les trois espaces de travail dans Git],
)

#capture(
  "Initialisation et premier commit",
  "Terminal montrant git init, git add, git commit et git log avec l'historique",
  "git-01-init.png",
)


== Session 2 — Gestion des Branches

La gestion des branches a représenté l'apprentissage central de cette partie. Elle permet de découpler les travaux, d'isoler les risques techniques et de protéger la branche stable. Le développement par branches réduit les interférences et rend l'intégration progressive plus robuste.

=== Le modèle Git Flow

Le modèle Git Flow formalise une stratégie de branches adaptée aux projets multi-contributeurs :

#figure(
  block(width: 100%, fill: c-light-bg, stroke: 0.7pt + c-border, radius: 6pt, inset: 14pt)[
    #set par(first-line-indent: 0em)
    #set text(size: 9.5pt)
    #table(
      columns: (auto, auto, 1fr),
      stroke: none,
      inset: (x: 8pt, y: 5pt),
      align: (center, left, left),
      // main
      [#box(fill: rgb("#27AE60"), width: 12pt, height: 12pt, radius: 6pt)],
      [#text(weight: "bold", fill: rgb("#27AE60"), font: "Consolas")[main]],
      [Version stable en production — ne reçoit que des merges validés],
      // develop
      [#box(fill: rgb("#3498DB"), width: 12pt, height: 12pt, radius: 6pt)],
      [#text(weight: "bold", fill: rgb("#3498DB"), font: "Consolas")[develop]],
      [Branche d'intégration continue — reçoit toutes les features],
      // feature
      [#box(fill: rgb("#F39C12"), width: 12pt, height: 12pt, radius: 6pt)],
      [#text(weight: "bold", fill: rgb("#F39C12"), font: "Consolas")[feature/\*]],
      [Branches de nouvelles fonctionnalités — une par feature],
      // release
      [#box(fill: rgb("#9B59B6"), width: 12pt, height: 12pt, radius: 6pt)],
      [#text(weight: "bold", fill: rgb("#9B59B6"), font: "Consolas")[release/\*]],
      [Préparation de version — tests finaux avant mise en production],
      // hotfix
      [#box(fill: rgb("#E74C3C"), width: 12pt, height: 12pt, radius: 6pt)],
      [#text(weight: "bold", fill: rgb("#E74C3C"), font: "Consolas")[hotfix/\*]],
      [Corrections d'urgence — merge direct vers main et develop],
    )
  ],
  caption: [Structure du modèle de branching Git Flow],
)

=== Feature Branches

Chaque fonctionnalité est développée dans une branche dédiée puis intégrée par fusion contrôlée. Les conventions de nommage participent directement à la maintenabilité du dépôt :

- Nommage explicite : `feature/authentication`, `fix/login-bug`, `refactor/database`
- Fusionner régulièrement pour éviter les conflits majeurs
- Utiliser les Pull Requests pour formaliser la révision de code

#capture(
  "Branches et fusion",
  "Terminal montrant la création d'une branche, checkout, merge et listing des branches",
  "git-02-branch.png",
)


== Session 3 — Workflows Collaboratifs

Les commandes de collaboration constituent le cœur de l'usage quotidien de Git en équipe. Elles assurent l'alignement entre les branches locales et l'état du dépôt distant tout en préservant la cohérence de l'historique.

#info_box[
  *Commandes de collaboration essentielles :*

  - `git fetch` — Récupérer les changements distants sans fusionner
  - `git pull` — Récupérer et fusionner automatiquement
  - `git push` — Envoyer ses commits vers le dépôt distant
  - `git merge` — Fusionner une branche dans la branche courante
  - `git rebase` — Réécrire l'historique pour un historique linéaire
  - `git cherry-pick` — Appliquer un commit spécifique d'une autre branche
]

=== Résolution des Conflits

Un conflit apparaît lorsque plusieurs modifications concurrentes ciblent la même zone logique d'un fichier. Ce cas n'est pas une anomalie de l'outil, mais une situation normale de convergence. La résolution requiert une lecture comparative des versions et une décision de fusion argumentée.

*Procédure de résolution :*

+ Identifier les fichiers en conflit avec `git status`
+ Ouvrir le fichier et repérer les marqueurs de conflit :

```
<<<<<<< HEAD
Votre version locale
=======
Version distante (autre branche)
>>>>>>> branche-source
```

+ Éditer manuellement pour choisir la version finale
+ Marquer le fichier comme résolu : `git add <fichier>`
+ Finaliser la fusion : `git commit`

=== Pull Requests

Les Pull Requests (PR) institutionnalisent la revue de code et renforcent la qualité globale des livrables :

- *Discussion* — Commentaires et échanges sur le code proposé
- *Vérification automatisée* — Intégration avec les pipelines CI/CD
- *Approbation* — Validation par un ou plusieurs reviewers avant fusion
- *Traçabilité* — Historique complet des modifications et des décisions

#capture(
  "Conflit de merge et résolution",
  "Éditeur montrant les marqueurs de conflit <<<<< ====== >>>>>> et la résolution",
  "git-03-conflict.png",
)


== Bilan Git

Ce premier ensemble de travaux montre que la qualité d'un projet dépend fortement de son cadre méthodologique. Git impose une rigueur initiale, mais cette rigueur se convertit rapidement en bénéfice opérationnel : meilleure traçabilité, intégration plus sûre et collaboration plus fluide.

#tip_box[
  *Compétences acquises :*
  + Suivre un historique propre et lisible
  + Séparer les fonctionnalités par branches
  + Repérer puis résoudre un conflit de merge
  + Travailler à plusieurs sans perdre le contrôle du dépôt
  + Rédiger des messages de commit clairs et descriptifs
  + Utiliser `.gitignore` pour protéger les fichiers sensibles
]


// ═══════════════════════════════════════════════════════════════
//  3. MODÉLISATION UML
// ═══════════════════════════════════════════════════════════════

= Modélisation UML

Après le versionnement, le module a basculé vers la modélisation conceptuelle. L'objectif est de traduire un besoin textuel en représentations normalisées avant toute implémentation. UML (Unified Modeling Language) est mobilisé comme langage d'analyse pour expliciter acteurs, responsabilités, interactions et contraintes.

Le passage du texte au diagramme constitue un changement de posture : la conception précède le code. Cette étape réduit les ambiguïtés, facilite la communication entre intervenants et diminue le coût des corrections tardives.


== Types de Diagrammes UML

UML repose sur deux grandes familles de diagrammes, chacune offrant une perspective complémentaire du système :

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  info_box[
    *Diagrammes de Structure* _(vue statique)_

    - Diagramme de *Classes*
    - Diagramme de *Composants*
    - Diagramme de *Déploiement*
    - Diagramme de *Paquets*
  ],
  info_box[
    *Diagrammes de Comportement* _(vue dynamique)_

    - Diagramme de *Séquence*
    - Diagramme de *Cas d'utilisation*
    - Diagramme d'*État*
    - Diagramme d'*Activité*
  ],
)

Cette complémentarité confirme qu'UML n'est pas une simple notation graphique, mais un cadre de raisonnement pour structurer le besoin métier et préparer des décisions techniques cohérentes.


== Le Diagramme de Classes

Le diagramme de classes constitue la référence de la vue statique. Il décrit les entités du domaine, leurs attributs, leurs opérations et la nature de leurs relations.

=== Concepts clés

#info_box[
  *Notation de visibilité :*
  - `+` public — accessible depuis l'extérieur
  - `-` private — accessible uniquement depuis la classe
  - `#` protected — accessible depuis la classe et ses sous-classes

  *Multiplicité :* `1` (exactement un), `*` (plusieurs), `0..1` (optionnel), `1..*` (au moins un)

  *Types d'associations :*
  - *Agrégation* (losange vide) — relation "a un" faible
  - *Composition* (losange plein) — relation "a un" forte (cycle de vie lié)
  - *Dépendance* (flèche pointillée) — relation d'utilisation temporaire
  - *Héritage* (flèche avec triangle) — relation "est un"
]

=== Exemple : Système BikeStore

À partir du schéma SQL BikeStore étudié dans le module, l'exemple ci-dessous illustre la translation du modèle de données vers une modélisation orientée objet :

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    uml_class(
      "Product",
      [
        -- product_id : int\
        -- name : string\
        -- price : decimal\
        -- model_year : int
      ],
      [
        + getPrice() : decimal\
        + setDiscount(pct : float)
      ],
    ),
    uml_class(
      "OrderItem",
      [
        -- order_id : int\
        -- item_id : int\
        -- quantity : int\
        -- discount : decimal
      ],
      [
        + getSubtotal() : decimal
      ],
    ),
    uml_class(
      "Brand",
      [
        -- brand_id : int\
        -- brand_name : string
      ],
      [
        + getProducts() : List
      ],
    ),
  ),
  caption: [Extrait du diagramme de classes — Système BikeStore],
)

#v(0.3cm)

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 10pt,
    uml_class(
      "Category",
      [
        -- category_id : int\
        -- category_name : string
      ],
      [
        + getProducts() : List
      ],
    ),
    uml_class(
      "Store",
      [
        -- store_id : int\
        -- store_name : string\
        -- city : string
      ],
      [
        + getStaff() : List\
        + getOrders() : List
      ],
    ),
  ),
  caption: [Classes complémentaires — Category et Store],
)

#capture(
  "Diagramme de classes complet",
  "Diagramme de classes BikeStore ou e-commerce réalisé avec un outil UML (StarUML, Lucidchart, PlantUML)",
  "uml-01-class.png",
)


== Le Diagramme de Séquence

Les diagrammes de séquence modélisent l'enchaînement temporel des messages. Ils rendent visible la propagation d'une requête utilisateur à travers les couches applicatives jusqu'au stockage.

=== Exemple : Authentification utilisateur

#figure(
  block(width: 100%, fill: c-light-bg, stroke: 0.7pt + c-border, radius: 6pt, inset: 14pt)[
    #set par(first-line-indent: 0em)
    #set text(size: 8.8pt, font: "Consolas")
    #table(
      columns: (1fr, 1fr, 1fr),
      stroke: none,
      column-gutter: 12pt,
      row-gutter: 4pt,
      align(center)[#block(fill: c-primary, radius: 3pt, inset: 6pt)[#text(fill: white, weight: "bold", size: 8.3pt)[Client]]],
      align(center)[#block(fill: c-secondary, radius: 3pt, inset: 6pt)[#text(fill: white, weight: "bold", size: 8.3pt)[Système]]],
      align(center)[#block(fill: c-success, radius: 3pt, inset: 6pt)[#text(fill: white, weight: "bold", size: 8.3pt)[Base de Données]]],

      [#text(fill: c-primary)[1. Client]],
      [#text(fill: c-muted)[login(user, pass)]],
      [#text(fill: c-secondary)[Système]],

      [],
      [#text(fill: c-muted)[verify(user)]],
      [#text(fill: c-success)[BDD]],

      [],
      [#text(fill: c-muted)[result: OK]],
      [#text(fill: c-secondary)[Système]],

      [#text(fill: c-primary)[4. Client]],
      [#text(fill: c-muted)[token + session]],
      [],
    )
  ],
  caption: [Diagramme de séquence — Processus d'authentification],
)

#capture(
  "Diagramme de séquence",
  "Diagramme de séquence réalisé pour l'un des cas d'étude (authentification, inscription, commande)",
  "uml-02-sequence.png",
)


== Le Diagramme de Cas d'Utilisation

Les diagrammes de cas d'utilisation décrivent le périmètre fonctionnel du système en reliant les acteurs externes aux services attendus.

*Éléments clés :*
- *Acteurs* — représentent les utilisateurs ou systèmes qui interagissent avec le système
- *Cas d'utilisation* — décrivent les fonctionnalités offertes par le système
- *Relations* — associations, inclusions (`<<include>>`), extensions (`<<extend>>`)

#capture(
  "Diagramme de cas d'utilisation",
  "Diagramme de cas d'utilisation pour l'un des cas d'étude (e-commerce, gestion universitaire, réservation)",
  "uml-03-usecase.png",
)


== Études de Cas

Les TD/TP UML ont proposé quatre études de cas progressives. Chaque cas renforce un niveau différent de formalisation : expression du besoin, structuration des classes, dynamique des interactions et articulation avec l'organisation Git.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 8pt,
    image("captures/uml-slide-01.jpeg", width: 100%),
    image("captures/uml-slide-02.jpeg", width: 100%),
    image("captures/uml-slide-03.jpeg", width: 100%),
  ),
  caption: [Exemples d'énoncés UML projetés en classe (photos de support)],
)

=== Cas 1 : Plateforme E-Commerce

La première étude de cas traite une plateforme e-commerce avec un client, un administrateur, un panier, une commande et un paiement. Ce périmètre, volontairement lisible, est suffisamment riche pour travailler les cardinalités, dépendances et responsabilités.

L'intérêt principal est de relier le parcours utilisateur (consulter, sélectionner, payer) à une architecture logique explicite.

#capture(
  "Cas E-Commerce — Diagramme",
  "Diagramme de classes ou de cas d'utilisation de la plateforme e-commerce",
  "uml-04-ecommerce.png",
)

=== Cas 2 : Gestion Universitaire

Le deuxième cas a consolidé la logique de spécialisation via les entités `Personne`, `Étudiant`, `Enseignant` et `Cours`. Il met en évidence l'importance d'un découpage clair des responsabilités dès la phase d'analyse.

Le diagramme de séquence associé à l'inscription a servi à valider la cohérence entre règles métier et interactions système.

#capture(
  "Cas Universitaire — Diagramme",
  "Diagramme de classes avec héritage (Personne → Étudiant/Enseignant) et diagramme de séquence",
  "uml-05-university.png",
)

=== Cas 3 : Gestion des Conflits Git

Ce troisième cas fait le lien entre modélisation et gestion de configuration. Il rappelle qu'une conception correcte n'élimine pas les enjeux de synchronisation entre contributeurs.

L'analyse des marqueurs `<<<<<<<`, `=======` et `>>>>>>>` permet de transformer un échec de fusion en procédure maîtrisée de résolution.

=== Cas 4 : Projet Intégré — Réservation d'Hôtel

Le dernier cas (réservation d'hôtel) est le plus proche d'un mini-projet intégré. Il articule conception UML, découpage des tâches et stratégie de branches GitFlow.

Le passage explicite de la modélisation à la planification d'implémentation confirme que la conception n'est pas une formalité documentaire, mais un outil de pilotage du développement.

#capture(
  "Cas Intégré — Hôtel",
  "Modèle complet du projet intégré (classes, cas d'utilisation) et découpage du travail par branches GitFlow",
  "uml-06-hotel.png",
)


== Bilan UML

Cette partie a renforcé la capacité à analyser un besoin avec rigueur. UML impose la précision terminologique, la cohérence structurelle et la validation des dépendances, ce qui sécurise ensuite le passage au code.

#tip_box[
  *Compétences acquises :*
  + Identifier correctement les acteurs et leurs rôles
  + Relier les classes avec des relations utiles et cohérentes
  + Représenter un scénario sous forme de diagramme de séquence
  + Distinguer agrégation, composition et héritage
  + Relier la conception UML à l'organisation du travail (GitFlow)
  + Passer du texte descriptif au modèle visuel structuré
]


// ═══════════════════════════════════════════════════════════════
//  4. MAQUETTES INTERACTIVES SOUS UNITY
// ═══════════════════════════════════════════════════════════════

= Maquettes Interactives sous Unity

La dernière partie du module est orientée prototypage. Elle permet de passer d'un modèle conceptuel à une expérience interactive directement observable dans l'éditeur et à l'exécution.

Cette séquence regroupe la construction de scènes 3D, l'écriture de scripts C\#, l'initiation à l'AR et la préparation d'un déploiement VR sur casque. Le fil directeur est la validation incrémentale d'un prototype fonctionnel.


== Environnement et Stack Technologique

#info_box[
  *Stack de développement :*

  #grid(
    columns: (auto, 1fr),
    gutter: 8pt,
    row-gutter: 6pt,
    text(weight: "bold")[Moteur :], [Unity 6 (LTS)],
    text(weight: "bold")[Plateforme :], [Meta Quest 2 (VR) / Android (AR)],
    text(weight: "bold")[Langage :], [C\#],
    text(weight: "bold")[SDK VR :], [Meta XR SDK + Meta XR Core SDK],
    text(weight: "bold")[SDK AR :], [AR Foundation / Vuforia],
    text(weight: "bold")[Build Tools :], [Android Build Tools + JDK],
    text(weight: "bold")[IA (optionnel) :], [ONNX Runtime],
  )
]


== Concepts Fondamentaux Unity

=== Hiérarchie de la Scène

Tout dans Unity s'organise en GameObjects selon une hiérarchie claire :

#figure(
  block(width: 80%, fill: c-light-bg, stroke: 0.7pt + c-border, radius: 6pt, inset: 14pt)[
    #set par(first-line-indent: 0em)
    #set text(size: 9.5pt)
    #grid(
      columns: (1fr, auto, 1fr, auto, 1fr, auto, 1fr),
      gutter: 3pt,
      align(center)[
        #block(fill: rgb("#E3F2FD"), stroke: 0.8pt + rgb("#90CAF9"), radius: 4pt, inset: 6pt, width: 100%)[
          #text(weight: "bold", fill: c-primary, size: 8pt)[GameObject]
          #v(2pt)
          #text(size: 7pt, fill: c-muted)[Objet de base]
        ]
      ],
      align(center + horizon)[#text(fill: c-muted)[→]],
      align(center)[
        #block(fill: rgb("#FFF3E0"), stroke: 0.8pt + rgb("#FFCC80"), radius: 4pt, inset: 6pt, width: 100%)[
          #text(weight: "bold", fill: c-warning, size: 8pt)[Transform]
          #v(2pt)
          #text(size: 7pt, fill: c-muted)[Position, rotation]
        ]
      ],
      align(center + horizon)[#text(fill: c-muted)[→]],
      align(center)[
        #block(fill: rgb("#E8F5E9"), stroke: 0.8pt + rgb("#A5D6A7"), radius: 4pt, inset: 6pt, width: 100%)[
          #text(weight: "bold", fill: c-success, size: 8pt)[Component]
          #v(2pt)
          #text(size: 7pt, fill: c-muted)[Comportement]
        ]
      ],
      align(center + horizon)[#text(fill: c-muted)[→]],
      align(center)[
        #block(fill: rgb("#F3E5F5"), stroke: 0.8pt + rgb("#CE93D8"), radius: 4pt, inset: 6pt, width: 100%)[
          #text(weight: "bold", fill: rgb("#7B1FA2"), size: 8pt)[Script C\#]
          #v(2pt)
          #text(size: 7pt, fill: c-muted)[Logique custom]
        ]
      ],
    )
  ],
  caption: [Hiérarchie des éléments dans Unity],
)

=== Cycle de Vie (Lifecycle)

Unity exécute les méthodes des scripts dans un ordre précis à chaque frame :

#info_box[
  #set text(font: "Consolas", size: 9.5pt)
  #set par(first-line-indent: 0em)
  #table(
    columns: (auto, 1fr),
    stroke: none,
    column-gutter: 10pt,
    row-gutter: 5pt,
    [*`Start()`*], [Appelé une seule fois au démarrage du script],
    [*`Update()`*], [Appelé à chaque frame (logique de jeu)],
    [*`LateUpdate()`*], [Appelé après tous les `Update()` (caméra)],
    [*`FixedUpdate()`*], [Appelé à fréquence fixe (physique)],
    [*`OnDestroy()`*], [Appelé avant la suppression de l'objet],
  )
]


== TP 1 — Simulation Interactive et Collecte de Données

Le premier TP sous Unity 6 met en place une scène 3D instrumentée. L'objectif n'est pas uniquement l'interaction visuelle, mais également la collecte de traces d'usage : temps d'activité, clics, objets manipulés et positions successives du joueur.

Cette logique de journalisation montre qu'un prototype pédagogique peut déjà produire des données exploitables pour une analyse comportementale. Le bonus IA introduit une première couche de comportement adaptatif.

#info_box[
  *Fonctionnalités implémentées :*
  - Déplacement d'un personnage dans un environnement 3D
  - Suivi du temps passé dans chaque zone
  - Comptage des clics et interactions avec les objets
  - Journalisation de la position du joueur dans la scène
  - _(Bonus)_ Comportement IA simple pour un objet mobile
]

#capture(
  "TP 1 — Scène interactive Unity",
  "Unity Editor montrant la scène 3D avec le joueur, les objets interactifs et la console de logging",
  "unity-01-scene.png",
)


== TP Système Solaire

Le projet système solaire constitue un cas complet de scène dynamique. La démarche suit une progression maîtrisée : structuration de la hiérarchie, application des textures, configuration du skybox, puis implémentation des scripts de mouvement.

=== Script PlanetOrbit.cs — Rotation et Orbite

Le script `PlanetOrbit.cs` formalise une mécanique de simulation élémentaire : rotation propre (`spin`) combinée à une révolution orbitale autour d'une référence centrale.

```cs
using UnityEngine;

public class PlanetOrbit : MonoBehaviour
{
    public Transform targetSun;       // Référence vers le Soleil
    public float rotationSpeed = 35f; // Vitesse de rotation propre
    public float orbitSpeed = 70f;    // Vitesse de révolution orbitale

    void Update()
    {
        // 1. Rotation intrinsèque sur l'axe Y (spin)
        transform.Rotate(0, rotationSpeed * Time.deltaTime, 0);

        // 2. Orbite autour du Soleil
        if (targetSun != null)
        {
            transform.RotateAround(
                targetSun.position,
                Vector3.up,
                orbitSpeed * Time.deltaTime
            );
        }
    }
}
```

#info_box[
  *Concepts clés appliqués :*
  - `Time.deltaTime` — Indépendance du framerate : le mouvement reste fluide quel que soit le FPS
  - `transform.Rotate()` — Rotation relative au pivot local de l'objet
  - `transform.RotateAround()` — Rotation autour d'un point externe (le Soleil)
  - `Update()` — Exécution à chaque frame pour un mouvement continu
]

=== Script MouseAimCamera.cs — Navigation Caméra

Le script de caméra complète la simulation en améliorant la lisibilité de la scène pendant l'exécution. Il illustre le contrôle d'orientation, la gestion des bornes angulaires et la synchronisation avec le cycle de rendu.

```cs
using UnityEngine;

public class MouseAimCamera : MonoBehaviour
{
    public GameObject target;      // Caméra principale
    public float rotateSpeed = 5;  // Vitesse de rotation

    private float yaw = 0.0f;     // Angle horizontal (lacet)
    private float pitch = 0.0f;   // Angle vertical (tangage)

    void Start()
    {
        // Initialiser les angles à partir de la rotation actuelle
        Vector3 angles = transform.eulerAngles;
        yaw = angles.y;
        pitch = angles.x;
    }

    void LateUpdate()
    {
        if (target == null) return;

        // Lecture des entrées souris
        yaw += Input.GetAxis("Mouse X") * rotateSpeed;
        pitch -= Input.GetAxis("Mouse Y") * rotateSpeed;

        // Limiter le pitch pour éviter les rotations inconfortables
        pitch = Mathf.Clamp(pitch, -80f, 80f);

        // Appliquer la rotation via les angles d'Euler
        target.transform.eulerAngles = new Vector3(pitch, yaw, 0.0f);
    }
}
```

#info_box[
  *Points techniques importants :*
  - `LateUpdate()` — Garantit que la rotation caméra est appliquée *après* les mouvements des objets
  - `Mathf.Clamp()` — Limite le pitch entre -80° et +80° pour éviter les retournements (_gimbal lock_)
  - `eulerAngles` — Angles d'Euler pour une rotation intuitive (lacet / tangage / roulis)
  - *Adaptation VR :* En VR réelle, remplacer `Input.GetAxis` par le tracking du casque Quest 2
]

=== Textures Planétaires

Dix textures 2K haute résolution ont été appliquées aux matériaux des planètes :

#figure(
  table(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr),
    stroke: 0.5pt + c-border,
    inset: 6pt,
    align: center,
    fill: (_, y) => if y == 0 { c-primary } else if calc.rem(y, 2) == 0 { c-light-bg },
    table.header(
      ..([#text(fill: white, weight: "bold", size: 8.5pt)[Planète]],) * 5
    ),
    [Soleil], [Mercure], [Vénus], [Terre], [Mars],
    [Jupiter], [Saturne], [Uranus], [Neptune], [Lune],
  ),
  caption: [Textures planétaires 2K utilisées dans le projet],
)

#capture(
  "Système solaire dans Unity",
  "Vue de la scène Unity avec le soleil au centre, les planètes texturées en orbite, et le Starfield Skybox",
  "unity-02-solar.png",
)


== TP 2 — Application de Réalité Augmentée

Le second TP étend l'approche vers la réalité augmentée. Le principe consiste à détecter un élément physique (plan ou image cible), puis à ancrer dynamiquement un contenu virtuel enrichi par une logique d'IA.

Le choix entre AR Foundation et Vuforia introduit une problématique réaliste de sélection technologique selon contraintes de projet.

#info_box[
  *Fonctionnalités AR implémentées :*
  - Détection de plans horizontaux et verticaux
  - Détection d'images cibles (marqueurs visuels)
  - Positionnement et ancrage d'objets virtuels dans le monde réel
  - Intégration d'un module IA pour enrichir le contenu (classification, reconnaissance)
  - Interface utilisateur en overlay sur la vue caméra
]

Ce TP met en évidence qu'une application AR ne se limite pas à l'affichage 3D : la stabilité du tracking, la latence d'interaction et la robustesse du pipeline de détection sont déterminantes.

#capture(
  "Application AR en fonctionnement",
  "Capture depuis le téléphone ou l'émulateur montrant la détection AR et l'objet virtuel positionné",
  "unity-03-ar.png",
)


== Configuration VR — Oculus Quest 2

Le guide VR a servi de référence pour valider la chaîne complète PC–Unity–Quest 2. Chaque étape du pipeline (préparation, connexion, configuration XR, build Android, déploiement) est nécessaire à l'obtention d'une exécution fiable sur cible réelle.

=== Pipeline de Déploiement

#figure(
  block(width: 100%, fill: c-light-bg, stroke: 0.7pt + c-border, radius: 6pt, inset: 14pt)[
    #set par(first-line-indent: 0em)
    #set text(size: 9pt)
    #table(
      columns: (auto, 1fr),
      stroke: none,
      inset: (x: 8pt, y: 5pt),
      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[1]]
      ]],
      [*Activer le mode développeur* sur le Quest 2 via l'application Meta],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[2]]
      ]],
      [*Vérifier la connexion* avec `adb devices` (USB ou Wi-Fi)],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[3]]
      ]],
      [*Installer le package* `com.unity.xr.oculus` via le Package Manager],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[4]]
      ]],
      [*Activer XR Plugin Management* dans Project Settings],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[5]]
      ]],
      [*Ajouter un XR Origin* à la scène (remplace la caméra standard)],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[6]]
      ]],
      [*Configurer le Build* — Switch Platform → Android, Player Settings],

      [#block(fill: c-primary, radius: 12pt, width: 24pt, height: 24pt, inset: 0pt)[
        #align(center + horizon)[#text(fill: white, weight: "bold", size: 9pt)[7]]
      ]],
      [*Build & Deploy* — Générer l'APK et installer via ADB ou side-loading],
    )
  ],
  caption: [Pipeline de déploiement VR — Unity vers Oculus Quest 2],
)

Cette partie confirme que la VR est un sujet autant logiciel qu'infrastructurel : configuration Android, drivers, dépendances XR et qualité du build conditionnent directement le succès du déploiement.

#capture(
  "Configuration VR et déploiement",
  "Unity Editor montrant les réglages XR Plugin Management, Build Settings Android, et/ou sortie adb devices",
  "unity-04-vr.png",
)


== Bonnes Pratiques VR/AR

#warn_box[
  *Optimisations critiques pour Quest 2 :*
  + *Performance* — Viser 90 FPS minimum (72 FPS en mode économique)
  + *LOD (Level of Detail)* — Simplifier les géométries lointaines
  + *Batching* — Réduire les appels de rendu (_draw calls_)
  + *Mémoire* — Surveiller la RAM disponible (Quest 2 : 6 Go)
  + *Confort* — Éviter les mouvements brusques de caméra (cause de _motion sickness_)
]

#tip_box[
  *Architecture logicielle recommandée :*
  - *Manager Pattern* — Centraliser la logique de jeu dans des _managers_
  - *Event System* — Communication découplée entre composants
  - *Scriptable Objects* — Configurations externalisées et réutilisables
  - *Prefabs* — Modèles réutilisables de GameObjects
  - *Scene Management* — Organisation modulaire des scènes
]


== Bilan Unity / AR / VR

Ce bloc est le plus opérationnel du module. Il relie conception de scène, programmation interactive et contraintes de déploiement réel. Le résultat attendu dépasse l'exécution ponctuelle d'un TP : il constitue une base de prototype techniquement exploitable.

#tip_box[
  *Compétences acquises :*
  + Manipuler des objets 3D, des textures et un skybox dans Unity
  + Écrire des scripts C\# utiles et lisibles
  + Comprendre le cycle de vie des composants Unity
  + Préparer un projet pour l'AR (AR Foundation / Vuforia)
  + Configurer et déployer sur casque VR (Quest 2)
  + Appliquer les bonnes pratiques de performance VR
]


// ═══════════════════════════════════════════════════════════════
//  5. SYNTHÈSE ET COMPÉTENCES ACQUISES
// ═══════════════════════════════════════════════════════════════

= Synthèse et Compétences Acquises

Cette synthèse regroupe les acquis techniques et méthodologiques observés à l'issue des travaux réalisés sur les volets Git, UML et Unity.

== Compétences Techniques

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  info_box[
    *Versionnement et Collaboration*

    - Maîtrise de Git et workflows distribués
    - Gestion des branches et résolution de conflits
    - Pull Requests et code review
  ],
  info_box[
    *Modélisation et Conception*

    - Conception architecturale via UML
    - Diagrammes de classes, séquence, cas d'usage
    - Transition design → implémentation
  ],
  info_box[
    *Développement Unity, AR et VR*

    - Programmation C\# dans Unity
    - Gestion de la physique et des transformations
    - Déploiement sur Quest 2
  ],
)

== Compétences Transversales

- *Résolution de problèmes* par diagnostic progressif et validation étape par étape
- *Rédaction technique* orientée traçabilité (commandes, hypothèses, résultats)
- *Communication d'équipe* via conventions partagées (branches, revues, schémas)
- *Adaptabilité outillage* (passage de la modélisation au prototypage puis au déploiement)

== Défis Rencontrés et Solutions

#warn_box[
  *Défi 1 : Conflits Git complexes en équipe*

  _Solution :_ Utiliser `git rebase` pour maintenir un historique linéaire, ou `git merge --no-ff` pour tracer explicitement les fusions. Communiquer avant de modifier les mêmes fichiers.
]

#warn_box[
  *Défi 2 : Performance VR instable sur Quest 2*

  _Solution :_ Profiler avec Unity Profiler, appliquer les LOD, activer le batching statique et dynamique, et réduire la complexité des shaders.
]

#warn_box[
  *Défi 3 : Synchronisation entre modèles UML et code*

  _Solution :_ Utiliser des outils génératifs (PlantUML, StarUML) et maintenir la documentation à jour à chaque itération du code.
]


// ═══════════════════════════════════════════════════════════════
//  6. CONCLUSION GÉNÉRALE
// ═══════════════════════════════════════════════════════════════

= Conclusion Générale

Ce module a été enrichissant parce qu'il ne s'est pas contenté d'accumuler des notions isolées. *Git* a enseigné à travailler proprement et à collaborer efficacement. *UML* a appris à penser et à concevoir avant de coder. *Unity* a rendu le tout tangible en montrant comment une idée se transforme en maquette interactive.

Le principal apport du module réside dans la continuité méthodologique entre les trois volets : _versionner_, _modéliser_, puis _prototyper_. Cette continuité reproduit une logique de projet réelle, depuis la structuration du travail jusqu'à la validation d'un prototype.

#info_box[
  *L'intégration de ces trois domaines forme un professionnel capable de :*

  + Collaborer sur des projets complexes avec des workflows Git structurés
  + Concevoir des architectures solides grâce à la modélisation UML
  + Implémenter des solutions interactives et immersives avec Unity
  + Documenter et communiquer techniquement de manière claire
]

*Perspectives futures :*

- Renforcement des pratiques de qualité logicielle (tests, intégration continue, revues systématiques)
- Approfondissement des _design patterns_ et de l'architecture logicielle orientée composants
- Industrialisation de prototypes AR/VR (optimisation, ergonomie, instrumentation analytique)
- Consolidation des compétences de gouvernance de code (Git avancé, workflows d'équipe, pratiques Agile)

#v(1cm)

#align(center)[
  #block(
    fill: c-light-bg,
    stroke: 0.7pt + c-border,
    radius: 6pt,
    inset: 14pt,
    width: 80%,
  )[
    #text(size: 11pt, style: "italic", fill: c-muted)[
      « La technologie n'est que l'outil. L'apprentissage continu est la véritable compétence. »
    ]
  ]
]


// ═══════════════════════════════════════════════════════════════
//  7. ANNEXES
// ═══════════════════════════════════════════════════════════════

= Annexes


== Glossaire Technique

#figure(
  table(
    columns: (auto, 1fr),
    stroke: 0.5pt + c-border,
    inset: 8pt,
    fill: (_, y) => if y == 0 { c-primary } else if calc.rem(y, 2) == 0 { c-light-bg },
    table.header(
      [#text(fill: white, weight: "bold")[Terme]],
      [#text(fill: white, weight: "bold")[Définition]],
    ),
    [*Commit*], [Snapshot des modifications enregistré dans l'historique Git],
    [*Branch*], [Ligne de développement parallèle et indépendante],
    [*Merge*], [Fusion de deux branches en une seule],
    [*Pull Request*], [Proposition de fusion avec révision de code par les pairs],
    [*Rebase*], [Réécriture de l'historique pour un parcours linéaire],
    [*UML*], [Unified Modeling Language — standard de modélisation des systèmes],
    [*GameObject*], [Objet de base dans la hiérarchie de scène Unity],
    [*Component*], [Module de fonctionnalité attaché à un GameObject],
    [*Prefab*], [Modèle réutilisable de GameObject avec tous ses composants],
    [*Transform*], [Composant de position, rotation et échelle d'un objet Unity],
    [*VR*], [Virtual Reality — environnement entièrement numérique et immersif],
    [*AR*], [Augmented Reality — superposition d'éléments numériques au monde réel],
    [*XR Origin*], [Point de référence pour le tracking VR/AR dans Unity],
    [*LOD*], [Level of Detail — simplification progressive de la géométrie],
    [*Skybox*], [Texture panoramique enveloppant la scène pour simuler un ciel],
  ),
  caption: [Glossaire des termes techniques utilisés dans ce rapport],
)


== Ressources et Documentation

*Documentation officielle :*
- Git : #link("https://git-scm.com/doc")
- UML : #link("https://www.omg.org/spec/UML/")
- Unity : #link("https://docs.unity3d.com/")
- Meta XR SDK : #link("https://developer.oculus.com/documentation/unity/")

*Outils recommandés :*
- *Git GUI :* GitHub Desktop, GitKraken, SourceTree
- *Modélisation UML :* Lucidchart, PlantUML, StarUML, draw.io
- *Développement VR/AR :* Unity, Unreal Engine
- *IDE C\# :* Visual Studio, JetBrains Rider, Visual Studio Code

*Supports de cours consultés :*
- `cours/S1.introduction.pdf` — Introduction à Git
- `cours/S2.Branches.pdf` — Gestion des branches
- `cours/S3.TC.pdf` — Techniques de collaboration
- `tpuml.pdf` — Exercices UML
- `TP Unity.docx` — TP Système Solaire
- `TP 2_AR App.pdf` — TP Réalité Augmentée
- `Guide_VR_Oculus_Quest2_Unity6.pdf` — Guide VR complet


== Métriques de Projet

#figure(
  table(
    columns: (1fr, auto),
    stroke: 0.5pt + c-border,
    inset: 8pt,
    align: (left, center),
    fill: (_, y) => if y == 0 { c-primary } else if calc.rem(y, 2) == 0 { c-light-bg },
    table.header(
      [#text(fill: white, weight: "bold")[Métrique]],
      [#text(fill: white, weight: "bold")[Valeur]],
    ),
    [Captures Git documentées], [35 captures (scénarios de base + e-commerce)],
    [Stratégies de branches illustrées], [main / develop / feature / résolution de conflit],
    [Diagrammes UML inclus], [9 diagrammes (use case, classes, séquence, activité)],
    [Scripts C\# analysés], [2 scripts principaux (`PlanetOrbit.cs`, `MouseAimCamera.cs`)],
    [Textures planétaires 2K utilisées], [10],
    [Travaux Unity couverts], [TP1 simulation + TP système solaire + TP2 AR + préparation VR],
    [Nature des mesures], [Indicateurs basés sur les traces présentes dans le dossier],
  ),
  caption: [Métriques quantitatives du travail réalisé],
)


== Fichiers Clés du Projet

*Base de données :*
- `BikeStores Sample Database - create objects.sql` — Schéma de la base BikeStore
- `Creation_DW_BikeStoresDW.sql` — Création du Data Warehouse

*Scripts C\# :*
- `MouseAimCamera.cs` — Contrôle de caméra par la souris
- `PlanetOrbit.cs` — Rotation et orbite planétaire

*Assets Unity :*
- `my_db.unitypackage` — Package de composants réutilisables
- `TexturePlanetes/` — 10 textures planétaires 2K (Terre, Mars, Jupiter, etc.)

*Documentation :*
- `Guide_VR_Oculus_Quest2_Unity6.pdf` — Guide complet de configuration VR
- `TP Unity.docx` — Énoncé du TP Système Solaire
- `TP 2_AR App.pdf` — Énoncé du TP Réalité Augmentée
- `TP1_ENSABerrchid.docx` — Énoncé du TP1 Simulation Interactive


// ─────────────────────────────────────
//  PIED DE PAGE FINAL
// ─────────────────────────────────────

#v(2cm)

#line(length: 100%, stroke: 1pt + c-accent)

#v(0.5cm)

#align(center)[
  #set text(size: 9.5pt, style: "italic", fill: c-muted)
  *Rapport rédigé en Mai 2026* \
  Module : Ingénierie et Maquettes Numériques \
  Filière : Ingénierie des Systèmes d'Information et Big Data — Semestre 8 \
  ENSA Berrechid — Université Hassan 1#super[er]
]
