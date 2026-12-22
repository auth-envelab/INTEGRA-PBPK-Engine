# INTEGRA PFBS 0.7.0 - Model exploration
# Requires the matching standalone local R packages.
library(IntegraPBPKengine)
chemical <- "PFBS"
print(pbpk_models())
print(pbpk_studies(chemical = chemical))
reference <- pbpk_physiology(chemical = chemical)
individual <- pbpk_physiology(chemical = chemical, age = 50,
                              bw = 70, sex = "male")
chemistry <- pbpk_chemical_parameters(chemical = chemical)
print(head(reference))
print(head(individual))
print(head(chemistry))
catalogue <- pbpk_equations(chemical = chemical, format = "tables")
print(names(catalogue))
pdf_path <- pbpk_equations(chemical = chemical,
                          file = tempfile(fileext = ".pdf"))
diagram <- pbpk_mermaid(chemical = chemical, detail = "organs",
                        plot = FALSE)
print(pdf_path)
cat(substr(diagram, 1L, 500L), "\n")