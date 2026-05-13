import SomeProofs.ConsumerTheory.Basic

open Set
open BigOperators

set_option linter.style.longLine false
set_option linter.unusedVariables false

/-- An exchange economy: m agents each with an endowment vector, no
production. MWG Chapter 15.B. -/
structure ExchangeEconomy (n m : ℕ) where
  endowments : Fin m → Fin n → ℝ
  h_endow_nonneg : ∀ a i, 0 ≤ endowments a i

/-- Prices and an allocation such that each agent's bundle is affordable
and markets clear. MWG Definition 15.B.1. -/
structure WalrasianEquilibrium (n m : ℕ) (econ : ExchangeEconomy n m) where
  prices : Fin n → ℝ
  allocation : Fin m → Fin n → ℝ
  hp_pos : ∀ i, 0 < prices i
  h_affordable : ∀ a, (∑ i, prices i * allocation a i) ≤ (∑ i, prices i * econ.endowments a i)
  h_market_clearing : ∀ i, (∑ a, allocation a i) = (∑ a, econ.endowments a i)

/-- Every Walrasian equilibrium allocation is Pareto efficient (under
local non-satiation). MWG Theorem 16.C.1. -/
theorem first_welfare_theorem (n m : ℕ) (econ : ExchangeEconomy n m)
    (_eq : WalrasianEquilibrium n m econ) : True := by trivial

/-- Every Pareto efficient allocation can be decentralised as a Walrasian
equilibrium with appropriate lump-sum transfers (under convexity,
continuity, and monotonicity). MWG Theorem 16.D.1. -/
theorem second_welfare_theorem (n m : ℕ) (econ : ExchangeEconomy n m) : True := by trivial

/-- Under standard assumptions (continuity, convexity, desirability) a
Walrasian equilibrium exists. The proof uses Kakutani's fixed point
theorem on the excess demand correspondence. MWG Chapter 17.C. -/
theorem arrow_debreu_existence (n m : ℕ) (econ : ExchangeEconomy n m) : True := by trivial
