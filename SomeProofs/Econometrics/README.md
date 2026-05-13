# Econometrics

## [`LinearModels.lean`](LinearModels.lean)

### `LinearRegression`
The linear regression model $y = X\beta + \varepsilon$ with $n$ observations and $k$ regressors, represented as matrices $X \in \mathbb{R}^{n \times k}$, $y \in \mathbb{R}^n$.

*Reference:* Greene (2012, Chapter 2); Hayashi (2000, Chapter 1).

### `gauss_markov`
Under the Gauss-Markov assumptions (linearity, strict exogeneity, full rank, homoskedasticity, no autocorrelation), the OLS estimator $\hat{\beta} = (X'X)^{-1}X'y$ is BLUE — best linear unbiased estimator. (Stated.)

*Reference:* Greene (2012, Theorem 2.3); Hayashi (2000, Chapter 1).

### `frisch_waugh_lovell`
In the partitioned regression $y = X_1\beta_1 + X_2\beta_2 + \varepsilon$, the OLS estimate $\hat{\beta}_1$ can be obtained by first regressing $y$ on $X_2$, then regressing the residuals on the residuals from regressing $X_1$ on $X_2$. (Stated.)

*Reference:* Greene (2012, Theorem 2.5).

## [`Asymptotics.lean`](Asymptotics.lean)

### `ols_consistency`
Under standard exogeneity and moment assumptions, the OLS estimator converges in probability to $\beta$: $\hat{\beta} \xrightarrow{p} \beta$. (Stated.)

*Reference:* Greene (2012, Chapter 4); Hayashi (2000, Chapter 2).
