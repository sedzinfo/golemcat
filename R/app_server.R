##########################################################################################
# SERVER
##########################################################################################
#' @title Run the server side of the app
#' @description Starts the module server of each tab with the IPIP-50 questionnaire
#'   (\code{\link{get_ipip50}}), and answers the pings of \code{keep_alive.js}.
#' @param input,output,session internal parameters for \code{shiny}, DO NOT REMOVE
#' @return \code{NULL}, invisibly; called for its side effects
#' @import shiny
#' @importFrom golem get_golem_options
#' @noRd
#' @examples
#' \dontrun{
#' shiny::shinyApp(ui = app_ui, server = app_server)
#' }
app_server <- function(input, output, session) {
  questionnaire <- get_ipip50()
  se_threshold <- golem::get_golem_options("se_threshold")
  if (is.null(se_threshold)) se_threshold <- 0.40
  mod_test_server(id = "test", questionnaire = questionnaire, se_threshold = se_threshold)

  # answers the pings of keep_alive.js, so that proxies do not close an idle connection
  output$keep_alive <- renderText({
    req(input$count)
    paste("keep alive", input$count)
  })
  return(invisible(NULL))
}
