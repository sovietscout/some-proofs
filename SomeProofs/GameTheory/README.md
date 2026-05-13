# Game Theory

## [`Basic.lean`](Basic.lean)

### `StrategicGame`
Strategic (normal) form game with $n$ players, strategy sets $S_i$, and payoff functions $u_i$.

*Reference:* Mas-Colell, Whinston, & Green (1995, Chapter 7.D).

### `nash_existence_finite`
Every finite strategic-form game has at least one Nash equilibrium in mixed strategies. Proved via Kakutani's fixed point theorem on the best-reply correspondence.

*Reference:* Mas-Colell, Whinston, & Green (1995, Proposition 8.D.1).
