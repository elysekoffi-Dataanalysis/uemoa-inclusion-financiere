# Régression logistique : compte Mobile Money en UEMOA (Global Findex 2024)
# Source : World Bank Microdata Library, réf. WLD_2024_FINDEX_v02_M
# Les microdonnées ne sont pas publiées ici : télécharger le fichier CSV
# sur https://microdata.worldbank.org/catalog/7860 et indiquer son chemin ci-dessous.

chemin <- "CHEMIN/VERS/findex_microdata_2025_labelled_update112425.csv"
findex <- read.csv(chemin)

pays <- c("BEN","BFA","CIV","MLI","NER","SEN","TGO")
d <- findex[findex$economycode %in% pays, ]

# Variables (codes vérifiés dans le dictionnaire Findex)
d$compte   <- d$account_mob                    # 1 = compte Mobile Money ; 0 = non / ne sait pas / refuse
d$femme    <- ifelse(d$female == 1, 1, 0)      # female : 1 = femme, 2 = homme
d$rural    <- ifelse(d$urbanicity == 1, 1, 0)  # urbanicity : 1 = rural, 2 = urbain
d$sec_plus <- ifelse(d$educ >= 2, 1, 0)        # educ : 1 = primaire ou moins ; 2 et 3 = secondaire ou plus
                                               # (éducation manquante : personne exclue du modèle)

# Un modèle logit par pays, pondéré par le poids de sondage wgt
res <- do.call(rbind, lapply(pays, function(p) {
  x <- d[d$economycode == p, ]
  m <- glm(compte ~ femme + rural + sec_plus + age,
           data = x, weights = wgt, family = quasibinomial())
  est <- coef(m)
  ci <- confint.default(m)   # intervalle de confiance approximatif (Wald)
  data.frame(pays = p, n = nobs(m),
    OR_femme = exp(est["femme"]), femme_bas = exp(ci["femme", 1]), femme_haut = exp(ci["femme", 2]),
    OR_rural = exp(est["rural"]), rural_bas = exp(ci["rural", 1]), rural_haut = exp(ci["rural", 2]))
}))
rownames(res) <- NULL
res[, -1] <- round(res[, -1], 2)
print(res)

write.csv(res, "06_regression_odds_ratios.csv", row.names = FALSE)
