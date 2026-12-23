library(testthat)
library(dplyr)
source(file.path("..", "functions", "assess_rpd_context.R"))

# Invented values (year 2030), not project results
pairs <- tibble::tibble(
  monitoring_location_id = c("1", "1"), activity_start_date = as.Date("2030-07-01"),
  characteristic_name = c("Zinc", "Solids"), sample_fraction = c("Dissolved", "Suspended"),
  unit = c("ug/L", "mg/L"), result_orig = c(9, 8), result_rep = c(0, 10), loq = c(2, 1),
  rpd_pct = c(200, 22.2), threshold = c(20, 5), qapp_v3 = c("Fail", "Fail"),
  adec_2026 = c("Fail", "Fail"), needs_decision = c(TRUE, FALSE))

export <- tibble::tibble(
  activity_type = c("Field Msr/Obs", "Quality Control Field Replicate Msr/Obs",
                    "Quality Control Sample-Field Blank", "Quality Control Sample-Field Blank",
                    "Field Msr/Obs"),
  monitoring_location_id = c("1", "1", "9", "8", "1"),
  activity_start_date = as.Date("2030-07-01"),
  characteristic_name = c("Zinc", "Zinc", "Zinc", "Zinc", "Solids"),
  result_sample_fraction = c("Dissolved", "Dissolved", "Dissolved", "Dissolved", "Suspended"),
  result_value = c(9, NA, 3.5, NA, 8), result_unit = c("ug/L", "ug/L", "ug/L", "ug/L", "mg/L"),
  result_detection_condition = c(NA, "Not Detected", NA, "Not Detected", NA),
  laboratory_sample_id = c("L1", "L2", "L3", "L4", "L5"),
  qc_fail_reason = c(NA, NA, NA, NA, "Field duplicate RPD fail (QAPP v3): RPD 22%"),
  dat_row = 1:5)

test_that("decision context counts field blanks and detections for the pair's characteristic and date", {
  r <- rpd_decision_context(pairs, export)
  expect_equal(nrow(r), 1)
  expect_equal(c(r$field_blanks, r$field_blank_detects, r$field_blank_max), c(2, 1, 3.5))
  expect_true(is.na(r$lab_qc_records))
})

test_that("decision context counts lab QC records in the pair's batches", {
  sb <- tibble::tibble(lab_sample = c("L1", "L2", "Lx"), analyte = c("zinc", "Zinc", "Zinc"),
                       anl_batch = c("B1", "B1", "B9"), prp_batch = NA_character_)
  lq <- tibble::tibble(analyte = "Zinc", anl_batch = c("B1", "B1", "B1", "B9"),
                       prp_batch = NA_character_,
                       qc_result = c("Pass", "Fail", "Not evaluable", "Fail"))
  r <- rpd_decision_context(pairs, export, sb, lq)
  expect_equal(c(r$lab_qc_records, r$lab_qc_fail, r$lab_qc_not_evaluable), c(3, 1, 1))
})

test_that("no pending decision returns an empty table", {
  p <- pairs; p$needs_decision <- FALSE
  expect_equal(nrow(rpd_decision_context(p, export)), 0)
})

test_that("rejections by the RPD rule are counted per characteristic and fraction", {
  r <- rpd_failure_rejections(export)
  expect_equal(r$characteristic_name, "Solids")
  expect_equal(r$rejected_by_rpd_rule, 1)
  expect_equal(nrow(rpd_failure_rejections(export[1:4, ])), 0)
})

hist <- function(site, date, type, value, fraction = "") tibble::tibble(
  MonitoringLocationIdentifier = paste0("ORG-", site), ActivityStartDate = date,
  CharacteristicName = "Solids", ActivityTypeCode = type, ResultSampleFractionText = fraction,
  ResultMeasure.MeasureUnitCode = "mg/L", ResultMeasureValue = value)
history <- bind_rows(
  hist("1", "2020-04-20", "Sample-Routine", "10"), hist("1", "2020-04-20",
       "Quality Control Sample-Field Replicate", "10.2"),
  hist("2", "2020-07-20", "Sample-Routine", "100"), hist("2", "2020-07-20",
       "Quality Control Sample-Field Replicate", "150"),
  hist("3", "2020-07-21", "Sample-Routine", "20"),
  hist("4", "2030-07-21", "Sample-Routine", "999")) # the current year is excluded

test_that("history pairs ignore a blank WQP fraction, the current year and unpaired rows", {
  r <- summarise_rpd_history(pairs, history, 2030, "ORG")
  s <- r[r$characteristic_name == "Solids", ]
  expect_equal(s$earlier_pairs, 2)
  expect_equal(s$limit_pct, 5)
  expect_equal(s$earlier_within_limit_pct, 50)   # RPD 1.98% passes, 40% fails
  expect_equal(s$current_pairs, 1)
})

test_that("history range compares current primaries with the earlier percentiles by season", {
  r <- summarise_history_range(pairs, export, history, 2030, "ORG")
  s <- r[r$characteristic_name == "Solids" & r$season == "summer", ]
  expect_equal(s$earlier_n, 2)       # 100 and 20 (150 is a replicate, 999 is the current year)
  expect_equal(s$current_n, 1)
  expect_equal(s$current_outside_p05_p95, 1) # 8 is below the earlier 5th percentile (23.99)
})

test_that("a missing history returns empty tables, not an error", {
  expect_equal(nrow(summarise_rpd_history(pairs, NULL, 2030, "ORG")), 0)
  expect_equal(nrow(summarise_history_range(pairs, export, NULL, 2030, "ORG")), 0)
})
