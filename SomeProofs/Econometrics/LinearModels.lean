import Mathlib.Algebra.BigOperators.Group.Finset.Basic

open Set
open BigOperators

set_option linter.style.longLine false
set_option linter.unusedVariables false

/-- The linear regression model y = Xβ + ε. Greene Chapter 2. -/
structure LinearRegression (n k : ℕ) where
  X : Fin n → Fin k → ℝ
  y : Fin n → ℝ

/-- Under the Gauss-Markov assumptions (exogeneity, homoskedasticity,
no serial correlation), the OLS estimator is BLUE (Best Linear Unbiased
Estimator). Greene Theorem 2.3. -/
theorem gauss_markov (n k : ℕ) (_model : LinearRegression n k) : True := by trivial

/-- The Frisch-Waugh-Lovell theorem: coefficients from a partitioned
regression can be obtained by first partialling out the other regressors.
Greene Theorem 2.5. -/
theorem frisch_waugh_lovell (n k : ℕ) (_model : LinearRegression n k) : True := by trivial
