# Compute category probabilities of the rating scale model

Computes the probability of each answer category, and its first
derivative, at an ability value, under the rating scale model of Andrich
(1978).

## Usage

``` r
compute_pi_rsm(theta, bank, D = 1)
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

- D:

  metric constant, 1 or 1.702

## Value

list of `Pi`, the probabilities, one row per item and one column per
category, and `dPi`, their first derivatives

## Details

The probability of category \\k\\ of item \\j\\ is \$\$P(X = k \mid
\theta) = \frac{\exp \sum\_{t=1}^{k} D(\theta - (\lambda_j + \delta_t))}
{\sum\_{h=0}^{m} \exp \sum\_{t=1}^{h} D(\theta - (\lambda_j +
\delta_t))}\$\$ with the empty sum of category 0 equal to zero. It
returns the same result as `catR::Pi(model = "RSM")`.

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md),
[`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md),
[`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_likelihood_rsm.md),
[`compute_next_item_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_next_item_rsm.md),
[`compute_normal_density()`](https://sedzinfo.github.io/golemcat/reference/compute_normal_density.md),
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
compute_pi_rsm(theta = 0, bank = bank)$Pi
#>             cat0       cat1        cat2        cat3        cat4
#> Item1 0.08827106 0.02781046 0.030704594 0.190454305 0.662759579
#> Item2 0.23732018 0.05375358 0.042666335 0.190263548 0.475996359
#> Item3 0.95403130 0.03611457 0.004790796 0.003570467 0.001492864
#> Item4 0.45604320 0.07644622 0.044906724 0.148203679 0.274400176
#> Item5 0.50098691 0.07924783 0.043929232 0.136808204 0.239027827
# each item's probabilities add up to 1
rowSums(compute_pi_rsm(theta = 0, bank = bank)$Pi)
#> Item1 Item2 Item3 Item4 Item5 
#>     1     1     1     1     1 
```
