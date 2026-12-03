test_that("ct_get_study validates the NCT id before any request", {
  seen <- mock_api()
  expect_error(ct_get_study("123"))
  expect_error(ct_get_study("NCT123"))
  expect_error(ct_get_study("nct00000001"))   # lower-case rejected
  expect_length(seen$urls, 0)                 # nothing was sent
})

test_that("ct_get_study requests /studies/{id} and forwards fields", {
  seen <- mock_api(list(fake_study()))
  ct_get_study("NCT00000001", fields = c("NCTId", "BriefTitle"))
  expect_match(seen$urls, "/studies/NCT00000001\\?fields=NCTId\\|BriefTitle")
})
