#' Value statistics of the study leaf fields.
#'
#' @param fields Filter by piece names or field paths of leaf fields
#'
#' @returns Value statistics of the study leaf fields.
#' @export
#'
#' @examples
#' ct_stats_values("Phase")

ct_stats_values <- function(fields){ct_get("stats/field/values", list(fields = fields))}
