# Palomar submission candidate — NOT READY TO SUBMIT

This candidate repository ports the validated original Lean development to module syntax and adds independent Challenge and Solution declarations for Comparator. All original mathematical proof bodies are unchanged. The new port has **not** yet been built or independently checked; do not publish or submit it as verified.

The original verified source is https://github.com/f3rnandomoreno/erdos-1085-unit-distances-finite-band/tree/5b1e0759b69c69567188dbc48ae88612b1838ee4. Reviewer: https://erdosproblemaday.com/submission/yknhcq. The entire question remains open.

Challenge intentionally has statement placeholders; Solution must have none. The root MIT license applies to the author's code; copied Formal Conjectures definitions retain Apache-2.0 attribution and license. The separate manuscript is linked, not copied. Recheck the license detector and metadata schema before submission.

Required next tests, using GitHub-hosted CI:
1. `lake exe cache get` then `lake build` (may require several GB and >1 GB RAM).
2. Compare the theorem signatures and `#print axioms` output; only propext, Classical.choice, Quot.sound allowed.
3. Run Palomar's current preflight and `lake comparator` with `comparator.json`, including independent kernels, confirm no errors; check license and metadata.
4. Review the exact public snapshot and obtain the author's approval before push or submission. Preserve the proof bodies and original immutable snapshot. The registry record and submission data have publication consequences.
5. After accepted registration, add versioned Palomar `formal_proof` annotations to both Formal Conjectures variants.
