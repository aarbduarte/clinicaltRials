#' Search Docs and their Search Areas.
#'
#' @returns A list of queriable fields and its weights
#' @export
#'
#' @examples
#' ct_search_areas()

ct_search_areas <- function(){ct_get("studies/search-areas")}
