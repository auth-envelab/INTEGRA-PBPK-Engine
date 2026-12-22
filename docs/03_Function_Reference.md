

## Custom model API (28 functions)

The following functions take or create editable model objects. These operations do not change the calibrated registry.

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

See the [custom API reference](10_Custom_API_Reference.md) for all 28 exact usage signatures and [custom model guide](09_Custom_Model_Guide.md) for workflows.
