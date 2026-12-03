#' @importFrom utils head write.csv
NULL

#' Search for Clinical Trials
#'
#' @param cond A condition or disease to search for
#' @param intr What type of intervention(s) was performed: use a specific drug, medical device, procedure, or lifestyle change (For example, radiation therapy or low-fat diet).
#' @param term This filter is a tool to help focus your search for clinical studies using terms that don't fit in the other basic filters. For example, you can use this filter to search for studies with a specific word in the study title or study description
#' @param titles Use this to search for studies with certain words in the title, or to search for the acronym (the abbreviated name) of a study (for example, the RECOVER study).
#' @param outc Use this to search for the effect of a specific treatment or intervention (for example, decreased mortality, reduced pain, or increased heart rate).
#' @param spons Search for studies by the organization or person who has control over the study (the sponsor) or by an organization that provides support for the study (a collaborator).
#' @param locn Search for Clinical trials in specific locations
#' @param status Which recrutment status it is in currently. I can be Active_not_recruiting, Completed, Enrolling_by_invitation, Not_yet_recruiting, Recruiting, Suspended, Terminated, Withdrawn, Available, No_longer_available, Temporarily_not_available, Approved_for_marketing, Withheld, Unknown
#' @param phase Search for studies in a specificstage. It can be 'NA`, `EARLY_PHASE1`, `PHASE1`, `PHASE2`, `PHASE3`, `PHASE4`. NA is used to describe trials without FDA-defined phases, including trials of devices or behavioral interventions.
#' @param adv To use with advance queries: `AREA[StartDate]2022 ┃ AREA[MinimumAge]RANGE[MIN, 16 years] AND AREA[MaximumAge]RANGE[16 years, MAX]`
#' @param geo Filter by geo-function with the format `[distance(latitude,longitude,distance)]`. Currently only distance function is supported. Eg.: distance(39.0035707,-77.1013313,50mi)
#' @param ids Comma separated ids `[NCT04852770, NCT01728545, NCT02109302 ]`
#' @param fields If specified, must be non-empty comma- or pipe-separated list of fields to return. If unspecified, all fields will be returned. Order of the fields does not matter.
#' @param sort Comma- or pipe-separated list of sorting options of the studies. The returning studies are not sorted by default for a performance reason. Every list item contains a field/piece name and an optional sort direction (asc for ascending or desc for descending) after colon character.
#' @param page_size Page size is maximum number of studies to return in response. It does not have to be the same for every page. If not specified or set to 0, the default value will be used. It will be coerced down to 1,000, if greater than that.
#' @param max_n Max number of pages of size page_size to retrive
#' @param dry_run Boolen of whether to submit the request or just get the string
#'
#' @returns A list of all clinical trials that match query and filter parameters
#' @export
#'
#' @examples
#' ct_search(cond = "cancer", phase = "PHASE3", max_n = 2)
#' ct_search(spons = "Yale University", phase = "PHASE4", max_n = 2)
ct_search <- function(cond = NULL, intr = NULL, term = NULL, titles = NULL,
                      outc = NULL, spons = NULL, locn = NULL,
                      status = NULL, phase = NULL, adv = NULL,
                      geo = NULL, ids = NULL, fields = NULL, sort = NULL,
                      page_size = 500, max_n = 50, dry_run = FALSE) {

  adv_all <- c(if (!is.null(phase)) sprintf("AREA[Phase](%s)", paste(phase, collapse = " OR ")),
               adv)
  q <- list(
    query.cond = cond, query.intr = intr, query.term = term, query.titles = titles,
    query.outc = outc, query.spons = spons, query.locn = locn,
    filter.overallStatus = status,
    filter.advanced = if (length(adv_all)) paste(adv_all, collapse = " AND "),
    filter.geo = geo, filter.ids = ids,
    fields = fields, sort = sort,
    pageSize = min(page_size, 1000), countTotal = "true"
  )
  if (dry_run) return(ct_get("studies", q, dry_run = TRUE))

  out <- list(); token <- NULL; total <- NULL
  repeat { # repeat untill token or results i empty
    res <- ct_get("studies", c(q, list(pageToken = token)))
    if (is.null(total)) { total <- res$totalCount; message("Matching studies: ", total) }
    out   <- c(out, res$studies)
    token <- res$nextPageToken
    if (is.null(token) || length(out) >= max_n) break
  }
  head(out, max_n)
}

