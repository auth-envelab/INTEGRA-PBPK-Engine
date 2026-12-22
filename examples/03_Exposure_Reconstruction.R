# INTEGRA PFBS 0.7.0 - Synthetic HBM; no real individuals
library(IntegraPBPKengine)
chemical <- "PFBS"
hbm <- c(0.5, 0.8)
det <- pbpk_reconstruct(chemical = chemical, hbm = hbm,
                        method = "deterministic", exposure_days = 3652.5)
print(det[c("serum_ng_mL", "intake_ug_kg_day",
            "replayed_serum_ng_mL", "status")])
print(attr(det, "run_record"))
# Small illustrative designs, not uncertainty convergence claims.
for (method in c("bayesian_tk", "bayesian_tk_chemical",
                 "bayesian_tk_physiology")) {
    ans <- pbpk_reconstruct(chemical = chemical, hbm = hbm,
                            method = method, n = 3L, seed = 21L)
    print(ans[c("method", "serum_ng_mL", "intake_ug_kg_day", "status")])
}
individual <- data.frame(serum_ng_mL = 0.5, age_years = 50,
                         body_weight_kg = 70, sex = "male")
finite <- pbpk_reconstruct(chemical = chemical, hbm = individual,
                           method = "deterministic", exposure_days = 365)
print(finite[c("serum_ng_mL", "intake_ug_kg_day",
               "near_steady_state", "status")])
