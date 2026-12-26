library(testthat)
source(file.path("..", "functions", "assess_rpd.R"))
source(file.path("..", "functions", "assess_in_situ_replicates.R"))

tol <- read_in_situ_tolerances(file.path("..", "reference", "in_situ_tolerances.csv"))

mk <- function(orig, rep, ch = "Dissolved oxygen (DO)", unit = "mg/L") {
  row <- function(type, v) data.frame(
    `Monitoring Location ID` = "1", `Activity Start Date` = "2030-05-01",
    `Characteristic Name` = ch, `Result Sample Fraction` = "Total",
    `Result Analytical Method ID` = "M", `Result Unit` = unit,
    `Activity Type` = type, `Result Value` = v,
    `Result Detection Limit Value 1` = NA_real_, check.names = FALSE)
  rbind(row("Field Msr/Obs", orig), row("Quality Control Field Replicate Msr/Obs", rep))
}

test_that("greater_of limit uses the absolute floor at low readings and the percent at high ones", {
  # DO: 2% of reading or 0.2 mg/L. At 5 mg/L the floor (0.2) wins; at 20 mg/L 2% is 0.4
  expect_equal(in_situ_limit(5, 0.2, 2, "greater_of"), 0.2)
  expect_equal(in_situ_limit(20, 0.2, 2, "greater_of"), 0.4)
})

test_that("sum limit adds the absolute allowance to the percent of reading", {
  expect_equal(in_situ_limit(10, 0.04, 2, "sum"), 0.24)
})

test_that("a difference at the limit is within; above it exceeds and needs a decision", {
  r <- assess_in_situ_replicates(mk(10, 10.2), tol)
  expect_equal(r$status, "Within limit")
  expect_false(r$needs_decision)
  r <- assess_in_situ_replicates(mk(10, 10.3), tol)
  expect_equal(r$status, "Exceeds limit")
  expect_true(r$needs_decision)
  expect_equal(r$abs_diff, 0.3, tolerance = 1e-9)
})

test_that("the percent term uses the original reading", {
  # Conductance at 400 uS/cm: 0.5% = 2, above the 1 uS/cm floor
  r <- assess_in_situ_replicates(mk(400, 402, "Specific conductance", "uS/cm"), tol)
  expect_equal(r$limit, 2)
  expect_equal(r$status, "Within limit")
})

test_that("a missing result is Not evaluable and does not need a decision", {
  r <- assess_in_situ_replicates(mk(10, NA), tol)
  expect_equal(r$status, "Not evaluable")
  expect_false(r$needs_decision)
})

test_that("only characteristics in the tolerance file are assessed", {
  expect_equal(nrow(assess_in_situ_replicates(mk(10, 30, "Zinc", "ug/L"), tol)), 0)
})

test_that("a unit that differs from the tolerance file stops", {
  expect_error(assess_in_situ_replicates(mk(10, 10, unit = "mg/kg"), tol), "unit does not match")
})

test_that("assess_rpd leaves excluded characteristics out", {
  both <- rbind(mk(10, 10.3), mk(10, 12, "Zinc", "ug/L"))
  expect_equal(nrow(assess_rpd(both)), 2)
  expect_equal(assess_rpd(both, exclude_characteristics = tol$characteristic_name)$characteristic_name,
               "Zinc")
})

test_that("check_in_situ_decisions stops until a Y or N row exists", {
  pairs <- assess_in_situ_replicates(mk(10, 10.3), tol)
  expect_error(check_in_situ_decisions(pairs, NULL), "no decision is recorded")
  flags <- data.frame(activity_start_date = as.Date("2030-05-01"),
                      characteristic_name = "Dissolved oxygen (DO)", monitoring_location_id = "1",
                      result_sample_fraction = "", flag = "N", notes = "meter settled")
  expect_silent(check_in_situ_decisions(pairs, flags))
  # A pair within the limit needs nothing
  expect_silent(check_in_situ_decisions(assess_in_situ_replicates(mk(10, 10.1), tol), NULL))
})

test_that("reading ranges attach to the original and the duplicate", {
  pairs <- assess_in_situ_replicates(mk(10, 10.3), tol)
  reps <- data.frame(monitoring_location_id = "1", collect_date = as.Date("2030-05-01"),
                     analyte = "Dissolved Oxygen", sample_condition = c(NA, "Field Duplicate"),
                     n_readings = 2L, mean_value = c(10, 10.3), reading_range = c(0.05, 0.4))
  out <- add_reading_ranges(pairs, reps, tol)
  expect_equal(c(out$range_orig, out$range_rep), c(0.05, 0.4))
  expect_true(all(is.na(c(add_reading_ranges(pairs, NULL, tol)$range_orig))))
})

test_that("summarise_in_situ_readings reports spread and ignores single-reading visits", {
  reps <- data.frame(monitoring_location_id = "1", collect_date = as.Date("2030-05-01"),
                     analyte = "Dissolved Oxygen", sample_condition = NA_character_,
                     n_readings = c(2L, 2L, 1L), mean_value = c(10, 10, 10),
                     reading_range = c(0.1, 0.5, 0))
  s <- summarise_in_situ_readings(reps, tol)
  expect_equal(s$visits, 3)
  expect_equal(s$visits_with_2plus_readings, 2)
  expect_equal(s$max_range, 0.5)
  expect_equal(s$ranges_over_limit, 1)
  expect_equal(nrow(summarise_in_situ_readings(NULL, tol)), 0)
})
