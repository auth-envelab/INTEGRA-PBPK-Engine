# INTEGRA PBPK Engine 0.8.0 - User-defined sensitivity, uncertainty and inverse.
# Small designs demonstrate API behavior, not numerical convergence.
library(IntegraPBPKengine)

model <- pbpk_create("P", template = "empty", molecular_weight = 100)
model <- pbpk_add_compartment(model, "central", 1, "blood")
model <- pbpk_add_compartment(model, "peripheral", 2)
model <- pbpk_add_parameter(model, "k", 0.2, "1/h", "nonnegative")
model <- pbpk_add_parameter(model, "factor", 1, "1", "positive")
model <- pbpk_set_initial(model, chemical = "P", compartment = "central", amount = 10)
model <- pbpk_add_flux(model, "transport", "A__P__central", "A__P__peripheral",
                       expression = "k * factor * A__P__central")
times <- seq(0, 4, by = 0.25)
endpoint <- pbpk_custom_endpoint("A__P__central", "final")
bounds <- data.frame(parameter = c("k", "factor"),
                     lower = c(0.1, 0.5), upper = c(0.3, 1.5))

local <- pbpk_custom_sensitivity(model, times = times, endpoint = endpoint,
                                 bounds = bounds, method = "local",
                                 simulation = list(rtol = 1e-10, atol = 1e-12))
morris <- pbpk_custom_sensitivity(model, times = times, endpoint = endpoint,
                                  bounds = bounds, method = "morris", n = 3L, seed = 82L)
sobol <- pbpk_custom_sensitivity(model, times = times, endpoint = endpoint,
                                 bounds = bounds, method = "sobol", n = 32L, seed = 913L)
print(local$results)
print(morris$results)
print(sobol$results)
stopifnot(max(abs(local$results$elasticity + 0.8)) < 1e-5,
          nrow(morris$design) == 9L, nrow(sobol$design) == 128L)

# User-supplied joint draws are retained in their original row order.
draws <- data.frame(.draw_id = c("paired-A", "paired-B", "paired-C"),
                    k = c(0.15, 0.2, 0.25), factor = c(0.9, 1, 1.1))
uncertainty <- pbpk_custom_uncertainty(model, times = times,
                                       endpoint = endpoint, draws = draws)
uniform <- pbpk_custom_uncertainty(model, times = times, endpoint = endpoint,
                                   bounds = bounds, n = 4L, seed = 123L)
print(uncertainty$summary)
print(uniform$summary)
stopifnot(identical(rownames(uncertainty$responses), draws$.draw_id),
          max(abs(uncertainty$responses[,1] -
                  10*exp(-4*draws$k*draws$factor))) < 1e-6)

# Recover a dimensionless multiplier on one explicitly selected dose row.
events <- rbind(pbpk_event(0, "A__P__central", 2, "add", "umol", "amount"),
                pbpk_event(1, "A__P__peripheral", 1, "add", "umol", "amount"))
target <- 16 * exp(-0.8) # synthetic known response, in umol
inverse <- pbpk_custom_reconstruct(model, events, times, endpoint, target,
                                   scale_rows = 1, bracket = c(0, 10), grid_n = 5)
ensemble <- pbpk_custom_reconstruct_uncertainty(
  model, events, times, endpoint, target, scale_rows = 1,
  draws = draws, bracket = c(0, 10), grid_n = 5)
print(inverse$scaled_events)
print(ensemble$results)
expected <- (target*exp(4*draws$k*draws$factor) - 10)/2
stopifnot(abs(inverse$scale - 3) < 1e-6,
          identical(inverse$scaled_events[2,], events[2,]),
          max(abs(ensemble$results$scale - expected)) < 2e-6,
          all(ensemble$results$mass_error < 1e-7),
          !ensemble$run_record$posterior_reuse_authorized)