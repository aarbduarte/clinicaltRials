test_that("ct_search maps arguments to API parameters", {
    seen <- mock_api(list(list(totalCount = 0, studies = list())))
    ct_search(cond = "colorectal cancer", term = "PIK3CA", intr = "alpelisib",
              status = c("RECRUITING", "COMPLETED"))
    u <- seen$urls
    expect_match(u, "query.cond=colorectal cancer", fixed = TRUE)
    expect_match(u, "query.term=PIK3CA", fixed = TRUE)
    expect_match(u, "query.intr=alpelisib", fixed = TRUE)
    expect_match(u, "filter.overallStatus=RECRUITING|COMPLETED", fixed = TRUE)  # pipe-joined
    expect_match(u, "countTotal=true", fixed = TRUE)
    expect_no_match(u, "query.outc|filter.geo|pageToken")   # NULL args dropped
})

test_that("phase and adv filters are combined into filter.advanced", {
  seen <- mock_api(list(list(totalCount = 0, studies = list())))
  ct_search(cond = "x", phase = c("PHASE2", "PHASE3"),
            adv = "AREA[StartDate]RANGE[2020-01-01,MAX]")
  expect_match(seen$urls,
               "filter.advanced=AREA[Phase](PHASE2 OR PHASE3) AND AREA[StartDate]RANGE[2020-01-01,MAX]",
               fixed = TRUE)
})
test_that("page_size is capped at the API maximum of 1000", {
  seen <- mock_api(list(list(totalCount = 0, studies = list())))
  ct_search(cond = "x", page_size = 5000)
  expect_match(seen$urls, "pageSize=1000", fixed = TRUE)
})

test_that("dry_run shows the full URL and sends nothing", {
  seen <- mock_api()
  expect_message(ct_search(cond = "colorectal cancer", dry_run = TRUE),
                 "query.cond=colorectal%20cancer")
  expect_length(seen$urls, 0)
})

test_that("ct_search follows nextPageToken and concatenates pages", {
  seen <- mock_api(list(
    list(totalCount = 3, studies = list(fake_study("NCT00000001"), fake_study("NCT00000002")),
         nextPageToken = "tok2"),
    list(studies = list(fake_study("NCT00000003")))
  ))
  res <- ct_search(cond = "x")
  expect_length(res, 3)
  expect_length(seen$urls, 2)
  expect_no_match(seen$urls[1], "pageToken")
  expect_match(seen$urls[2], "pageToken=tok2", fixed = TRUE)
})
test_that("max_n truncates the result", {
  mock_api(list(list(totalCount = 5,
                     studies = lapply(sprintf("NCT%08d", 1:5), fake_study))))
  expect_length(ct_search(cond = "x", max_n = 2), 2)
})

test_that("ct_search returns an empty list when nothing matches", {
    mock_api(list(list(totalCount = 0, studies = list())))
    expect_length(ct_search(cond = "zzzz"), 0)
})

