# INTEGRA PBPK Engine 0.8.0 - New chemical using the main generic human template.
# All chemical-specific values below are SYNTHETIC teaching assumptions.
library(IntegraPBPKengine)

model <- pbpk_create(chemical = "Demo", age_years = 50, sex = "Female")
initial_check <- pbpk_validate(model)
stopifnot(initial_check$states == 55L, initial_check$processes == 69L,
          !initial_check$ready_to_simulate)
print(initial_check$missing_inputs)
print(pbpk_equation_tables(model)$compartments)

# No PFBS kinetic parameters or calibrated posterior are inherited.
model <- pbpk_set_molecular_weight(model, chemical = "Demo", value = 100)
inputs <- pbpk_custom_parameters(model)
print(head(inputs))
# A transparent, synthetic assignment to every required chemical parameter.
# Replace these placeholders with independently justified chemical inputs.
values <- ifelse(inputs$domain == "positive", 1,
                 ifelse(inputs$unit == "L/h", 0.02, 0.05))
model <- pbpk_set_parameters(model, setNames(values, inputs$parameter))
model <- pbpk_set_initial(model, chemical = "Demo",
                          compartment = "stomach", amount = 2)
model <- pbpk_set_initial(model, chemical = "Demo",
                          compartment = "ven", amount = 1)

print(pbpk_check_physiology(model, policy = "reference"))
dimensions <- pbpk_check_dimensions(model)
stopifnot(dimensions$pass, pbpk_validate(model, for_simulation = TRUE)$ready_to_simulate)

times <- seq(0, 24, by = 0.5)
result <- pbpk_simulate_custom(model, times = times,
                               physiology_policy = "reference")
print(head(result$trajectory[c("time", "A__Demo__stomach",
                              "C__Demo__ven", "A__Demo__urine")]))
plot(result$trajectory$time, result$trajectory$C__Demo__ven, type = "l",
     xlab = "Time (h)", ylab = "Venous concentration (umol/L)")
stopifnot(max(abs(rowSums(result$trajectory[model$states$id]) - 3)) < 1e-7,
          max(abs(result$trajectory$A__Demo__stomach - 2*exp(-0.05*times))) < 1e-7,
          result$run_record$maximum_relative_mass_error < 1e-7,
          !result$run_record$posterior_reuse_authorized)
print(result$run_record)

# A new call starts a fresh, unparameterized main template.
fresh <- pbpk_create("Demo", age_years = 50, sex = "Female")
stopifnot(!pbpk_validate(fresh)$ready_to_simulate, nrow(pbpk_models()) == 1L)