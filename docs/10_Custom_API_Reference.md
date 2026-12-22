# Custom model function reference

The 28 custom functions operate on returned model objects. Use `?pbpk_create` or `help("pbpk_custom_reconstruct")` for exact arguments and return fields from the installed package.

| Function | Purpose |
|---|---|
| pbpk_create | Create fresh generic-human or empty model |
| pbpk_customize | Create fresh editable PFBS variant |
| pbpk_add_chemical | Add species to generic model |
| pbpk_set_molecular_weight | Set generic species molecular weight |
| pbpk_add_compartment | Add compartment, including states for defined generic species |
| pbpk_remove_compartment | Remove disconnected compartment subject to mass/structure checks |
| pbpk_add_parameter | Declare a new parameter, value, units and applicable domain |
| pbpk_set_parameters | Set named generic or added PFBS parameter values |
| pbpk_set_initial | Set native-unit initial amount in an existing state |
| pbpk_add_flux | Add process transfer or boundary rate |
| pbpk_remove_flux | Remove a flux, subject to referenced equations |
| pbpk_add_reaction | Add generic interspecies stoichiometric transformation |
| pbpk_set_equation | Edit process/state/algebraic expression subject to architecture |
| pbpk_remove_algebraic | Remove an algebraic output |
| pbpk_equation_tables | Inspect states, processes, parameters and model tables |
| pbpk_validate | Structural, dimensional, readiness and physical checks |
| pbpk_check_dimensions | Unit-scale consistency audit |
| pbpk_check_physiology | Reference/custom anatomy and circulation audit |
| pbpk_event | Construct unit-labelled exposure-event table |
| pbpk_simulate_custom | Simulate model with mass ledger and run record |
| pbpk_save | Save validated model definition as RDS |
| pbpk_load | Read and validate a trusted model definition |
| pbpk_custom_parameters | Inspect adjustable inputs and their domains |
| pbpk_custom_endpoint | Define output endpoint with statistic and unique ID |
| pbpk_custom_sensitivity | Local, Morris or Sobol-Jansen analysis on user bounds |
| pbpk_custom_uncertainty | Ensemble simulation using user joint draws or independent bounds |
| pbpk_custom_reconstruct | Recover dimensionless scale on selected events |
| pbpk_custom_reconstruct_uncertainty | Propagate user uncertainty through repeated inverse solutions |

See the [custom model guide](09_Custom_Model_Guide.md) and [examples](../examples/) for reproducible workflows. Custom analysis does not confer calibrated or predictive validation.

## pbpk_add_chemical

```r
pbpk_add_chemical(model, chemical, molecular_weight = NA_real_, use_template = TRUE) 
```

Add a named species with independent molecular weight and states in the generic model compartments.

With use_template enabled on the generic human model, species-specific predefined processes and required parameter inputs are also added. The single-species PFBS catalogue does not support this operation.

Returns: 
The updated generic model.

## pbpk_add_compartment

```r
pbpk_add_compartment(model, compartment, volume_L = NA_real_, type = "tissue", organ = compartment) 
```

Declare a physical compartment or amount-only depot or collector.

Generic compartments create an amount state for every defined chemical. A finite-volume PFBS custom compartment adds m_<compartment>, a volume input V_<compartment> and C_<compartment> algebraic output. Adding a compartment does not automatically connect it to circulation.

Returns: 
The updated model.

## pbpk_add_flux

```r
pbpk_add_flux(model, flux, from = NULL, to = NULL, expression = NULL, kind = "first_order", 
    parameter = NULL, partition = NULL, km = NULL, reversible = FALSE) 
```

Add a rate expression or supported typed generic process between existing states or across a model boundary.

Generic transfer between different species requires a reaction. For explicit generic expressions the rate is in umol/h; PFBS fluxes follow native ug/h conventions. Expression paths and unit consistency are validated before simulation. Typed exchange is reversible; explicit generic expressions may declare reversibility.

Returns: 
The updated model.

## pbpk_add_parameter

```r
pbpk_add_parameter(model, parameter, value = NA_real_, unit, domain = c("finite", 
    "nonnegative", "positive")) 
```

Add a named value with an explicit unit.

Generic input domains are finite, nonnegative or positive. NA may designate a required generic input. For PFBS, added parameters are separate from the canonical effective table and must be finite.

Returns: 
The updated model.

## pbpk_add_reaction

```r
pbpk_add_reaction(model, reaction, stoichiometry, driver = NULL, parameter = NULL, 
    expression = NULL, external_mass_ug_per_umol = 0, reason = "") 
```

Declare signed molar stoichiometry and a reaction-rate expression or first-order typed rate.

Negative coefficients consume species and positive coefficients produce them. Molecular-weight-weighted stoichiometry must balance against any explicit external mass exchange; nonzero exchange needs a reason. Not supported for the single-species editable PFBS catalogue.

Returns: 
The updated generic model.

## pbpk_check_dimensions

```r
pbpk_check_dimensions(model) 
```

Check declared units, expression dimensions and numerical unit scale.

Compatible dimensions do not imply identical numerical scales. Rates per day must be explicitly converted to hourly units if used with an hourly solver. Unused preprocessing parameters are not independently dimensionally assessed.

Returns: 
An audit list containing pass, kind, checks and applicable notes.

## pbpk_check_physiology

```r
pbpk_check_physiology(model, policy = c("auto", "reference", "custom")) 
```

Check physical anatomical volume and circulation invariants for the selected policy.

Reference physiology policy requires available original anatomy and circulation. Auto flags structural variations and rejects unbalanced declared generic perfusion. Custom policy acknowledges expert anatomy; it is not physiological validation or an exemption from mass and dimensional checks.

Returns: 
A list of policy, physical reference checks, residuals, topology flag and status.

## pbpk_create

```r
pbpk_create(chemical, template = c("generic_human", "empty"), molecular_weight = NA_real_, 
    age_years = 30, sex = "Male", physiology = NULL) 
```

Create a fresh generic human template or a structurally empty expert model.

The human template contains reference physical anatomy and 55 states and 69 processes per chemical. Its chemistry and molecular weight require user inputs. The empty template initially contains no compartments. This function does not register a calibrated model.

Returns: 
An editable generic model object.

## pbpk_custom_endpoint

```r
pbpk_custom_endpoint(output, statistic = c("final", "at_time", "maximum", "auc_grid", 
    "time_of_maximum"), time = NULL, id = output) 
```

Select a state or algebraic output and one summary statistic on a supplied time grid.

Combine endpoints with rbind and assign unique IDs. At_time requires an exact supplied grid point. AUC uses trapezoidal integration; maxima and peak times depend on time-grid resolution.

Returns: 
A one-row data frame with id, output, statistic and time_h.

## pbpk_custom_parameters

```r
pbpk_custom_parameters(model) 
```

Retrieve parameter values, units, domains, sources and coordinate types.

Generic inputs and added PFBS parameters are included. PFBS raw-input coordinates exclude molecular weight, body weight and derived effective capacities. Supply raw inputs only through the supported transformation.

Returns: 
A data frame of adjustable input coordinates.

## pbpk_custom_reconstruct

```r
pbpk_custom_reconstruct(model, events, times, endpoint, target, scale_rows, bracket = c(0, 
    10), grid_n = 9L, dose_tol = 1e-08, response_atol = 1e-08, response_rtol = 1.0000000000000001e-05, 
    simulation = list(), physiology_policy = c("auto", "reference", "custom")) 
```

Find the nonnegative dimensionless multiplier on explicitly selected exposure-event rows to match one numerical endpoint.

Use a target in the endpoint units and a nonnegative bracket spanning the response. A finite monotonicity screen and independent simulation replay are required. This is not a proof of global uniqueness or automatic identification of exposure history.

Returns: 
A list containing scale, target, achieved, absolute_error, endpoint_unit, scaled_events, screen, evaluations, direction, mass_error, physiology_status and run_record.

## pbpk_custom_reconstruct_uncertainty

```r
pbpk_custom_reconstruct_uncertainty(model, events, times, endpoint, target, scale_rows, draws = NULL, 
    bounds = NULL, n = 30L, seed = 20261222L, bracket = c(0, 10), grid_n = 9L, 
    dose_tol = 1e-08, response_atol = 1e-08, response_rtol = 1.0000000000000001e-05, 
    simulation = list(), physiology_policy = c("auto", "reference", "custom")) 
```

Perform a separate complete inverse calculation for each joint draw or independent uniform sample.

Every draw is retained or a failure stops the ensemble. The ensemble limit is 10000 draws. Scale statistics are dimensionless multipliers on specified event values. Finite monotonicity screening is not proof of global uniqueness.

Returns: 
A list containing summary, results, draws, replays and run_record.

## pbpk_custom_sensitivity

```r
pbpk_custom_sensitivity(model, events = NULL, times, endpoint, bounds, method = c("local", 
    "morris", "sobol"), n = NULL, relative_step = 0.001, levels = 4L, seed = 20261222L, 
    simulation = list(), physiology_policy = c("auto", "reference", "custom")) 
```

Evaluate local, Morris or Sobol-Jansen sensitivity on user-defined input bounds.

Local derivatives use raw input units and elasticities are dimensionless. Morris uses normalized independent range trajectories. Sobol-Jansen uses independent uniform bounds and untruncated finite-sample indices. Full-scale convergence is not established by demonstration designs.

Returns: 
A list containing method, results, bounds, design, responses, diagnostics, baseline and run_record.

## pbpk_custom_uncertainty

```r
pbpk_custom_uncertainty(model, events = NULL, times, endpoint, draws = NULL, bounds = NULL, 
    n = 100L, seed = 20261222L, simulation = list(), physiology_policy = c("auto", 
        "reference", "custom")) 
```

Evaluate every supplied joint draw or a seeded sample from independent uniform bounds.

Specify exactly one of draws or bounds. Joint draw rows and unique IDs are preserved. Summary quantiles are empirical, not inherited calibrated posterior or predictive intervals. Invalid input or failed simulation stops the ensemble.

Returns: 
A list containing summary, draws, responses, diagnostics and run_record.

## pbpk_customize

```r
pbpk_customize(chemical = "PFBS", age = NULL, bw = NULL, sex = NULL, parameters = NULL, 
    effective_parameters = NULL) 
```

Create a fresh single-species PFBS catalogue using the qualified parameter transformation.

The default is the calibrated reference structure and values, represented in a separate editable object. A variant does not inherit calibrated status or posterior reuse. New raw overrides recalculate effective parameters; direct effective overrides are an expert option.

Returns: 
An editable PFBS model object.

## pbpk_equation_tables

```r
pbpk_equation_tables(model) 
```

Retrieve declared models' states, parameters, rates and outputs.

Generic process rates are displayed as mathematical expressions. Use pbpk_custom_parameters to identify inputs suitable for sensitivity or uncertainty.

Returns: 
A list of model tables, including generic compartments and stoichiometry or PFBS states, fluxes, auxiliaries and parameters.

## pbpk_event

```r
pbpk_event(time, var, value, method = c("add", "replace", "mult"), unit, type = c("amount", 
    "rate")) 
```

Build a unit-labelled row or compatible rows for use in a model exposure schedule.

Combine rows using rbind. Amount doses and continuous rates are distinct. A zero replacement stops a continuous input. Generic rate events target an amount state; PFBS rates target native input-rate states. Events may occur off the requested output grid.

Returns: 
A data frame with time, var, value, method, unit and type.

## pbpk_load

```r
pbpk_load(file) 
```

Read a trusted RDS model definition and validate it.

Use files from a trusted source. Loading a model does not add it to the calibrated model registry or establish scientific validity.

Returns: 
The loaded model object.

## pbpk_remove_algebraic

```r
pbpk_remove_algebraic(model, id) 
```

Delete a named derived output from a model.

Other expressions must not depend on the removed identifier. Recheck the model before simulation.

Returns: 
The updated model.

## pbpk_remove_compartment

```r
pbpk_remove_compartment(model, compartment) 
```

Remove a compartment after connected processes and dependent outputs have been removed or rewritten.

A compartment containing nonzero initial mass cannot simply be discarded. Remaining symbols and model structure must be consistent. Removing a custom compartment does not restore calibration.

Returns: 
The updated model.

## pbpk_remove_flux

```r
pbpk_remove_flux(model, flux) 
```

Remove a named process or signed flux from the specified model.

Remaining equations and flux incidence must remain consistent. Generic reactions are process entries and can be removed with this function.

Returns: 
The updated model.

## pbpk_save

```r
pbpk_save(model, file) 
```

Validate and serialize a model definition to a local RDS file.

This saves the model definition, not the simulation results or a globally registered calibrated model. Retain the package version and scientific provenance.

Returns: 
The file path, invisibly.

## pbpk_set_equation

```r
pbpk_set_equation(model, id, expression, type = c("flux", "algebraic", "state"), 
    unit = NULL) 
```

Replace an existing rate or algebraic expression or add a new algebraic output with its unit.

Generic derivatives are generated from process stoichiometry, not directly editable state equations. PFBS state edits must satisfy the signed flux incidence conventions. Expressions are restricted mathematical strings with known symbols, not arbitrary executable R code. An existing output retains its declared unit.

Returns: 
The updated model.

## pbpk_set_initial

```r
pbpk_set_initial(model, chemical = NULL, compartment = NULL, amount, var = NULL) 
```

Set the initial amount of a defined state before scheduled exposures.

Generic native amounts use umol; editable PFBS mass states use ug and native input-rate states use ug/h. Values must be finite and nonnegative. Use exact state identifiers when supplying var.

Returns: 
The updated model.

## pbpk_set_molecular_weight

```r
pbpk_set_molecular_weight(model, chemical, value) 
```

Specify the molecular weight required for molar-mass conversion and cross-species mass accounting.

Generic values are positive g/mol, numerically equivalent to ug/umol. The calibrated PFBS molecular weight is retained.

Returns: 
The updated generic model.

## pbpk_set_parameters

```r
pbpk_set_parameters(model, values) 
```

Update existing inputs by name.

For generic models the declared domains apply. For editable PFBS only user-added parameters can be updated directly; use pbpk_customize with raw parameters for a new canonical input baseline.

Returns: 
The updated model.

## pbpk_simulate_custom

```r
pbpk_simulate_custom(model, events = NULL, times, outputs = NULL, body_weight_kg = NULL, 
    rtol = 1e-08, atol = 1e-10, maxsteps = 50000L, solver = "lsoda", physiology_policy = c("auto", 
        "reference", "custom")) 
```

Integrate a validated generic or editable PFBS specification with scheduled exposures.

The time grid starts at zero and increases strictly. At a grid-aligned event time, reported outputs are post-event. The LSODA solver checks mass balance and negative amounts. Generic units are umol and umol/L; PFBS uses native mass and concentration units.

Returns: 
A list containing trajectory, events, mass_balance and run_record.

## pbpk_validate

```r
pbpk_validate(model, for_simulation = FALSE, physiology_policy = c("auto", "reference", 
    "custom")) 
```

Check structural validity, readiness and physical/dimensional consistency.

Reference policy requires reference anatomy and circulation. Validation does not establish scientific calibration or biological plausibility. A generic model with unspecified chemical inputs is not ready to simulate.

Returns: 
A list containing state/process inventories, readiness, missing inputs where applicable, dimensional_analysis and physiology.
