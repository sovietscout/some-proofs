# Utils — Notations and Tactics

## [`Notations.lean`](Notations.lean)

| Notation | Meaning |
|----------|---------|
| `x ≽ y` | `PreferenceRelation.weak x y` — x is at least as good as y |
| `x ≻ y` | `PreferenceRelation.strict x y` — x is strictly better than y |
| `x ∼ y` | `PreferenceRelation.indiff x y` — x and y are indifferent |

## [`Tactics.lean`](Tactics.lean)

| Tactic | Behaviour |
|--------|-----------|
| `econ_simp` | `simp` attribute for economic normalisations. Tag lemmas with `@[econ_simp]` for automatic simplification. |
| `solve_budget` | Discharges budget constraint goals using `simp [econ_simp]`, `positivity`, and `nlinarith`. |
| `solve_foc` | Automates first-order condition reasoning for constrained optimisation problems. |
