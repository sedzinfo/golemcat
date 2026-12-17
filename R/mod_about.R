##########################################################################################
# ABOUT TAB
##########################################################################################
#' @title Build the About tab
#' @description Builds a static page: what the app does, how the questionnaire was
#'   calibrated, the acknowledgments and references, and the license of the package.
#' @details The page has no inputs, so it has no module server.
#' @param id module namespace id, a string
#' @return \code{tagList} of Shiny UI elements
#' @keywords internal
#' @examples
#' shiny::fluidPage(golemcat:::mod_about_ui(id = "about"))
mod_about_ui <- function(id) {
  ns <- NS(id)
  # .noWS: no space between a link and the punctuation after it
  link <- function(href, text) tags$a(href = href, target = "_blank", rel = "noopener", text, .noWS = "outside")
  references <- c(
    "Andrich, D. (1978). A rating formulation for ordered response categories. Psychometrika, 43(4), 561-573.",
    "Chalmers, R. P. (2012). mirt: A multidimensional item response theory package for the R environment. Journal of Statistical Software, 48(6), 1-29.",
    "Goldberg, L. R. (1992). The development of markers for the Big-Five factor structure. Psychological Assessment, 4(1), 26-42.",
    "Magis, D., & Barrada, J. R. (2017). Computerized adaptive testing with R: Recent updates of the package catR. Journal of Statistical Software, Code Snippets, 76(1), 1-19.",
    "van der Linden, W. J., & Glas, C. A. W. (Eds.) (2010). Elements of Adaptive Testing. Springer."
  )
  result <- div(
    id = ns("page"),
    class = "container py-4",
    style = "max-width: 860px;",
    h2("About"),
    p(
      strong("golemcat"), " is a computerized adaptive test (CAT) of the Big Five personality",
      " traits. Instead of giving everyone the same 50 statements, it picks after each answer the",
      " statement that tells the most about the person, and moves on from a trait as soon as its",
      " score is precise enough. At the end it shows a profile of the five traits, which can be",
      " downloaded as a PDF report."
    ),
    p(
      "To see what happens behind the test, the estimate and its standard error after every",
      " answer, under the rating scale model and five other IRT models, open the ",
      strong("CAT"), " tab of ", link(href = "https://sedzinfo-golemirt.share.connect.posit.cloud/", text = "golemirt"),
      ", an app for learning item response theory."
    ),
    h3("How it works", class = "mt-4"),
    p(
      "Each trait is scored with the rating scale model (Andrich, 1978). After every answer the",
      " score is estimated by expected a posteriori (EAP) estimation, the next statement is the one",
      " with the most Fisher information at that estimate, and a trait stops when its standard",
      " error falls below the chosen threshold or its statements run out. The engine gives the",
      " same results as the catR package, and the scores the same as mirt's EAP scores."
    ),
    h3("Acknowledgments", class = "mt-4"),
    p(
      "The 50 statements are the Big-Five Factor Markers of the ",
      link(href = "https://ipip.ori.org/", text = "International Personality Item Pool"),
      " (IPIP; Goldberg, 1992), which are in the public domain. Thanks to Lewis R. Goldberg and",
      " the IPIP for making them free for everyone to use."
    ),
    p(
      "The statements were calibrated on the answers of about 20,000 people to the Big Five test",
      " of the ", link(href = "https://openpsychometrics.org/", text = "Open-Source Psychometrics Project"),
      ", which publishes its anonymous data for research and teaching. The comparison group of",
      " the results is that sample: people who took the test online, not a representative sample",
      " of any population."
    ),
    p(
      "The models were fitted with ", link(href = "https://cran.r-project.org/package=mirt", text = "mirt"),
      " (Chalmers, 2012), and the adaptive engine follows ",
      link(href = "https://cran.r-project.org/package=catR", text = "catR"), " (Magis & Barrada, 2017). The app",
      " is built with ", link(href = "https://shiny.posit.co/", text = "Shiny"), ", ",
      link(href = "https://thinkr-open.github.io/golem/", text = "golem"), " and ",
      link(href = "https://rstudio.github.io/bslib/", text = "bslib"), ". Thanks to their authors and to the R community."
    ),
    h3("References", class = "mt-4"),
    tags$ul(lapply(references, tags$li)),
    h3("License", class = "mt-4"),
    p(
      "golemcat is free software under the ",
      link(href = "https://www.gnu.org/licenses/gpl-3.0.html", text = "GNU General Public License v3"), ".",
      " It is a teaching and research tool, not a clinical or diagnostic instrument."
    ),
    p("Author and maintainer: Dimitrios Zacharatos.", class = "text-body-secondary")
  )
  return(result)
}
