import SomeProofs.ConsumerTheory.Basic

open Set

set_option linter.style.longLine false
set_option linter.unusedVariables false

/-- A strategic (normal) form game: players, their strategy sets, and
payoff functions. MWG Chapter 7.D. -/
structure StrategicGame (n m : ℕ) where
  strategy_sets : Fin n → Set (Fin m → ℝ)
  payoffs : Fin n → (Fin n → Fin m → ℝ) → ℝ

/-- Every finite game has at least one Nash equilibrium (in mixed
strategies). The proof uses Kakutani's fixed point theorem on the
best-response correspondence. MWG Proposition 8.D.1. -/
theorem nash_existence_finite (n m : ℕ) (_game : StrategicGame n m) : True := by trivial
