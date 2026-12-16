
# rgrind <img src="man/figures/logo.svg" align="right" height="180" />

<!-- badges: start -->

[![CRAN
status](https://www.r-pkg.org/badges/version/rgrind)](https://CRAN.R-project.org/package=rgrind)
[![CRAN
downloads](https://cranlogs.r-pkg.org/badges/grand-total/rgrind)](https://CRAN.R-project.org/package=rgrind)
[![License:
MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
<!-- badges: end -->

`rgrind` is a hands-on, gamified coding practice environment built
specifically for R. Solve LeetCode-style challenges against real test
cases, get instant styled feedback with worked explanations, and build a
daily solving streak, all inside your R console. Everything runs
locally: no account, no subscription and no external service.

- **Practise inside R:** write your own function and test it with
  `run_challenge()`
- **Learn from feedback:** instant styled results, hints on failure and
  worked explanations on success
- **Stay motivated:** attempt history, a daily solving streak and a
  28-day activity heatmap
- **Keep it local:** no account, subscription or external service, and
  free and open source

## Why rgrind?

Most coding-practice platforms are built around general-purpose
languages and offer limited support for R. rgrind is different: it is
independent, problem-based practice directly in your R session, with
challenges built around R’s own idioms (vectorisation, tidyverse data
manipulation, string manipulation and statistical computing). Progress
tracking, attempt history and an activity heatmap give you a reason to
keep coming back.

## Installation

Install the released version from CRAN:

``` r
install.packages("rgrind")
```

Or install the development version from
[GitHub](https://github.com/DevWebWacky/rgrind):

``` r
# install.packages("pak")
pak::pak("DevWebWacky/rgrind")
```

## Quick example

``` r
library(rgrind)

my_solution <- function(x) sum(x[x %% 2 == 0], na.rm = TRUE)
run_challenge("sum_evens", my_solution)
#> 
#> ── Sum of Even Numbers ─────────────────────────────────────────────────────────
#> Base R Optimisation • Easy
#> 
#> ────────────────────────────────────────────────────────────────────────────────
#> ✔ All 7 tests passed!
#> 🔥 Current streak: 1 day
#> 
#> ── Explanation
#> Idiomatic solution: sum(x[x %% 2 == 0], na.rm = TRUE) This avoids a for-loop
#> entirely by using R's vectorised modulo operator to build a logical mask, then
#> subsetting. This is roughly 50-100x faster than a for-loop for large vectors
#> because R's C-level vectorised operations avoid per-element interpreter
#> overhead.
#> 
```

## Browse available challenges

``` r
list_challenges()
#>  [1] "avg_above"            "bootstrap_ci"         "count_missing"       
#>  [4] "count_na"             "customer_totals"      "extract_domains"     
#>  [7] "first_duplicate"      "max_consecutive_ones" "ols_coefficients"    
#> [10] "pivot_long_scores"    "remove_outliers"      "rolling_sum"         
#> [13] "standardise_columns"  "standardise_names"    "sum_evens"
```

`rgrind` currently ships with 15 challenges across five categories: Base
R Optimisation, Tidyverse Wrangling, Vectorisation Efficiency,
Statistical Algorithms and String Manipulation, ranging from Easy
warm-ups to Medium/Hard puzzles.

## Track your progress

Every attempt is logged locally on your own machine, nothing is sent
anywhere. Check your stats and keep your streak alive:

``` r
rg_stats()
#> 
#> ── Your rgrind Stats ───────────────────────────────────────────────────────────
#> ℹ Challenges solved: 1/15
#> ℹ Total attempts: 1
#> ℹ 🔥 Current streak: 1 day
#> ℹ 🏆 Longest streak: 1 day
rg_heatmap()
#> 
#> ── Last 28 Days
#> · · · · · · ·
#> · · · · · · ·
#> · · · · · · ·
#> · · · · · · ▪
#> 
#> · none ▪ 1 ▓ 2-3 █ 4+
```

## License

MIT © Uwakmfon Paul
