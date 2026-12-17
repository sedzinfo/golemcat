##########################################################################################
# TRAITS
##########################################################################################
#' @title Describe each Big Five trait
#' @description Generates one line per trait for the results page: what a high and a low
#'   score usually mean.
#' @return data frame with the columns \code{scale}, \code{about}, \code{low} and
#'   \code{high}, one row per trait of \code{\link{get_ipip50}}
#' @noRd
#' @examples
#' \dontrun{
#' generate_trait_info()
#' generate_trait_info()$scale
#' }
generate_trait_info <- function() {
  result <- data.frame(
    scale = c("Openness", "Conscientiousness", "Extraversion", "Agreeableness", "Neuroticism"),
    about = c(
      "Curiosity, imagination and interest in ideas, art and new experiences.",
      "Organisation, dependability and care for detail and duties.",
      "Sociability, talkativeness and energy in the company of others.",
      "Warmth, cooperation and concern for other people.",
      "How easily stress, worry and changes of mood are felt."
    ),
    low = c(
      "prefers the familiar and the practical",
      "flexible and spontaneous, sometimes less organised",
      "reserved, comfortable with time alone",
      "direct and competitive, puts own view first",
      "calm and even-tempered under pressure"
    ),
    high = c(
      "inventive and curious, enjoys new ideas",
      "organised, thorough and reliable",
      "outgoing, energetic and talkative",
      "friendly, trusting and helpful",
      "feels stress and worry more easily"
    ),
    stringsAsFactors = FALSE
  )
  return(result)
}
##########################################################################################
# PERCENTILES
##########################################################################################
#' @title Put a percentile into words
#' @description Generates a phrase that says how many people score lower or higher.
#' @param p percentile, 0 to 100
#' @return character vector such as \code{"higher than about 72\% of people"}
#' @noRd
#' @examples
#' \dontrun{
#' generate_percentile_text(p = c(5, 50, 72, 100))
#' }
generate_percentile_text <- function(p) {
  p <- pmin(pmax(round(p), 1), 99)
  result <- ifelse(p >= 50,
    sprintf("higher than about %d%% of people", p),
    sprintf("lower than about %d%% of people", 100 - p)
  )
  return(result)
}
