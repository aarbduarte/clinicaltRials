test_that("ct_download writes date-stamped JSON and CSV", {
  dir <- withr::local_tempdir()
  studies <- list(fake_study("NCT00000001"), fake_study("NCT00000002"))
  paths <- suppressMessages(ct_download(studies, dir = file.path(dir, "out"), prefix = "t"))

  stamp <- format(Sys.Date(), "%Y%m%d")
  expect_named(paths, c("json", "csv"))
  expect_true(all(file.exists(paths)))
  expect_match(basename(paths[["json"]]), paste0("^t_", stamp, "\\.json$"))

  csv <- utils::read.csv(paths[["csv"]])
  expect_equal(nrow(csv), 2)
  expect_equal(csv$nct_id, c("NCT00000001", "NCT00000002"))

  back <- jsonlite::read_json(paths[["json"]])             # lossless round-trip
  expect_length(back, 2)
  expect_equal(back[[1]]$protocolSection$identificationModule$nctId, "NCT00000001")
})

test_that("ct_download returns its paths invisibly", {
  dir <- withr::local_tempdir()
  expect_invisible(suppressMessages(ct_download(list(fake_study()), dir = dir)))
})

