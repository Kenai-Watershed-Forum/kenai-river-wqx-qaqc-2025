# assess_rpd_context.R
#
# Evidence helpers for Q19 (field duplicate RPD). They do not change any QC status; they give
# the reviewer the context needed to answer the MANUAL prompt and to decide the Y/N rows in
# year_files/{year}_data_flag_decisions.csv.
#
#   rpd_decision_context()    one row per pair waiting on a decision (needs_decision): the field
#                             blank results for the same characteristic and date, and a count of
#                             the laboratory QC records in the same analytical or prep batch.
#   rpd_failure_rejections()  results Rejected by the RPD rule, per characteristic and fraction.
#   read_wqp_history()        optional cache or download of the project's earlier results on the
#                             Water Quality Portal (WQP).
#   summarise_rpd_history()   for characteristics with a failed pair, the RPD of earlier duplicate
#                             pairs and the share that met the current limit.
#   summarise_history_range() for the same characteristics, the current year's primary results
#                             against the earlier range, by season.
#
# The history helpers answer one question: is a failure typical for this project (a limit that
# is hard to meet, or results in the usual range) or unusual? They are context, not a rule.
# Limitations: WQP holds only what has been uploaded (years can be missing); earlier years
# were judged against earlier criteria; non-detects have no value in WQP and are left out;
# a blank WQP sample fraction (older records) is matched to any current fraction.
# Season is spring for January to June and summer for July to December.

# -- decision context -------------------------------------------------------------------------

# rpd_pairs       assess_rpd() output
# export_dat      snake_case export (activity_type, activity_start_date, characteristic_name,
#                 result_sample_fraction, result_value, result_detection_condition,
#                 laboratory_sample_id, monitoring_location_id)
# sample_batches, lab_qc   optional (combine_dat() and assess_lab_qc() output); when NULL the
#                 laboratory columns are NA
rpd_decision_context <- function(rpd_pairs, export_dat, sample_batches = NULL, lab_qc = NULL,
                                 original_type = "Field Msr/Obs",
                                 replicate_type = "Quality Control Field Replicate Msr/Obs") {
  suppressPackageStartupMessages(library(dplyr))
  need <- rpd_pairs[rpd_pairs$needs_decision %in% TRUE, , drop = FALSE]
  cols <- c("monitoring_location_id", "activity_start_date", "characteristic_name",
            "sample_fraction", "result_orig", "result_rep", "loq", "rpd_pct")
  out <- need[, cols, drop = FALSE]
  n <- nrow(out)
  out$field_blanks <- integer(n)
  out$field_blank_detects <- integer(n)
  out$field_blank_max <- rep(NA_real_, n)
  out$lab_qc_records <- rep(NA_integer_, n)
  out$lab_qc_fail <- rep(NA_integer_, n)
  out$lab_qc_not_evaluable <- rep(NA_integer_, n)
  if (n == 0) return(tibble::as_tibble(out))

  is_blank <- grepl("Blank", export_dat$activity_type)
  detected <- !export_dat$result_detection_condition %in% "Not Detected"
  for (i in seq_len(n)) {
    same <- as.Date(export_dat$activity_start_date) == as.Date(out$activity_start_date[i]) &
      export_dat$characteristic_name == out$characteristic_name[i] &
      export_dat$result_sample_fraction %in% out$sample_fraction[i]
    b <- same & is_blank
    out$field_blanks[i] <- sum(b)
    out$field_blank_detects[i] <- sum(b & detected)
    if (any(b & detected)) {
      out$field_blank_max[i] <- max(as.numeric(export_dat$result_value[b & detected]), na.rm = TRUE)
    }

    if (!is.null(sample_batches) && !is.null(lab_qc)) {
      pair_rows <- same & export_dat$activity_type %in% c(original_type, replicate_type) &
        export_dat$monitoring_location_id == out$monitoring_location_id[i]
      ids <- unique(as.character(export_dat$laboratory_sample_id[pair_rows]))
      sb <- sample_batches[as.character(sample_batches$lab_sample) %in% ids &
                             tolower(sample_batches$analyte) ==
                               tolower(out$characteristic_name[i]), , drop = FALSE]
      anl <- unique(stats::na.omit(sb$anl_batch))
      prp <- unique(stats::na.omit(sb$prp_batch))
      q <- lab_qc[tolower(lab_qc$analyte) == tolower(out$characteristic_name[i]) &
                    (lab_qc$anl_batch %in% anl | lab_qc$prp_batch %in% prp), , drop = FALSE]
      out$lab_qc_records[i] <- nrow(q)
      out$lab_qc_fail[i] <- sum(q$qc_result %in% "Fail")
      out$lab_qc_not_evaluable[i] <- sum(q$qc_result %in% "Not evaluable")
    }
  }
  tibble::as_tibble(out)
}

# Results Rejected by the QAPP v3 RPD rule (the reason text is written by finalize_qc_status()),
# counted per characteristic and fraction. Pairs rejected through a manual Y decision carry a
# manual-flag reason and are not counted here.
rpd_failure_rejections <- function(export_dat, reason_pattern = "Field duplicate RPD") {
  hit <- export_dat[grepl(reason_pattern, export_dat$qc_fail_reason), , drop = FALSE]
  if (nrow(hit) == 0) {
    return(tibble::tibble(characteristic_name = character(), sample_fraction = character(),
                          rejected_by_rpd_rule = integer()))
  }
  out <- stats::aggregate(list(rejected_by_rpd_rule = hit$dat_row),
                          by = list(characteristic_name = hit$characteristic_name,
                                    sample_fraction = hit$result_sample_fraction),
                          FUN = length)
  tibble::as_tibble(out)
}

# -- WQP history ------------------------------------------------------------------------------

# Reads `cache_path` when it covers every requested characteristic; otherwise downloads them
# with dataRetrieval and writes the cache. Returns NULL (with a message) when neither works, so
# the report still renders offline. Never called by the pipeline itself.
read_wqp_history <- function(cache_path, organization_id, characteristic_names) {
  characteristic_names <- unique(characteristic_names)
  if (length(characteristic_names) == 0) return(NULL)
  cached <- NULL
  if (file.exists(cache_path)) {
    cached <- utils::read.csv(cache_path, check.names = FALSE, colClasses = "character")
    if (all(characteristic_names %in% cached$CharacteristicName)) return(cached)
  }
  # Several questions read the same cache with different characteristics (Q16 in-situ, Q19 lab),
  # so only the missing ones are downloaded and appended; a download never discards the cache.
  missing_names <- setdiff(characteristic_names, cached$CharacteristicName)
  if (!requireNamespace("dataRetrieval", quietly = TRUE)) {
    message("read_wqp_history: ", length(missing_names), " characteristic(s) not cached at ",
            cache_path, " and dataRetrieval is not installed")
    return(cached)
  }
  h <- tryCatch(
    suppressMessages(dataRetrieval::readWQPdata(
      organization = organization_id, characteristicName = missing_names,
      ignore_attributes = TRUE)),
    error = function(e) { message("read_wqp_history: download failed: ", conditionMessage(e)); NULL })
  if (is.null(h) || nrow(h) == 0) return(cached)
  h[] <- lapply(h, as.character)
  if (!is.null(cached)) h <- dplyr::bind_rows(cached, h)
  dir.create(dirname(cache_path), recursive = TRUE, showWarnings = FALSE)
  utils::write.csv(h, cache_path, row.names = FALSE)
  h
}

# Standardizes a WQP results table. Location IDs lose the organization prefix so they match the
# upload IDs used everywhere else in the pipeline.
prep_wqp_history <- function(history, year, organization_id) {
  fr <- trimws(history$ResultSampleFractionText)
  fr[is.na(fr) | fr == ""] <- NA_character_
  tibble::tibble(
    monitoring_location_id = sub(paste0("^", organization_id, "-"), "",
                                 history$MonitoringLocationIdentifier),
    date = as.Date(history$ActivityStartDate),
    characteristic_name = history$CharacteristicName,
    sample_fraction = fr,
    unit = history$ResultMeasure.MeasureUnitCode,
    value = suppressWarnings(as.numeric(history$ResultMeasureValue)),
    kind = ifelse(grepl("Replicate", history$ActivityTypeCode), "dup",
           ifelse(history$ActivityTypeCode %in% c("Sample-Routine", "Field Msr/Obs"),
                  "primary", "other"))
  ) |>
    dplyr::filter(kind != "other", as.integer(format(date, "%Y")) != as.integer(year)) |>
    dplyr::mutate(season = ifelse(as.integer(format(date, "%m")) <= 6, "spring", "summer"))
}

# Failed characteristics = any pair with a QAPP v3 fail or a needs_decision pair.
failed_characteristics <- function(rpd_pairs) {
  f <- rpd_pairs[rpd_pairs$qapp_v3 %in% "Fail", c("characteristic_name", "sample_fraction")]
  unique(f)
}

# Earlier duplicate pairs from the WQP table, per failed characteristic and fraction: how many
# pairs, their median RPD, and the share within the current limit. The current-year columns use
# the same definition (pairs with a finite RPD) so the two sides are comparable.
summarise_rpd_history <- function(rpd_pairs, history, year, organization_id) {
  suppressPackageStartupMessages(library(dplyr))
  empty <- tibble::tibble(characteristic_name = character(), sample_fraction = character(),
                          limit_pct = numeric(), earlier_pairs = integer(),
                          earlier_median_rpd = numeric(), earlier_within_limit_pct = numeric(),
                          earlier_max_rpd = numeric(), current_pairs = integer(),
                          current_median_rpd = numeric())
  fc <- failed_characteristics(rpd_pairs)
  if (is.null(history) || nrow(fc) == 0) return(empty)
  h <- prep_wqp_history(history, year, organization_id) |> filter(!is.na(value))

  rows <- lapply(seq_len(nrow(fc)), function(i) {
    ch <- fc$characteristic_name[i]; fr <- fc$sample_fraction[i]
    cur <- rpd_pairs[rpd_pairs$characteristic_name == ch & rpd_pairs$sample_fraction %in% fr &
                       is.finite(rpd_pairs$rpd_pct), , drop = FALSE]
    limit <- unique(cur$threshold)[1]
    hh <- h |> filter(characteristic_name == ch, is.na(sample_fraction) | sample_fraction == fr,
                      unit %in% unique(cur$unit))
    pr <- hh |>
      group_by(monitoring_location_id, date, unit) |>
      filter(any(kind == "dup"), any(kind == "primary")) |>
      summarise(p = first(value[kind == "primary"]), d = first(value[kind == "dup"]),
                .groups = "drop") |>
      mutate(rpd = abs(p - d) / ((p + d) / 2) * 100) |>
      filter(is.finite(rpd))
    tibble::tibble(
      characteristic_name = ch, sample_fraction = fr, limit_pct = limit,
      earlier_pairs = nrow(pr),
      earlier_median_rpd = if (nrow(pr)) stats::median(pr$rpd) else NA_real_,
      earlier_within_limit_pct = if (nrow(pr)) 100 * mean(pr$rpd <= limit) else NA_real_,
      earlier_max_rpd = if (nrow(pr)) max(pr$rpd) else NA_real_,
      current_pairs = nrow(cur),
      current_median_rpd = if (nrow(cur)) stats::median(cur$rpd_pct) else NA_real_)
  })
  bind_rows(rows)
}

# Current-year primary results against the earlier range (5th to 95th percentile) by season,
# for the same failed characteristics. Primary results are `original_type` rows of export_dat;
# non-detects are left out of both sides. Units must match.
summarise_history_range <- function(rpd_pairs, export_dat, history, year, organization_id,
                                    original_type = "Field Msr/Obs") {
  suppressPackageStartupMessages(library(dplyr))
  empty <- tibble::tibble(characteristic_name = character(), sample_fraction = character(),
                          season = character(), unit = character(), earlier_n = integer(),
                          earlier_median = numeric(), earlier_p05 = numeric(),
                          earlier_p95 = numeric(), current_n = integer(),
                          current_median = numeric(), current_outside_p05_p95 = integer())
  fc <- failed_characteristics(rpd_pairs)
  if (is.null(history) || nrow(fc) == 0) return(empty)
  h <- prep_wqp_history(history, year, organization_id) |>
    filter(kind == "primary", !is.na(value))
  cur_all <- export_dat |>
    filter(activity_type == original_type, !result_detection_condition %in% "Not Detected",
           !is.na(result_value)) |>
    transmute(characteristic_name, sample_fraction = result_sample_fraction,
              unit = result_unit, value = as.numeric(result_value),
              season = ifelse(as.integer(format(as.Date(activity_start_date), "%m")) <= 6,
                              "spring", "summer"))

  rows <- lapply(seq_len(nrow(fc)), function(i) {
    ch <- fc$characteristic_name[i]; fr <- fc$sample_fraction[i]
    cur <- cur_all |> filter(characteristic_name == ch, sample_fraction %in% fr)
    if (nrow(cur) == 0) return(NULL)
    hh <- h |> filter(characteristic_name == ch, is.na(sample_fraction) | sample_fraction == fr,
                      unit %in% unique(cur$unit))
    hist_s <- hh |>
      summarise(earlier_n = n(), earlier_median = stats::median(value),
                earlier_p05 = unname(stats::quantile(value, 0.05)),
                earlier_p95 = unname(stats::quantile(value, 0.95)), .by = c(unit, season))
    cur |>
      summarise(current_n = n(), current_median = stats::median(value),
                .by = c(unit, season)) |>
      left_join(hist_s, by = c("unit", "season")) |>
      left_join(cur |> left_join(hist_s, by = c("unit", "season")) |>
                  summarise(current_outside_p05_p95 =
                              sum(value < earlier_p05 | value > earlier_p95, na.rm = TRUE),
                            .by = c(unit, season)),
                by = c("unit", "season")) |>
      mutate(characteristic_name = ch, sample_fraction = fr)
  })
  rows <- Filter(Negate(is.null), rows)
  if (length(rows) == 0) return(empty)
  bind_rows(rows) |>
    select(characteristic_name, sample_fraction, season, unit, earlier_n, earlier_median,
           earlier_p05, earlier_p95, current_n, current_median, current_outside_p05_p95) |>
    arrange(characteristic_name, sample_fraction, season)
}

# Adds the project's earlier range to a table of current-year results (used by Q16 for in-situ
# duplicate pairs). For each row, the 5th and 95th percentile of the earlier primary results for
# the same characteristic, unit and season (spring January to June, summer July to December;
# the current year and non-primary activity types are excluded), and whether the row's value
# lies outside that range. The sample fraction is ignored (in-situ results have none that
# matters). Context only: it never changes a status. Rows without history (no WQP data, other
# unit, no earlier results for the season) get NA in all three columns.
# df needs activity_start_date, characteristic_name, unit and the column named by `value_col`.
add_history_range <- function(df, history, year, organization_id, value_col = "result_orig") {
  df$earlier_p05 <- NA_real_
  df$earlier_p95 <- NA_real_
  df$outside_history <- NA_character_
  if (is.null(history) || nrow(history) == 0 || nrow(df) == 0) return(df)
  h <- prep_wqp_history(history, year, organization_id)
  h <- h[h$kind == "primary" & !is.na(h$value), , drop = FALSE]
  season <- ifelse(as.integer(format(as.Date(df$activity_start_date), "%m")) <= 6,
                   "spring", "summer")
  for (i in seq_len(nrow(df))) {
    v <- h$value[h$characteristic_name == df$characteristic_name[i] &
                   h$unit %in% df$unit[i] & h$season == season[i]]
    if (length(v) == 0) next
    q <- unname(stats::quantile(v, c(0.05, 0.95)))
    df$earlier_p05[i] <- q[1]
    df$earlier_p95[i] <- q[2]
    x <- df[[value_col]][i]
    if (!is.na(x)) df$outside_history[i] <- if (x < q[1] || x > q[2]) "Yes" else "No"
  }
  df
}
