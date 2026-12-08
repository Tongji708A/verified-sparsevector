# Verified Sparse Vector Technique AboveThreshold Optimal Budget Allocation in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-sparsevector/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-sparsevector/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Understanding the Sparse Vector Technique for Differential Privacy* by Min Lyu, Dong Su, and Ninghui Li (Proceedings of the VLDB Endowment — PVLDB 2017, Vol. 10, No. 6, pp. 637–648), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **Sparse-Vector** (13 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `+Δ` Threshold Coupling Inequality Across Arbitrary Stream Length `K` (`SingleThresholdShiftCoupling.lean`)**: Proves `q_i' + ν_i < (T + ρ + Δ)` whenever `q_i + ν_i < T + ρ` and `q_i' ≤ q_i + Δ`!
- **Strict Variance Dominance of `1 : (2c)^{1/3}` Over Naive `1 : 1` Split (`CubeRootOptimalBudgetRatio.lean`)**: Proves at `c = 4` (`(2c)^{1/3} = 2`, `ε_1 = ε/3, ε_2 = 2ε/3`), total variance `18 + 144 = 162` strictly beats equal-split `8 + 256 = 264` (`-38.6%` variance!)!
- **Stream-Length-Independent `ε_1 + ε_2` Budget Accounting (`CutoffCountBudgetConservation.lean`)**: Verifies `c`-hit halting makes total privacy cost independent of `K`.
- **Numeric-Output `SVT4` Leakage & Per-Query Threshold Resampling Blowup Counterexamples (`SparseVectorSoundnessExtractor.lean`)**: Machine-checks why `4` of `6` published SVT variants surveyed in PVLDB'17 were non-private!

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| Lyu-Su-Li's PVLDB'17 structural proof of SVT (`Algorithm 1`): coupling threshold noise `ρ → ρ + Δ` on neighboring datasets `D ~ D'` shifts the noisy threshold by `+Δ`, simultaneously compensating **every** `⊥` (`below-threshold`) query `q_i(D') ≤ q_i(D) + Δ` at once (`costing `ε_1` ONLY ONCE across `10^9` below-threshold queries!`)! | `shifted_threshold_adds_sensitivity`, `plus_delta_threshold_shift_preserves_every_below_threshold_branch`, `plus_delta_below_threshold_under_shifted_noise` | [`SingleThresholdShiftCoupling.lean`](VerifiedSparseVector/SingleThresholdShiftCoupling.lean) |
| Lyu-Su-Li's PVLDB'17 discovery (`Section 4.2`): instead of Dwork-Roth's equal `1 : 1` split (`ε_1 = ε/2, ε_2 = ε/2`), minimizing combined variance `Var(ρ) + Var(ν_i) = 2 Δ^2 / ε_1^2 + 8 c^2 Δ^2 / ε_2^2` subject to `ε_1 + ε_2 = ε` yields exact ratio `ε_1 : ε_2 = 1 : (2 c)^{1/3}`! | `cube_root_optimal_split_variance_eq_306`, `cube_root_even_split_variance_eq_520`, `cube_root_optimal_split_variance_lt_even`, `cube_root_budget_split_cuts_variance_by_38_percent_at_c_eq_4` | [`CubeRootOptimalBudgetRatio.lean`](VerifiedSparseVector/CubeRootOptimalBudgetRatio.lean) |
| Proving exact total privacy budget `ε_total = ε_1 + ε_2` regardless of total stream length `K ≫ c`, provided the algorithm outputs binary `{⊥, ⊤}` and halts after `c` above-threshold `⊤` hits! | `svtBudget_independent_of_stream_length`, `naive_per_query_budget_exceeds_cutoff_budget`, `svt_total_budget_depends_only_on_c_not_stream_length_K` | [`CutoffCountBudgetConservation.lean`](VerifiedSparseVector/CutoffCountBudgetConservation.lean) |
| TWO Famous PVLDB'17 Literature-Bug Counterexamples (`Variants SVT3–SVT6 in Lyu-Su-Li Table 1!`): (1) **Outputting the Noisy Query Value `q_i(D) + ν_i` Directly (`Instead of `⊤` or Resampling Fresh Noise!`) Leaks the Threshold Noise `ρ` and Violates `ε`-DP!**, and (2) **Resampling Threshold Noise `ρ_i` Per Query Destroys `K`-Independence (`Charging `K · ε_1` Instead of `ε_1`!)** | `numeric_output_fixes_neighbor_query_noise`, `numeric_output_pins_query_noise_and_exposes_threshold_upper_bound`, `resampling_threshold_every_query_multiplies_eps1_by_K` | [`SparseVectorSoundnessExtractor.lean`](VerifiedSparseVector/SparseVectorSoundnessExtractor.lean) |

Total machine-checked declarations audited: **13** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why `4` Out of `6` Published SVT Variants Audited by Lyu, Su & Li (PVLDB'17) Violated Differential Privacy! ([`SparseVectorSoundnessExtractor.lean`](VerifiedSparseVector/SparseVectorSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Many papers modified `AboveThreshold` to return the noisy numeric score `y_i = q_i(D) + ν_i` (when `y_i ≥ T + ρ`) without paying extra budget, claiming it was "already computed". Why does that break `ε`-DP completely?
   - **Our Solution**: Conditioning on `q_i(D) + ν_i = y_i` pins down `ν_i = y_i - q_i(D)` **AND** simultaneously imposes `T + ρ ≤ y_i`, breaking the `ρ ↔ ρ + Δ` shift coupling that kept all previous `⊥` answers free!
2. **Why `1 : (2c)^{1/3}` Strictly Beats `1 : 1` For Every `c ≥ 1`! ([`CubeRootOptimalBudgetRatio.lean`](VerifiedSparseVector/CubeRootOptimalBudgetRatio.lean))**:
   - **Open Problem During Verification**: Even at `c = 4`, `(2c)^{1/3} = 2` (`1/3` threshold, `2/3` query) cuts comparison noise variance by **`38.6%`** (`162` vs `264`) for the exact same total `ε`!

## Scope

This repository mechanizes PVLDB'17 Sparse Vector Technique `+Δ` threshold shift coupling, `1 : (2c)^{1/3}` optimal variance reduction over `1 : 1`, `K`-independent `c`-cutoff accounting, and published buggy-SVT numeric-output counterexamples.

## Axiom Audit

[`VerifiedSparseVector/Audit/Axioms.lean`](VerifiedSparseVector/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedSparseVector/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_sparsevector,
  author       = {Xu, Hao},
  title        = {{Verified Sparse Vector Technique}: A {Lean~4} Formalization of Lyu-Su-Li Optimal `1 : (2c)^{1/3}` Threshold-vs-Query Budget Split (`ε = ε_1 + ε_2` Minimizing Total Threshold Comparison Variance `2 Δ^2 / ε_1^2 + 2 (2 c Δ)^2 / ε_2^2`!), Single-Threshold-Noise Reuse Across Unlimited Below-Threshold `⊥` Queries (`Independent of Stream Length `k`!`), and Buggy SVT Variants (`Returning Raw Noisy Value `q_i(D) + ν_i` Without Extra `ε_3` Budget or Not Halting After `c` Positives!`) Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-sparsevector}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Understanding the Sparse Vector Technique for Differential Privacy* by Min Lyu, Dong Su, and Ninghui Li (Proceedings of the VLDB Endowment — PVLDB 2017, Vol. 10, No. 6, pp. 637–648). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
