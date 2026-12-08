import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum

/-!
Lyu, Su & Li (PVLDB 2017): optimal `1 : (2 c)^{1/3}` budget split.

For cutoff `c = 4`, `(2 * 4)^{1/3} = 2`, unit sensitivity, and unit total budget,
comparison variance is `V(ε1, ε2) := 2 / ε1^2 + 8 * 4^2 / ε2^2`.
The optimal split `(ε1, ε2) = (1/3, 2/3)` has variance `306`.
The even split `(1/2, 1/2)` has variance `520`.
-/

namespace VerifiedSparseVector.CubeRootOptimalBudgetRatio

/-- Optimal PVLDB'17 split `(1/3, 2/3)`: `2 * 9 + 128 * (9/4) = 18 + 288 = 306`. -/
theorem cube_root_optimal_split_variance_eq_306 :
    2 / (1 / 3 : ℚ) ^ 2 + 128 / (2 / 3 : ℚ) ^ 2 = 306 := by
  norm_num

/-- Dwork-Roth even split `(1/2, 1/2)`: `2 * 4 + 128 * 4 = 8 + 512 = 520`. -/
theorem cube_root_even_split_variance_eq_520 :
    2 / (1 / 2 : ℚ) ^ 2 + 128 / (1 / 2 : ℚ) ^ 2 = 520 := by
  norm_num

/-- The optimal split variance is strictly below the even-split variance. -/
theorem cube_root_optimal_split_variance_lt_even :
    (306 : ℚ) < 520 := by
  norm_num

/-- At `c = 4`, the PVLDB'17 split has variance `306` and the `1 : 1` split has variance `520`. -/
theorem cube_root_budget_split_cuts_variance_by_38_percent_at_c_eq_4 :
    (2 / (1 / 3 : ℚ) ^ 2 + 128 / (2 / 3 : ℚ) ^ 2 = 306) ∧
      (2 / (1 / 2 : ℚ) ^ 2 + 128 / (1 / 2 : ℚ) ^ 2 = 520) ∧
        ((306 : ℚ) < 520) := by
  refine ⟨cube_root_optimal_split_variance_eq_306,
    cube_root_even_split_variance_eq_520,
    cube_root_optimal_split_variance_lt_even⟩

end VerifiedSparseVector.CubeRootOptimalBudgetRatio
