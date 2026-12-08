import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
Lyu, Su & Li (PVLDB 2017): the `+Δ` threshold-shift coupling.

If a query is below threshold on `D` and neighboring answers differ by at most
sensitivity `Δ`, then the same query stays below threshold on `D'` once the
threshold noise is shifted by `Δ`. Below-threshold `⊥` branches therefore add
no extra `ε₁` budget.
-/

namespace VerifiedSparseVector.SingleThresholdShiftCoupling

/-- Adding sensitivity to the threshold noise is the same as adding it after `T + ρ`. -/
theorem shifted_threshold_adds_sensitivity (T ρ Δ : ℝ) :
    T + (ρ + Δ) = T + ρ + Δ := by
  linarith

/-- `+Δ` threshold shift preserves every below-threshold branch.

If `qi' ≤ qi + Δ` and `qi + νi < T + ρ`, then `qi' + νi < T + (ρ + Δ)`. -/
theorem plus_delta_threshold_shift_preserves_every_below_threshold_branch
    (qi qi' T ρ νi Δ : ℝ)
    (hSens : qi' ≤ qi + Δ)
    (hBot : qi + νi < T + ρ) :
    qi' + νi < T + (ρ + Δ) := by
  linarith

/-- The same branch stays below threshold when the noise is named `ρ' = ρ + Δ`. -/
theorem plus_delta_below_threshold_under_shifted_noise
    (qi qi' T ρ ρ' νi Δ : ℝ)
    (hShift : ρ' = ρ + Δ)
    (hSens : qi' ≤ qi + Δ)
    (hBot : qi + νi < T + ρ) :
    qi' + νi < T + ρ' := by
  linarith

end VerifiedSparseVector.SingleThresholdShiftCoupling
