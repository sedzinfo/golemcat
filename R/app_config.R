##########################################################################################
# FILES OF THE APP
##########################################################################################
#' @title Find a file installed with the app
#' @description Finds the files of \code{inst/} (the \code{app/www} folder,
#'   \code{golem-config.yml}), as \code{system.file()} does for this package, whether the
#'   package is installed or loaded with \code{pkgload::load_all()}.
#' @details The package name is written here, in DESCRIPTION and in
#'   \code{inst/golem-config.yml}; when renaming the package, change all three, or use
#'   \code{golem::set_golem_name()}.
#' @param ... character vectors, giving the subdirectory and file(s) inside \code{inst/};
#'   without any, the root of the installed package
#' @return full path, or \code{""} if the file does not exist
#' @noRd
#' @examples
#' \dontrun{
#' app_sys("app/www")
#' app_sys("golem-config.yml")
#' }
app_sys <- function(...) {
  return(system.file(..., package = "golemcat"))
}
##########################################################################################
# CONFIGURATION
##########################################################################################
#' @title Read a value of the app configuration
#' @description Reads a value of \code{inst/golem-config.yml}, the golem settings of the app
#'   (its name, version, whether it runs in production), for the active configuration.
#' @param value name of the value to read
#' @param config configuration to read: the environment variable
#'   \code{GOLEM_CONFIG_ACTIVE}, or else \code{R_CONFIG_ACTIVE}, or else \code{"default"}
#' @param use_parent logical, look for the file in the parent directories too
#' @param file path of the configuration file: the environment variable
#'   \code{GOLEM_CONFIG_PATH}, or else the file installed with the package
#' @return the value, as \code{config::get()} returns it
#' @noRd
#' @examples
#' \dontrun{
#' get_golem_config(value = "golem_name")
#' get_golem_config(value = "app_prod")
#' }
get_golem_config <- function(
  value,
  config = Sys.getenv(
    "GOLEM_CONFIG_ACTIVE",
    Sys.getenv(
      "R_CONFIG_ACTIVE",
      "default"
    )
  ),
  use_parent = TRUE,
  # If you don't want to use the default config file,
  # set a `GOLEM_CONFIG_PATH` environment variable that points
  # to your custom config file.
  file = Sys.getenv(
    "GOLEM_CONFIG_PATH",
    app_sys(
      "golem-config.yml"
    )
  )
) {
  result <- config::get(
    value = value,
    config = config,
    file = file,
    use_parent = use_parent
  )
  return(result)
}
