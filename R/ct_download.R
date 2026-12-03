#' Download data into a folder
#'
#' @param studies List of studies to retrieve
#' @param dir Folder to save results
#' @param prefix Prefix to use
#'
#' @returns Creates a directory and stores json and csv files
#' @export
#'
#' @examples
#' \dontrun{
#' trials <- ct_search(cond = "colorectal cancer", term = "PIK3CA", max_n = 20)
#' ct_download(trials, dir = tempdir(), prefix = "crc_pik3ca")
#' }
ct_download <- function(studies, dir = "clinicaltrials_data", prefix = "ct") {
  base::dir.create(dir, showWarnings = FALSE, recursive = TRUE)
  stamp  <- base::format(Sys.Date(), "%Y%m%d")
  json_f <- base::file.path(dir, sprintf("%s_%s.json", prefix, stamp))
  csv_f  <- base::file.path(dir, sprintf("%s_%s.csv",  prefix, stamp))
  jsonlite::write_json(studies, json_f, auto_unbox = TRUE)
  utils::write.csv(ct_flatten(studies), csv_f, row.names = FALSE)
  base::message("Wrote: ", json_f, "\n       ", csv_f)
  base::invisible(c(json = json_f, csv = csv_f))
}
