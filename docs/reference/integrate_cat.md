# Integrate by the trapezoidal rule

Integrates `y = f(x)` over the points `x`, as
[`catR::integrate.catR()`](https://rdrr.io/pkg/catR/man/integrate.catR.html)
does.

## Usage

``` r
integrate_cat(x, y)
```

## Arguments

- x:

  numeric vector of the points of integration, in increasing order

- y:

  numeric vector of the values of the function at `x`

## Value

integral, a number

## Details

With the points \\x_1 \< \dots \< x_n\\ and the values \\y_i = f(x_i)\\,
\$\$\int f(x) \\ dx \approx \sum\_{i=1}^{n-1} (x\_{i+1} - x_i)
\frac{y_i + y\_{i+1}}{2}\$\$

## See also

Other rating scale model:
[`compute_eap_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_rsm.md),
[`compute_eap_se_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_eap_se_rsm.md),
[`compute_ii_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_ii_rsm.md),
[`compute_likelihood_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_likelihood_rsm.md),
[`compute_next_item_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_next_item_rsm.md),
[`compute_normal_density()`](https://sedzinfo.github.io/golemcat/reference/compute_normal_density.md),
[`compute_pi_rsm()`](https://sedzinfo.github.io/golemcat/reference/compute_pi_rsm.md)

## Examples

``` r
x <- seq(from = -3, to = 3, length = 33)
integrate_cat(x = x, y = exp(x))
#> [1] 20.09441
exp(3) - exp(-3) # the exact value
#> [1] 20.03575
```
