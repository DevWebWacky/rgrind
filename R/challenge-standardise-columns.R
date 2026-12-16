#' @keywords internal
challenge_standardise_columns <- list(
  id = "standardise_columns",
  title = "Standardise Matrix Columns",
  category = "Vectorisation Efficiency",
  difficulty = "Medium",

  description = paste(
    "Write a function `standardise_columns(m)` that takes a numeric",
    "matrix and returns a matrix of the same dimensions in which every",
    "column has mean 0 and SAMPLE standard deviation 1 (that is, the",
    "standard deviation with an n - 1 denominator, as computed by sd()).",
    "Do NOT use a for-loop.",
    "Assume there are no NA values and that every column varies.",
    "\n\nExample: for matrix(1:6, nrow = 3), each column is (1, 2, 3)",
    "shifted and scaled, giving the values -1, 0, 1 in every column."
  ),

  hint = paste(
    "Look at sweep(), which applies a vector across the rows or",
    "columns of a matrix, together with colMeans(). Or look for a",
    "built-in function that does this whole job in one call."
  ),

  explanation = paste(
    "Idiomatic solution: scale(m)\n",
    "scale() centres each column and divides by its sample standard",
    "deviation. The manual equivalent shows the vectorisation:\n",
    "  centred <- sweep(m, 2, colMeans(m))\n",
    "  sweep(centred, 2, apply(m, 2, sd), '/')\n",
    "sweep() applies one value per column across the whole matrix at",
    "once, so no loop over columns is needed."
  ),

  test_cases = list(
    list(input = list(matrix(1:6, nrow = 3)),
         expected = matrix(c(-1, 0, 1, -1, 0, 1), nrow = 3)),
    list(input = list(matrix(c(1, 3, 2, 6), nrow = 2)),
         expected = matrix(c(-1, 1, -1, 1) / sqrt(2), nrow = 2)),
    list(input = list(matrix(c(2, 4, 6), ncol = 1)),
         expected = matrix(c(-1, 0, 1), ncol = 1)),
    list(input = list(matrix(c(1, 2, 3, 10, 20, 30, 5, 5.5, 6), nrow = 3)),
         expected = matrix(rep(c(-1, 0, 1), 3), nrow = 3))
  )
)
