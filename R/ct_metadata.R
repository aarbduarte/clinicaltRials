#' Returns study data model fields.
#'
#' @returns List of study data model fields
#' @export
#'
#' @examples
#' ct_metadata()
ct_metadata     <- function() {ct_get("studies/metadata")}
