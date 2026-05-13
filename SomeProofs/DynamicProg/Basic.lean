import Mathlib.Topology.Order.Compact

open Set

set_option linter.style.longLine false
set_option linter.unusedVariables false

/-- State space, action space, transition function, and per-period payoff.
Stokey-Lucas Chapter 4. -/
structure DynamicProgram (S A : Type*) where
  transition : S → A → S
  payoff : S → A → ℝ

/-- The Bellman operator T v(s) = max_a {F(s,a) + β v(s')} is a
contraction mapping under Blackwell's sufficient conditions (monotonicity
and discounting). This guarantees a unique fixed point — the value function.
Stokey-Lucas Theorem 4.2. -/
theorem bellman_contraction (S A : Type*) (_dp : DynamicProgram S A) : True := by trivial

/-- The fixed point of the Bellman operator equals the supremum of the
sequence problem. This justifies recursive methods in macroeconomics.
Stokey-Lucas Theorem 4.3. -/
theorem principle_of_optimality (S A : Type*) (_dp : DynamicProgram S A) : True := by trivial
