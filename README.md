# Inclusion financière et Mobile Money en UEMOA (Global Findex 2024)

## Question de recherche
Qui a un compte Mobile Money dans les pays de l'UEMOA, et qui en est exclu
(selon le sexe, le milieu de résidence, l'éducation et l'âge) ?

## Données
- Source : Global Findex 2025 (données collectées en 2024), microdonnées, Banque mondiale
- Population : adultes de 15 ans et plus, environ 1 000 personnes interrogées par pays
- Pays : Bénin, Burkina Faso, Côte d'Ivoire, Mali, Niger, Sénégal, Togo
  (la Guinée-Bissau n'est pas dans le fichier 2024)
- Les microdonnées ne sont pas publiées ici (les conditions d'utilisation interdisent
  leur redistribution). Elles sont téléchargeables sur
  https://microdata.worldbank.org/catalog/7860
- Citation : Development Research Group, Finance and Private Sector Development Unit
  (World Bank). World - The Global Findex Database 2025: Connectivity and Financial
  Inclusion in the Digital Economy (FINDEX 2025). Ref: WLD_2024_FINDEX_v02_M.
  Téléchargé sur microdata.worldbank.org le 22 novembre 2026.

## Méthode
- SQL (DBeaver, SQLite)
- Pourcentages pondérés par le poids de sondage (wgt), calculés pays par pays
- Les groupes de moins de 50 personnes ne sont pas commentés
- Signification des colonnes : voir docs/dictionnaire_variables.md

## Premiers résultats (descriptifs)

### Par pays

| Pays | Personnes interrogées | Avec compte | Sans compte | % avec compte Mobile Money (pondéré) |
|---|---|---|---|---|
| Sénégal | 1 000 | 726 | 274 | 66,9 |
| Côte d'Ivoire | 1 000 | 605 | 395 | 53,4 |
| Mali | 1 002 | 566 | 436 | 48,4 |
| Togo | 1 000 | 560 | 440 | 48,0 |
| Bénin | 1 000 | 519 | 481 | 44,9 |
| Burkina Faso | 1 000 | 466 | 534 | 44,2 |
| Niger | 1 000 | 94 | 906 | 5,7 |

### Par sexe (% pondéré)

| Pays | Femmes | Hommes | Écart (points) |
|---|---|---|---|
| Togo | 35,1 | 61,4 | 26,3 |
| Mali | 40,7 | 56,3 | 15,6 |
| Burkina Faso | 38,0 | 51,1 | 13,1 |
| Bénin | 40,1 | 50,3 | 10,2 |
| Côte d'Ivoire | 48,9 | 57,7 | 8,8 |
| Sénégal | 62,7 | 71,5 | 8,8 |
| Niger | 3,8 | 7,7 | 3,9 |

Détail complet (milieu, éducation, âge) : voir le dossier analysis/.
## Limites
- Résultats descriptifs : ils ne montrent pas de relation de cause à effet.
- Environ 1 000 personnes par pays : les écarts de quelques points ne sont pas fiables.
- Une seule année (2024) : pas d'évolution dans le temps.
- La réponse « non » regroupe aussi « ne sait pas » et « refuse de répondre ».

## Structure du dépôt
- data/raw : références des données brutes (fichiers non publiés)
- data/clean : réservé
- analysis : script SQL et tableaux de résultats
- dashboard : réservé
- docs : dictionnaire des variables, journal de modifications

## Statut
Analyse descriptive terminée ; régression logistique à venir.
