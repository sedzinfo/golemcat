# Add Google Analytics for the public deployment

Loads the cookie banner shared with the sites of sedzinfo.github.io,
which loads Google Analytics only after the visitor accepts, and the
script shared by the apps that reports each tab the visitor opens as a
page view, and the PDF report as a download.

## Usage

``` r
analytics_resources()
```

## Value

`tagList` for the head of the page

## Details

The banner has the navy of those sites; the script is
`https://sedzinfo.github.io/shiny/analytics.js`.

## Examples

``` r
golemcat:::analytics_resources()
#> <script src="https://sedzinfo.github.io/consent.js" defer></script>
#> <script src="https://sedzinfo.github.io/shiny/analytics.js"></script>
```
