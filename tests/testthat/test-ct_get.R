test_that("ct_get dry run works", {
  expect_type(ct_get("version",dry_run = T), "list")
})

test_that("ct_get recieves a list", {
  expect_type(ct_get("version"), "list")
})

test_that("a connection failure raises an error", {
  httr2::local_mocked_responses(function(req) stop("Could not resolve host"))
  expect_error(ct_get("version"), "resolve host")
})

test_that("metadata endpoints hit the right paths", {
  cases <- list(
    list(fn = ct_version,      args = list(),           path = "/version$"),
    list(fn = ct_metadata,     args = list(),           path = "/studies/metadata$"),
    list(fn = ct_search_areas, args = list(),           path = "/studies/search-areas$"),
    list(fn = ct_enums,        args = list(),           path = "/studies/enums$"),
    list(fn = ct_stats_total,  args = list(),           path = "/stats/size$"),
    list(fn = ct_stats_sizes,  args = list("Phase"),    path = "/stats/field/sizes\\?fields=Phase$"),
    list(fn = ct_stats_values, args = list("Phase"),    path = "/stats/field/values\\?fields=Phase$")
  )
  for (cs in cases) {
    seen <- mock_api()
    do.call(cs$fn, cs$args)
    expect_match(seen$urls, paste0("api/v2", cs$path))
  }
})

test_that("stats endpoints pass the fields parameter", {
  seen <- mock_api()
  ct_stats_values("OverallStatus")
  expect_match(seen$urls, "/stats/field/values\\?fields=OverallStatus")
  seen <- mock_api()
  ct_stats_sizes("Phase")
  expect_match(seen$urls, "/stats/field/sizes\\?fields=Phase")
})

test_that("simple endpoints return the parsed body untouched", {
  mock_api(list(list(apiVersion = "2.0.0", dataTimestamp = "2026-12-01")))
  out <- ct_version()
  expect_equal(out$apiVersion, "2.0.0")
  expect_type(out, "list")
})
