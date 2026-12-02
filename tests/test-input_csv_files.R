library(testthat)

test_that("Folder data/input contains at least one csv file", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  expect_true(length(input_files) > 0, "No CSV files found in data/input")
})

