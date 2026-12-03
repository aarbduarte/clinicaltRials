#' Get current database version
#'
#' @returns A list with the API version and a timestamp of last update
#' @export
#'
#' @examples
#' ct_version()
ct_version      <- function() {ct_get("version")}
