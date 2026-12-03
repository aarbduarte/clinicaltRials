#' Helper function to remove empty options and collapse into semi-colon separated queries
#'
#' @param list of parameters
#'
#' @returns grabs a vector of multiple elements and returns a semi-collon separated string
#' @export
#'
#' @examples
#' help_chr(NULL)
#' help_chr(NA)
#' help_chr(list("A",NA, 321))
help_chr <- function(x) {if (is.null(x) || length(x) == 0) NA_character_ else paste(unlist(x), collapse = "; ")}
