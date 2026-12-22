# INTEGRA PBPK Engine

A standalone R library for physiologically based pharmacokinetic modeling. Version **0.8.0** adds editable and user-defined PBPK models. It retains the calibrated **INTEGRA PFBS model, version 0.7.0** (perfluorobutanesulfonic acid, CAS 375-73-5; native ABI 4) and all 14 original operations. The 28 additional model-building and analysis functions bring the public R API to 42 functions. All computations run locally in R.

## Release status and installation

Install the single Windows x64 binary from the version-pinned GitHub release:

```r
source("https://raw.githubusercontent.com/auth-envelab/INTEGRA-PBPK-Engine/v0.8.0-r1/install.R")
```

The package requires Windows x64 and R 4.2.3 through 4.6.x. The release gate covers representative patch versions 4.2.3, 4.3.3, 4.4.2, 4.5.3, 4.6.1 and 4.6.2; consult the release qualification record for achieved results. Other patches and platforms have not been independently qualified. The installer checks the exact release asset size and SHA256. This repository distributes a binary, not an R source package; do not use remotes::install_github().

## First use

With version 0.8.0 installed locally:

```r
library(IntegraPBPKengine)
packageVersion("IntegraPBPKengine")
pbpk_models()

# Calibrated reference: native model and calibrated parameterization.
events <- data.frame(time = 0, var = "m_oral", value = 1,
                     method = "replace", unit = "ng/kg/day")
fit <- pbpk_forward(chemical = "PFBS", events = events,
                    times = seq(0, 365 * 24, by = 24), method = "deterministic")

# New chemical: fresh generic human anatomy without inherited PFBS kinetics.
model <- pbpk_create("NewChemical")
pbpk_validate(model)
pbpk_custom_parameters(model)

# Editable PFBS research variant. This does not change the calibrated model.
variant <- pbpk_customize("PFBS")
pbpk_equation_tables(variant)
```

The first exposure is a hypothetical illustration, not a recommended or health-based intake. Inspect and independently justify all inputs of new models.

## Documentation and examples

- [Getting started](docs/01_Getting_Started.md)
- [Calibrated PFBS user guide](docs/02_User_Guide.md)
- [All 42 public functions](docs/03_Function_Reference.md)
- [INTEGRA PFBS scientific model](docs/04_PFBS_Model.md)
- [Reproducibility](docs/05_Reproducibility.md)
- [Troubleshooting](docs/06_Troubleshooting.md)
- [Release notes](docs/07_Release_Notes.md)
- [Local execution and data access](docs/08_Service_Access_and_Privacy.md)
- [Build and edit your own models](docs/09_Custom_Model_Guide.md)
- [Custom API reference and exact usage](docs/10_Custom_API_Reference.md)
- [Qualification](QUALIFICATION.md)

Ten [executable examples](examples/) cover calibrated PFBS exploration, forward/reverse dosimetry, sensitivity and archived results, generic human models, expert compartment construction, interacting chemicals, editable PFBS and custom analysis. The installed package also includes the guide and examples.

Software license: [MIT](LICENSE). The approved runtime joint posterior and 106 historical tables are retained; 18 restricted tables and original private computational source files are not distributed. Installed R functions and runtime data are inspectable. A compiled native kernel is not an open-source distribution of its original source. Scientific archival material retains applicable third-party rights.

Numerical qualification does not establish population predictive validation, full-scale prospective sensitivity/uncertainty convergence, scientific freeze or authorization for scientific production use. User-defined variants require their own scientific review, calibration and evaluation.
