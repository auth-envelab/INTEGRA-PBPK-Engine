# Building and editing PBPK models

INTEGRA PBPK Engine 0.8.0 adds model construction and customization without changing the registered calibrated PFBS model (scientific revision 0.7.0). All calculations take place in the local R process.

## Choose a starting point

| Starting point | Function | What it contains |
|---|---|---|
| Calibrated PFBS | `pbpk_forward(chemical = "PFBS", ...)` and the other original operations | Qualified calibrated model, native solver and applicable joint posterior |
| Editable PFBS research variant | `pbpk_customize("PFBS")` | Fresh editable reference catalogue: 63 states, 67 algebraic outputs and 115 signed fluxes |
| Generic human template | `pbpk_create("NewChemical")` | Fresh adult physical anatomy (55 states and 69 processes per chemical); no chemical-specific kinetics or molecular weight until supplied |
| Expert template | `pbpk_create("NewChemical", template = "empty")` | No compartments or processes initially; user defines the entire structure |

Every creation call starts from its selected template. Editing returns a model object; it does not overwrite the registered PFBS model, automatically register a new chemical globally, or change future calls to `pbpk_create()` or `pbpk_customize()`. Assign the returned object after every edit.

`pbpk_models()` continues to list only the calibrated PFBS model. A custom model is an ordinary R object, used by `pbpk_simulate_custom()` and the custom analysis functions. Custom model creation does not perform calibration or establish predictive validity.

## 1. Start with the generic human model

```r
library(IntegraPBPKengine)
model <- pbpk_create("Compound", age_years = 50, sex = "Female")
pbpk_validate(model)
pbpk_equation_tables(model)
pbpk_custom_parameters(model)
```

Specify the molecular weight with `pbpk_set_molecular_weight()` and all required chemical inputs with `pbpk_set_parameters()`, using names and units in the returned parameter inventory. The generic circulation and physical compartments are prepared automatically. The generic topology does not import the calibrated PFBS partition, uptake, binding, or elimination values. Reference adult age/sex physiology is transferred from the engine's physical physiology API; alternatively the user may supply an appropriate physiology table in that schema. All molecular-weight, kinetic and partition inputs require independent justification. The template is not a universally calibrated human PBPK model.

The complete [generic human example](../examples/06_Generic_Human_Model.R) explicitly assigns synthetic teaching values, executes a simulation and checks the mass ledger. Replace its assumptions with your chemical's scientifically justified inputs.

## 2. Add and remove compartments and equations

```r
model <- pbpk_create("P", template = "empty", molecular_weight = 100)
model <- pbpk_add_compartment(model, "central", volume_L = 1, type = "blood")
model <- pbpk_add_compartment(model, "peripheral", volume_L = 2)
model <- pbpk_add_parameter(model, "k", 0.2, "1/h", "nonnegative")
model <- pbpk_add_flux(model, "transfer", from = "A__P__central",
                       to = "A__P__peripheral",
                       expression = "k * A__P__central")
model <- pbpk_set_initial(model, chemical = "P", compartment = "central",
                          amount = 10)
model <- pbpk_set_equation(model, "total_amount",
                           "A__P__central + A__P__peripheral",
                           type = "algebraic", unit = "umol")
result <- pbpk_simulate_custom(model, times = seq(0, 24, by = 0.5))
plot(result$trajectory$time, result$trajectory$A__P__central,
     type = "l", xlab = "Time (h)", ylab = "Amount (umol)")
```

The generic state identifier is `A__<chemical>__<compartment>`; for a finite-volume compartment the concentration identifier is `C__<chemical>__<compartment>`. Generic named amounts use umol, concentrations use umol/L, volumes use L, and process rates use umol/h. A valid chemical or compartment identifier starts with a letter, contains letters, digits or underscores, and does not contain a double underscore. Native PFBS identifiers and units remain distinct (usually ug or ug/h; `C_pls_ven` in ng/mL).

For generic models, derivatives are generated from the declared stoichiometry and fluxes; edit a flux expression or process topology, not a derivative directly. For editable PFBS, state, flux and algebraic expressions are constrained by the qualified catalogue and incidence identities. Expressions are restricted mathematical strings with known symbols, arithmetic and supported scalar mathematical operations, not general R code. The dimensional checker verifies declared dimensions and numerical unit scales; for example, a per-day kinetic constant must be explicitly converted to a per-hour rate when used with hours.

Use `pbpk_add_compartment()`, `pbpk_add_parameter()`, `pbpk_add_flux()` and `pbpk_set_equation()` to create or alter the structure. To remove an existing compartment, first remove/rewrite connected fluxes and dependent algebraic expressions, and verify that no initial chemical mass would be discarded. Use `pbpk_remove_flux()`, `pbpk_remove_algebraic()`, then `pbpk_remove_compartment()`. Save and load validated model objects with `pbpk_save()` and `pbpk_load()`. A saved custom model is not a new globally registered calibrated model.

The [complete compartment example](../examples/07_Build_And_Edit_Compartments.R) includes structural editing, off-grid dosing and persistence.

## 3. Model multiple interacting chemical species

`pbpk_add_chemical()` creates corresponding amount states in the generic model's compartments. On the full generic human template, `use_template = TRUE` also adds that species' predefined circulation, distribution and elimination processes; supply its own inputs. On expert templates, build the needed processes explicitly. Cross-species transformations are represented by `pbpk_add_reaction()`, with signed molar stoichiometry (negative reactants, positive products). A chemical may affect another chemical's flux by appearing in the rate expression.

Molecular-weight-weighted stoichiometry must balance; an explicit external mass term and justified reason are required when mass is incorporated or leaves through an untracked reactant/product. This is bookkeeping, not a substitute for reaction chemistry.

The [interacting chemical example](../examples/08_Interacting_Chemical_Species.R) builds a synthetic parent/product reaction, explicitly accounts for co-reactant mass, and adds a third species whose concentration modifies the transformation rate. Multi-species construction currently uses the generic framework (full or empty), not the single-species editable PFBS catalogue.

## 4. Customize the calibrated PFBS model

```r
pfbs <- pbpk_customize("PFBS")
pbpk_equation_tables(pfbs)
inputs <- pbpk_custom_parameters(pfbs)
k_sto <- inputs$value[match("k_sto", inputs$parameter)]
variant <- pbpk_customize("PFBS", parameters = c(k_sto = 1.1 * k_sto))
variant <- pbpk_add_parameter(variant, "custom_bile_factor", 0.5, "1")
variant <- pbpk_set_equation(variant, "F010",
                             "Bile_mass * custom_bile_factor", "flux")
```

Raw parameter changes are supplied via `pbpk_customize(parameters = ...)` so effective coordinates are recalculated. Direct effective overrides are an explicit expert option at construction; do not combine fixed effective overrides with raw-input variation in custom analyses. `pbpk_set_parameters()` on an existing PFBS variant directly updates only user-added parameters. For a different raw input baseline, create a fresh variant with the intended raw inputs and reapply structural edits. Custom analyses that vary raw inputs recalculate the effective table while preserving the variant's structural edits.

The [editable PFBS example](../examples/09_Customize_PFBS.R) compares the unmodified editable catalogue against the native reference and constructs a research-only compartment/flux variant. The reference model and its posterior remain unchanged.

## 5. Exposure events, validation and reproducibility

Use `pbpk_event(time, var, value, method, unit, type)` and `rbind()` to assemble schedules. A bolus uses `type = "amount"`; a continuous input uses `type = "rate"`. Rate replacement with zero stops a continuous input. Methods are add, replace and mult; multiplication uses dimensionless unit 1. Accepted amount units are umol, ng, ug, mg and g, optionally normalized per kg; rate units additionally require /h or /day. Body-weight normalization requires a valid body weight from the model or the explicit argument. Native PFBS continuous rate events target an input-rate state (e.g. m_oral), while generic continuous input targets the receiving amount state. Time is in hours. The output grid starts at zero and is strictly increasing, and events may occur between grid points. At grid-aligned event times outputs use the post-event convention.

`pbpk_validate()`, `pbpk_check_dimensions()` and `pbpk_check_physiology()` assess structural consistency, units and anatomy/circulation. `physiology_policy = "reference"` requires the reference anatomy/circulation where available. `"auto"` evaluates the reference structure and flags custom physiology, rejecting unbalanced declared generic perfusion. `"custom"` acknowledges expert responsibility for custom anatomy and does not waive dimensional or mass-balance gates. An empty template does not have qualified reference anatomy. Modified topology does not inherit physiological or scientific validation.

`pbpk_simulate_custom()` returns a list containing `trajectory`, applied `events`, `mass_balance` and `run_record`. Preserve the model definition, actual event table, time grid, solver settings, result and package version together. The run record and mass ledger provide numerical diagnostics; they do not prove biological plausibility, predictive validity or calibration.

## 6. Custom sensitivity, uncertainty and exposure reconstruction

```r
endpoint <- pbpk_custom_endpoint("A__P__central", statistic = "final")
bounds <- data.frame(parameter = "k", lower = 0.1, upper = 0.3)
local <- pbpk_custom_sensitivity(model, times = seq(0, 24, 1),
                                 endpoint = endpoint, bounds = bounds,
                                 method = "local")
```

Define endpoints on state or algebraic output identifiers. Available statistics are final, at_time (exact supplied grid time), maximum, time_of_maximum, and auc_grid (trapezoidal integral). Maxima, peak times and integrals depend on time-grid resolution. Combine endpoints with rbind and use unique IDs.

Local sensitivity returns derivatives in the input/output units and dimensionless elasticities. Morris evaluates normalized elementary effects over independent uniform parameter ranges. Sobol-Jansen estimates first-order and total-effect indices using independent uniform ranges; small designs can yield negative or greater-than-one estimates and no full-scale convergence is established. Use independently justified bounds and evaluate design convergence.

For custom uncertainty, specify exactly one of a joint numeric draw table (optionally with unique .draw_id) or finite independent uniform bounds. All specified rows and identities are retained; invalid rows cause a failure, not silent removal. These empirical quantiles are not calibrated credible or observation-predictive intervals unless independently established.

For custom reverse dosimetry, select one numerical endpoint (not time_of_maximum), a target in that endpoint's units, explicit event row indices, and a nonnegative scale bracket. The inverse solves a dimensionless multiplier on the selected dose/rate event values, not an automatic daily intake or a reconstruction of actual exposure history. The algorithm screens monotonicity on a finite grid and verifies the solution by an independent complete simulation; this is not proof of global uniqueness. To propagate user uncertainty, repeat the inversion with joint draws or explicit independent bounds via `pbpk_custom_reconstruct_uncertainty()`. No PFBS posterior is inherited by editable/custom models.

See the [complete custom analysis example](../examples/10_Custom_Analysis_And_Inverse.R) for local/Morris/Sobol sensitivity, joint and independent uncertainty, deterministic and ensemble inverse replay. All demonstration values and sample sizes are illustrative.