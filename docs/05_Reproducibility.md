

## User-defined model reproducibility

Save the custom model definition with pbpk_save() and preserve the original model provenance, exact events, time grid, outputs, solver settings, physical policy, returned mass ledger, analysis design/draws and run record. Record packageVersion('IntegraPBPKengine') separately along with results. A custom model has no inherited PFBS calibration or posterior. User joint draws are retained in specified row order; independent uniform bounds require their own justification. Do not interpret finite-grid inverse monotonicity as proof of global uniqueness.
