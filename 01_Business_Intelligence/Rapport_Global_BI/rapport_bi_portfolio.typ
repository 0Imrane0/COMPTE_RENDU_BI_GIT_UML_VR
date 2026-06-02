#import "../../03_Gabarits_et_Ressources/template.typ": portfolio_report, focus_box

#show: portfolio_report.with(
  title: "Business Intelligence & Data Analytics",
  subtitle: "Rapport de Synthèse — TDs et TPs",
  module: "Business Intelligence (ISIBD S8)",
  author: "HAJJI IMRANE"
)

= Introduction Stratégique

La **Business Intelligence (BI)** ne consiste pas seulement à maîtriser des outils comme Power BI ou SSIS, mais à développer une véritable capacité à extraire de la valeur à partir des données brutes. Ce rapport synthétise l'ensemble des compétences acquises, de la modélisation théorique lors des Travaux Dirigés (TDs) à la mise en œuvre pratique (TPs).

#focus_box(title: "Objectif du Portfolio")[
  Démontrer la maîtrise complète de la chaîne de valeur de la donnée :
  - **Modélisation** (Schéma en étoile, Flocon)
  - **Intégration** (ETL via SQL Server Integration Services)
  - **Restitution** (Dashboards interactifs via Power BI)
]

= Synthèse des Travaux Dirigés (TDs)

Les TDs ont permis de solidifier les bases théoriques de la modélisation décisionnelle.

== TD1 & TD2 : Conception d'Entrepôts de Données
Nous avons étudié les différentes architectures de *Data Warehouses* et *Data Marts*, en appliquant les concepts de tables de faits et de dimensions.

== TD3 & TD4 : Processus ETL et Qualité des Données
Étude approfondie des techniques d'extraction, de transformation et de chargement (ETL) pour garantir la qualité et l'intégrité de la donnée avant restitution.

= Étude de Cas Pratique (TPs)

Cette section illustre l'application concrète des concepts étudiés.

== Architecture ETL (SSIS)
Implémentation d'un flux de données robuste pour alimenter l'entrepôt :
- *Extraction* depuis diverses sources (fichiers plats, bases de données).
- *Transformation* (nettoyage, standardisation).
- *Chargement* dans un schéma en étoile optimisé pour la lecture.

== Visualisation Interactive (Power BI)
Création de tableaux de bord d'aide à la décision :
- Mise en évidence des indicateurs clés de performance (KPIs).
- Analyse multidimensionnelle (temps, géographie, catégories de produits).
- *Storytelling* de la donnée pour les parties prenantes.

= Conclusion

Ce module a permis de faire le pont entre la théorie décisionnelle et les solutions d'entreprise modernes. Les compétences développées constituent un socle solide pour tout projet orienté "Data".
