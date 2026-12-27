# Compute the likelihood of a response pattern

Computes the product, over the items, of the probability of the category
given, under local independence.

## Usage

``` r
compute_likelihood_rsm(theta, bank, x, D = 1)
```

## Arguments

- theta:

  ability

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

## Value

likelihood, a number

## Details

With the answers \\x_j\\, \$\$L(\theta) = \prod_j P(X_j = x_j \mid
\theta)\$\$

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md),
[`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md),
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
compute_likelihood_rsm(theta = 0, bank = bank, x = c(4, 3, 2, 1, 0))
#> [1] 2.313671e-05
```
