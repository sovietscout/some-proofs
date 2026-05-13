# Consumer Theory

## [`Basic.lean`](Basic.lean)

### `PreferenceRelation`
A typeclass providing `weak`, `strict`, and `indiff` relations. MWG Ch 1.B.

### `preference_complete`
$\forall x,y,\; x\succcurlyeq y\lor y\succcurlyeq x$. MWG Def 1.B.1.

### `preference_transitive`
$x\succcurlyeq y\land y\succcurlyeq z\Rightarrow x\succcurlyeq z$. MWG Def 1.B.1.

### `preference_continuous`
Upper and lower contour sets are closed. MWG Def 3.C.1.

### `local_non_satiation`
$\forall x,\forall U\in\mathcal{N}(x),\exists y\in U,\;y\succ x$. MWG Def 3.B.3.

### `preference_convex`
$x\succcurlyeq z\land y\succcurlyeq z\Rightarrow tx+(1-t)y\succcurlyeq z$ for $t\in[0,1]$. MWG Def 3.B.4.

### `preference_monotone`
$y\le x\Rightarrow x\succcurlyeq y$. MWG Def 3.B.2.

### `UtilityRepresentation`
$u(x)\ge u(y)\iff x\succcurlyeq y$ with $u$ continuous. MWG Sec 3.C.

### `BudgetSet`
$B(p,w)=\{x\ge0\mid p\cdot x\le w\}$, compact and non-empty. MWG Def 2.D.1.

### `marshallian_demand_nonempty`
Continuous utility $\Rightarrow$ demand non-empty. MWG Prop 3.D.1.

### `walras_law`
LNS $\Rightarrow p\cdot x=w$. MWG Prop 3.D.2.

### `demand_homogeneous_degree_zero`
$x(\lambda p,\lambda w)=x(p,w)$ for $\lambda>0$. MWG Def 2.D.2.
