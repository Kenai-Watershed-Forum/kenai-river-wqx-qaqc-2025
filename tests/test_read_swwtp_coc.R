# Tests for functions/read_swwtp_coc.R. Builds a small invented chain of custody workbook in the
# real layout (repeated page headers, Excel serial dates, fraction-of-day times, footer receipt date).
#
# Run: testthat::test_file(here::here("tests/test_read_swwtp_coc.R"))

library(testthat)
source(here::here("functions", "clock_utils.R"))
source(here::here("functions", "resolve_rm_site.R"))
source(here::here("functions", "read_swwtp_coc.R"))

sites_path <- here::here("reference/baseline_sites.csv")
serial <- as.numeric(as.Date("2030-05-01") - as.Date("1899-12-30"))
hdr <- c("SAMPLE ID", "SAMPLE COLLECTION DATE", "SAMPLE COLLECTION TIME", "LAB RECEIPT TIME",
         "CONTAINER", "ANALYSIS", "PRESERVATIVE")
row <- function(label, ct, rt, analysis) {
  c(label, serial, ct, rt, "x", analysis, "none")
}

make_coc <- function(received = list(page1 = serial), extra = NULL) {
  skip <- function(...) c(..., rep(NA, 7 - length(c(...))))
  rows <- list(
    c("Client", "Kenai Watershed Forum", rep(NA, 5)),
    skip(NA),
    hdr,
    row("RM 0 - No Name Creek", 0.4, 0.5, "TSS"),
    row("RM 1.5 - Kenai City Dock", 0.41, 0.5, "TSS"),
    c("RM 6.5 - Cunningham Park", serial, NA, NA, "x", "TSS", "none"),
    skip(NA),
    c("Received date:", NA, serial, rep(NA, 4)),
    skip(NA),
    hdr,
    row("RM 0 - No Name Creek", 0.4, 0.55, "Fecal Coliform"),
    row("RM 18 - Poachers Cove", 0.42, 0.55, "Fecal Coliform"),
    row("RM 18 - Poachers Cove - DUP", 0.43, 0.55, "Fecal Coliform")
  )
  if (!is.null(extra)) rows <- c(rows, list(extra))
  m <- do.call(rbind, lapply(rows, function(r) as.character(r)))
  path <- tempfile(fileext = ".xlsx")
  writexl::write_xlsx(as.data.frame(m), path, col_names = FALSE)
  path
}

test_that("rows are read per bottle with dates, times and the footer receipt date", {
  skip_if_not_installed("writexl")
  coc <- suppressMessages(read_swwtp_coc(make_coc(), sites_path))
  expect_equal(nrow(coc), 5)  # the unsampled RM 6.5 row is dropped
  expect_setequal(coc$analyte, c("Total suspended solids", "Fecal Coliform"))
  expect_true(all(coc$rec_date == as.Date("2030-05-01")))
  expect_equal(as.character(coc$rec_time[coc$analyte == "Fecal Coliform"][1]), "13:12:00")
  expect_equal(sum(coc$sample_condition %in% "Field Duplicate"), 1)
  expect_s3_class(coc$collect_time, "hms")
})

test_that("apply_swwtp_coc fills receipt by site, duplicate status and analyte", {
  skip_if_not_installed("writexl")
  coc <- suppressMessages(read_swwtp_coc(make_coc(), sites_path))
  fc <- coc[coc$analyte == "Fecal Coliform", ]
  dat <- data.frame(
    sample = c("RM 0", "RM 18", "RM 18 DUP"),
    monitoring_location_id = fc$monitoring_location_id,
    sample_condition = fc$sample_condition,
    analyte = "Fecal Coliform",
    rec_date = rep(as.Date(NA), 3), rec_time = hms::as_hms(rep(NA_real_, 3)),
    stringsAsFactors = FALSE)
  out <- apply_swwtp_coc(dat, coc, "FC test")
  expect_false(anyNA(out$rec_time))
  expect_equal(out$rec_date, rep(as.Date("2030-05-01"), 3))
})

test_that("results with no workbook row keep their receipt and warn", {
  skip_if_not_installed("writexl")
  coc <- suppressMessages(read_swwtp_coc(make_coc(), sites_path))
  dat <- data.frame(sample = "RM 22", monitoring_location_id = "10000999", sample_condition = NA,
                    analyte = "Fecal Coliform", rec_date = as.Date("2030-05-02"),
                    rec_time = hms::as_hms("10:00:00"), stringsAsFactors = FALSE)
  expect_warning(out <- apply_swwtp_coc(dat, coc, "FC test"), "no receipt date/time")
  expect_equal(out$rec_date, as.Date("2030-05-02"))
})

test_that("a repeated site and analysis stops; a missing header stops", {
  skip_if_not_installed("writexl")
  p <- make_coc(extra = row("RM 0 - No Name Creek", 0.4, 0.5, "TSS"))
  expect_error(suppressMessages(read_swwtp_coc(p, sites_path)), "more than once")
  bad <- tempfile(fileext = ".xlsx")
  writexl::write_xlsx(data.frame(a = 1), bad)
  expect_error(read_swwtp_coc(bad, sites_path), "SAMPLE ID")
})

test_that("swwtp_coc_path is NA when blank", {
  expect_true(is.na(swwtp_coc_path(list(year = 2030, files = list(swwtp_coc = list(spring = list(path = NULL)))),
                                   "spring", "d")))
  expect_equal(swwtp_coc_path(list(year = 2030, files = list(swwtp_coc = list(spring = list(path = "a.xlsx")))),
                              "spring", "d"), file.path("d", "a.xlsx"))
})
