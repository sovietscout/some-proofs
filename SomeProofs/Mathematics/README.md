# Mathematics

## [`Infrastructure.lean`](Infrastructure.lean)

### `budget_set_compact`
For any strictly positive price vector $p \in \mathbb{R}^n$ and non-negative wealth $w$, the budget set $\{x \in \mathbb{R}^n_+ \mid p \cdot x \le w\}$ is compact in the Euclidean topology.

*Reference:* Mas-Colell, Whinston, & Green (1995, Proposition 2.D.1).

### `utility_maximum_attained`
A continuous function $f: X \to \mathbb{R}$ on a non-empty compact set $K \subset X$ attains its maximum: there exists $x^* \in K$ such that $f(x^*) \ge f(y)$ for all $y \in K$.

*Reference:* Mas-Colell, Whinston, & Green (1995, Theorem M.C.1).

## [`FixedPoint.lean`](FixedPoint.lean)

### `brouwer_fixed_point_interval`
Any continuous function $f: [0,1] \to [0,1]$ has a fixed point $x = f(x)$. Proved via the intermediate value theorem applied to $g(x) = f(x) - x$.

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I).

### `brouwer_fixed_point_simplex`
For any $n$, any continuous map $f: \Delta^n \to \Delta^n$ from the standard $n$-simplex to itself has a fixed point. (Proof via Sperner's lemma — combinatorial part pending.)

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I); Border (1985).

### `kakutani_fixed_point_bridge`
An upper hemicontinuous, convex-valued correspondence $\varphi: C \to C$ on a non-empty compact convex set $C \subset \mathbb{R}^n$ has a fixed point $x \in \varphi(x)$. (Stated — proof via Brouwer approximation argument pending.)

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.I); Border (1985).

## [`Convexity.lean`](Convexity.lean)

### `envelope_theorem`
For a parameterised optimisation problem $V(\theta) = \max_{x} f(x, \theta)$, at an optimal choice $x^*(\theta)$ the total derivative satisfies $V'(\theta) = \partial f / \partial \theta\, (x^*(\theta), \theta)$. (Stated — requires calculus in normed spaces.)

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.L).

### `kkt_sufficiency`
Let $f$ be concave and the constraint functions $g_j$ be convex. If $(x^*, \lambda^*)$ satisfies the KKT first-order conditions (stationarity, primal feasibility, complementary slackness), then $x^*$ is a global maximiser. (Stated — proof via convex analysis pending.)

*Reference:* Mas-Colell, Whinston, & Green (1995, Appendix M.K); Boyd & Vandenberghe (2004, Chapter 5).
