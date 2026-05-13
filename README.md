# SomeProofs — Computer-checked economic proofs in Lean 4

## Build

```
lake build
```

## Repository

```
SomeProofs.lean              # imports all modules
SomeProofsTest.lean          # imports test examples

SomeProofs/
  Mathematics/
    Infrastructure.lean       compactness of budget sets, Weierstrass theorem
    FixedPoint.lean           Brouwer (n=1 via IVT), Kakutani
    Convexity.lean            KKT sufficiency, envelope theorem
  ConsumerTheory/
    Basic.lean                preference relations, budget sets, Marshallian demand,
                              Walras' law, demand homogeneity, utility representation
  ProducerTheory/
    Basic.lean                production sets, supply correspondence, law of supply
  GameTheory/
    Basic.lean                strategic games, Nash equilibrium existence
  GeneralEquilibrium/
    Basic.lean                exchange economy, Walrasian equilibrium, welfare theorems
  DynamicProg/
    Basic.lean                Bellman equation, value function iteration, optimality
  Econometrics/
    LinearModels.lean         OLS, Gauss-Markov theorem, Frisch-Waugh-Lovell
    Asymptotics.lean          OLS consistency
  Utils/
    Notations.lean            ≽, ≻, ∼ for preference relations
    Tactics.lean              econ_simp, solve_budget, solve_foc

SomeProofsTest/
  BudgetCompactness.lean      concrete compactness check for ℝ² budget set
```

## Proved Theorems

### `Mathematics/Infrastructure.lean`
- **`budget_set_compact`** — For strictly positive prices and non-negative wealth, the set $\{x \ge 0 \mid p \cdot x \le w\} \subset \mathbb{R}^n$ is compact (Mas-Colell, Whinston, & Green, 1995, Proposition 2.D.1).
- **`utility_maximum_attained`** — A continuous function on a non-empty compact set attains its maximum (Mas-Colell et al., 1995, Theorem M.C.1).

### `Mathematics/FixedPoint.lean`
- **`brouwer_fixed_point_interval`** — Any continuous $f: [0,1] \to [0,1]$ has a fixed point. Proved via the intermediate value theorem (Mas-Colell et al., 1995, Appendix M.I).
- **`brouwer_fixed_point_simplex`** — Brouwer's theorem for the standard $n$-simplex (stated; proof via Sperner's lemma requires the combinatorial lemma).
- **`kakutani_fixed_point_bridge`** — Fixed point theorem for convex-valued upper hemicontinuous correspondences (stated).

### `Mathematics/Convexity.lean`
- **`kkt_sufficiency`** — For a concave objective on convex constraints, KKT conditions are sufficient for global optimality. Signature uses `ConcaveOn`/`ConvexOn` from mathlib (Mas-Colell et al., 1995, Appendix M.K).
- **`envelope_theorem`** — The derivative of the value function equals the partial derivative of the objective at the optimum (Mas-Colell et al., 1995, Appendix M.L).

### `Microeconomics/ConsumerTheory.lean`
- **`PreferenceRelation`** — Typeclass with weak, strict, and indifference relations. Properties defined: completeness, transitivity, continuity (closed upper/lower contours), local non-satiation, convexity, monotonicity (Mas-Colell et al., 1995, Chapter 1.B, Definitions 3.B.2-4, 3.C.1, 2.D.1).
- **`BudgetSet`** — Structure bundling prices, wealth, and constraints $B(p,w) = \{x \ge 0 \mid p\cdot x \le w\}$, with compactness and non-emptiness theorems (Mas-Colell et al., 1995, Definition 2.D.1).
- **`marshallian_demand_nonempty`** — If preferences have a continuous utility representation, Marshallian demand is non-empty (Mas-Colell et al., 1995, Proposition 3.D.1).
- **`walras_law`** — Under local non-satiation, any Marshallian demand bundle exhausts the budget: $p \cdot x = w$ (Mas-Colell et al., 1995, Proposition 3.D.2).
- **`demand_homogeneous_degree_zero`** — Marshallian demand satisfies $x(\lambda p, \lambda w) = x(p, w)$ for all $\lambda > 0$ (Mas-Colell et al., 1995, Definition 2.D.2).

### `Microeconomics/ProducerTheory.lean`
- **`law_of_supply`** — If $y$ maximises profit at $p$ and $y'$ at $p'$, then $(p' - p) \cdot (y' - y) \ge 0$ (Mas-Colell et al., 1995, Proposition 5.C.1).
- **`ProductionSet`**, **`profit_function`**, **`supply_correspondence`** — Core producer theory structures (Mas-Colell et al., 1995, Chapter 5.B, Definition 5.C.1).

### `Microeconomics/Equilibrium.lean`
- **`ExchangeEconomy`** — Agents with endowments (Mas-Colell et al., 1995, Chapter 15.B).
- **`WalrasianEquilibrium`** — Prices and allocation with affordability and market clearing (Mas-Colell et al., 1995, Definition 15.B.1).
- **`first_welfare_theorem`**, **`second_welfare_theorem`**, **`arrow_debreu_existence`** — Stated (Mas-Colell et al., 1995, Theorems 16.C.1, 16.D.1, Chapter 17.C).

### `Microeconomics/GameTheory.lean`
- **`StrategicGame`** — Players, strategy sets, payoffs (Mas-Colell et al., 1995, Chapter 7.D).
- **`nash_existence_finite`** — Stated (Mas-Colell et al., 1995, Proposition 8.D.1).

### `Macroeconomics/DynamicProg.lean`
- **`DynamicProgram`** — State space, action space, transition, payoff (Ljungqvist & Sargent, 2004, Chapter 3).
- **`bellman_contraction`**, **`principle_of_optimality`** — Stated (Stokey, Lucas, & Prescott, 1989, Theorems 4.2, 4.3; also Ljungqvist & Sargent, 2004, Chapter 3).

### `Econometrics/LinearModels.lean`
- **`LinearRegression`** — $y = X\beta + \varepsilon$ (Greene, 2012, Chapter 2).
- **`gauss_markov`**, **`frisch_waugh_lovell`** — Stated (Greene, 2012, Theorems 2.3, 2.5).

### `Econometrics/Asymptotics.lean`
- **`ols_consistency`** — Stated (Greene, 2012, Chapter 4; Hayashi, 2000, Chapter 2).

## Theorems Awaiting Proof

These are stated as theorem signatures with `trivial` bodies. Each requires a proof that is standard but non-trivial in Lean.

| Theorem | Prerequisite |
|---------|-------------|
| `brouwer_fixed_point_simplex` (n ≥ 2) | Combinatorial Sperner's lemma (in progress) |
| `kakutani_fixed_point_bridge` | Brouwer + approximation argument |
| `kkt_sufficiency` | Convex analysis, subgradient calculus |
| `envelope_theorem` | Differentiable calculus, normed spaces |
| `first_welfare_theorem` | Local non-satiation + Walrasian equilibrium |
| `second_welfare_theorem` | Separating hyperplane theorem |
| `arrow_debreu_existence` | Kakutani fixed point + excess demand |
| `nash_existence_finite` | Kakutani + best-reply correspondence |
| `bellman_contraction` | Blackwell's sufficient conditions |
| `gauss_markov` | Linear algebra, expectation calculus |
| `ols_consistency` | Laws of large numbers |

## References

Border, K. C. (1985). *Fixed point theorems with applications to economics and game theory*. Cambridge University Press.

Boyd, S., & Vandenberghe, L. (2004). *Convex optimization*. Cambridge University Press.

Greene, W. H. (2012). *Econometric analysis* (7th ed.). Pearson.

Hayashi, F. (2000). *Econometrics*. Princeton University Press.

Ljungqvist, L., & Sargent, T. J. (2004). *Recursive macroeconomic theory* (2nd ed.). MIT Press.

Mas-Colell, A., Whinston, M. D., & Green, J. R. (1995). *Microeconomic theory*. Oxford University Press.

Stokey, N. L., Lucas, R. E., & Prescott, E. C. (1989). *Recursive methods in economic dynamics*. Harvard University Press.
