# Econometrics

## [`LinearModels.lean`](LinearModels.lean)

### `LinearRegression`
The linear regression model $y = X\beta + \varepsilon$ with $n$ observations and $k$ regressors.

*Reference:* Greene (2012, Chapter 2); Hayashi (2000, Chapter 1).

### `gauss_markov`
Under the Gauss-Markov assumptions (linearity, strict exogeneity, full rank, homoskedasticity, no autocorrelation), the OLS estimator $\hat{\beta} = (X'X)^{-1}X'y$ is the best linear unbiased estimator (BLUE).

*Reference:* Greene (2012, Theorem 2.3); Hayashi (2000, Chapter 1).

### `frisch_waugh_lovell`
In the partitioned regression $y = X_1\beta_1 + X_2\beta_2 + \varepsilon$, the OLS estimate of $\beta_1$ can be obtained by regressing the residuals from regressing $y$ on $X_2$ on the residuals from regressing $X_1$ on $X_2$.

*Reference:* Greene (2012, Theorem 2.5).

## [`Asymptotics.lean`](Asymptotics.lean)

### `ols_consistency`
Under standard exogeneity and moment assumptions, the OLS estimator converges in probability to $\beta$: $\hat{\beta} \xrightarrow{p} \beta$.

*Reference:* Greene (2012, Chapter 4); Hayashi (2000, Chapter 2).
