# Journal de modifications

## 14 novembre 2026
- Création du dépôt et de la structure des dossiers
- Rédaction du README de départ


## 28 novembre 2026
- Import des microdonnées Global Findex 2024 (7 pays) dans une base SQLite locale, non publiée : la redistribution est interdite
- Premiers résultats : % de Mobile Money par pays, sexe, milieu, éducation et tranche d'âge (pondérés)
- Publication du script SQL et des résultats agrégés dans analysis/
- Ajout du dictionnaire des variables dans docs/

## 29 novembre 2026
- Ré-export des 5 tableaux de résultats avec la virgule comme séparateur, pour un affichage en tableau sur GitHub
- Ajout des tableaux de résultats (pays, sexe) au README
- Régression logistique pondérée par pays (R) : sexe, milieu, éducation (2 niveaux), âge
- Publication du script R et des odds ratios (analysis/)

## 12 décembre 2026
- Ajout de la note de synthèse dans docs/
