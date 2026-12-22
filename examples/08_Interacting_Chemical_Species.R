# INTEGRA PBPK Engine 0.8.0 - Synthetic parent, product and inhibitor.
# This is a mathematical teaching example, not a model of real chemicals.
library(IntegraPBPKengine)

model <- pbpk_create("Parent", template = "empty", molecular_weight = 100)
model <- pbpk_add_compartment(model, "liver", volume_L = 1)
model <- pbpk_add_chemical(model, "Product", molecular_weight = 120)
model <- pbpk_add_parameter(model, "kmet", 0.1, "1/h", "nonnegative")
model <- pbpk_set_initial(model, chemical = "Parent",
                          compartment = "liver", amount = 10)
# Product MW exceeds parent MW: 20 ug per umol reaction extent is explicitly
# accounted for as external co-reactant incorporation, not untracked mass.
model <- pbpk_add_reaction(
  model, "metabolism",
  stoichiometry = c(A__Parent__liver = -1, A__Product__liver = 1),
  expression = "kmet * A__Parent__liver",
  external_mass_ug_per_umol = 20,
  reason = "Synthetic external co-reactant incorporation"
)
times <- seq(0, 24, by = 0.5)
base <- pbpk_simulate_custom(model, times = times)
stopifnot(max(abs(base$trajectory$A__Parent__liver - 10*exp(-0.1*times))) < 1e-7,
          max(abs(base$mass_balance$integrated_external_exchange_ug -
                  20*base$trajectory$A__Product__liver)) < 1e-6)

# Add a second interacting chemical to the reaction rate. In this example its
# amount is held constant because no elimination or transformation is defined.
inhibited <- pbpk_add_chemical(model, "Inhibitor", molecular_weight = 150)
inhibited <- pbpk_set_initial(inhibited, chemical = "Inhibitor",
                              compartment = "liver", amount = 1)
inhibited <- pbpk_add_parameter(inhibited, "Ki", 1, "umol/L", "positive")
inhibited <- pbpk_set_equation(
  inhibited, "metabolism",
  "kmet * A__Parent__liver / (1 + C__Inhibitor__liver / Ki)",
  type = "flux"
)
interaction <- pbpk_simulate_custom(inhibited, times = times)
# 1 umol/L inhibitor and Ki = 1 umol/L give half the original first-order rate.
stopifnot(max(abs(interaction$trajectory$A__Parent__liver -
                  10*exp(-0.05*times))) < 1e-7,
          max(abs(interaction$trajectory$A__Inhibitor__liver - 1)) < 1e-8,
          max(abs(interaction$mass_balance$integrated_external_exchange_ug -
                  20*interaction$trajectory$A__Product__liver)) < 1e-6,
          interaction$run_record$maximum_relative_mass_error < 1e-7)
print(pbpk_equation_tables(inhibited)$stoichiometry)
print(tail(interaction$mass_balance))
plot(times, base$trajectory$A__Parent__liver, type = "l",
     xlab = "Time (h)", ylab = "Parent amount (umol)")
lines(times, interaction$trajectory$A__Parent__liver, lty = 2)
legend("topright", c("No inhibitor", "With inhibitor"), lty = 1:2, bty = "n")