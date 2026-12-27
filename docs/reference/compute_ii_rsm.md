# Compute item information of the rating scale model

Computes the Fisher information of each item at an ability value.

## Usage

``` r
compute_ii_rsm(theta, bank, D = 1)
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

list with `Ii`, the information of each item

## Details

The information of item \\j\\ is \$\$I_j(\theta) = \sum_k
\frac{(dP\_{jk} / d\theta)^2}{P\_{jk}}\$\$ Under the rating scale model
every item shares the same thresholds, so every information curve has
the same shape and differs only by a shift of \\\lambda_j\\. The test
information is the sum of the item information. It returns the same
result as `catR::Ii(model = "RSM")`.

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md),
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
compute_ii_rsm(theta = 0, bank = bank)
#> $Ii
#> [1] 1.5020380 2.7204563 0.1074066 3.0614345 2.9586254
#> 
sum(compute_ii_rsm(theta = 0, bank = bank)$Ii) # test information
#> [1] 10.34996
```
