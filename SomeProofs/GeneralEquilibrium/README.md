# General Equilibrium

## [`Basic.lean`](Basic.lean)

### `ExchangeEconomy`
$m$ agents with endowments $e_a \in \mathbb{R}^n_+$.

*Reference:* Mas-Colell, Whinston, & Green (1995, Chapter 15.B).

### `WalrasianEquilibrium`
Prices $p \gg 0$ and an allocation $\{x_a\}$ such that each agent's bundle is affordable and markets clear.

*Reference:* Mas-Colell, Whinston, & Green (1995, Definition 15.B.1).

### `first_welfare_theorem`
Every Walrasian equilibrium allocation is Pareto efficient under local non-satiation.

*Reference:* Mas-Colell, Whinston, & Green (1995, Theorem 16.C.1).

### `second_welfare_theorem`
Every Pareto optimum can be decentralised as a Walrasian equilibrium with lump-sum transfers.

*Reference:* Mas-Colell, Whinston, & Green (1995, Theorem 16.D.1).

### `arrow_debreu_existence`
A Walrasian equilibrium exists under standard continuity, convexity, and desirability assumptions. Proved via Kakutani's fixed point theorem.

*Reference:* Mas-Colell, Whinston, & Green (1995, Chapter 17.C).
