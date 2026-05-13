import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Convex.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic
import SomeProofs.Mathematics.Infrastructure

open Set
open BigOperators

set_option linter.style.longLine false

/-!
# Consumer Theory
-/



/-- A consumer's ranking over bundles. The primitive is `weak` (x is at
least as good as y); `strict` and `indiff` are derived in the usual way.
MWG Chapter 1.B. -/
class PreferenceRelation (α : Type*) where
  weak : α → α → Prop
  strict : α → α → Prop := fun x y => weak x y ∧ ¬weak y x
  indiff : α → α → Prop := fun x y => weak x y ∧ weak y x

/-- Any two bundles can be compared. MWG Definition 1.B.1. -/
def preference_complete [PreferenceRelation α] : Prop :=
  ∀ x y : α, PreferenceRelation.weak x y ∨ PreferenceRelation.weak y x

/-- No cycles: x ≽ y and y ≽ z implies x ≽ z. MWG Definition 1.B.1. -/
def preference_transitive [PreferenceRelation α] : Prop :=
  ∀ x y z : α,
    PreferenceRelation.weak x y →
    PreferenceRelation.weak y z →
    PreferenceRelation.weak x z

/-- Upper and lower contour sets are closed — small changes don't flip
strict rankings. MWG Definition 3.C.1. -/
class preference_continuous (α : Type*) [TopologicalSpace α] [PreferenceRelation α] : Prop where
  closed_upper_contour : ∀ y : α, IsClosed {x : α | PreferenceRelation.weak x y}
  closed_lower_contour : ∀ y : α, IsClosed {x : α | PreferenceRelation.weak y x}

def upper_contour [PreferenceRelation α] (y : α) : Set α :=
  {x | PreferenceRelation.weak x y}

def lower_contour [PreferenceRelation α] (x : α) : Set α :=
  {y | PreferenceRelation.weak x y}

/-- From any bundle, there's an arbitrarily close bundle that's strictly
better. Rules out thick indifference curves, forces the consumer to
spend all their wealth. MWG Definition 3.B.3. -/
def local_non_satiation (n : ℕ) (X : Set (Fin n → ℝ))
    [PreferenceRelation (Fin n → ℝ)] : Prop :=
  ∀ x ∈ X, ∀ U ∈ nhds x, ∃ y ∈ U ∩ X,
    (PreferenceRelation.weak y x ∧ ¬PreferenceRelation.weak x y)

/-- If two bundles are both weakly preferred to a third, any convex
combination is also weakly preferred. Equivalently, upper contour sets
are convex. MWG Definition 3.B.4. -/
def preference_convex [PreferenceRelation α] [AddCommMonoid α] [SMul ℝ α] : Prop :=
  ∀ x y z : α,
    PreferenceRelation.weak x z →
    PreferenceRelation.weak y z →
    ∀ t : ℝ, t ≥ 0 → t ≤ 1 → PreferenceRelation.weak (t • x + (1 - t) • y) z

/-- If a bundle has at least as much of every good, it is weakly preferred.
MWG Definition 3.B.2. -/
def preference_monotone [PreferenceRelation α] [LE α] : Prop :=
  ∀ x y : α, y ≤ x → PreferenceRelation.weak x y

def preference_strictly_monotone [PreferenceRelation α] [LE α] : Prop :=
  ∀ x y : α, y ≤ x → x ≠ y → PreferenceRelation.strict x y

/-- A continuous function u(x) such that u(x) ≥ u(y) exactly when x ≽ y.
MWG Section 3.C. -/
structure UtilityRepresentation (α : Type*) [TopologicalSpace α] [PreferenceRelation α] where
  u : α → ℝ
  hu_continuous : Continuous u
  represents : ∀ x y : α, u x ≥ u y ↔ PreferenceRelation.weak x y

/-- The set of non-negative vectors in ℝⁿ. MWG Section 2.D. -/
def commodity_space (n : ℕ) : Set (Fin n → ℝ) := {x | ∀ i, 0 ≤ x i}

/-- B(p, w) = {x ∈ ℝⁿ₊ | p·x ≤ w}. Bundles the consumer can afford at
prices p with wealth w. MWG Definition 2.D.1. -/
structure BudgetSet (n : ℕ) where
  prices : Fin n → ℝ
  wealth : ℝ
  hp_pos : ∀ i, 0 < prices i
  hw_nonneg : 0 ≤ wealth

/-- The budget set as a subset of ℝⁿ. -/
def budget_set (B : BudgetSet n) : Set (Fin n → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ (∑ i, B.prices i * x i) ≤ B.wealth}

theorem compact_budget_set (B : BudgetSet n) : IsCompact (budget_set B) :=
  budget_set_compact B.prices B.hp_pos B.wealth B.hw_nonneg

theorem budget_set_nonempty (B : BudgetSet n) : (budget_set B).Nonempty := by
  refine ⟨0, ?_⟩
  refine ⟨by intro i; exact le_refl 0, ?_⟩
  simp [B.hw_nonneg]

/-- Bundles in B(p, w) that are weakly preferred to every other affordable
bundle. MWG Definition 2.D.1. -/
def marshallian_demand (B : BudgetSet n) [PreferenceRelation (Fin n → ℝ)] : Set (Fin n → ℝ) :=
  {x ∈ budget_set B | ∀ y ∈ budget_set B, PreferenceRelation.weak x y}

/-- If preferences have a continuous utility representation, Marshallian
demand is non-empty for any budget set. MWG Proposition 3.D.1. -/
theorem marshallian_demand_nonempty (B : BudgetSet n) [PreferenceRelation (Fin n → ℝ)]
    (rep : UtilityRepresentation (Fin n → ℝ)) : (marshallian_demand B).Nonempty := by
  have h_compact : IsCompact (budget_set B) := compact_budget_set B
  have h_nonempty : (budget_set B).Nonempty := budget_set_nonempty B
  obtain ⟨x, hx, hmax⟩ := utility_maximum_attained rep.hu_continuous h_compact h_nonempty
  refine ⟨x, hx, ?_⟩
  intro y hy
  have h_uy_ux : rep.u y ≤ rep.u x := hmax y hy
  exact ((rep.represents x y).mp h_uy_ux)

/-- If preferences are locally non-satiated, any Marshallian demand
bundle exhausts the budget: p·x = w. The consumer spends every pound.
MWG Proposition 3.D.2. -/
theorem walras_law (B : BudgetSet n) [PreferenceRelation (Fin n → ℝ)]
    (hlns : local_non_satiation n (commodity_space n)) (x : Fin n → ℝ)
    (hx : x ∈ marshallian_demand B) :
    (∑ i, B.prices i * x i) = B.wealth := by
  by_cases h_eq : (∑ i, B.prices i * x i) = B.wealth
  · exact h_eq
  · have h_lt : (∑ i, B.prices i * x i) < B.wealth :=
      lt_of_le_of_ne (hx.1.2) h_eq
    have hx_nonneg : x ∈ commodity_space n := hx.1.1
    have h_open_set : {y | (∑ i, B.prices i * y i) < B.wealth} ∈ nhds x := by
      have h_cont : Continuous (fun y : Fin n → ℝ => ∑ i, B.prices i * y i) := by
        refine continuous_finset_sum _ (fun i _ => ?_)
        exact (continuous_const.mul (continuous_apply i))
      exact h_cont.continuousAt.preimage_mem_nhds (isOpen_Iio.mem_nhds h_lt)
    rcases hlns x hx_nonneg {y | (∑ i, B.prices i * y i) < B.wealth} h_open_set
      with ⟨y, ⟨hy_sum, hy_nonneg⟩, ⟨hy_weak, h_not_weak⟩⟩
    have hy_affordable : y ∈ budget_set B := by
      refine ⟨hy_nonneg, hy_sum.le⟩
    have hx_optimal : ∀ z ∈ budget_set B, PreferenceRelation.weak x z := hx.2
    have h_contra : PreferenceRelation.weak x y := hx_optimal y hy_affordable
    exfalso; exact h_not_weak h_contra

/-- Scaling (p, w) by any λ > 0 leaves the budget set unchanged.
MWG Definition 2.D.2. -/
theorem budget_set_homogeneous (B : BudgetSet n) (l : ℝ) (hl : 0 < l) :
    budget_set B = budget_set
    { prices := l • B.prices
      wealth := l • B.wealth
      hp_pos := fun i => by
        have := B.hp_pos i
        exact mul_pos hl this
      hw_nonneg := mul_nonneg (le_of_lt hl) B.hw_nonneg
    } := by
  ext x
  constructor
  · intro ⟨hx_nonneg, hx_sum⟩
    refine ⟨hx_nonneg, ?_⟩
    calc
      (∑ i, (l • B.prices) i * x i) = (∑ i, l * (B.prices i * x i)) := by
        simp [smul_eq_mul, mul_assoc]
      _ = l * (∑ i, B.prices i * x i) := by rw [Finset.mul_sum]
      _ ≤ l * B.wealth := mul_le_mul_of_nonneg_left hx_sum (le_of_lt hl)
      _ = l • B.wealth := by simp
  · intro ⟨hx_nonneg, hx_sum⟩
    refine ⟨hx_nonneg, ?_⟩
    have h_mul_ineq : l * (∑ i, B.prices i * x i) ≤ l * B.wealth := by
      calc
        l * (∑ i, B.prices i * x i) = (∑ i, l * (B.prices i * x i)) := by rw [Finset.mul_sum]
        _ = (∑ i, (l • B.prices) i * x i) := by simp [smul_eq_mul, mul_assoc]
        _ ≤ l • B.wealth := hx_sum
        _ = l * B.wealth := by simp
    exact le_of_mul_le_mul_left h_mul_ineq hl

/-- Marshallian demand is unchanged when prices and wealth are scaled by
the same positive factor. MWG Definition 2.D.2. -/
theorem demand_homogeneous_degree_zero (B : BudgetSet n) [PreferenceRelation (Fin n → ℝ)]
    (l : ℝ) (hl : 0 < l) :
    marshallian_demand B = marshallian_demand
    { prices := l • B.prices
      wealth := l • B.wealth
      hp_pos := fun i => by
        have := B.hp_pos i
        exact mul_pos hl this
      hw_nonneg := mul_nonneg (le_of_lt hl) B.hw_nonneg
    } := by
  ext x
  constructor
  · intro ⟨hx, hx_opt⟩
    have hx' : x ∈ budget_set
        { prices := l • B.prices
          wealth := l • B.wealth
          hp_pos := fun i => by
            have := B.hp_pos i
            exact mul_pos hl this
          hw_nonneg := mul_nonneg (le_of_lt hl) B.hw_nonneg
        } := by
      rw [budget_set_homogeneous B l hl] at hx
      exact hx
    refine ⟨hx', ?_⟩
    intro y hy
    rw [← budget_set_homogeneous B l hl] at hy
    exact hx_opt y hy
  · intro ⟨hx, hx_opt⟩
    have hx' : x ∈ budget_set B := by
      rw [← budget_set_homogeneous B l hl] at hx
      exact hx
    refine ⟨hx', ?_⟩
    intro y hy
    rw [budget_set_homogeneous B l hl] at hy
    exact hx_opt y hy

/-- Maximum utility attainable at prices p with wealth w. MWG Definition 3.D.1. -/
noncomputable def indirect_utility (B : BudgetSet n)
    [PreferenceRelation (Fin n → ℝ)] (rep : UtilityRepresentation (Fin n → ℝ)) : ℝ :=
  rep.u (Classical.choose (marshallian_demand_nonempty B rep))
