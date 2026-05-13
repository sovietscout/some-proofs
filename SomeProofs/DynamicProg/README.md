# Dynamic Programming

## [`Basic.lean`](Basic.lean)

### `DynamicProgram`
State space $S$, action space $A$, transition $g: S \times A \to S$, payoff $r: S \times A \to \mathbb{R}$.

*Reference:* Ljungqvist & Sargent (2004, Chapter 3).

### `bellman_contraction`
The Bellman operator $T v(s) = \max_a \{ r(s,a) + \beta v(g(s,a)) \}$ is a contraction mapping under Blackwell's sufficient conditions (monotonicity and discounting). The unique fixed point is the value function.

*Reference:* Stokey, Lucas, & Prescott (1989, Theorem 4.2).

### `principle_of_optimality`
The fixed point of the Bellman operator equals the supremum of the sequence problem. This justifies recursive solution methods.

*Reference:* Stokey, Lucas, & Prescott (1989, Theorem 4.3).
