# read_swwtp_coc.R
#
# Reads the Soldotna Wastewater Treatment Plant (SWWTP) chain of custody workbook, the
# spreadsheet where the hand-written collection and lab receipt times for the fecal
# coliform and TSS bottles are typed in, and gives those receipt date/times to the SWWTP
# ingest functions (Q17 hold times).
#
# Workbook layout (one sheet, repeated page blocks, the same every year):
#   header row   SAMPLE ID | SAMPLE COLLECTION DATE | SAMPLE COLLECTION TIME | LAB RECEIPT TIME |
#                ... | ANALYSIS | ...            (found by name, repeated on each page)
#   data rows    one per bottle: a site label such as "RM 22 - Soldotna Creek - DUP", Excel serial
#                date, Excel fraction-of-day times, and ANALYSIS "TSS" or "Fecal Coliform".
#                Sites not sampled have blank date/time cells and are dropped.
#   footer       "Received date:" followed by the receipt date. There is one receipt date per
#                delivery, not per row, so it is applied to the rows it covers (see below).
#
# read_swwtp_coc(path, sites_path)
#   Returns a tibble: coc_label, monitoring_location_id, sample_condition, analyte,
#   collect_date, collect_time, rec_date, rec_time. analyte uses the names the SWWTP ingest
#   functions emit ("Fecal Coliform", "Total suspended solids").
#   Receipt date: if the workbook has one distinct "Received date:", it applies to every row;
#   if several, each row takes the nearest footer below it, else the nearest above.
#
# apply_swwtp_coc(dat, coc, label)
#   Fills rec_date and rec_time in an ingest function's `dat` from the workbook, matched on
#   monitoring_location_id, duplicate status and analyte. Rows the workbook has no receipt
#   for keep their existing rec_date/rec_time (the config.yml values, or NA). Warns, naming
#   them, when a result has no workbook row, or the workbook has a received bottle that no
#   result matches. Stops on a repeated key.

if (!exists("resolve_rm_site", mode = "function")) {
  source(here::here("functions", "resolve_rm_site.R"), local = FALSE)
}

# Excel serial (days since 1899-12-30) or "YYYY-MM-DD" text to Date
coc_as_date <- function(x) {
  v <- suppressWarnings(as.numeric(x))
  out <- as.Date(v, origin = "1899-12-30")
  txt <- is.na(v) & !is.na(x)
  out[txt] <- suppressWarnings(as.Date(x[txt]))
  out
}

# Excel fraction of a day or "HH:MM" text to hms, rounded to the second
coc_as_time <- function(x) {
  v <- suppressWarnings(as.numeric(x))
  secs <- round((v %% 1) * 86400)
  txt <- is.na(v) & !is.na(x) & grepl("^\\d{1,2}:\\d{2}", x)
  if (any(txt)) {
    parts <- strsplit(x[txt], ":", fixed = TRUE)
    secs[txt] <- vapply(parts, function(p) as.numeric(p[1]) * 3600 + as.numeric(p[2]) * 60,
                        numeric(1))
  }
  hms::as_hms(secs)
}

read_swwtp_coc <- function(path, sites_path = here::here("reference/baseline_sites.csv")) {
  if (!file.exists(path)) stop("SWWTP chain of custody workbook not found: ", path, call. = FALSE)
  raw <- suppressMessages(readxl::read_excel(path, col_names = FALSE, col_types = "text",
                                             .name_repair = "minimal"))
  raw <- as.data.frame(raw, stringsAsFactors = FALSE)
  txt <- function(v) trimws(as.character(v))

  hdr <- which(toupper(txt(raw[[1]])) == "SAMPLE ID")
  if (!length(hdr)) {
    stop("No 'SAMPLE ID' header row in ", basename(path),
         "; this is not the SWWTP chain of custody format.", call. = FALSE)
  }
  head_row <- toupper(txt(unlist(raw[hdr[1], ], use.names = FALSE)))
  col_of <- function(label) {
    j <- which(head_row == label)[1]
    if (is.na(j)) {
      stop(basename(path), " has no '", label, "' column in its header row.", call. = FALSE)
    }
    j
  }
  j_date <- col_of("SAMPLE COLLECTION DATE")
  j_ctime <- col_of("SAMPLE COLLECTION TIME")
  j_rtime <- col_of("LAB RECEIPT TIME")
  j_anl <- col_of("ANALYSIS")

  analysis <- txt(raw[[j_anl]])
  is_row <- !is.na(raw[[1]]) & !toupper(txt(raw[[1]])) %in% "SAMPLE ID" & !is.na(raw[[j_anl]])
  rows <- which(is_row)
  analyte <- c(TSS = "Total suspended solids",
               `FECAL COLIFORM` = "Fecal Coliform")[toupper(analysis[rows])]
  unknown <- is.na(analyte)
  if (any(unknown)) {
    message("SWWTP chain of custody: skipped ", sum(unknown), " row(s) whose ANALYSIS is not ",
            "TSS or Fecal Coliform: ", paste(unique(analysis[rows][unknown]), collapse = "; "))
  }
  rows <- rows[!unknown]
  analyte <- unname(analyte[!unknown])

  coc <- data.frame(
    coc_label = txt(raw[[1]])[rows],
    analyte = analyte,
    collect_date = coc_as_date(raw[[j_date]][rows]),
    collect_time = coc_as_time(raw[[j_ctime]][rows]),
    rec_time = coc_as_time(raw[[j_rtime]][rows]),
    row = rows,
    stringsAsFactors = FALSE
  )

  # Sites not sampled have no date and no times
  blank <- is.na(coc$collect_time) & is.na(coc$rec_time)
  if (any(blank)) {
    message("SWWTP chain of custody: dropped ", sum(blank), " row(s) with no collection or receipt time ",
            "(not sampled): ", paste(unique(coc$coc_label[blank]), collapse = "; "))
  }
  coc <- coc[!blank, , drop = FALSE]

  # Receipt date from the "Received date:" footers: the value to the right of the label
  lab_pos <- which(grepl("^RECEIVED DATE", toupper(txt(unlist(raw, use.names = FALSE)))))
  foot <- data.frame(row = integer(), date = as.Date(character()))
  for (k in lab_pos) {
    r <- ((k - 1) %% nrow(raw)) + 1
    cc <- ((k - 1) %/% nrow(raw)) + 1
    vals <- if (cc < ncol(raw)) coc_as_date(unlist(raw[r, (cc + 1):ncol(raw)], use.names = FALSE)) else as.Date(character())
    vals <- vals[!is.na(vals)]
    if (length(vals)) foot <- rbind(foot, data.frame(row = r, date = vals[1]))
  }
  rec_date <- rep(as.Date(NA), nrow(coc))
  if (nrow(foot) > 0) {
    if (length(unique(foot$date)) == 1) {
      rec_date[] <- foot$date[1]
    } else {
      pick <- vapply(coc$row, function(r) {
        after <- foot$row[foot$row >= r]
        if (length(after)) min(after) else max(foot$row[foot$row < r])
      }, numeric(1))
      rec_date <- foot$date[match(pick, foot$row)]
    }
  }
  # A receipt time with no receipt date cannot be used
  coc$rec_date <- rec_date
  coc$rec_date[is.na(coc$rec_time)] <- as.Date(NA)

  sites <- resolve_rm_site(coc$coc_label, sites_path)
  coc$monitoring_location_id <- sites$monitoring_location_id
  coc$sample_condition <- sites$sample_condition
  if (anyNA(coc$monitoring_location_id)) {
    stop("SWWTP chain of custody labels that match no site: ",
         paste(coc$coc_label[is.na(coc$monitoring_location_id)], collapse = "; "), call. = FALSE)
  }
  dup_key <- paste(coc$monitoring_location_id, coc$sample_condition, coc$analyte)
  if (anyDuplicated(dup_key)) {
    stop("SWWTP chain of custody lists the same site, duplicate status and analysis more than ",
         "once: ", paste(unique(coc$coc_label[duplicated(dup_key) | duplicated(dup_key, fromLast = TRUE)]),
                        collapse = "; "), call. = FALSE)
  }

  tibble::as_tibble(coc[, c("coc_label", "monitoring_location_id", "sample_condition", "analyte",
                            "collect_date", "collect_time", "rec_date", "rec_time")])
}

apply_swwtp_coc <- function(dat, coc, label = "SWWTP") {
  key <- function(id, cond, analyte) paste(id, ifelse(cond %in% "Field Duplicate", "DUP", "ORIG"),
                                           analyte)
  ck <- key(coc$monitoring_location_id, coc$sample_condition, coc$analyte)
  dk <- key(dat$monitoring_location_id, dat$sample_condition, dat$analyte)
  if (anyDuplicated(ck)) stop(label, ": repeated site/analysis in the chain of custody", call. = FALSE)
  hit <- match(dk, ck)
  have <- !is.na(hit) & !is.na(coc$rec_time[hit]) & !is.na(coc$rec_date[hit])

  dat$rec_date[have] <- coc$rec_date[hit[have]]
  dat$rec_time[have] <- coc$rec_time[hit[have]]

  if (any(!have)) {
    warning(label, ": no receipt date/time in the chain of custody workbook for ", sum(!have),
            " result(s): ", paste(unique(dat$sample[!have]), collapse = "; "),
            ". Their receipt stays as set in config.yml (or NA).", call. = FALSE)
  }
  unmatched <- !is.na(coc$rec_time) & coc$analyte %in% unique(dat$analyte) & !ck %in% dk
  if (any(unmatched)) {
    warning(label, ": chain of custody bottle(s) received but with no lab result: ",
            paste(coc$coc_label[unmatched], collapse = "; "), call. = FALSE)
  }
  dat
}

# Path of the chain of custody workbook for a season from config.yml files$swwtp_coc, or NA
# when it is not set (the receipt then comes from the rec_date/rec_time fields of files$fc/tss).
swwtp_coc_path <- function(config, season, data_dir = here::here("data", config$year)) {
  p <- config$files$swwtp_coc[[season]]$path
  if (is.null(p) || length(p) != 1 || is.na(p) || trimws(p) == "") return(NA_character_)
  file.path(data_dir, p)
}
