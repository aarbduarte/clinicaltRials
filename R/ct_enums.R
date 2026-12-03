#' Retrieve enumeration types and their values.
#'
#' @returns a list of data types and their values
#' @export
#'
#' @examples
#' ct_enums()
ct_enums        <- function(){ ct_get("studies/enums")}
