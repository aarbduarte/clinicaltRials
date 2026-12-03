#' Make an API call
#'
#' @param path Which specific path to search on (see other functions)
#' @param query List of queriable fields
#' @param dry_run Change to True to reetrieve the API call
#'
#' @returns A list
#' @export
#'
#' @examples
#'ct_get("version")
#'
#'
CT_BASE <- "https://clinicaltrials.gov/api/v2"

ct_get <- function(path, query = list(), dry_run = FALSE) {
  req <- httr2::request(CT_BASE) |>
    httr2::req_url_path_append(path) |>                       # no manual "/" juggling
    httr2::req_url_query(!!!purrr::compact(query), .multi = "pipe") |>  # vectors -> a|b|c
    httr2::req_user_agent("ct-api-r (academic research)") |>
    httr2::req_retry(max_tries = 4, backoff = ~ 2^.x) |>      # 429/503 only, by default
    httr2::req_error(body = function(resp) {
      c(paste("URL:", resp$url),
        tryCatch(httr2::resp_body_string(resp), error = function(e) ""))
    })
  if (dry_run) return(httr2::req_dry_run(req))                # prints the request, sends nothing
  resp <- httr2::req_perform(req)
  # The /studies/{id} + /studies endpoints can also return csv; we stay on JSON
  httr2::resp_body_json(resp, simplifyVector = FALSE)
}
