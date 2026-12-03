#' Statistics of study JSON sizes.
#'
#' @returns a list of json sizes per clinical trial
#' @export
#'
#' @examples
#' ct_stats_size()
ct_stats_size   <- function(){ct_get("stats/size")}
