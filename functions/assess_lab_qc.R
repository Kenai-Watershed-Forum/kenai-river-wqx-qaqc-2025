# assess_lab_qc.R
#
# Q20 lab QC assessment. Adds `qc_check` and `qc_result` to the lab_qc table.
# Limits come from the lab's own columns; nothing is hardcoded.
#
# Checks (a check applies when its data column is present on the row)
#   Recovery  percent_recovered vs rec_limit_low/high (inclusive); covers (surr) analytes
#   RPD       sample_rpd vs rpd_limit_high
#   Blank     qc_group "blank": ADEC 2026 rule (primary, drives qc_result): Fail at or above loq; a detection
#             below the loq (J) passes. QAPP rule (blank_qapp, shown beside it): Fail on any detection (flag
#             not U/ND; if the flag is missing, result above dl). The QAPP sets no blank limit (decided 2026-12-28).
# A check whose limit is missing is not evaluable. A row is Fail if any check fails,
# Pass if at least one check passes and none fail, otherwise Not evaluable (including
# rows with no applicable check). A missing limit never counts as a pass.
#
#
# LLQC (low-level quantitation check, a control sample spiked near the LOQ): SGS gives no
# acceptance limits, so qc_result stays Not evaluable and an LLQC never rejects results. A
# separate report-only column, llqc_screen, compares the recovery with a screening window:
#   1. limits on the row itself (EDD rec_limit_low/high): then Recovery already decides qc_result;
#   2. a lab-supplied row in reference/llqc_limits.csv (method, analyte);
#   3. otherwise the project screening window (config.yml qc: llqc_screen_low/high, 50 to 150 %).
# The 50 to 150 % default follows EPA practice for a fortified blank at or near the minimum
# reporting level in Method 200.8 drinking water work (EPA UCMR 4 laboratory approval document;
# Standard Methods 6020 QA/QC, low-level LFB; EPA Method 533). It is not a QAPP limit.
# Rows whose spike is below the LOQ are not assessed (a 0 % recovery there usually means the
# spike was not detected). See topics/qapp_revision_notes.md and lessons L2025-20.
#
# Arguments
#   llqc_screen  c(low, high) project screening window in percent; NA disables the screen
#   llqc_limits  read_llqc_limits() output (lab-supplied limits by method and analyte), or NULL
#   lab_qc  data frame with columns qc_group, result, resultflag,
#           percent_recovered, rec_limit_low, rec_limit_high, sample_rpd, rpd_limit_high, loq, dl
# Returns lab_qc with qc_check (checks applied, "None" if none), qc_result, and blank_qapp and
# blank_adec (NA on non-blank rows).
assess_lab_qc <- function(lab_qc, llqc_screen = c(NA_real_, NA_real_), llqc_limits = NULL) {
  need <- c("qc_group", "result", "resultflag", "percent_recovered",
            "rec_limit_low", "rec_limit_high", "sample_rpd", "rpd_limit_high", "loq", "dl")
  missing <- setdiff(need, names(lab_qc))
  if (length(missing) > 0) {
    stop("assess_lab_qc: lab_qc is missing column(s): ", paste(missing, collapse = ", "))
  }

  # One outcome per check: NA (check not applicable), "Pass", "Fail" or "Not evaluable"
  rec <- ifelse(is.na(lab_qc$percent_recovered), NA_character_,
         ifelse(is.na(lab_qc$rec_limit_low) | is.na(lab_qc$rec_limit_high), "Not evaluable",
         ifelse(lab_qc$percent_recovered < lab_qc$rec_limit_low |
                  lab_qc$percent_recovered > lab_qc$rec_limit_high, "Fail", "Pass")))

  rpd <- ifelse(is.na(lab_qc$sample_rpd), NA_character_,
         ifelse(is.na(lab_qc$rpd_limit_high), "Not evaluable",
         ifelse(lab_qc$sample_rpd > lab_qc$rpd_limit_high, "Fail", "Pass")))

  is_blank <- lab_qc$qc_group %in% "blank"
  nd <- lab_qc$resultflag %in% c("U", "ND")
  has_flag <- !is.na(lab_qc$resultflag)
  blk_qapp <- ifelse(!is_blank, NA_character_,
              ifelse(nd, "Pass",
              ifelse(is.na(lab_qc$result), "Not evaluable",
              ifelse(has_flag, "Fail",
              ifelse(is.na(lab_qc$dl), "Not evaluable",
              ifelse(lab_qc$result > lab_qc$dl, "Fail", "Pass"))))))

  blk_adec <- ifelse(!is_blank, NA_character_,
              ifelse(nd, "Pass",
              ifelse(is.na(lab_qc$result) | is.na(lab_qc$loq), "Not evaluable",
              ifelse(lab_qc$result >= lab_qc$loq, "Fail", "Pass"))))

  # Only the ADEC outcome enters qc_result; the QAPP-style outcome is for comparison
  blk <- blk_adec

  outcomes <- cbind(Recovery = rec, RPD = rpd, Blank = blk)
  applied <- apply(outcomes, 1, function(x) {
    a <- names(x)[!is.na(x)]
    if (length(a) == 0) "None" else paste(a, collapse = "+")
  })
  result <- apply(outcomes, 1, function(x) {
    x <- x[!is.na(x)]
    if (any(x == "Fail")) "Fail"
    else if (any(x == "Pass")) "Pass"
    else "Not evaluable"
  })

  # Report-only LLQC screen; never enters qc_result
  col <- function(nm) if (nm %in% names(lab_qc)) lab_qc[[nm]] else rep(NA, nrow(lab_qc))
  is_llqc <- col("sample_type") %in% "LLQC"
  lo <- rep(NA_real_, nrow(lab_qc)); hi <- lo; basis <- rep(NA_character_, nrow(lab_qc))
  if (is_llqc_any <- any(is_llqc)) {
    if (!anyNA(llqc_screen)) { lo[is_llqc] <- llqc_screen[1]; hi[is_llqc] <- llqc_screen[2]
                               basis[is_llqc] <- "project screen" }
    if (!is.null(llqc_limits) && nrow(llqc_limits)) {
      m <- match(paste(col("analytical_method"), col("analyte")),
                 paste(llqc_limits$analytical_method, llqc_limits$analyte))
      use <- is_llqc & !is.na(m)
      lo[use] <- llqc_limits$rec_low[m[use]]; hi[use] <- llqc_limits$rec_high[m[use]]
      basis[use] <- "lab-supplied limits"
    }
  }
  has_edd <- !is.na(lab_qc$rec_limit_low) & !is.na(lab_qc$rec_limit_high)
  spike <- suppressWarnings(as.numeric(col("amount_spiked")))
  screen <- rep(NA_character_, nrow(lab_qc))
  screen[is_llqc] <- "Not evaluable"
  ok <- is_llqc & !is.na(lo) & !is.na(hi) & !is.na(lab_qc$percent_recovered)
  screen[ok] <- ifelse(lab_qc$percent_recovered[ok] < lo[ok] | lab_qc$percent_recovered[ok] > hi[ok],
                       "Outside", "Within")
  screen[is_llqc & !is.na(spike) & !is.na(lab_qc$loq) & spike < lab_qc$loq] <- "Spike below LOQ (not assessed)"
  screen[is_llqc & has_edd] <- "EDD limits (see qc_result)"
  basis[is_llqc & has_edd] <- "EDD limits"
  lab_qc$llqc_screen <- screen
  lab_qc$llqc_screen_low <- ifelse(is_llqc & !has_edd, lo, NA_real_)
  lab_qc$llqc_screen_high <- ifelse(is_llqc & !has_edd, hi, NA_real_)
  lab_qc$llqc_screen_basis <- basis

  lab_qc$qc_check <- unname(applied)
  lab_qc$qc_result <- unname(result)
  lab_qc$blank_qapp <- blk_qapp
  lab_qc$blank_adec <- blk_adec
  lab_qc
}

# Lab-supplied LLQC limits (reference/llqc_limits.csv): columns analytical_method, analyte,
# rec_low, rec_high (percent). A missing or header-only file returns NULL.
read_llqc_limits <- function(path = here::here("reference/llqc_limits.csv")) {
  if (!file.exists(path)) return(NULL)
  d <- utils::read.csv(path, stringsAsFactors = FALSE)
  need <- c("analytical_method", "analyte", "rec_low", "rec_high")
  if (length(setdiff(need, names(d)))) stop("llqc_limits: missing column(s): ", paste(setdiff(need, names(d)), collapse = ", "))
  if (!nrow(d)) return(NULL)
  d
}
