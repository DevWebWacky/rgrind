#' @keywords internal
challenge_standardise_names <- list(
  id = "standardise_names",
  title = "Standardise Column Names",
  category = "String Manipulation",
  difficulty = "Easy/Medium",

  description = paste(
    "Write a function `standardise_names(x)` that takes a character",
    "vector of messy names and returns them with leading and trailing",
    "spaces removed, converted to lowercase, and every run of one or",
    "more internal spaces replaced by a single underscore.",
    "Assume spaces only (no tabs) and no NA values.",
    "\n\nExample: standardise_names(c('  First Name ', 'AGE', 'Home   Town'))",
    "-> c('first_name', 'age', 'home_town')"
  ),

  hint = paste(
    "Break it into three small steps: trimws() to strip the ends,",
    "tolower() for case, then gsub() with a pattern that matches one",
    "or more spaces."
  ),

  explanation = paste(
    "Idiomatic solution: gsub(' +', '_', tolower(trimws(x)))\n",
    "The + in the regular expression matches one or more spaces, which",
    "is why several spaces between two words still give just one underscore.",
    "Cleaning names like this is the core of what packages such as",
    "janitor do for column names."
  ),

  test_cases = list(
    list(input = list(c("  First Name ", "AGE", "Home   Town")), expected = c("first_name", "age", "home_town")),
    list(input = list(c("already_clean", "ok")),                 expected = c("already_clean", "ok")),
    list(input = list("ALL CAPS HERE"),                          expected = "all_caps_here"),
    list(input = list("  lots   of    space  "),                 expected = "lots_of_space"),
    list(input = list(character(0)),                             expected = character(0))
  )
)
