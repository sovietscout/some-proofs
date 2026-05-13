import Lean
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

open Lean Meta Elab Tactic

/--
`econ_simp` is a `simp` attribute for economic normalisations.
Extend with lemmas tagged `@[econ_simp]` to automatically
simplify common economic expressions.
-/
initialize econ_simp_ext : SimpExtension ←
  registerSimpAttr `econ_simp "simpset for economic normalisations"

/--
`solve_budget` discharges goals related to:
- Budget constraint non-negativity
- Walras' Law (p·z = 0)
- Inner product identities

Currently a thin wrapper over `simp` with `econ_simp`.
Will be extended with dedicated automation in Phase 2+.
-/
syntax "solve_budget" : tactic

macro_rules
  | `(tactic| solve_budget) => `(tactic|
    (simp [econ_simp] <;> try positivity <;> try nlinarith))

/--
`solve_foc` automates first-order condition reasoning
for constrained optimisation problems.
-/
syntax "solve_foc" : tactic

macro_rules
  | `(tactic| solve_foc) => `(tactic|
    (simp [econ_simp] <;> try nlinarith))
