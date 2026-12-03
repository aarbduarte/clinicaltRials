
<!-- README.md is generated from README.Rmd. Please edit that file -->

# clinicaltRialsgov

<!-- badges: start -->

<!-- badges: end -->

The goal of clinicaltRialsgov is to search and retrieve data from
clinical trials hosted in clinicaltrials.gov via its API

## Installation

You can install the development version of clinicaltRialsgov from
[GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("aarbduarte/clinicaltRials")
```

## Usage example

This is how this package is thought:

<figure>
<img src="man/figures/clinicaltrials_typical_workflow.png"
alt="package workflow" />
<figcaption aria-hidden="true">package workflow</figcaption>
</figure>

``` r
library(clinicaltRialsgov)

# 1. Check the API is reachable
ct_version()

# 2. See what values the API accepts (status, phase, ...)
enums <- ct_enums()

# 3. Search: cancer trials mentioning KRAS, only active or finished ones
trials <- ct_search(
  cond   = "cancer",
  term   = "KRAS",
  status = c("RECRUITING", "ACTIVE_NOT_RECRUITING", "COMPLETED"),
  phase="PHASE3"
)

# 4. Flatten into a table, one row per trial
df <- ct_flatten(trials)

# 5. Keep trials whose eligibility text names PIK3CA explicitly
hits <- df[grepl("KRAS", df$eligibility, ignore.case = TRUE), ]
hits[, c("nct_id", "title", "phase", "status", "interventions")]

# 6. Look at one trial in full
study <- ct_get_study(hits$nct_id[1])

# 7. Save the raw JSON and a CSV, date-stamped
ct_download(trials, dir = "data/clinicaltrials", prefix = "cancer_KRAS")
```
