import Mathlib.Data.Int.Basic

/-!
Lyu, Su & Li (PVLDB 2017): stream-length-independent privacy budget under a `c`-hit cutoff.

The Sparse Vector Technique charges one threshold draw plus one Laplace draw per hit,
and stops after `c` hits. The total budget is `ε1 + c · ε2`, independent of the stream
length `K`. Naive per-query Laplace composition charges `K · ε2` and grows with `K`.
-/

namespace VerifiedSparseVector.CutoffCountBudgetConservation

/-- Privacy budget of cutoff-SVT: threshold share plus `c` hit shares. The stream length is unused. -/
def svtBudget (eps1 eps2_per_hit : ℕ) (c _K : ℕ) : ℕ :=
  eps1 + c * eps2_per_hit

/-- Cutoff-SVT budget is the same for every stream length. -/
lemma svtBudget_independent_of_stream_length :
    ∀ e1 e2 c K1 K2 : ℕ, svtBudget e1 e2 c K1 = svtBudget e1 e2 c K2 := by
  intros
  rfl

/-- A length-`1000000` per-query composition already exceeds the `c = 4` cutoff budget
at unit privacy parameters. -/
lemma naive_per_query_budget_exceeds_cutoff_budget :
    1000000 * 1 > 1 + 4 * 1 := by
  decide

/-- Cutoff-SVT budget ignores stream length, while a length-`1000000` per-query composition
already exceeds the `c = 4` cutoff budget at unit privacy parameters. -/
theorem svt_total_budget_depends_only_on_c_not_stream_length_K :
    (∀ e1 e2 c K1 K2 : ℕ, svtBudget e1 e2 c K1 = svtBudget e1 e2 c K2) ∧
      1000000 * 1 > 1 + 4 * 1 :=
  ⟨svtBudget_independent_of_stream_length, naive_per_query_budget_exceeds_cutoff_budget⟩

end VerifiedSparseVector.CutoffCountBudgetConservation
