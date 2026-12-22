# Release notes

## 0.8.0 - model customization

- Retains calibrated INTEGRA PFBS model 0.7.0, ABI 4 and its 14 reference operations.
- Adds a generic 55-state adult human template per chemical and an empty expert model, editable PFBS, multiple interacting chemical species, structural editing and scheduled exposures.
- Adds dimensional/physical validation, model persistence, user-defined endpoint and custom sensitivity, uncertainty and inverse dosimetry operations.
- 42 public operations in one standalone package. Numerical qualification and scientific validation are separate.
- Publication requires final regression of one unchanged binary across six representative R patch versions; see the release qualification record.

## 0.7.1 - public standalone binary distribution

- Retains the qualified INTEGRA PFBS model version 0.7.0 and native ABI 4, with no scientific recalibration, parameter, posterior, native kernel or historical resource changes.
- Single Windows x64 R binary, built under R 4.2.3; compatibility qualification across representative R 4.2-4.6 versions.
- Public one-command GitHub installation, with version-pinned binary integrity verification and ordinary CRAN dependencies.
- Package-version metadata added to computational run records; existing engine/model version and scientific API retained.
- MIT software license and public documentation.
- Retains 106 authorized archive tables; physically excludes 18 restricted tables. No computational service or separate INTEGRA core package.

Software qualification is distinct from scientific freeze, population predictive validation and full-scale prospective sensitivity/uncertainty convergence. See QUALIFICATION.md.

## 0.7.0 - prior development distribution

First qualified standalone single-binary distribution of the calibrated INTEGRA PFBS model, with the original R 4.6.1 environment restriction. It is superseded by package 0.7.1; the calibrated scientific model is unchanged.
