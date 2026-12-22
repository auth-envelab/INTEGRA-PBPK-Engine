# INTEGRA PBPK model for PFBS

## Identity and structure

Perfluorobutanesulfonic acid (PFBS), CAS 375-73-5, is the sole registered chemical in calibrated model version 0.7.0 (unchanged in package 0.8.0). The parameter set is INTEGRA PFBS.

| Inventory | Count |
|---|---:|
| Raw model inputs | 167 |
| Effective solver parameters | 274 |
| Differential states | 63 |
| Algebraic outputs | 67 |
| Signed flux definitions | 115 |
| Joint calibrated kinetic coordinates | 8 |
| Production forward/inverse joint handoff draws | 10,000 |
| Complete cold posterior records used by prospective analysis | 268,800 |

The model represents systemic distribution, gastrointestinal absorption, renal elimination, biliary recirculation and fecal collection. The three serial fecal transit states model a 48-hour mean transit. Collected fecal mass is distinguished from upstream contents. Effective distribution capacities are distinct from physical interstitial geometry; parameter transformations maintain the intended partition geometry and mass balance.

The calibrated reference is 82 kg, age 67 years, male, hematocrit 0.467, GFR 113.7 mL/min. No demographic inputs means this exact reference. Adult age/sex reference physiology transfer (18-80 years) and explicit individual body weight scenarios have been numerically qualified. This does not establish predictive validation in a general population.

## Scientific evaluation

The calibration archive contains deterministic and joint Bayesian fit results from the human calibration study, including plasma, timed urine collections and fecal upper-bound constraints. Olsen is a baseline-conditioned longitudinal external evaluation. Xu is an independent occupational external evaluation. Neither is an alternative model calibration or selectable legacy parameter set.

The final model has passed staged numerical equivalence, mass-balance, posterior transfer, inverse replay, analysis estimator, archive integrity and graphical qualification checks. These are engineering and numerical qualification results, not proof of clinical or population-level validity.

## Scientific review status

The calibration gate is READY_FOR_MANUAL_SCIENTIFIC_CLOSURE. Numerical/statistical checks passed; the scientific freeze authorization remains false. Historical SA/UQ status is TARGETED_CLOSURE_COMPLETE_REVIEW_REMAINING_FLAGS; historical risk status is REVIEW_REQUIRED_MONTE_CARLO_PRECISION. The archive retains its original uncertainty and censoring semantics and review flags. Prospective analysis uses corrected physical anatomical normalization, while archived results are preserved unchanged. Full-scale prospective SA/UQ convergence has not been reassessed. Population predictive validation is not established. Production release is not authorized by these qualification records.

Inspect the returned provenance and table-specific acceptance flags before interpretation. The owner must independently authorize scientific freeze and deployment. The model is a research tool; these inputs and outputs do not establish personal medical advice.

## Editable PFBS variant

The optional pbpk_customize() interface constructs an editable research object from the reference catalogue. The calibrated reference remains the sole registered model. Editable variants are not automatically calibrated and cannot inherit the joint posterior or independent predictive validation.
