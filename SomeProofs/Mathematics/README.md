# Mathematics

## [`Infrastructure.lean`](Infrastructure.lean)

### `budget_set_compact`
For any strictly positive price vector $p \in \mathbb{R}^n$ and non-negative wealth $w$, the budget set $\{x \in \mathbb{R}^n_+ \mid p \cdot x \le w\}$ is compact in the Euclidean topology.

*Reference:* Mas-Colell, Whinston, & Green (1995, Proposition 2.D.1).

### `utility_maximum_attained`
A continuous function $f: X \to \mathbb{R}$ on a non-empty compact set $K \subset X$ attains its maximum.

*Reference:* Mas-Colell, Whinston, & Green (1995, Theorem M.C.1).

## [`FixedPoint.lean`](FixedPoint.lean)

### `brouwer_fixed_point_interval`
Any continuous $f: [0,1] \to [0,1]$ has a fixed point. Proved via the intermediate value theorem.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I).

### `brouwer_fixed_point_simplex`
For any $n$, any continuous map $f: \Delta^n \to \Delta^n$ from the standard $n$-simplex to itself has a fixed point. Proved via Sperner's lemma.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I); Border (1985).

### `kakutani_fixed_point_bridge`
An upper hemicontinuous, convex-valued correspondence $\varphi: C \to C$ on a non-empty compact convex set $C \subset \mathbb{R}^n$ has a fixed point.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I); Border (1985).

## [`Convexity.lean`](Convexity.lean)

### `envelope_theorem`
For a parameterised optimisation problem $V(\theta) = \max_{x} f(x, \theta)$, the total derivative at an optimum satisfies $V'(\theta) = \partial f / \partial \theta\, (x^*(\theta), \theta)$.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.L).

### `kkt_sufficiency`
If $f$ is concave and the constraints $g_j$ are convex, any point satisfying the KKT conditions is a global maximiser.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.K); Boyd & Vandenberghe (2004, Chapter 5).
