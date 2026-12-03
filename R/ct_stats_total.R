#' Statistics of study JSON sizes.
#'
#' @returns  a list clinical trials size statistics
#' @export
#'
#' @examples
#' ct_stats_total()
ct_stats_total   <- function(){ ct_get("stats/size")}
