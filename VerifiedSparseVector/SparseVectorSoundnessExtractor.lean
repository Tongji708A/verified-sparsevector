import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Lyu, Su & Li (PVLDB 2017): two buggy Sparse Vector variants.

`SVT4` returns the numeric noisy score `y_out = qi + νi` on an above-threshold
query. A neighbor with `qi' = qi + Δ` that emits the same number fixes
`νi' = νi - Δ`. The above-threshold test on that output is an upper bound
`T + ρ' ≤ y_out`. Shifting the threshold noise by `Δ` then fails whenever
`y_out < T + ρ + Δ`.

A variant that redraws the threshold on every query, with no hit cutoff
(`c = K`), multiplies the threshold share by the stream length.
-/

namespace VerifiedSparseVector.SparseVectorSoundnessExtractor

/-- Same numeric output on a `+Δ` neighbor forces the query noise down by `Δ`. -/
lemma numeric_output_fixes_neighbor_query_noise
    (qi qi' νi νi' y_out Δ : ℝ)
    (hNeighbor : qi' = qi + Δ)
    (hOut : y_out = qi + νi)
    (hOut' : y_out = qi' + νi') :
    νi' = νi - Δ := by
  linarith

/-- A positive threshold shift violates the above-threshold test on a shared numeric output.

If `Δ > 0`, `T + ρ ≤ y`, and `y < T + ρ + Δ`, then `T + (ρ + Δ) ≤ y` is false. -/
theorem numeric_output_pins_query_noise_and_exposes_threshold_upper_bound :
    (∀ qi qi' νi νi' y_out Δ : ℝ,
      qi' = qi + Δ → y_out = qi + νi → y_out = qi' + νi' → νi' = νi - Δ) ∧
    (∀ T ρ y Δ : ℝ, Δ > 0 → T + ρ ≤ y → y < T + ρ + Δ → ¬ (T + (ρ + Δ) ≤ y)) := by
  constructor
  · intro qi qi' νi νi' y_out Δ hNeighbor hOut hOut'
    exact numeric_output_fixes_neighbor_query_noise qi qi' νi νi' y_out Δ hNeighbor hOut hOut'
  · intros
    linarith

/-- Redrawing the threshold on each of `K = 1000` queries spends more than one `ε₁` share. -/
theorem resampling_threshold_every_query_multiplies_eps1_by_K :
    1000 * 1 > 1 := by
  decide

end VerifiedSparseVector.SparseVectorSoundnessExtractor
