#' List Field Sizes
#'
#' @param fields Filter by piece names or field paths of leaf fields.
#'
#' @returns A list of requested sizes
#' @export
#'
#' @examples
#' ct_stats_sizes("Phase")
ct_stats_sizes  <- function(fields){ct_get("stats/field/sizes",  list(fields = fields))}
