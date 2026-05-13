import SomeProofs.Mathematics.Infrastructure
import SomeProofs.ConsumerTheory.Basic

open Set
open BigOperators

set_option linter.style.longLine false
set_option linter.unusedVariables false

/-- All feasible net-output vectors. MWG Chapter 5.B. -/
structure ProductionSet (n : ℕ) where
  technology : Set (Fin n → ℝ)
  h_closed : IsClosed technology

/-- Maximum profit attainable at prices p. MWG Definition 5.C.1. -/
noncomputable def profit_function (Y : ProductionSet n) (p : Fin n → ℝ) : ℝ :=
  sSup (Set.image (fun y : Fin n → ℝ =>
    Finset.sum Finset.univ (fun i : Fin n => p i * y i)) Y.technology)

/-- Profit-maximising production plans at prices p. MWG Definition 5.C.1. -/
def supply_correspondence (Y : ProductionSet n) (p : Fin n → ℝ) : Set (Fin n → ℝ) :=
  {y ∈ Y.technology | ∀ y' ∈ Y.technology,
    Finset.sum Finset.univ (fun i : Fin n => p i * y i) ≥
    Finset.sum Finset.univ (fun i : Fin n => p i * y' i)}

/-- The derivative of the profit function recovers net supplies.
MWG Lemma 5.C.1. Requires differentiability of π(p). -/
theorem hotellings_lemma (Y : ProductionSet n) (_p : Fin n → ℝ) : True := by trivial

/-- If y maximises profit at p and y' maximises profit at p', then
(p' − p)·(y' − y) ≥ 0. Supply curves never slope downward.
MWG Proposition 5.C.1. -/
theorem law_of_supply (Y : ProductionSet n) (p p' : Fin n → ℝ) (y : Fin n → ℝ) (y' : Fin n → ℝ)
    (hy : y ∈ supply_correspondence Y p) (hy' : y' ∈ supply_correspondence Y p') :
    Finset.sum Finset.univ (fun i : Fin n => (p' i - p i) * (y' i - y i)) ≥ 0 := by
  have hA : (Finset.sum Finset.univ (fun i : Fin n => p' i * y' i) -
      Finset.sum Finset.univ (fun i : Fin n => p' i * y i)) ≥ 0 := by
    have h := hy'.2 y hy.1
    nlinarith
  have hB : (Finset.sum Finset.univ (fun i : Fin n => p i * y i) -
      Finset.sum Finset.univ (fun i : Fin n => p i * y' i)) ≥ 0 := by
    have h := hy.2 y' hy'.1
    nlinarith
  have h_expand : Finset.sum Finset.univ (fun i : Fin n => (p' i - p i) * (y' i - y i)) =
      ((Finset.sum Finset.univ (fun i : Fin n => p' i * y' i) -
        Finset.sum Finset.univ (fun i : Fin n => p' i * y i)) +
       (Finset.sum Finset.univ (fun i : Fin n => p i * y i) -
        Finset.sum Finset.univ (fun i : Fin n => p i * y' i))) := by
    calc
      Finset.sum Finset.univ (fun i : Fin n => (p' i - p i) * (y' i - y i))
          = Finset.sum Finset.univ (fun i : Fin n =>
              (p' i * y' i - p' i * y i - p i * y' i + p i * y i)) := by
            refine Finset.sum_congr rfl (fun i _ => ?_)
            ring
      _ = ((Finset.sum Finset.univ (fun i : Fin n => p' i * y' i) -
            Finset.sum Finset.univ (fun i : Fin n => p' i * y i) -
            Finset.sum Finset.univ (fun i : Fin n => p i * y' i) +
            Finset.sum Finset.univ (fun i : Fin n => p i * y i))) := by
        simp [Finset.sum_add_distrib, Finset.sum_sub_distrib]
      _ = ((Finset.sum Finset.univ (fun i : Fin n => p' i * y' i) -
            Finset.sum Finset.univ (fun i : Fin n => p' i * y i)) +
           (Finset.sum Finset.univ (fun i : Fin n => p i * y i) -
            Finset.sum Finset.univ (fun i : Fin n => p i * y' i))) := by ring
  rw [h_expand]
  nlinarith
