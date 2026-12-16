#' @keywords internal
challenge_customer_totals <- list(
  id = "customer_totals",
  title = "Join and Total",
  category = "Tidyverse Wrangling",
  difficulty = "Medium",

  description = paste(
    "Given a data frame `customers` (columns customer_id, name) and a",
    "data frame `orders` (columns customer_id, amount), write a function",
    "`customer_totals(customers, orders)` that returns a data frame with",
    "exactly two columns, `name` and `total`: the total amount each",
    "customer has spent.",
    "\n\nCustomers with no orders must still appear, with a total of 0.",
    "Orders for customer ids that are not in `customers` should be",
    "ignored. Row order does not matter. Assume names are unique and",
    "amounts contain no NA values."
  ),

  hint = paste(
    "Use a join that keeps every row of `customers`, then group_by() and",
    "summarise(). Customers without orders will have a missing amount",
    "after the join, so think about how sum() should treat it."
  ),

  explanation = paste(
    "Idiomatic solution:\n",
    "  customers |>\n",
    "    dplyr::left_join(orders, by = 'customer_id') |>\n",
    "    dplyr::group_by(name) |>\n",
    "    dplyr::summarise(total = sum(amount, na.rm = TRUE), .groups = 'drop')\n\n",
    "Common mistake: inner_join() silently drops customers who have no",
    "orders, so they vanish from the result instead of showing a total",
    "of 0. left_join() keeps every customer, and na.rm = TRUE turns the",
    "missing amounts into 0."
  ),

  test_cases = list(
    list(
      input = list(
        data.frame(customer_id = c(1, 2), name = c("Ada", "Bo")),
        data.frame(customer_id = c(1, 2), amount = c(20, 30))
      ),
      expected = data.frame(name = c("Ada", "Bo"), total = c(20, 30))
    ),
    list(
      input = list(
        data.frame(customer_id = c(1, 2, 3), name = c("Ada", "Bo", "Cy")),
        data.frame(customer_id = c(1, 1, 2), amount = c(10, 5, 7))
      ),
      expected = data.frame(name = c("Ada", "Bo", "Cy"), total = c(15, 7, 0))
    ),
    list(
      input = list(
        data.frame(customer_id = c(1, 2), name = c("Ada", "Bo")),
        data.frame(customer_id = numeric(0), amount = numeric(0))
      ),
      expected = data.frame(name = c("Ada", "Bo"), total = c(0, 0))
    ),
    list(
      input = list(
        data.frame(customer_id = c(1, 2), name = c("Ada", "Bo")),
        data.frame(customer_id = c(1, 9), amount = c(10, 100))
      ),
      expected = data.frame(name = c("Ada", "Bo"), total = c(10, 0))
    )
  )
)
