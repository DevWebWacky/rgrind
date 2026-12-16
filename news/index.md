# Changelog

## rgrind 0.2.0

### New challenges

- Added 5 challenges, bringing the total to 15: `extract_domains`,
  `standardise_names`, `ols_coefficients`, `standardise_columns` and
  `customer_totals`.
- Added a new category, String Manipulation. Challenges now span five
  categories.

### Improvements

- The grader now checks vector names when a challenge expects named
  output, and checks matrix shape when it expects a matrix.
- Reworded the package description and documentation to describe rgrind
  as a gamified coding practice environment built for R.
- Added tests covering
  [`rg_stats()`](https://devwebwacky.github.io/rgrind/reference/rg_stats.md),
  [`rg_heatmap()`](https://devwebwacky.github.io/rgrind/reference/rg_heatmap.md)
  and the challenge categories.
- Cropped the package logo so the hexagon fills the image.

## rgrind 0.1.0

CRAN release: 2026-10-06

- Initial CRAN release with 10 challenges, local progress tracking,
  solving streaks and an activity heatmap.
