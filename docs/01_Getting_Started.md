# Getting started

## Installation

The standalone distribution requires Windows x64 and R 4.2.3 through 4.6.x. The release gate uses one binary built under R 4.2.3 and six representative R patch versions; see QUALIFICATION.md for the final evidence. Other operating systems and future R release series are not qualified. An internet connection is required to download the package and missing ordinary CRAN dependencies, but not for scientific calculations.

Run the following single R command in a fresh R session:

```r
source("https://raw.githubusercontent.com/auth-envelab/INTEGRA-PBPK-Engine/v0.8.0-r1/install.R")
```

The installer downloads the single pinned GitHub Release binary, checks its byte count and SHA256, installs missing ordinary CRAN dependencies (`deSolve`, `jsonlite`, `png`, `tibble`), and installs the package into your personal R library. No GitHub account, token, GitHub CLI, Rtools, separate INTEGRA package or computational server is required.

After installation, start a fresh R session:

```r
library(IntegraPBPKengine)
packageVersion("IntegraPBPKengine")
pbpk_models()
```

This is a binary distribution; do not use `remotes::install_github()` (the repository is not an R source package). The versioned [release asset](https://github.com/auth-envelab/INTEGRA-PBPK-Engine/releases/tag/v0.8.0-r1) can also be downloaded and installed using `install.packages(..., repos = NULL, type = "win.binary")` after installing the dependencies.

The original 14 reference operations remain available. The 28 new functions require package 0.8.0. All model simulations execute locally, with no external computational service.

To run the bundled generic model example from an installed 0.8.0 package:

```r
example_file <- system.file("integra-guide", "examples",
                            "06_Generic_Human_Model.R",
                            package = "IntegraPBPKengine")
source(example_file)
```

## Explore the model

```r
reference <- pbpk_physiology(chemical = "PFBS")
individual <- pbpk_physiology(chemical = "PFBS", age = 50,
                              bw = 70, sex = "male")
chemistry <- pbpk_chemical_parameters(chemical = "PFBS")
pbpk_studies(chemical = "PFBS")
head(reference)
head(individual)
head(chemistry)
```

The parameter tables show raw and effective values, units, domains and input sources. The default with no demographic inputs is the calibrated reference, not the age-specific reference population.

## First deterministic simulation

```r
events <- data.frame(time = 0, var = "m_oral", value = 1,
                     method = "replace", unit = "ng/kg/day")
result <- pbpk_forward(chemical = "PFBS", events = events,
                       times = seq(0, 365 * 24, by = 24))
trajectory <- result$results$trajectories$deterministic
head(trajectory)
result$run_record
```

Time is in hours; 365 * 24 represents 365 days. The result is a hypothetical exposure simulation. Use ordinary R functions for inspection and plotting.

Continue with the [user guide](02_User_Guide.md).

For user-defined and editable PFBS models, continue with the [custom model guide](09_Custom_Model_Guide.md).
