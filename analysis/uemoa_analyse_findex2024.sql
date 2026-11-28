-- 00a. Contrôle : nombre de personnes interrogées par pays

SELECT economycode, economy, COUNT(*) AS nb_personnes
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode, economy
ORDER BY economycode;

-- 00b. Contrôle : valeurs prises par account_mob (nombre de personnes par réponse)
SELECT
  account_mob AS code,
  CASE account_mob
    WHEN 1 THEN 'Oui : a un compte Mobile Money'
    WHEN 0 THEN 'Non / ne sait pas / refuse de répondre'
  END AS signification,
  COUNT(*) AS nb_personnes
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY account_mob
ORDER BY account_mob;


-- 01. % d'adultes avec un compte Mobile Money, par pays (pondéré)
SELECT
  economycode,
  COUNT(*) AS n,
  SUM(CASE WHEN account_mob = 1 THEN 1 ELSE 0 END) AS n_avec_compte,
  SUM(CASE WHEN account_mob = 0 THEN 1 ELSE 0 END) AS n_sans_compte,
  ROUND(100.0 * AVG(account_mob), 1) AS pct_non_pondere,
  ROUND(100.0 * SUM(CASE WHEN account_mob = 1 THEN wgt ELSE 0 END) / SUM(wgt), 1) AS pct_pondere
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode
ORDER BY pct_pondere DESC;




-- 02. Idem, par sexe (female : 1 = femme, 2 = homme)
SELECT
  economycode,
  CASE female WHEN 1 THEN 'Femme' WHEN 2 THEN 'Homme' END AS sexe,
  COUNT(*) AS n,
  SUM(CASE WHEN account_mob = 1 THEN 1 ELSE 0 END) AS n_avec_compte,
  SUM(CASE WHEN account_mob = 0 THEN 1 ELSE 0 END) AS n_sans_compte,
  ROUND(100.0 * SUM(CASE WHEN account_mob = 1 THEN wgt ELSE 0 END) / SUM(wgt), 1) AS pct_pondere
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode, female
ORDER BY economycode, female;



-- 03. Idem, par milieu (urbanicity : 1 = rural, 2 = urbain)
SELECT
  economycode,
  CASE urbanicity WHEN 1 THEN 'Rural' WHEN 2 THEN 'Urbain' ELSE 'Manquant' END AS milieu,
  COUNT(*) AS n,
  SUM(CASE WHEN account_mob = 1 THEN 1 ELSE 0 END) AS n_avec_compte,
  SUM(CASE WHEN account_mob = 0 THEN 1 ELSE 0 END) AS n_sans_compte,
  ROUND(100.0 * SUM(CASE WHEN account_mob = 1 THEN wgt ELSE 0 END) / SUM(wgt), 1) AS pct_pondere
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode, urbanicity
ORDER BY economycode, urbanicity;



-- 04. Idem, par niveau d'éducation (educ : 1 = primaire ou moins, 2 = secondaire, 3 = supérieur)
SELECT
  economycode,
  CASE educ WHEN 1 THEN '1-Primaire ou moins' WHEN 2 THEN '2-Secondaire' WHEN 3 THEN '3-Supérieur' ELSE 'Manquant' END AS niveau,
  COUNT(*) AS n,
  SUM(CASE WHEN account_mob = 1 THEN 1 ELSE 0 END) AS n_avec_compte,
  SUM(CASE WHEN account_mob = 0 THEN 1 ELSE 0 END) AS n_sans_compte,
  ROUND(100.0 * SUM(CASE WHEN account_mob = 1 THEN wgt ELSE 0 END) / SUM(wgt), 1) AS pct_pondere
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode, educ
ORDER BY economycode, educ



-- 05. % d'adultes (15 ans et +) avec un compte Mobile Money, par tranche d'âge (pondéré)
SELECT
  economycode,
  CASE
    WHEN age BETWEEN 15 AND 17 THEN '1-15 à 17 ans'
    WHEN age BETWEEN 18 AND 24 THEN '2-18 à 24 ans'
    WHEN age BETWEEN 25 AND 34 THEN '3-25 à 34 ans'
    WHEN age BETWEEN 35 AND 44 THEN '4-35 à 44 ans'
    WHEN age BETWEEN 45 AND 54 THEN '5-45 à 54 ans'
    WHEN age >= 55 THEN '6-55 ans et plus'
    ELSE 'Manquant'
  END AS tranche_age,
  COUNT(*) AS n,
  SUM(CASE WHEN account_mob = 1 THEN 1 ELSE 0 END) AS n_avec_compte,
  SUM(CASE WHEN account_mob = 0 THEN 1 ELSE 0 END) AS n_sans_compte,
  ROUND(100.0 * SUM(CASE WHEN account_mob = 1 THEN wgt ELSE 0 END) / SUM(wgt), 1) AS pct_pondere,
  CASE WHEN COUNT(*) >= 50 THEN 'ok' ELSE 'effectif faible' END AS fiabilite
FROM findex_microdata
WHERE economycode IN ('BEN','BFA','CIV','MLI','NER','SEN','TGO')
GROUP BY economycode, tranche_age
ORDER BY economycode, tranche_age;
