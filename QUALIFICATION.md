# INTEGRA PBPK Engine - qualification

## 0.8.0 integration and documentation qualification

- Step 11G.2 installed model integration: 239/239 development checks passed on R 4.6.1; 14 original and 28 custom public exports.
- 297 original function identities unchanged, three exact package-version guard updates, and native/scientific resources unchanged.
- Step 11G.3-R1: 42/42 installed help topics, 28/28 exact new usage/rendering checks, ten executable examples and 28/28 custom API example coverage passed without example warnings on R 4.6.1.
- Release requires final single-binary regression on six representative R patch versions. Final results and binary SHA256 are recorded with the v0.8.0 release; this embedded guide does not predict those results.
- No scientific freeze or production-use authorization; custom variants have no inherited calibrated status.

## 0.7.1 published release (historical qualification)

- Calibrated INTEGRA PFBS model: version 0.7.0, native ABI 4, 63 differential states and 67 algebraic outputs; 14 public scientific operations.
- One Windows x64 R binary built using R 4.2.3; representative R releases 4.2.3, 4.3.3, 4.4.2, 4.5.3, 4.6.1 and 4.6.2 tested. Every patch release and other operating systems have not been independently qualified.
- Previously qualified unchanged scientific compatibility prototype: on EACH of those six R versions, 274/274 mapped function identities, 219/219 integration checks, 33/33 direct-core fixtures, 124/124 archive access checks, 12/12 exact pixel/data graphics, 5/5 examples and 2/2 parallel fixtures passed.
- Final 0.7.1 package: on all six R versions, local installer replay, deterministic reference, exact scientific resource checksums, 274/274 mapped function identities (including the reviewed package-version metadata, dispatcher namespace check and scientific engine-version provenance correction), and 124/124 archive access checks passed. Oldest/newest R boundary environments also repeated all 219 checks, 33 fixtures, 12 exact graphics, 5 examples and 2 parallel fixtures.
- Scientific parameterization, posterior data and native DLL byte-identical to the qualified prototype. 106 authorized historical tables are present and 18 restricted tables are physically absent.
- Day-365 deterministic reference: plasma 0.675505785512397 ng/mL, cumulative urine 17.5095044339156 ug, cumulative feces 5.34244744915371 ug.
- No separate INTEGRA computational package or external computational service is required. Original computational source files are not distributed; the installed R functions and runtime data are inspectable.
- The software is qualified for scientific research and review. Population predictive validation is not established, full-scale prospective SA/UQ convergence has not been reassessed, and scientific freeze and scientific production-use authorization remain outstanding.

The release ZIP SHA256 checksum is provided in SHA256SUMS.txt.

## Final 0.8.0 single-binary qualification

- Same Windows x64 binary built under R 4.2.3 and installed/tested unchanged on R 4.2.3, 4.3.3, 4.4.2, 4.5.3, 4.6.1 and 4.6.2.
- Each tested version: 239/239 development checks; 42/42 paired v0.7.1 reference fixtures (40 public including 12 plot-data, and two internal two-worker fixtures); 42/42 help; 28/28 custom API coverage; 10/10 executable examples with zero warnings.
- The existing calibrated PFBS public API rejects two-worker Sobol and crossed requests (2/2 policy checks for both releases). The corresponding private scientific routines pass 2/2 serial versus two-worker comparisons for both releases.
- Each installed archive retains all 106 authorized tables, with all 18 restricted tables physically absent; 124/124 physical-policy checks. Original model and all retained scientific resources are byte-identical.
- Package version 0.8.0; calibrated INTEGRA PFBS model revision 0.7.0; native ABI 4.
- Binary size: 13621291 bytes; SHA256: 5A648362EE0DB2508489C3757C1AD8D0F04C161724C28B9DD34604477CAAE29A.
- Other patches/platforms not independently tested. Scientific freeze, production scientific use, population predictive validation and full-scale SA/UQ convergence are not established. Scientific validation of custom models is not inherited.

## Distribution revision v0.8.0-r1

- Installed package version 0.8.0 and calibrated PFBS model revision 0.7.0 are unchanged.
- Removed the dedicated provisional citation file and corrected the installation links and release documentation. Re-generated the R MD5 installation index; no R functions, native DLL or scientific resources were modified.
- The original complete six-version qualification is preserved. Six representative R versions repeated local installation, exact installed-file checks, PFBS deterministic replay and custom-model smoke tests successfully.
- Distribution ZIP: IntegraPBPKengine_0.8.0.zip; 13620912 bytes; SHA256: 0167C2969FA13BDADDD3D853E8BEF890C08ACB913220AF605E1F15F1C23E1CBF.
- Scientific qualification and review limitations remain unchanged.
