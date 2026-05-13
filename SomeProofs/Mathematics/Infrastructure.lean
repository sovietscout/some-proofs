import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open Set
open BigOperators

set_option linter.style.longLine false

/-- When all prices are positive and wealth is non-negative, a consumer's
budget set is compact. This is the workhorse lemma behind every existence
result in consumer theory: without compactness, the Weierstrass theorem
cannot guarantee an optimal choice.

MWG Proposition 2.D.1: {x ∈ ℝⁿ₊ | p·x ≤ w} is compact when p >> 0, w ≥ 0. -/
theorem budget_set_compact {n : ℕ} (p : Fin n → ℝ) (hp : ∀ i, 0 < p i) (w : ℝ) (_hw : 0 ≤ w) :
    IsCompact {x : Fin n → ℝ | (∀ i, 0 ≤ x i) ∧ (∑ i, p i * x i) ≤ w} := by
  let B := {x : Fin n → ℝ | (∀ i, 0 ≤ x i) ∧ (∑ i, p i * x i) ≤ w}
  have h_closed : IsClosed B := by
    have h_nonneg_closed : IsClosed {x : Fin n → ℝ | ∀ i, 0 ≤ x i} := by
      simp_rw [show {x : Fin n → ℝ | ∀ i, 0 ≤ x i} = ⋂ i, {x | 0 ≤ x i} by ext; simp]
      refine isClosed_iInter (fun i => ?_)
      simpa using (isClosed_Ici (a := (0 : ℝ))).preimage (continuous_apply i)
    have h_budget_closed : IsClosed {x : Fin n → ℝ | (∑ i, p i * x i) ≤ w} := by
      refine (isClosed_Iic (a := w)).preimage ?_
      refine continuous_finset_sum _ (fun i _ => ?_)
      exact (continuous_const.mul (continuous_apply i))
    exact h_nonneg_closed.inter h_budget_closed
  have h_subset : B ⊆ Set.pi Set.univ (fun i : Fin n => Set.Icc (0 : ℝ) (w / p i)) := by
    intro x hx i hi
    have h_nonneg : 0 ≤ x i := hx.1 i
    have h_mul_bound : p i * x i ≤ w := by
      have h_nonneg_prod : ∀ j, 0 ≤ p j * x j := fun j =>
        mul_nonneg (le_of_lt (hp j)) (hx.1 j)
      have h_single : p i * x i ≤ ∑ j : Fin n, p j * x j := by
        simpa using Finset.single_le_sum (fun j _ => h_nonneg_prod j) (Finset.mem_univ i)
      exact le_trans h_single hx.2
    have h_ub : x i ≤ w / p i := by
      calc
        x i = (p i)⁻¹ * (p i * x i) := by field_simp [ne_of_gt (hp i)]
        _ ≤ (p i)⁻¹ * w := mul_le_mul_of_nonneg_left h_mul_bound (inv_nonneg.mpr (le_of_lt (hp i)))
        _ = w / p i := by ring
    exact ⟨h_nonneg, h_ub⟩
  have h_compact_box : IsCompact (Set.pi Set.univ (fun i : Fin n => Set.Icc (0 : ℝ) (w / p i))) := by
    refine isCompact_univ_pi (s := fun i : Fin n => Set.Icc (0 : ℝ) (w / p i)) ?_
    intro i
    exact isCompact_Icc
  exact h_compact_box.of_isClosed_subset h_closed h_subset

/-- The Weierstrass theorem adapted for economics: a continuous function
on a non-empty compact set attains its maximum. Used to guarantee that
utility maximisation problems have solutions.

MWG Theorem M.C.1. -/
theorem utility_maximum_attained {α : Type*} [TopologicalSpace α] {f : α → ℝ} (hf : Continuous f)
    {s : Set α} (hs : IsCompact s) (h_nonempty : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, f y ≤ f x := by
  obtain ⟨x, hx, hmax⟩ := IsCompact.exists_isMaxOn hs h_nonempty hf.continuousOn
  use x, hx
  intro y hy
  exact hmax hy
