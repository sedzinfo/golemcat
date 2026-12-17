# Read an item bank

Reads the item bank of a questionnaire, fitted with the rating scale
model of `mirt` (`itemtype = "rsm"`), and converts its coefficients to
the form of the engine
([`compute_pi_rsm`](https://sedzinfo.github.io/golemcat/reference/compute_pi_rsm.md)).

## Usage

``` r
read_item_bank(items_csv)
```

## Arguments

- items_csv:

  path to the csv file, saved as UTF-8

## Value

data frame, one row per item: `scale`, `question`, `stem`, `reverse`,
`lambdaj`, `delta1` to `delta4`, `prior_mean` (always 0) and `prior_sd`

## Details

The conversion is \\\lambda_j = -c\\ and \\\delta_t = b_t\\. It stops
with a message naming the problem when the file is not a complete rating
scale bank, so that an app does not start and then fail on the first
answer.

The csv has one row per item, with the columns `scale` and `question`
(the text of the item); `a1`, `b1` to `b4` and `c`, the coefficients of
`mirt`; and `prior_sd`, the standard deviation of the latent
distribution of the scale, which `mirt` estimates. Optional columns:
`stem`, the instruction shown above the item, and `reverse`
(`TRUE`/`FALSE`), for items whose answers were reversed (6 - answer)
before the fit. Other columns are ignored.

## See also

Other item bank:
[`get_ipip50()`](https://sedzinfo.github.io/golemcat/reference/get_ipip50.md),
[`read_likert()`](https://sedzinfo.github.io/golemcat/reference/read_likert.md),
[`validate_item_bank_against_mirt()`](https://sedzinfo.github.io/golemcat/reference/validate_item_bank_against_mirt.md)

## Examples

``` r
bank <- read_item_bank(items_csv = system.file("extdata", "ipip50_items.csv",
  package = "golemcat"
))
head(bank[, c("scale", "question", "reverse", "lambdaj")])
#>           scale                                        question reverse      lambdaj
#> 1 Agreeableness                     I make people feel at ease.   FALSE  0.005745269
#> 2 Agreeableness               I feel little concern for others.    TRUE  0.000000000
#> 3 Agreeableness                      I am interested in people.   FALSE -0.276373167
#> 4 Agreeableness                                I insult people.    TRUE -0.168629507
#> 5 Agreeableness             I sympathize with others' feelings.   FALSE -0.408719449
#> 6 Agreeableness I am not interested in other people's problems.    TRUE -0.164829510
```
