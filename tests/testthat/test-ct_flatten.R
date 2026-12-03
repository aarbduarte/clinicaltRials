test_that("ct_flatten returns one row per study with expected columns", {
  df <- ct_flatten(list(fake_study("NCT00000001"), fake_study("NCT00000002", "COMPLETED", TRUE)))
  expect_s3_class(df, "tbl_df")
  expect_equal(nrow(df), 2)
  expect_named(df, c("nct_id", "title", "status", "start_date", "completion", "study_type",
                     "phase", "enrollment", "conditions", "interventions", "eligibility",
                     "primary_outcomes", "sponsor", "has_results"))
  expect_equal(df$status, c("RECRUITING", "COMPLETED"))
  expect_equal(df$has_results, c(FALSE, TRUE))
  expect_equal(df$enrollment[1], 60L)
})

test_that("ct_flatten collapses multi-valued fields with '; '", {
  df <- ct_flatten(list(fake_study()))
  expect_equal(df$phase, "PHASE1; PHASE2")
  expect_equal(df$conditions, "Colorectal Cancer; PIK3CA Mutation")
  expect_equal(df$interventions, "Alpelisib; Cetuximab")
  expect_match(df$eligibility, "PIK3CA")
})

test_that("ct_flatten gives NA for missing modules instead of failing", {
  sparse <- list(protocolSection = list(identificationModule = list(nctId = "NCT00000009")))
  df <- ct_flatten(list(sparse))
  expect_equal(df$nct_id, "NCT00000009")
  expect_true(is.na(df$title))
  expect_true(is.na(df$interventions))
  expect_true(is.na(df$enrollment))
  expect_false(df$has_results)             # absent hasResults -> FALSE
})

test_that("ct_flatten handles an empty result set", {
  expect_equal(nrow(ct_flatten(list())), 0)
})

test_that("help_chr collapses, and returns NA for NULL/empty", {
  expect_true(is.na(help_chr(NULL)))
  expect_true(is.na(help_chr(list())))
  expect_equal(help_chr(list("a", "b")), "a; b")
})
