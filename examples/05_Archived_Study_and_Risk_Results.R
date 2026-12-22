# INTEGRA PFBS 0.7.0 - Archived scientific results
library(IntegraPBPKengine)
chemical <- "PFBS"
studies <- pbpk_study_results(chemical = chemical)
print(studies$manifest)
print(studies$provenance)
plot(studies, chemical = chemical, study = "calibration")
for (study in c("Olsen", "Xu")) {
    for (matrix in c("serum", "urine")) {
        plot(studies, chemical = chemical, study = study, matrix = matrix)
    }
}
risk <- pbpk_risk_results(chemical = chemical)
print(risk$manifest)
print(risk$provenance)
plot(risk, chemical = chemical, type = "intake", percentile = "P95")
plot(risk, chemical = chemical, type = "rcr", percentile = "P95")
# Historical risk outputs retain their scientific review flags.
print(risk$characterization$manuscript_rcr_summary)
