# Dynamic Programming

## [`Basic.lean`](Basic.lean)

### `DynamicProgram`
State $S$, action $A$, transition $g$, payoff $r$. Ljungqvist-Sargent Ch 3.

### `bellman_contraction`
$T v(s)=\max_a\{r(s,a)+\beta v(g(s,a))\}$ is a contraction. (Stated.) Stokey-Lucas Thm 4.2.

### `principle_of_optimality`
Bellman fixed point $=$ sequence optimum. (Stated.) Stokey-Lucas Thm 4.3.
