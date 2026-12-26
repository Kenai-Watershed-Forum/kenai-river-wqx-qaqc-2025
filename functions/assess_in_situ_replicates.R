# assess_in_situ_replicates(): screening comparison of in-situ field duplicate pairs.
#
# In-situ results (field meters) have no LOQ, so the RPD rules in assess_rpd() do not apply, and
# the QAPP sets no pass or fail rule for in-situ replicates. Each pair is instead compared with
# the meter manufacturer's stated accuracy, as an absolute error in the style of ADEC 2026
# guidance: |original - duplicate| against a limit taken from reference/in_situ_tolerances.csv.
# The limit is absolute, a percent of the original's reading, the greater of the two
# (combine = "greater_of") or their sum (combine = "sum"). This is a screening comparison, not
# an RPD. An exceedance never rejects by itself: it needs a Y or N row in the flag decisions
# file (check_in_situ_decisions()), and only a Y rejects both results (finalize_qc_status()).
#
# Characteristics listed in the tolerance file are in-situ; assess_rpd(exclude_characteristics =)
# leaves them out of the RPD pairs.
#
# Input: a `dat`-style table (WQX column names), as for assess_rpd().

read_in_situ_tolerances <- function(path = here::here("reference", "in_situ_tolerances.csv")) {
  tol <- utils::read.csv(path, colClasses = c(characteristic_name = "character", unit = "character",
                                              combine = "character", instrument = "character",
                                              source_key = "character", note = "character"))
  need <- c("characteristic_name", "analyte", "unit", "absolute", "percent", "combine", "instrument",
            "source_key")
  miss <- setdiff(need, names(tol))
  if (length(miss) > 0) {
    stop("in_situ_tolerances.csv is missing column(s): ", paste(miss, collapse = ", "), call. = FALSE)
  }
  if (!all(tol$combine %in% c("greater_of", "sum"))) {
    stop("in_situ_tolerances.csv: combine must be greater_of or sum", call. = FALSE)
  }
  tol
}

# Limit on the absolute difference for a reading (vectorised over the tolerance columns).
in_situ_limit <- function(reading, absolute, percent, combine) {
  pct_part <- abs(reading) * percent / 100
  ifelse(combine == "sum", absolute + pct_part, pmax(absolute, pct_part))
}

assess_in_situ_replicates <- function(dat, tolerances,
                                      original_type  = "Field Msr/Obs",
                                      replicate_type = "Quality Control Field Replicate Msr/Obs") {
  key <- c("Monitoring Location ID", "Activity Start Date", "Characteristic Name",
           "Result Sample Fraction", "Result Analytical Method ID", "Result Unit")

  prep <- function(type, suffix) {
    out <- dat[dat[["Activity Type"]] == type &
                 dat[["Characteristic Name"]] %in% tolerances$characteristic_name, ]
    out <- out[, c(key, "Result Value")]
    out[["Result Value"]] <- suppressWarnings(as.numeric(out[["Result Value"]]))
    out <- out[!duplicated(out[key]), ]
    names(out)[names(out) == "Result Value"] <- paste0("result_", suffix)
    out
  }

  pairs <- merge(prep(original_type, "orig"), prep(replicate_type, "rep"), by = key, all = FALSE)
  names(pairs)[seq_along(key)] <-
    c("monitoring_location_id", "activity_start_date", "characteristic_name",
      "sample_fraction", "method_id", "unit")

  # A unit that differs from the tolerance row's unit would make the limit meaningless
  tol <- tolerances[match(pairs$characteristic_name, tolerances$characteristic_name), ]
  if (nrow(pairs) > 0 && any(pairs$unit != tol$unit)) {
    bad <- unique(paste0(pairs$characteristic_name, " (", pairs$unit, ", expected ", tol$unit, ")")[
      pairs$unit != tol$unit])
    stop("assess_in_situ_replicates: unit does not match in_situ_tolerances.csv for ",
         paste(bad, collapse = "; "), call. = FALSE)
  }

  pairs$abs_diff <- abs(pairs$result_orig - pairs$result_rep)
  pairs$limit <- in_situ_limit(pairs$result_orig, tol$absolute, tol$percent, tol$combine)
  pairs$instrument <- tol$instrument
  pairs$source_key <- tol$source_key
  pairs$status <- ifelse(is.na(pairs$abs_diff), "Not evaluable",
                  ifelse(pairs$abs_diff > pairs$limit, "Exceeds limit", "Within limit"))
  pairs$needs_decision <- pairs$status == "Exceeds limit"

  pairs[order(pairs$monitoring_location_id, pairs$activity_start_date,
              pairs$characteristic_name), ]
}

# check_in_situ_decisions(): stops unless every pair with needs_decision has a Y or N row in the
# flag decisions file (same matching as check_rpd_decisions()). Y rejects both results.
check_in_situ_decisions <- function(in_situ_pairs, manual_flags, stop_on_missing = TRUE) {
  need <- in_situ_pairs[in_situ_pairs$needs_decision %in% TRUE, , drop = FALSE]
  if (nrow(need) == 0) return(invisible(need))
  undecided <- need[!decision_recorded(need, manual_flags), , drop = FALSE]
  if (nrow(undecided) > 0 && stop_on_missing) {
    lines <- sprintf("  %s, %s, %s: original %g, duplicate %g, difference %g exceeds limit %g",
                     undecided$monitoring_location_id,
                     format(as.Date(undecided$activity_start_date), "%m/%d/%Y"),
                     undecided$characteristic_name, undecided$result_orig, undecided$result_rep,
                     undecided$abs_diff, undecided$limit)
    stop("Q19: in-situ field duplicate pair exceeds the instrument accuracy limit and no ",
         "decision is recorded for:\n", paste(lines, collapse = "\n"),
         "\nAdd a row for each to the flag decisions file (columns activity_start_date ",
         "[M/D/YYYY], characteristic_name, monitoring_location_id, result_sample_fraction, ",
         "flag, notes). flag = Y rejects both results; flag = N accepts them; explain in notes.",
         call. = FALSE)
  }
  invisible(undecided)
}

# add_reading_ranges(): adds the within-visit reading range of the original and of the duplicate
# (from ingest_ysi()$replicates, matched to `tolerances` by analyte) to the pairs, as context
# for the decision. range_orig and
# range_rep are NA when no reading table is available or a visit has a single reading.
add_reading_ranges <- function(in_situ_pairs, replicates, tolerances) {
  in_situ_pairs$range_orig <- NA_real_
  in_situ_pairs$range_rep <- NA_real_
  if (is.null(replicates) || nrow(replicates) == 0 || nrow(in_situ_pairs) == 0) {
    return(in_situ_pairs)
  }
  # The ingest names the parameter by analyte; the pairs carry the WQX characteristic name
  replicates$characteristic_name <-
    tolerances$characteristic_name[match(replicates$analyte, tolerances$analyte)]
  k <- function(loc, date, ch) paste(loc, as.character(as.Date(date)), ch, sep = "|")
  pk <- k(in_situ_pairs$monitoring_location_id, in_situ_pairs$activity_start_date,
          in_situ_pairs$characteristic_name)
  for (type in c("orig", "rep")) {
    is_dup <- replicates$sample_condition %in% "Field Duplicate"
    r <- replicates[is_dup == (type == "rep"), ]
    rk <- k(r$monitoring_location_id, r$collect_date, r$characteristic_name)
    in_situ_pairs[[paste0("range_", type)]] <- r$reading_range[match(pk, rk)]
  }
  in_situ_pairs
}

# summarise_in_situ_readings(): spread of the individual readings behind each visit mean, per
# characteristic. Report only; it never gates the pipeline. `replicates` is
# ingest_ysi()$replicates (one row per site visit and parameter, with analyte, mean_value,
# n_readings and reading_range, the highest minus the lowest reading). Visits with a
# single reading have no range and are left out of the range columns. ranges_over_limit counts
# visits whose range exceeds the same accuracy limit used for the pairs (context only).
summarise_in_situ_readings <- function(replicates, tolerances) {
  empty <- data.frame(characteristic_name = character(), visits = integer(),
                      visits_with_2plus_readings = integer(), median_range = numeric(),
                      max_range = numeric(), ranges_over_limit = integer())
  if (is.null(replicates) || nrow(replicates) == 0) return(empty)
  r <- replicates
  tol <- tolerances[match(r$analyte, tolerances$analyte), ]
  r$characteristic_name <- tol$characteristic_name
  r$limit <- in_situ_limit(r$mean_value, tol$absolute, tol$percent, tol$combine)
  out <- lapply(split(r, r$characteristic_name), function(g) {
    m <- g$n_readings >= 2
    data.frame(characteristic_name = g$characteristic_name[1], visits = nrow(g),
               visits_with_2plus_readings = sum(m),
               median_range = if (any(m)) stats::median(g$reading_range[m]) else NA_real_,
               max_range = if (any(m)) max(g$reading_range[m]) else NA_real_,
               ranges_over_limit = sum(g$reading_range[m] > g$limit[m]))
  })
  out <- do.call(rbind, out)
  rownames(out) <- NULL
  out
}
