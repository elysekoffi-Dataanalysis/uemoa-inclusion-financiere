# Inclusion financière et Mobile Money en UEMOA : note de synthèse

12 décembre 2026 · Oussou Koffi Elysé

## Contexte et question

Dans six des sept pays étudiés, entre 44 % et 67 % des adultes ont un compte Mobile Money ; au Niger, ils ne sont que 5,7 %. Dans chaque pays, les femmes en ont moins que les hommes.

Cette note décrit qui a un compte Mobile Money en UEMOA et qui n'en a pas, selon le sexe, le milieu de résidence, l'éducation et l'âge. Elle teste ensuite si l'écart entre femmes et hommes persiste à profil comparable.

**Question : qui a un compte Mobile Money dans l'UEMOA, et qui en est exclu ?**

## Données

L'analyse repose sur les microdonnées du Global Findex 2025 (enquête réalisée en 2024), soit 7 002 adultes de 15 ans et plus dans sept pays.

- **Source** : Banque mondiale, Global Findex 2025, référence WLD\_2024\_FINDEX\_v02\_M, téléchargé le 22 novembre 2026 sur microdata.worldbank.org.
- **Pays** : Bénin, Burkina Faso, Côte d'Ivoire, Mali, Niger, Sénégal, Togo, soit environ 1 000 personnes interrogées par pays (1 002 au Mali). La Guinée-Bissau n'est pas dans le fichier 2024.
- **Échantillon** : enquête auprès de ménages, représentative des adultes de chaque pays une fois les poids de sondage appliqués.
- **Variable étudiée** : avoir un compte Mobile Money (1 = oui ; 0 = non, ne sait pas ou refuse de répondre).
- **Redistribution** : les conditions d'utilisation interdisent de publier les microdonnées. Seuls le code et les tableaux de résultats agrégés sont publiés.

## Méthode

Les résultats combinent des pourcentages pondérés par pays et une régression logistique, toujours calculés pays par pays.

1. **Pourcentages pondérés.** Chaque personne compte selon son poids de sondage (`wgt`). Les groupes de moins de 50 personnes ne sont pas commentés.
2. **Comparaisons descriptives** selon le sexe, le milieu (rural ou urbain), le niveau d'éducation et la tranche d'âge.
3. **Régression logistique pondérée**, un modèle par pays, avec quatre variables : sexe, milieu, éducation (secondaire ou plus contre primaire ou moins) et âge. Les résultats sont donnés en odds ratios (OR) avec un intervalle de confiance à 95 %. Un OR inférieur à 1 signifie des chances plus faibles que le groupe de référence (homme, citadin).
4. **Probabilités estimées** d'avoir un compte pour une femme et pour un homme de même milieu, même éducation et même âge.

Outils : SQL (DBeaver, SQLite) et R. Le code et les tableaux sont sur GitHub : github.com/elysekoffi-Dataanalysis/uemoa-inclusion-financiere.

## Résultats

L'écart entre femmes et hommes est le résultat le plus solide : il existe dans les sept pays et persiste à profil comparable.

### Pourcentages observés (pondérés)

| Pays | Avec compte Mobile Money (%) | Femmes (%) | Hommes (%) | Rural (%) | Urbain (%) |
| --- | --- | --- | --- | --- | --- |
| Sénégal | 66,9 | 62,7 | 71,5 | 61,8 | 72,5 |
| Côte d'Ivoire | 53,4 | 48,9 | 57,7 | 47,5 | 64,9 |
| Mali | 48,4 | 40,7 | 56,3 | 45,2 | 58,2 |
| Togo | 48,0 | 35,1 | 61,4 | 46,2 | 51,2 |
| Bénin | 44,9 | 40,1 | 50,3 | 44,3 | 46,1 |
| Burkina Faso | 44,2 | 38,0 | 51,1 | 39,9 | 60,1 |
| Niger | 5,7 | 3,8 | 7,7 | 5,9 | 4,4 |

### À profil comparable (régression logistique par pays)

| Pays | Femme vs homme : OR (IC 95 %) | Rural vs urbain : OR (IC 95 %) | Femmes (%) | Hommes (%) | Écart (points) |
| --- | --- | --- | --- | --- | --- |
| Sénégal | 0,70 (0,53 – 0,92) | 0,69 (0,52 – 0,91) | 63,4 | 71,1 | 7,7 |
| Côte d'Ivoire | 0,73 (0,56 – 0,95) | 0,57 (0,43 – 0,77) | 49,6 | 56,9 | 7,3 |
| Mali | 0,61 (0,47 – 0,79) | 1,14 (0,79 – 1,66) | 42,9 | 54,5 | 11,6 |
| Togo | 0,40 (0,30 – 0,52) | 0,90 (0,68 – 1,19) | 37,4 | 58,9 | 21,5 |
| Bénin | 0,71 (0,55 – 0,92) | 1,08 (0,81 – 1,44) | 41,0 | 49,3 | 8,3 |
| Burkina Faso | 0,58 (0,45 – 0,76) | 0,51 (0,37 – 0,72) | 38,4 | 50,7 | 12,3 |
| Niger | 0,49 (0,28 – 0,87) | 1,89 (0,81 – 4,38) | 3,9 | 7,5 | 3,6 |

Les colonnes Femmes, Hommes et Écart donnent la probabilité estimée d'avoir un compte pour des personnes de même milieu, même niveau d'éducation et même âge.

### Ce que montrent les tableaux

- **Sexe.** Avant contrôle, l'écart entre hommes et femmes va de 3,9 points (Niger) à 26,3 points (Togo). À profil comparable, il reste de 3,6 à 21,5 points, et l'intervalle de l'OR exclut 1 dans les sept pays. Le Togo garde le plus grand écart.
- **Milieu.** L'écart brut entre villes et campagnes est fort au Burkina Faso (20,2 points), en Côte d'Ivoire (17,4) et au Mali (13,0). À éducation et âge comparables, l'association négative du milieu rural subsiste au Burkina Faso, en Côte d'Ivoire et au Sénégal. Elle disparaît au Bénin, au Mali et au Togo, et reste non concluante au Niger.
- **Éducation.** La part de personnes avec un compte augmente avec le niveau d'éducation dans les sept pays. Les effectifs du niveau supérieur sont trop faibles pour être commentés dans plusieurs pays (1 personne au Niger, 9 au Burkina Faso, 25 en Côte d'Ivoire) : l'éducation est donc regroupée en deux niveaux dans la régression.
- **Niger.** Seules 94 personnes sur 1 000 ont un compte : les écarts y sont très incertains.

## Limites

Ces résultats décrivent des associations observées en 2024 ; ils ne démontrent pas de relation de cause à effet.

- **Un seul passage d'enquête, environ 1 000 personnes par pays.** Des écarts de quelques points ne sont pas fiables, et les groupes de moins de 50 personnes ne sont pas commentés. Aucune évolution dans le temps n'est mesurée.
- **Intervalles de confiance approximatifs.** Le fichier ne contient pas les informations de grappes d'échantillonnage : les intervalles sont probablement un peu trop étroits. Les résultats limites (borne haute proche de 0,92 à 0,95 au Bénin, au Sénégal et en Côte d'Ivoire) sont à présenter avec prudence.
- **« Pas de compte » n'est pas forcément de l'exclusion.** La modalité 0 regroupe les réponses « non », « ne sait pas » et « refuse de répondre », et une personne peut ne pas vouloir de compte.
- **Variables absentes du modèle.** Le revenu, la possession d'un téléphone et le nom auquel la carte SIM est enregistrée ne sont pas pris en compte.
- **Choix de modélisation.** L'éducation est regroupée en deux niveaux, et l'âge est traité comme une tendance régulière, ce qui ne permet pas de décrire une évolution irrégulière selon l'âge.
- **Couverture.** La Guinée-Bissau est absente du fichier 2024, et le Niger compte très peu de personnes avec un compte.

## Pistes et prolongements

Cette étude montre où se situe l'écart, pas pourquoi il existe. Plusieurs prolongements sont possibles avec les mêmes données.

- **Étudier les raisons déclarées.** Findex contient des questions sur les raisons de ne pas avoir de compte Mobile Money (distance, coût, documents, manque d'argent, sécurité), sur l'enregistrement de la carte SIM à son nom et sur la possession d'une pièce d'identité.
- **Enrichir le modèle** avec le revenu et la possession d'un téléphone.
- **Mesurer l'évolution** en reprenant les vagues précédentes (2014, 2017, 2021), dont l'accès aux microdonnées reste à vérifier.
- **Hypothèses de politique publique à tester**, sans que cette note les établisse : lever les obstacles propres aux femmes (documents d'identité, accès à un téléphone, réseau d'agents) et réduire les écarts entre villes et campagnes là où ils persistent (Burkina Faso, Côte d'Ivoire, Sénégal).
