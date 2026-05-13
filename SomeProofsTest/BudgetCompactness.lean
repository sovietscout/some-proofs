import SomeProofs

open Set
open BigOperators

/-!
## Budget Compactness Test

Verifies that a concrete 2-good budget set is compact.
-/

/-- Prices p = (2, 3), wealth w = 12. -/
def p : Fin 2 → ℝ := ![2, 3]
def w : ℝ := 12

example : 0 < p 0 := by norm_num [p]
example : 0 < p 1 := by norm_num [p]
example : 0 ≤ w := by norm_num

/-- The budget set {x ∈ ℝ²₊ | 2·x₀ + 3·x₁ ≤ 12} is compact. -/
example : IsCompact {x : Fin 2 → ℝ | (∀ i, 0 ≤ x i) ∧ (∑ i, p i * x i) ≤ w} :=
  budget_set_compact p (by intro i; fin_cases i <;> norm_num) w (by norm_num)

/-- The budget set is non-empty (contains the zero bundle). -/
example : {x : Fin 2 → ℝ | (∀ i, 0 ≤ x i) ∧ (∑ i, p i * x i) ≤ w}.Nonempty := by
  refine ⟨0, ?_⟩
  refine ⟨by intro i; fin_cases i <;> norm_num, ?_⟩
  simp
