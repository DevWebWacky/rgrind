#' Compare actual vs expected output for grading
#'
#' Ignores superficial differences (class, row order, other attributes)
#' while enforcing real ones: data frame column names, vector names
#' when the expected value is named, matrix shape, and values.
#'
#' @param actual The user's function output.
#' @param expected The correct/reference output.
#' @param ignore_row_order Logical. If TRUE (default), data frame rows
#'   can be in any order.
#' @param tolerance Numeric or NULL. If provided, numeric comparisons
#'   allow differences up to this (relative) tolerance.
#'
#' @return TRUE if equal under the grading rules, otherwise a character
#'   string explaining what did not match.
#' @keywords internal
rg_check_equal <- function(actual, expected, ignore_row_order = TRUE, tolerance = NULL) {

  values_equal <- function(a, b) {
    if (is.null(tolerance)) {
      isTRUE(all.equal(a, b, check.attributes = FALSE))
    } else {
      isTRUE(all.equal(a, b, check.attributes = FALSE, tolerance = tolerance))
    }
  }

  if (is.data.frame(actual) && is.data.frame(expected)) {
    actual_df   <- as.data.frame(actual)
    expected_df <- as.data.frame(expected)

    if (!setequal(names(actual_df), names(expected_df))) {
      return(sprintf(
        "Column names don't match. Expected: %s | Got: %s",
        paste(names(expected_df), collapse = ", "),
        paste(names(actual_df), collapse = ", ")
      ))
    }

    actual_df <- actual_df[, names(expected_df), drop = FALSE]

    if (ignore_row_order) {
      sort_df <- function(df) {
        if (nrow(df) == 0) return(df)
        ord <- do.call(order, as.list(df))
        df[ord, , drop = FALSE]
      }
      actual_df   <- sort_df(actual_df)
      expected_df <- sort_df(expected_df)
    }

    rownames(actual_df) <- NULL
    rownames(expected_df) <- NULL

    if (!values_equal(actual_df, expected_df)) {
      return("Data frame values don't match expected output.")
    }
    return(TRUE)
  }

  # Matrices: the shape is part of the answer
  if (is.matrix(expected)) {
    if (!is.matrix(actual) || !identical(dim(actual), dim(expected))) {
      got <- if (is.matrix(actual)) {
        paste(dim(actual), collapse = " x ")
      } else {
        sprintf("a non-matrix (%s of length %d)", class(actual)[1], length(actual))
      }
      return(sprintf(
        "Shape mismatch. Expected a matrix of %s, got %s",
        paste(dim(expected), collapse = " x "), got
      ))
    }
  }

  # Names: only enforced when the expected value is named
  if (!is.null(names(expected))) {
    if (!identical(names(actual), names(expected))) {
      got_names <- if (is.null(names(actual))) "<no names>" else paste(names(actual), collapse = ", ")
      return(sprintf(
        "Names don't match. Expected: %s | Got: %s",
        paste(names(expected), collapse = ", "), got_names
      ))
    }
  }

  if (!values_equal(actual, expected)) {
    return(sprintf(
      "Expected %s, got %s",
      paste(deparse(expected), collapse = " "),
      paste(deparse(actual), collapse = " ")
    ))
  }
  TRUE
}
