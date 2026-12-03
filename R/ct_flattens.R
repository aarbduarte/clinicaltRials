#' Flattens lists into a table
#'
#' @param studies list of studies retrieved from ct_search
#'
#' @returns A tibble
#' @export
#'
#' @examples
#' foo <- ct_search(cond = "cancer", phase = "PHASE3", max_n = 2)
#' ct_flatten(foo)
#'
#' @importFrom rlang %||%
#' @export
ct_flatten <- function(studies) {
  purrr::list_rbind(purrr::map(studies, function(s) {
    p <- s$protocolSection
    tibble::tibble(
      nct_id           = help_chr(p$identificationModule$nctId),
      title            = help_chr(p$identificationModule$briefTitle),
      status           = help_chr(p$statusModule$overallStatus),
      start_date       = help_chr(p$statusModule$startDateStruct$date),
      completion       = help_chr(p$statusModule$completionDateStruct$date),
      study_type       = help_chr(p$designModule$studyType),
      phase            = help_chr(p$designModule$phases),
      enrollment       = p$designModule$enrollmentInfo$count %||% NA_integer_,
      conditions       = help_chr(p$conditionsModule$conditions),
      interventions    = help_chr(purrr::map(p$armsInterventionsModule$interventions, "name")),
      eligibility      = help_chr(p$eligibilityModule$eligibilityCriteria),  # biomarker criteria live here
      primary_outcomes = help_chr(purrr::map(p$outcomesModule$primaryOutcomes, "measure")),
      sponsor          = help_chr(p$sponsorCollaboratorsModule$leadSponsor$name),
      has_results = isTRUE(s$hasResults)
    )
  }))
}
