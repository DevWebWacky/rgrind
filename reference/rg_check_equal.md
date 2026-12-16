# Compare actual vs expected output for grading

Ignores superficial differences (class, row order, other attributes)
while enforcing real ones: data frame column names, vector names when
the expected value is named, matrix shape, and values.

## Usage

``` r
rg_check_equal(actual, expected, ignore_row_order = TRUE, tolerance = NULL)
```

## Arguments

- actual:

  The user's function output.

- expected:

  The correct/reference output.

- ignore_row_order:

  Logical. If TRUE (default), data frame rows can be in any order.

- tolerance:

  Numeric or NULL. If provided, numeric comparisons allow differences up
  to this (relative) tolerance.

## Value

TRUE if equal under the grading rules, otherwise a character string
explaining what did not match.
