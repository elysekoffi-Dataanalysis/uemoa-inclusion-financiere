# Dictionnaire des variables

Source : Global Findex 2025 (données 2024), World Bank Microdata Library,
réf. WLD_2024_FINDEX_v02_M. Population : adultes de 15 ans et plus.

## Variables de la base Findex utilisées

| Variable | Signification | Codes |
|---|---|---|
| economycode | Pays (code ISO) | BEN, BFA, CIV, MLI, NER, SEN, TGO |
| account_mob | A un compte Mobile Money | 1 = oui ; 0 = non / ne sait pas / refuse |
| female | Sexe du répondant | 1 = femme ; 2 = homme |
| urbanicity | Milieu de résidence | 1 = rural ; 2 = urbain |
| educ | Niveau d'éducation | 1 = primaire ou moins ; 2 = secondaire ; 3 = supérieur ou plus |
| age | Âge du répondant | en années (15 et plus) |
| wgt | Poids de sondage | valeur numérique, utilisée pour les pourcentages pondérés |

## Colonnes des fichiers de résultats (dossier analysis)

| Colonne | Signification |
|---|---|
| economycode | Pays (code ISO) |
| n | Nombre de personnes interrogées dans le groupe (non pondéré) |
| n_avec_compte | Personnes du groupe avec un compte Mobile Money |
| n_sans_compte | Personnes du groupe sans compte, ou qui ne savent pas ou refusent de répondre |
| pct_non_pondere | % avec un compte Mobile Money, sans pondération (présent dans le fichier 01 seulement) |
| pct_pondere | % avec un compte Mobile Money, pondéré par wgt : valeur à retenir |
| sexe, milieu, niveau, tranche_age | Groupe étudié dans les fichiers 02 à 05 |
| fiabilite | Fichier 05 : "effectif faible" si le groupe compte moins de 50 personnes. "ok" ne garantit pas la précision |
## Colonnes du fichier 06_regression_odds_ratios.csv
| Colonne | Signification |
|---|---|
| pays | Pays (code ISO) |
| n | Personnes utilisées dans le modèle (éducation renseignée) |
| OR_femme, femme_bas, femme_haut | Odds ratio des femmes par rapport aux hommes, et bornes de l'intervalle à 95 % |
| OR_rural, rural_bas, rural_haut | Odds ratio du milieu rural par rapport au milieu urbain, et bornes de l'intervalle à 95 % |

## Notes
- Les pourcentages sont pondérés, pays par pays.
- Environ 1 000 personnes par pays : on ne commente pas les groupes de moins de 50 personnes.
- Résultats descriptifs : ils ne démontrent pas de relation de cause à effet.
