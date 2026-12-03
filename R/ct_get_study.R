#' Get Study Details from NCT ID
#'
#' @param nct_id Clinical Trial Number
#' @param fields Which fields to retrieve
#'
#' @returns A list with the fields from the study
#' @export
#'
#' @examples
#' ct_get_study
ct_get_study <- function(nct_id, fields = NULL) {
  base::stopifnot(grepl("^NCT\\d{8}$", nct_id))
  ct_get(file.path("studies", nct_id), list(fields = fields))
}
