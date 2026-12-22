# INTEGRA PFBS 0.7.0 - Hypothetical forward dosimetry
library(IntegraPBPKengine)
chemical <- "PFBS"
events <- data.frame(time = 0, var = "m_oral", value = 1,
                     method = "replace", unit = "ng/kg/day")
times_h <- seq(0, 365 * 24, by = 24)
det <- pbpk_forward(chemical = chemical, events = events,
                    times = times_h, method = "deterministic")
trajectory <- det$results$trajectories$deterministic
plot(trajectory$time / 24, trajectory$C_pls_ven, type = "l",
     xlab = "Time (days)", ylab = "Venous plasma PFBS (ng/mL)")
print(tail(trajectory[c("time", "C_pls_ven", "m_URN", "m_Feces")]))
print(det$exposure_events$applied)
print(det$run_record)
# Small demonstration sample, not a convergence assessment.
bayes <- pbpk_forward(chemical = chemical, events = events,
                      times = times_h, method = "bayesian",
                      n = 4L, seed = 21L)
print(bayes$draws)
print(bayes$run_record)
# Native-unit simulation: the reference 82-kg subject receives 0.082 ug/day.
native <- data.frame(time = 0, var = "m_oral",
                     value = 0.082 / 24, method = "replace")
sim <- pbpk_simulate(events = native, times = times_h,
                     chemical = chemical)
print(tail(sim))
