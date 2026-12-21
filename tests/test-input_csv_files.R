library(testthat)

test_that("Folder data/input contains at least one csv file", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  expect_true(length(input_files) > 0, "No CSV files found in data/input")
})

test_that("All files in data/input are csv files", {
  input_files <- list.files(
    "data/input",
    full.names = TRUE
  )
  expect_true(
    all(grepl("\\.csv$", input_files)),
    "Not all files in data/input are CSV files"
  )
})

test_that("Folder data/output contains only one csv file", {
  output_files <- list.files(
    "data/output",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  expect_identical(
    length(output_files),
    1L,
    "There should be exactly one CSV file in data/output"
  )
})

test_that("All csv files in data/input have columns name, surname", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  name_surname_dfs <- lapply(input_files, read.csv)
  names_dfs <- lapply(name_surname_dfs, names)
  expect_true(
    all(sapply(names_dfs, function(x) {all(x == c("name", "surname"))}))
  )
})

test_that("All columns of both input and output files are of type character", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  name_surname_dfs <- lapply(input_files, read.csv)
  expect_true(
    all(sapply(name_surname_dfs, function(x) {all(sapply(x, is.character))})),
    "At least one input file contains non-character columns"
  )
  output_files <- list.files(
    "data/output",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  output_dfs <- lapply(output_files, read.csv)
  expect_true(
    all(sapply(output_dfs, function(x) {all(sapply(x, is.character))})),
    "Output file contains at least a non-character column"
  )
})

test_that("All input and output files do not contain NAs", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  output_files <- list.files(
    "data/output",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  all_files <- c(input_files, output_files)
  data_list <- lapply(all_files, read.csv)
  expect_true(
    all(sapply(data_list, function(x) {all(!is.na(x))})),
    "Some files contain NAs"
  )
})

test_that("All names/surnames in output file are contained in input files", {
  input_files <- list.files(
    "data/input",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  output_files <- list.files(
    "data/output",
    pattern = "\\.csv$",
    full.names = TRUE
  )
  input_dfs <- lapply(input_files, read.csv)
  output_dfs <- lapply(output_files, read.csv)
  input_names_surnames <- do.call(rbind, input_dfs)
  output_names_surnames <- do.call(rbind, output_dfs)
  expect_true(
    all(output_names_surnames$name %in% input_names_surnames$name),
    "Some names in output file are not contained in input files"
  )
  expect_true(
    all(output_names_surnames$surname %in% input_names_surnames$surname),
    "Some surnames in output file are not contained in input files"
  )
})
