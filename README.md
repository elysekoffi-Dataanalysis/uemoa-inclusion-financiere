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
Part des adultes avec un compte Mobile Money (pondérée) :
Sénégal 66,9 % ; Côte d'Ivoire 53,4 % ; Mali 48,4 % ; Togo 48,0 % ;
Bénin 44,9 % ; Burkina Faso 44,2 % ; Niger 5,7 %.

- Dans les 7 pays, la part est plus faible chez les femmes que chez les hommes
  (écart de 3,9 points au Niger à 26,3 points au Togo).
- Elle est plus élevée en milieu urbain dans 6 pays sur 7 (écart faible au Bénin,
  inversé au Niger).
- Elle augmente avec le niveau d'éducation dans les 7 pays, mais les effectifs du
  niveau supérieur sont très faibles dans plusieurs pays.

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
