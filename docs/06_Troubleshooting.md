# Troubleshooting

| Problem | Resolution |
|---|---|
| Unsupported R or platform | Use Windows x64 with R 4.2.3 through 4.6.x. See the release qualification record for the exact tested patch versions. |
| Download or SHA256 mismatch | Stop; retry the pinned installer from the documented release. Do not bypass integrity verification. |
| Missing dependency | Install the ordinary CRAN dependency for your R version. If a compatible binary for a historical R release is unavailable, install the dependency using a compatible CRAN archive or use a newer qualified R release. |
| Package already loaded | Restart R before installing or updating the binary. |
| `remotes::install_github()` fails | This is a binary distribution. Follow the single R command in Getting Started. |
| Unsupported chemical | `pbpk_models()` lists the available model; only PFBS is calibrated and registered. Use pbpk_create() for new user-defined chemicals. |
| Invalid scenario, events or analysis inputs | Use the function reference and documented examples. Preserve the model's declared units and settings. |
| Archived table unavailable | Not every historical table is distributed; the API does not rerun or recover restricted historical results. |

No GitHub authentication or external server is required to run the installed model. Report problems with R version, package version, chemical, function, reproducible non-sensitive inputs and the run record. Do not share personal biomonitoring data or private research files in issue reports.

| Custom model issue | Resolution |
|---|---|
| Generic chemistry is incomplete | Inspect pbpk_validate() and pbpk_custom_parameters(); supply molecular weight and every required kinetic/partition value. |
| Invalid dimension | Use the declared units, native state identifiers and explicit rate conversions. |
| Compartment removal fails | Remove or rewrite connected processes and algebraic dependencies first; do not discard initial mass. |
| Custom anatomy is flagged | Review pbpk_check_physiology(); reference policy requires reference anatomy and circulation. Custom policy is not certification. |
| Custom inverse fails | Check target units, event rows, bracket, finite-grid monotonicity and independent replay. Do not force a result. |
| Custom posterior unavailable | Provide justified joint draws or independent bounds; the calibrated PFBS posterior is not reused. |
