test_that("rg_check_equal handles simple numeric equality", {
  expect_true(isTRUE(rg_check_equal(12, 12)))
  expect_false(isTRUE(rg_check_equal(12, 13)))
})

test_that("rg_check_equal respects tolerance for numeric comparisons", {
  # relative difference 0.002 -> well within 0.05 tolerance
  expect_true(isTRUE(rg_check_equal(10.02, 10, tolerance = 0.05)))
  # relative difference 0.5 -> well beyond 0.05 tolerance
  expect_false(isTRUE(rg_check_equal(15, 10, tolerance = 0.05)))
})

test_that("rg_check_equal ignores row order in data frames by default", {
  a <- data.frame(group = c("b", "a"), avg = c(20, 15))
  b <- data.frame(group = c("a", "b"), avg = c(15, 20))
  expect_true(isTRUE(rg_check_equal(a, b)))
})

test_that("rg_check_equal catches column name mismatches", {
  a <- data.frame(group = "a", mean_value = 15)
  b <- data.frame(group = "a", avg = 15)
  result <- rg_check_equal(a, b)
  expect_type(result, "character")
  expect_match(result, "Column names don't match")
})

test_that("rg_check_equal treats tibbles and data.frames as equal", {
  skip_if_not_installed("tibble")
  a <- tibble::tibble(group = "a", avg = 15)
  b <- data.frame(group = "a", avg = 15)
  expect_true(isTRUE(rg_check_equal(a, b)))
})

test_that("rg_check_equal catches genuine value mismatches in data frames", {
  a <- data.frame(group = "a", avg = 99)
  b <- data.frame(group = "a", avg = 15)
  result <- rg_check_equal(a, b)
  expect_type(result, "character")
})

test_that("rg_check_equal enforces names when expected is named", {
  expect_true(isTRUE(rg_check_equal(c(a = 1, b = 2), c(a = 1, b = 2))))
  r1 <- rg_check_equal(c(x = 1, y = 2), c(a = 1, b = 2))
  expect_match(r1, "Names don't match")
  r2 <- rg_check_equal(c(1, 2), c(a = 1, b = 2))
  expect_match(r2, "Names don't match")
})

test_that("rg_check_equal ignores actual names when expected is unnamed", {
  expect_true(isTRUE(rg_check_equal(c(a = 1, b = 2), c(1, 2))))
})

test_that("rg_check_equal checks matrix shape", {
  expect_true(isTRUE(rg_check_equal(matrix(1:6, 3), matrix(1:6, 3))))
  expect_match(rg_check_equal(matrix(1:6, 2), matrix(1:6, 3)), "Shape mismatch")
  expect_match(rg_check_equal(1:6, matrix(1:6, 3)), "Shape mismatch")
})

test_that("rg_check_equal ignores extra matrix attributes such as scale()", {
  m <- matrix(c(1, 2, 3, 4, 5, 6), nrow = 3)
  expect_true(isTRUE(rg_check_equal(scale(m), scale(m) + 0)))
  expect_true(isTRUE(rg_check_equal(scale(m), matrix(c(-1, 0, 1, -1, 0, 1), nrow = 3))))
})
