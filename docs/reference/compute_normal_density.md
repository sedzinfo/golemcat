# Compute the normal density

Computes the density of the normal distribution, used as the prior of
the EAP estimate.

## Usage

``` r
compute_normal_density(x, mean = 0, sd = 1)
```

## Arguments

- x:

  numeric vector of values at which the density is evaluated

- mean:

  mean of the distribution

- sd:

  standard deviation of the distribution

## Value

numeric vector of densities

## Details

With mean \\\mu\\ and standard deviation \\\sigma\\, \$\$f(x) =
\frac{1}{\sigma \sqrt{2 \pi}} \exp\left(-\frac{(x - \mu)^2}{2
\sigma^2}\right)\$\$ It returns the same result as
[`stats::dnorm()`](https://rdrr.io/r/stats/Normal.html).

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md),
[`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md),
[`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_likelihood_rsm.md),
[`compute_next_item_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_next_item_rsm.md),
[`compute_pi_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_pi_rsm.md),
[`integrate_cat()`](https://sedzinfo.github.io/golemcat/reference/integrate_cat.md)

## Examples

``` r
v <- seq(from = -3, to = 3, by = 0.1)
all.equal(target = compute_normal_density(x = v), current = dnorm(v))
#> [1] TRUE
```
