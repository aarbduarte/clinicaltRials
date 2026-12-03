# Offline unit tests for every exported function (httr2 mocked responses).
# Needs in Suggests: testthat, withr, httpuv (only for the dry_run test)

# ---- helpers ---------------------------------------------------------------
# Mock that records every requested URL (decoded) and replies with `body`.
# `bodies` may be one body (reused) or a list of bodies (one per call).
mock_api <- function(bodies = list(list()), env = parent.frame()) {
  seen <- new.env()
  seen$urls <- character()
  i <- 0
  httr2::local_mocked_responses(function(req) {
    i <<- i + 1
    seen$urls <- c(seen$urls, utils::URLdecode(req$url))
    httr2::response_json(body = bodies[[min(i, length(bodies))]])
  }, env = env)
  seen
}

# Minimal realistic study record (shape follows the v2 JSON schema)
fake_study <- function(nct = "NCT00000001", status = "RECRUITING", results = FALSE) {
  list(
    protocolSection = list(
      identificationModule = list(nctId = nct, briefTitle = "Alpelisib in PIK3CA-mutant CRC"),
      statusModule = list(overallStatus = status,
                          startDateStruct = list(date = "2024-01"),
                          completionDateStruct = list(date = "2027-06")),
      designModule = list(studyType = "INTERVENTIONAL", phases = list("PHASE1", "PHASE2"),
                          enrollmentInfo = list(count = 60L)),
      conditionsModule = list(conditions = list("Colorectal Cancer", "PIK3CA Mutation")),
      armsInterventionsModule = list(interventions = list(
        list(name = "Alpelisib"), list(name = "Cetuximab"))),
      eligibilityModule = list(eligibilityCriteria = "PIK3CA E545K or H1047R mutation"),
      outcomesModule = list(primaryOutcomes = list(list(measure = "ORR"))),
      sponsorCollaboratorsModule = list(leadSponsor = list(name = "Univ Algarve"))
    ),
    hasResults = results
  )
}
