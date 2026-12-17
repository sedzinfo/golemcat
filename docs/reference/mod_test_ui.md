# Build the Take the test tab

Builds the questionnaire as the person taking it sees it: an
introduction, one statement at a time with a progress bar, and at the
end a profile of the five traits.

## Usage

``` r
mod_test_ui(id)
```

## Arguments

- id:

  module namespace id, a string

## Value

`tagList` of Shiny UI elements

## Examples

``` r
shiny::fluidPage(golemcat:::mod_test_ui(id = "test"))
#> <div class="container-fluid">
#>   <div class="container py-4" style="max-width: 760px;">
#>     <div id="test-page" class="shiny-html-output"></div>
#>   </div>
#> </div>
```
