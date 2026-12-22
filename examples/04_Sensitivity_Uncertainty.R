# INTEGRA PFBS 0.7.0 - Archived results and prospective analyses
library(IntegraPBPKengine)
chemical <- "PFBS"
archive <- pbpk_sensitivity_uncertainty(chemical = chemical)
print(archive$manifest)
print(archive$provenance)
for (kind in c("local", "morris", "sobol", "posterior", "variance")) {
    plot(archive, chemical = chemical, type = kind,
         scenario = "chronic_bw", endpoint = "serum_ng_ml")
}
# Local prospective sensitivity.
local <- pbpk_sensitivity(chemical = chemical, method = "local",
                          scenario = "chronic_bw")
print(head(local))
# More expensive optional preview. Small designs are not converged analyses.
run_preview <- FALSE
if (run_preview) {
    morris <- pbpk_sensitivity(chemical = chemical, method = "morris",
                               scenario = "chronic_bw", n = 2L)
    sobol <- pbpk_sensitivity(chemical = chemical, method = "sobol",
                              scenario = "chronic_bw", n = 8L)
    posterior <- pbpk_uncertainty(chemical = chemical, method = "posterior",
                                  scenario = "chronic_bw", n = 8L)
    crossed <- pbpk_uncertainty(chemical = chemical, method = "crossed",
                                scenario = "chronic_bw", n = 8L, n_phys = 16L)
    print(head(morris))
    print(head(sobol))
    print(posterior$summary)
    print(crossed$variance)
}
