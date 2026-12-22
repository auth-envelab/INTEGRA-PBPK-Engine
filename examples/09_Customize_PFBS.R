# INTEGRA PBPK Engine 0.8.0 - Editable research variant of calibrated PFBS.
library(IntegraPBPKengine)

reference <- pbpk_customize(chemical = "PFBS")
v <- pbpk_validate(reference, for_simulation = TRUE, physiology_policy = "reference")
stopifnot(v$states == 63L, v$fluxes == 115L, v$algebraic == 67L)
times <- seq(0, 48, by = 2)
events <- pbpk_event(0, "m_stomach", 10, "add", "ug", "amount")
editable <- pbpk_simulate_custom(reference, events, times,
                                 outputs = "C_pls_ven", physiology_policy = "reference")
native <- pbpk_simulate(chemical = "PFBS",
                        events = data.frame(time = 0, var = "m_stomach",
                                            value = 10, method = "add"),
                        times = times, outputs = "C_pls_ven")
stopifnot(max(abs(editable$trajectory$C_pls_ven - native$C_pls_ven)) < 1e-7)

# Recalculate effective coordinates through the qualified raw-input mapping.
inputs <- pbpk_custom_parameters(reference)
k_sto <- inputs$value[match("k_sto", inputs$parameter)]
raw_scenario <- c(k_sto = 1.1 * k_sto)
variant <- pbpk_customize("PFBS", parameters = raw_scenario)

# Add a dimensionless parameter, edit a flux, and add an experimental depot.
variant <- pbpk_add_parameter(variant, "custom_bile_factor", 0.5, "1")
variant <- pbpk_set_equation(variant, "F010",
                             "Bile_mass * custom_bile_factor", "flux")
variant <- pbpk_add_compartment(variant, "custom", volume_L = 0.2,
                                organ = "Added compartment")
variant <- pbpk_add_parameter(variant, "custom_transfer_k", 0.05, "1/h")
variant <- pbpk_add_flux(variant, "custom_transfer", "m_cell_liv", "m_custom",
                         expression = "custom_transfer_k * m_cell_liv")
print(pbpk_check_physiology(variant))
stopifnot(pbpk_validate(variant)$states == 64L)
result <- pbpk_simulate_custom(variant, events, times,
                               outputs = c("m_custom", "C_custom", "C_pls_ven"))
stopifnot(max(result$trajectory$m_custom) > 0,
          result$run_record$maximum_relative_mass_error < 1e-7,
          !result$run_record$posterior_reuse_authorized,
          identical(result$run_record$scientific_validation,
                    "not_established_for_user_variants"))
print(result$run_record)

# Remove references before removing a custom compartment.
reduced <- pbpk_remove_flux(variant, "custom_transfer")
reduced <- pbpk_remove_algebraic(reduced, "C_custom")
reduced <- pbpk_remove_compartment(reduced, "custom")
stopifnot(pbpk_validate(reduced)$states == 63L,
          pbpk_validate(reference)$states == 63L,
          nrow(pbpk_models()) == 1L)
# Restoring the original state count does not restore calibrated status.
plot(times, editable$trajectory$C_pls_ven, type = "l",
     xlab = "Time (h)", ylab = "Venous plasma PFBS (ng/mL)")
lines(times, result$trajectory$C_pls_ven, lty = 2)
legend("topright", c("Reference", "Research variant"), lty = 1:2, bty = "n")