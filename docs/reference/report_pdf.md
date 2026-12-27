# Write the PDF report of a test

Writes the profile of a finished CAT session as a PDF: the five traits
at a glance, a page on each trait, and how the scores are calculated,
with the numbers of the session.

## Usage

``` r
report_pdf(res, file, bank = get_ipip50()$bank, date = Sys.Date())
```

## Arguments

- res:

  results, from
  [`cat_results`](https://sedzinfo.github.io/golemcat/reference/cat_results.md)

- file:

  path of the PDF to write

- bank:

  item bank, from
  [`read_item_bank`](https://sedzinfo.github.io/golemcat/reference/read_item_bank.md),
  which gives the spread (prior standard deviation) of each trait

- date:

  date printed on the report

## Value

`file`, invisibly

## Details

It needs the 'typst' command line (see
[`get_typst_command`](https://sedzinfo.github.io/golemcat/reference/get_typst_command.md)).

## Examples

``` r
q <- get_ipip50()
s <- cat_start(bank = q$bank, scales = unique(q$bank$scale))
while (s$stage == "testing") {
  s <- cat_answer(s = s, answer = sample(x = 1:5, size = 1))
}
report_pdf(
  res = cat_results(s = s),
  file = tempfile(fileext = ".pdf"),
  bank = q$bank
)
```
