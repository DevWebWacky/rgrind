#' @keywords internal
challenge_ols_coefficients <- list(
  id = "ols_coefficients",
  title = "Linear Regression by Hand",
  category = "Statistical Algorithms",
  difficulty = "Medium",

  description = paste(
    "Write a function `ols_coefficients(x, y)` that returns a named",
    "numeric vector c(intercept = ..., slope = ...) for a simple linear",
    "regression of `y` on `x`, WITHOUT using lm() or similar model",
    "functions.",
    "Assume x and y are numeric vectors of equal length with no NA",
    "values, and that x has at least two distinct values.",
    "\n\nExample: ols_coefficients(c(1, 2, 3, 4), c(2, 4, 6, 8))",
    "-> c(intercept = 0, slope = 2)"
  ),

  hint = paste(
    "The slope is the covariance of x and y divided by the variance of",
    "x. The fitted line always passes through the point (mean(x),",
    "mean(y)), which lets you work out the intercept."
  ),

  explanation = paste(
    "Idiomatic solution:\n",
    "  slope <- cov(x, y) / var(x)\n",
    "  c(intercept = mean(y) - slope * mean(x), slope = slope)\n\n",
    "This is exactly what lm(y ~ x) computes for a single predictor.",
    "It shows that the least-squares slope is just the covariance",
    "rescaled by the variance of x."
  ),

  test_cases = list(
    list(input = list(c(1, 2, 3, 4), c(2, 4, 6, 8)),     expected = c(intercept = 0,   slope = 2)),
    list(input = list(c(0, 1, 2, 3), c(1, 3, 5, 7)),     expected = c(intercept = 1,   slope = 2)),
    list(input = list(c(1, 2, 3),    c(6, 4, 2)),        expected = c(intercept = 8,   slope = -2)),
    list(input = list(c(1, 2, 3, 4, 5), c(2, 4, 5, 4, 5)), expected = c(intercept = 2.2, slope = 0.6))
  )
)
