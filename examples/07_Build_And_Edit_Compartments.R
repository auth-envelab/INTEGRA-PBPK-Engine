# INTEGRA PBPK Engine 0.8.0 - Expert-defined synthetic two-compartment model.
library(IntegraPBPKengine)

model <- pbpk_create("P", template = "empty", molecular_weight = 100)
model <- pbpk_add_compartment(model, "central", volume_L = 1, type = "blood")
model <- pbpk_add_compartment(model, "peripheral", volume_L = 2)
model <- pbpk_add_parameter(model, "k", 0.2, "1/h", "nonnegative")
model <- pbpk_set_initial(model, chemical = "P", compartment = "central",
                          amount = 10) # native generic amount: umol
model <- pbpk_add_flux(model, "transfer", from = "A__P__central",
                       to = "A__P__peripheral", expression = "k * A__P__central")
model <- pbpk_set_equation(model, "total_amount",
                           "A__P__central + A__P__peripheral",
                           type = "algebraic", unit = "umol")
print(pbpk_equation_tables(model))
times <- seq(0, 24, by = 0.5)
result <- pbpk_simulate_custom(model, times = times)
stopifnot(max(abs(result$trajectory$A__P__central - 10*exp(-0.2*times))) < 1e-7,
          max(abs(result$trajectory$total_amount - 10)) < 1e-7,
          result$run_record$maximum_relative_mass_error < 1e-7)

# Edit a copy; changing a model does not mutate the existing object.
fast <- pbpk_set_equation(model, "transfer", "2 * k * A__P__central", "flux")
faster <- pbpk_simulate_custom(fast, times = times)
stopifnot(max(abs(faster$trajectory$A__P__central - 10*exp(-0.4*times))) < 1e-7)

# Remove dependent rates and algebraic outputs before removing compartments.
reduced <- pbpk_remove_flux(model, "transfer")
reduced <- pbpk_remove_algebraic(reduced, "total_amount")
reduced <- pbpk_remove_compartment(reduced, "peripheral")
stopifnot(nrow(reduced$compartments) == 1L, nrow(model$compartments) == 2L)

# Off-grid exposure events: a rate from 1 to 3.5 h and a 500 ug bolus.
events <- rbind(
  pbpk_event(1, "A__P__central", 1, "replace", "umol/h", "rate"),
  pbpk_event(2.5, "A__P__central", 500, "add", "ug", "amount"),
  pbpk_event(3.5, "A__P__central", 0, "replace", "umol/h", "rate")
)
grid <- seq(0, 5, by = 0.2)
dose_result <- pbpk_simulate_custom(reduced, events = events, times = grid)
expected <- 10 + pmax(0, pmin(grid, 3.5) - 1) + ifelse(grid >= 2.5, 5, 0)
stopifnot(max(abs(dose_result$trajectory$A__P__central - expected)) < 1e-8,
          nrow(dose_result$events) == 3L,
          dose_result$run_record$maximum_relative_mass_error < 1e-7)
print(dose_result$events)
print(tail(dose_result$mass_balance))

# Save the definition, not an installed or globally registered model.
path <- tempfile(fileext = ".rds")
pbpk_save(model, path)
restored <- pbpk_load(path)
stopifnot(identical(restored, model))
unlink(path)
plot(result$trajectory$time, result$trajectory$A__P__central, type = "l",
     xlab = "Time (h)", ylab = "Central amount (umol)")
lines(faster$trajectory$time, faster$trajectory$A__P__central, lty = 2)
legend("topright", c("Original", "Edited rate"), lty = 1:2, bty = "n")