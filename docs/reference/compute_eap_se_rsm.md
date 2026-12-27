# Compute the standard error of the EAP estimate

Computes the posterior standard deviation when `theta` is the EAP
estimate; at any other value, the posterior root mean squared deviation
around it.

## Usage

``` r
compute_eap_se_rsm(
  theta,
  bank,
  x,
  D = 1,
  priorPar = c(0, 1),
  lower = -4,
  upper = 4,
  nqp = 33
)
```

## Arguments

- theta:

  EAP estimate

- bank:

  matrix of item parameters, one row per item: column 1 is the location
  of the item \\\lambda_j\\, the other columns the thresholds
  \\\delta_1\\ to \\\delta_m\\, the same in every row (which makes it
  the rating scale and not the partial credit model); a 5-point Likert
  item, scored 0 to 4, needs 5 columns

- x:

  vector of the answers, scored 0 to m, one per row of `bank`

- D:

  metric constant, 1 or 1.702

- priorPar:

  mean and standard deviation of the normal prior

- lower, upper:

  range of the quadrature

- nqp:

  number of quadrature points

## Value

standard error, a number

## Details

With the likelihood \\L(\theta)\\ and the normal prior \\g(\theta)\\,
\$\$SE(\hat\theta) = \sqrt{\frac{\int (\theta - \hat\theta)^2 \\
L(\theta) \\ g(\theta) \\ d\theta}{\int L(\theta) \\ g(\theta) \\
d\theta}}\$\$ It returns the same result as
`catR::eapSem(model = "RSM")`.

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md),
[`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_likelihood_rsm.md),
[`compute_next_item_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_next_item_rsm.md),
[`compute_normal_density()`](https://sedzinfo.github.io/golemcat/reference/compute_normal_density.md),
[`compute_pi_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_pi_rsm.md),
[`integrate_cat()`](https://sedzinfo.github.io/golemcat/reference/integrate_cat.md)

## Examples

``` r
bank <- matrix(
  data = c(
    -0.560, -0.230, 1.559, 0.071, 0.129,
    rep(x = 1.715, times = 5),
    rep(x = 0.461, times = 5),
    rep(x = -1.265, times = 5),
    rep(x = -0.687, times = 5)
  ),
  nrow = 5,
  dimnames = list(1:5, c("lambdaj", "delta1", "delta2", "delta3", "delta4"))
)
x <- c(4, 3, 2, 1, 0)
compute_eap_se_rsm(
  theta = compute_eap_rsm(bank = bank, x = x),
  bank = bank,
  x = x
)
#> [1] 0.3218065
```
