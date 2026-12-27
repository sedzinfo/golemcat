# Run the Take the test tab

Runs a CAT session
([`cat_start`](https://sedzinfo.github.io/golemcat/reference/cat_start.md))
over every trait of the questionnaire, in order, and shows the results
([`cat_results`](https://sedzinfo.github.io/golemcat/reference/cat_results.md))
when it ends.

## Usage

``` r
mod_test_server(id, questionnaire, se_threshold = 0.4)
```

## Arguments

- id:

  module namespace id, the same as in
  [`mod_test_ui`](https://sedzinfo.github.io/golemcat/reference/mod_test_ui.md)

- questionnaire:

  questionnaire, as returned by
  [`get_ipip50`](https://sedzinfo.github.io/golemcat/reference/get_ipip50.md)

- se_threshold:

  standardized standard error at which a trait stops

## Value

none; called for its side effect of registering the module server

## Examples

``` r
if (FALSE) { # interactive()
# the module on a page of its own, without the styles of the app
ui <- shiny::fluidPage(golemcat:::mod_test_ui(id = "test"))
server <- function(input, output, session) {
  golemcat:::mod_test_server(
    id = "test",
    questionnaire = get_ipip50(),
    se_threshold = 0.40
  )
}
shiny::shinyApp(ui = ui, server = server)
}
```
