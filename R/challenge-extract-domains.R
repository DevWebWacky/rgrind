#' @keywords internal
challenge_extract_domains <- list(
  id = "extract_domains",
  title = "Extract Email Domains",
  category = "String Manipulation",
  difficulty = "Easy",

  description = paste(
    "Write a function `extract_domains(emails)` that takes a character",
    "vector of email addresses and returns the domain of each address",
    "(everything after the @), in the same order.",
    "Assume every address is valid and there are no NA values. An empty",
    "vector should return character(0).",
    "\n\nExample: extract_domains(c('ada@mail.uni.edu', 'bo@x.com'))",
    "-> c('mail.uni.edu', 'x.com')"
  ),

  hint = paste(
    "sub() replaces the first match of a regular expression, and it is",
    "already vectorised. What pattern matches everything up to and",
    "including the @ sign?"
  ),

  explanation = paste(
    "Idiomatic solution: sub('.*@', '', emails)\n",
    "The greedy pattern .* swallows everything up to the @, and the",
    "empty replacement removes it, leaving only the domain. Because",
    "sub() is vectorised, no loop or sapply() is needed."
  ),

  test_cases = list(
    list(input = list(c("ada@mail.uni.edu", "bo@x.com")), expected = c("mail.uni.edu", "x.com")),
    list(input = list("first.last@x.com"),                expected = "x.com"),
    list(input = list("a@b.org"),                         expected = "b.org"),
    list(input = list(c("u@a.co.uk", "v@a.co.uk", "w@z.io")), expected = c("a.co.uk", "a.co.uk", "z.io")),
    list(input = list(character(0)),                      expected = character(0))
  )
)
