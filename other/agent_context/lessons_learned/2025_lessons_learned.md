# 2025 Lessons Learned

## Year summary

| Field | Value |
|----|----|
| Project year | 2025 |
| Year repo | https://github.com/Kenai-Watershed-Forum/kenai-river-wqx-qaqc-2025 |
| Template commit this year started from | {short SHA} |
| Labs and delivery formats | SGS xlsx (spring, summer), SWWTP fecal coliform xls and TSS xls/xlsx, YSI workbook |
| CDX upload date(s) and outcome | {pending} |
| Completed by / date | {name, YYYY-MM-DD} |

## Entries

### L2025-01: How the year's inputs were placed (2025 shortcut vs. every other year)

| Field | Value |
|----|----|
| Date | 2026-12-15 |
| Stage | docs (README checklist steps 2 to 4) |
| Type | process |
| Scope | year-specific only (the shortcut); the manual procedure below applies to every other year |
| Severity | minor |
| Files affected | `config.yml`, `year_files/`, `data/2025/`, `output/` |

**What happened:** 2025 is the year whose data became the template's example (`example_2025/`), so this repo already contained the finished inputs. For 2025 only, the inputs were copied from `example_2025/` into place. Every other year's repo has no example to copy from; the user must bring their own files in by hand.

**Steps taken in 2025 (the shortcut; do not use for other years):**

1.  Deleted the template's stale example outputs: `output/cdx/`, `output/qaqc/`, `output/intermediate/`, `output/report/`, `output/report_docx/`.
2.  Copied `example_2025/config.yml` over the root `config.yml`; set `example_output: false` and `prelim_report: github_repo` to this repo's name (`kenai-river-wqx-qaqc-2025`).
3.  Copied `example_2025/year_files/` into `year_files/` (planned samples, sampled locations, unit-scale review, `2025_data_flag_decisions.csv`, fieldwork image).
4.  Copied `example_2025/data/2025/` into `data/2025/` (lab spreadsheets only; lab PDFs, chains of custody and `.mdb` files were not included).
5.  Rendered: `quarto render --to html`, then `quarto render --profile docx --to docx`. Both succeeded.

**Procedure for any other year (what the user does by hand):**

1.  Create the repo from the template and clone it.
2.  Delete the contents of the five `output/` folders listed above.
3.  Create `data/<year>/` and copy the lab files into it yourself: the spring and summer folders (SGS and SWWTP files) and the YSI workbook, keeping the paths you will enter in `config.yml`. Commit them; they are tracked.
4.  Fill in the root `config.yml` (year, sampling dates, every `files:` path and sheet name, TSS run dates and times, chain-of-custody receipt times, `github_repo`). The blank file's comments show each format.
5.  Fill in `year_files/` in place (`planned_samples.xlsx`, `sampled_locations.csv`, `unit_scale_reviewed.csv`, the flag decisions file copied from `_TEMPLATE_data_flag_decisions.csv`, fieldwork image).
6.  Do not copy anything from `example_2025/`; it is 2025 test data. Delete the folder if it is not wanted.
7.  Render HTML first, then docx, from the project root.

**Workaround used this year:** the copy-from-example shortcut above.

**Requested template change:** make README step 2 to 4 explicit that `data/<year>/` is created and filled by hand (and that the 2025 repo is the only one where the example doubles as the real data), or point to this entry.

**Evidence:** README "New-year checklist"; `example_2025/README.md`.

**Status in template:** open

### L2025-02: Receipt dates and times left blank

| Field          | Value                        |
|----------------|------------------------------|
| Date           | 2026-12-15                   |
| Stage          | ingest (fecal coliform, TSS) |
| Type           | process                      |
| Scope          | unsure                       |
| Severity       | minor                        |
| Files affected | `config.yml`                 |

**What happened:** `rec_date` and `rec_time` for fecal coliform and TSS are `~` in the example config, so receipt is NA. Q17 uses receipt only as a cross-check.

**Workaround used this year:** superseded by L2025-09: SWWTP receipt now comes per sample from the chain of custody workbook (`files$swwtp_coc`). Both seasons are now set.

**Requested template change:** decide

**Evidence:** `config.yml` `files:` comments.

**Status in template:** open

### L2025-03: "Part C" heading in qaqc.qmd had no Part A or B

| Field | Value |
|----|----|
| Date | 2026-12-15 |
| Stage | docs |
| Type | documentation |
| Scope | likely general |
| Severity | minor |
| Files affected | `chapters/qaqc.qmd`, `chapters/intro.qmd`, `functions/format_wqx.R`, `functions/check_cdx_fractions.R` |

**What happened:** `chapters/qaqc.qmd` had headings "Part C: QA/QC Checklist", "Part D: CDX Export" and "Part E: Close Out the Year", but the document has no Part A or Part B (ingestion and WQX formatting run inside the "Pipeline Run" section). The lettering started at C with no explanation. The letters were left over from the old per-year documents, where ingestion and formatting were Parts A and B. `intro.qmd` listed "Part A" to "Part D" pipeline steps, and code comments and one error message said "Part A".

**Workaround used this year:** removed the letters in this repo: the headings are now "QA/QC Checklist", "CDX Export" and "Close Out the Year"; the intro list items are "Ingestion", "WQX formatting", "QA/QC checklist" and "CDX export"; prose says "the QA/QC checklist" instead of "Part C"; comments and the `check_cdx_fractions.R` message say "ingestion" instead of "Part A". Archived documents, plans and `reference/dat_contract.md` (history of the old layout) were left as is.

**Requested template change:** apply the same de-lettering. Do not reintroduce Part letters unless the document is actually split into lettered parts.

**Evidence:** `git diff` of the files above.

**Status in template:** open

### L2025-04: Reusable Q1 reasons for methods that differ from the QAPP

| Field | Value |
|----|----|
| Date | 2026-12-15 |
| Stage | QA/QC question 1 |
| Type | QAPP interpretation |
| Scope | likely general |
| Severity | minor |
| Files affected | `chapters/qaqc.qmd` (Q1 MANUAL bullet), `output/qaqc/q01.1-methods-notes.csv` (hand-written in the year repo) |

**What happened:** Q1 flags methods that differ from the QAPP and asks for a written reason per row. In 2025 the reasons were written by hand into `output/qaqc/q01.1-methods-notes.csv`. That folder is cleared each year (README step 2), so the reasons would be lost. Below are the 2025 reasons, so that a future year with the same analyte, fraction, method and QAPP method can reuse them. Reuse a reason only after confirming the lab and method are still the same.

| Analyte (fraction) | Method used (lab) | QAPP method | Status | Reason |
|----|----|----|----|----|
| Benzene, Ethylbenzene, Toluene, P & M -Xylene, o-Xylene (Volatile) | SW8260D (SGS) | EPA 602 by GC/PID or EPA 624 | differs from QAPP | SW-846 8260D (GC/MS) is a functionally equivalent substitute for EPA 602 (GC/PID) and EPA 624/624.1 (GC/MS), providing mass-spectral confirmation and equal or lower detection limits. |
| Xylenes (total) (Volatile) | SW8260D (SGS) | EPA 602 by GC/PID | differs from QAPP | SW-846 8260D (GC/MS) is a functionally equivalent substitute for modified EPA 602 (GC/PID), reporting total xylenes as the calculated sum of P & M -Xylene and o-Xylene. |
| Calcium, Iron, Magnesium (Unfiltered) | 200.8, raw EP200.8 (SGS) | EPA 200.7 | differs from QAPP | EPA 200.8 (ICP-MS) is an approved 40 CFR Part 136 substitute for EPA 200.7 (ICP-OES), consolidating major cations/iron with the trace metals run while providing equal or lower detection limits and full equivalence for hardness calculations. |
| Copper, Zinc (Unfiltered) | 200.8, raw EP200.8 (SGS) | none (NA) | not in QAPP table | Same reason as the row above for 200.8, plus: total (unfiltered) Cu and Zn were measured in order to examine total vs dissolved fractions. (The second part is a 2025 purpose; confirm it still applies.) |
| Dissolved Oxygen (Total) | 360.1 (YSI ProQuatro) | SM 4500 O C-2000 (Micro Winkler) or ASTM D888-09 (A) (LDO probe) | differs from QAPP | EPA 360.1 (electrochemical membrane probe on YSI ProQuatro) is an approved 40 CFR Part 136 method equivalent in accuracy (±0.1 to ±0.2 mg/L) to QAPP-listed LDO optical probes (ASTM D888) and Winkler titration (SM 4500-O C), provided adequate sensor flow. |
| Water Temperature (Total) | 170.1 (YSI ProQuatro) | SM 2550 B-2000 | differs from QAPP | EPA 170.1 (YSI ProQuatro thermistor) and SM 2550 B-2000 are co-approved, technically identical 40 CFR Part 136 thermometric methods; the difference reflects EPA vs. Standard Methods code nomenclature, with equivalent accuracy (±0.2 °C) when verified against a NIST-traceable thermometer. |
| pH (Total) | 150.1 (YSI ProQuatro) | SM H+ B-2000 (Hydrolab pH probe) | differs from QAPP | EPA 150.1 (YSI ProQuatro glass combination electrode) and SM 4500-H+ B-2000 (Hydrolab probe) are co-approved, identical 40 CFR Part 136 electrometric methods; substituting an equivalent calibrated sonde achieves the same ±0.2 pH unit field accuracy and meets the 15-minute in-situ holding time. |

Rows that matched the QAPP in 2025 (dissolved As, Cd, Cr, Cu, Pb, Zn by 200.8; fecal coliform 9222D; specific conductance; nitrate/nitrite; total phosphorus; TSS; turbidity) needed no reason.

**Workaround used this year:** reasons typed by hand into `output/qaqc/q01.1-methods-notes.csv`; the Q1 bullet in `qaqc.qmd` points to that file. The file had corrupted "±" and "°" characters, repaired above.

**Requested template change:** decide. Options: (a) keep this table here as a copy-and-adapt source each year; (b) later, a tracked lookup that Q1 joins automatically. Not requested now.

**Evidence:** `output/qaqc/q01.1-methods-notes.csv`; Q1 in `chapters/qaqc.qmd`.

**Status in template:** open

### L2025-05: Field duplicate minimum (10%) cannot be met with 2 duplicate sites per event

| Field          | Value                                          |
|----------------|------------------------------------------------|
| Date           | 2026-12-15                                     |
| Stage          | QA/QC question 3 (also 2, 23)                  |
| Type           | QAPP interpretation                            |
| Scope          | likely general                                 |
| Severity       | minor                                          |
| Files affected | `chapters/qaqc.qmd` (Q3 and Q2 manual answers) |

**What happened:** QAPP B.5 asks for field duplicates on at least 10% of samples, but the plan is 2 duplicate sites per event. With 22 planned sites that is about 9%, so the Q3 frequency table reports `meets_minimum` FALSE in both events (2025 values). The Q3 manual answer states that all planned duplicates, field blanks and trip blanks were collected, that the shortfall is structural (2 of 22 sites), that RPD results are interpreted with this in mind, and that more than 2 duplicate sites should go into future QAPP revisions. The Q2 manual answer records two unreached sites in spring 2025 (unsafe mud at a park site; an unsafe creek crossing on the route to a river-mile site); those are year-specific.

**Workaround used this year:** written explanation in Q3; no data change.

**Requested template change:** none to code (the table is informational and never stops the run). Optionally, in the Q3 MANUAL prompt, mention that a structural shortfall can be explained by planned duplicates / sites. Recorded in `topics/qapp_revision_notes.md` (row "Planned QC samples (Q3, Q23)").

**Evidence:** Q3 and Q2 manual answers in `chapters/qaqc.qmd`; Q3 frequency table.

**Status in template:** open

### L2025-06: Linking to output files from report prose (`gh_link()`), and a draft title flag

| Field          | Value                                                                                   |
|----------------|-----------------------------------------------------------------------------------------|
| Stage          | Report text and website publishing                                                      |
| Type           | Template gap                                                                            |
| Scope          | general                                                                                 |
| Severity       | minor                                                                                   |
| Files affected | `functions/gh_link.R` (new), `chapters/qaqc.qmd`, `config.yml`, `chapters/prelim_report/set_metadata.R` |

**What happened:** A MANUAL answer named a file under `output/qaqc/` that readers should be able to open. A relative link does not work on the published site, because GitHub Pages serves only `output/report/` and the CSV is outside it. Listing each file under `resources:` in `_quarto.yml` would copy files into the site one by one. Because `output/` is tracked in git, a link to the file on GitHub works instead.

**Workaround used this year:** new helper `gh_link(path, label = NULL, raw = FALSE, branch = "main")` in `functions/gh_link.R`, sourced in `chapters/qaqc.qmd` after `show_table.R`. In prose, write inline R: `` `r gh_link("output/qaqc/q01.1-methods-notes.csv")` ``. It builds the URL from `prelim_report$github_org` and `github_repo` in `config.yml`, so it follows each year's repo. The file must be committed and pushed to `main`, or the link 404s.

Related in the same session: the draft report was published with a marked title. `config.yml` gained `draft: true`, and `set_metadata.R` appends ` [DRAFT IN PROGRESS]` to the book title (and so to the Word file name and download link) when it is set. Editing the title in `_quarto.yml` by hand does not work because `set_metadata.R` rewrites that line on every render. Set `draft: false` (or delete the line) for the final render. Publishing uses `quarto publish gh-pages --no-render` (hyphen, not a space).

**Requested template change:** add `functions/gh_link.R` and its `source()` line; add the `draft` field to `config.yml` (commented, default blank or FALSE) and the title suffix to `set_metadata.R`; optionally have `check_config()` validate `draft` as logical; mention `gh_link()` in the MANUAL prompt guidance.

**Evidence:** `functions/gh_link.R`; `chapters/qaqc.qmd` line sourcing it and the Q1 answer using it; `chapters/prelim_report/set_metadata.R`.

**Status in template:** open

### L2025-07: Field instrument verification not done before deployment (for the project manager)

| Field          | Value                                                                 |
|----------------|-----------------------------------------------------------------------|
| Stage          | Field procedures (QA/QC Q13)                                          |
| Type           | process                                                               |
| Scope          | general                                                               |
| Severity       | moderate                                                              |
| Files affected | none (no code or data change)                                         |

**What happened:** The Q13 answer states that instrument verifications were not performed in 2025 prior to field deployment, so no verification records exist. The QAPP (section B7 and the April 2024 addendum, which adds the YSI ProQuatro and Hach 2100P) calls for field instruments to be calibrated or verified within tolerance before use, and the addendum adds a portable field meter calibration records form (Appendix M).

**Workaround used this year:** none possible after the fact. Q13 reports that no verification was done and no records exist.

**Requested action for the project manager (future years):** before each field deployment (spring and summer), verify every field meter (each YSI ProQuatro and the Hach 2100P) against a known standard or reference, within the manufacturers' tolerances (YSI ProQuatro User Manual # 606962-01; Hach 2100P manual # 46500-88). Record each check on the Appendix M form (instrument ID, date, standard, result, within tolerance or not), keep the forms with the year's field sheets, and scan them so Q10 to Q14 can be answered from the records. Put verification on the pre-trip checklist, with a named person responsible. Record each meter's ID on the field data sheet so results can be matched to its verification record.

**Requested template change:** none to code. Optionally, add a pre-trip reminder in the README new-year checklist.

**Evidence:** Q13 manual answer in `chapters/qaqc.qmd`.

**Status in template:** open

### L2025-08: Edits to question and prompt wording in `qaqc.qmd` must be carried to the template

| Field          | Value                                                        |
|----------------|--------------------------------------------------------------|
| Stage          | Report text (QA/QC question prose and MANUAL prompts)        |
| Type           | Template gap                                                 |
| Scope          | general                                                      |
| Severity       | minor                                                        |
| Files affected | `chapters/qaqc.qmd` (Q16 so far; list others below as found) |

**What happened:** While answering the MANUAL prompts, the project lead rewrote the explanatory text around some questions, not only the answers. The template wording was incomplete or too narrow. Standing instruction from the project lead: every edit to question or prompt text (anything outside the year-specific MANUAL answer bullets) is an intended improvement and must be copied into the template repo when this lessons file is applied.

**Workaround used this year:** edited the text in place in the year repo. Nothing else was needed.

**Requested template change:** when applying this file, diff `chapters/qaqc.qmd` in the year repo against the template, and port every wording change to the prose and MANUAL prompts. Make each ported edit year-agnostic: use `{year}` in file names (for example `year_files/{year}_data_flag_decisions.csv`), use `r gh_link(...)` only for files that exist in every year, and leave out the 2025 values, sites and file names, which belong only in the answer bullets. Edits so far:

- **Q16 (in-situ rejection):** the intro now says an in-situ result may be Rejected in two ways: (1) in the automated pipeline, through a value outside the ingest limits (`ysi$ph_min`, `ysi$ph_max`, `ysi$do_max` in `config.yml`), or a manual flag decision recorded as Y in the year's flag decisions file; (2) by manually flagging implausible values in the source workbook, in which case the reading never enters the pipeline and is not in the export. The sentence after the table (Table 16.1) says it lists only results Rejected through a manual flag decision (which now includes a Y decision on an in-situ duplicate pair, see L2025-13), and is empty when none are. The template text should also mention that readings removed at ingest or blanked in the workbook are not in the table, and that the reason, if known, is in the workbook's notes column. The MANUAL prompt can ask the user to name the excluded readings and where their reasons are recorded.
- Add further questions here as they are edited.

**Evidence:** `git diff HEAD -- chapters/qaqc.qmd` in the year repo (Q16 block); `functions/finalize_qc_status.R`; `ysi:` block of `config.yml`.

**Status in template:** open

### L2025-09: SWWTP receipt times from the chain of custody workbook, and hold time to receipt

| Field          | Value                                                                                                  |
|----------------|--------------------------------------------------------------------------------------------------------|
| Stage          | ingest (fecal coliform, TSS), Q17                                                                      |
| Type           | Template gap                                                                                           |
| Scope          | general                                                                                                |
| Severity       | moderate                                                                                               |
| Files affected | `functions/read_swwtp_coc.R` (new), `functions/ingest_fc.R`, `functions/ingest_tss.R`, `functions/assess_holding_times.R`, `functions/check_config.R`, `config.yml`, `chapters/qaqc.qmd` (Q17), `README.md`, `reference/dat_contract.md`, `tests/test_assess_holding_times.R`, `tests/test_read_swwtp_coc.R` (new) |

**What happened:** Neither SWWTP lab file records when the bottles were received. The collection and lab receipt times are hand-written on the chain of custody and typed into a workbook (2025 spring: `data/2025/spring_2025_wqx_data/SWWTP/Spring_2025_SWWTP_COC_1.xlsx`; the handwritten original is the PDF beside it). The template only took one receipt date and time per season from `config.yml`, which was blank, so Q17 showed "Not recorded" for every SWWTP sample and reported no hold time to receipt. The project lead wants hold times calculated and reported for these samples from the workbook, and every future year will have an identically formatted workbook.

**Workaround used this year:** none needed; the code now reads the workbook.

**Changes made (to carry into the template):**

- `functions/read_swwtp_coc.R` (new). `read_swwtp_coc(path)` finds the repeated `SAMPLE ID` header rows and reads `SAMPLE COLLECTION DATE`, `SAMPLE COLLECTION TIME`, `LAB RECEIPT TIME` and `ANALYSIS` (TSS or Fecal Coliform) by name. Excel serial dates and fraction-of-day times are converted. Rows with no collection or receipt time (sites not sampled) are dropped. The receipt date comes from the `Received date:` footer: if the workbook has one distinct date it applies to every row, otherwise each row takes the nearest footer below it, else above. Site labels (including `- DUP`) go through `resolve_rm_site()`. A repeated site, duplicate status and analysis stops the run. `apply_swwtp_coc(dat, coc, label)` fills `rec_date` and `rec_time` per result, matched on site, duplicate status and analyte, and warns about results with no workbook row and received bottles with no result. `swwtp_coc_path(config, season)` returns the path or NA.
- `config.yml`: new `files: swwtp_coc: {spring: {path}, summer: {path}}` (relative to `data/<year>/`; `~` when there is no workbook, which keeps the old single `rec_date`/`rec_time` behavior and its warning). The comment block above `fc:` explains both routes. `check_config()` stops when a set path does not exist.
- `ingest_fc.R` and `ingest_tss.R`: source `read_swwtp_coc.R`, skip the blank-receipt warning when a workbook is set, and call `apply_swwtp_coc()` after `dat` is built.
- `assess_holding_times.R`: two new output columns, `receipt_elapsed_hours` (collection to receipt, exact when both times are present) and `receipt_hold_status` (Within limit at receipt, Exceeded at receipt, Not evaluable, Not recorded, Not applicable). The analysis-based hold time is unchanged. A row whose analysis-based status is Not evaluable (analysis date or time missing) becomes Fail when receipt already exceeds the limit and the receipt is in order, because receipt precedes analysis. A receipt that is out of order never rejects.
- `qaqc.qmd` Q17: intro sentence replaced (receipt no longer "cross-check only"; the hold time to receipt is reported); `q17-holdtimes` gains `max_hours_to_receipt` and `exceeded_at_receipt`; `q17-exceptions` also lists receipts past the limit; `q17-receipt` splits by `receipt_hold_status`; the paragraph below it now describes the workbook and the config fallback; new `q17-swwtp` (every SWWTP sample: collection, receipt, hours to receipt, hours to analysis, limit, both statuses) and `q17-coc-times` (SWWTP samples whose collection time differs between the lab file and the workbook). `read_swwtp_coc` was added to `fn_files` in the pipeline chunk. Tables are kept to 10 columns for the Word report.
- `README.md` step 3 and `reference/dat_contract.md` (`rec_date`) mention the workbook.
- Tests: `tests/test_assess_holding_times.R` (four new cases) and `tests/test_read_swwtp_coc.R` (invented fixture workbook).

**Requested template change:** port all of the above. Make the Q17 prose year-agnostic (no 2025 values). Add the commented `swwtp_coc` block to the blank template `config.yml` and to `example_2025/config.yml` (point the spring entry at a small invented or example chain of custody workbook, or leave `~`), and add a copy of the workbook as an example input if the example is to exercise the new path.

**Observations for this year (not template changes):** the spring workbook gives receipt for 44 SWWTP results (22 fecal coliform, 22 TSS), all within their hold time limits at receipt. The summer workbook (`data/2025/summer_2025_wqx_data/SWWTP/Summer_2025_SWWTP_COC_1.xlsx`) was added afterward and is set in `config.yml`: all 92 SWWTP results (both seasons) have a receipt and are within their limits at receipt, with no exceptions. The `q17-coc-times` table shows 5 spring results whose collection time differs by 5 to 10 minutes between the lab file and the workbook (none in summer); the hold times use the lab file time.

**Evidence:** `functions/read_swwtp_coc.R`; the Q17 tables in `chapters/qaqc.qmd`; both test files.

**Status in template:** open

### L2025-10: Q18 table of the dissolved/total pairs (new Table 18.1)

| Field          | Value                                                       |
|----------------|-------------------------------------------------------------|
| Stage          | Q18 report                                                  |
| Type           | Template improvement                                        |
| Scope          | general                                                     |
| Severity       | minor                                                       |
| Files affected | `chapters/qaqc.qmd` (Q18 only)                              |

**What happened:** Q18 showed only the summary, the exceptions and the decisions. The project lead wanted a table of the paired dissolved and total results, on one row per pair, so a reader sees the values behind each comparison. It shows final results (after ingest corrections such as site label resolution), not raw lab values. The new table is Table 18.1; tables are numbered per question in document order, so the three existing Q18 tables become 18.2 to 18.4 with no other edit.

**Workaround used this year:** none; code change only.

**Changes made (to carry into the template):**

- `chapters/qaqc.qmd` Q18: after the paragraph ending "...until each excedance has a decision recorded.", add this intro (year-agnostic) and a chunk placed before `q18-summary`:

  > Table 18.1 lists every dissolved/total pair on one row, using the final results from the export data (after ingest corrections such as site label resolution, and converted to ug/L). The PQL columns give the practical quantification limit reported with each result (the Practical Quantitation Limit, in ug/L), which explains a blank result: the value was not detected or was below it. The last column is Y when the dissolved result is no larger than the total result, N when it is larger, and "Not comparable" when either result is a non-detect, below the quantification limit or missing. Collection times are shown for both samples because each has its own.

````
```{r q18-raw}
# Collection time and quantification limit per result; pairs link to export_dat through dat_row
to_ugl <- c(`ug/L` = 1, `mg/L` = 1000, `ng/L` = 0.001)

q18_results <- export_dat |>
  filter(dat_row %in% c(dt_pairs$dissolved_dat_row, dt_pairs$total_dat_row))
if (!all(q18_results$result_detection_limit_unit_1 %in% c(names(to_ugl), NA))) {
  stop("Q18: unrecognized quantification limit unit", call. = FALSE)
}
q18_results <- q18_results |>
  mutate(pql_ugl = ifelse(result_detection_limit_type_1 %in% "Practical Quantitation Limit",
                          as.numeric(result_detection_limit_value_1) *
                            to_ugl[result_detection_limit_unit_1],
                          NA_real_)) |>
  select(dat_row, activity_start_time, pql_ugl)

dt_pairs |>
  left_join(q18_results, by = c("dissolved_dat_row" = "dat_row")) |>
  rename(dissolved_time = activity_start_time, dissolved_pql = pql_ugl) |>
  left_join(q18_results, by = c("total_dat_row" = "dat_row")) |>
  rename(total_time = activity_start_time, total_pql = pql_ugl) |>
  mutate(dissolved_less_than_total = case_when(
    dt_status == "Not comparable" ~ "Not comparable",
    dt_status == "OK" ~ "Y",
    .default = "N"
  )) |>
  arrange(monitoring_location_id, activity_start_date, characteristic_name) |>
  select(activity_start_date, dissolved_time, total_time, monitoring_location_id,
         characteristic_name, dissolved_ugL = dissolved_result, total_ugL = total_result,
         dissolved_pql_ugL = dissolved_pql, total_pql_ugL = total_pql,
         dissolved_less_than_total)
```
````

- Design: one row per pair (all pairs, including "Not comparable"), 10 columns (the Word table limit, also the reason the unit and short site name are not columns: the unit is in the headers and the ID is the key used by the decisions file). Values come from `dt_pairs` (the final export results in ug/L, the values actually compared), not from the lab files. Both collection times are shown because dissolved and total are separate samples. The PQL columns come from `result_detection_limit_*_1` in `export_dat` when its type is Practical Quantitation Limit (Method Detection Level is in `_2` and is not shown), converted to ug/L; they explain why a pair is "Not comparable" (a blank or below-limit result). The two limits can differ per sample, so there is one column each. An unrecognized limit unit stops the render.
- Y means dissolved <= total, matching the `OK` status in `assess_dissolved_total()` (an exactly equal pair is Y). N covers both "within tolerance" and "exceeds tolerance" pairs; Q18 tables 18.2 to 18.4 separate those.
- No function change: `assess_dissolved_total()` already returns `dissolved_dat_row` and `total_dat_row`, which index `export_dat$dat_row`.
- The chunk label `q18-raw` is the first Q18 chunk with a table, so `show_table.R` numbers it 18.1 and saves `output/qaqc/tables/q18.1-raw.csv`; later Q18 CSVs are renamed (delete the stale `q18.1-summary.csv` before re-rendering).
- Check any text that cites a Q18 table by number after the port (none found in this repo).

**Requested template change:** add the intro and chunk, render, and confirm tables number 18.1 to 18.4, 18.1 has one row per pair, and no PQL value is blank. Docx caveat: `show_table.R` replaces tables over 40 rows with a note pointing to the HTML report and CSV, so Table 18.1 (one row per pair) will be replaced in the Word report when a year has more than 40 pairs.

**Evidence:** `chapters/qaqc.qmd` Q18; example result: 48 pairs (1 Y, 47 Not comparable in the 2025 example).

**Status in template:** open

### L2025-11: Q19 decision evidence, rejection counts and earlier-results context

| Field          | Value                                                                  |
|----------------|------------------------------------------------------------------------|
| Stage          | Q19 report and `functions/`                                            |
| Type           | Template improvement and decision technique                            |
| Scope          | general                                                                |
| Severity       | moderate                                                               |
| Files affected | `functions/assess_rpd_context.R` (new), `tests/test_assess_rpd_context.R` (new), `chapters/qaqc.qmd` (Q19 and the `fn_files` list) |

**What happened:** Answering Q19 for 2025 showed three gaps in the template. (1) A failing duplicate pair with one result below the LOQ stops the pipeline until a Y or N row is added, but the report gave the reviewer nothing to base the decision on. The decision was made from field blank results and the laboratory QC of the pair's batch, looked up by hand. (2) Pairs that fail under the QAPP v3 rule with both results at or above the LOQ are rejected automatically with no gate, so the MANUAL answer can miss them entirely: the first 2025 draft named only the pair waiting on a decision and overlooked four automatic failures. The by-analyte table did not say how many results each characteristic lost. (3) Whether a failure is typical for the project (a limit that is rarely met) or unusual is answered by the project's earlier results on the Water Quality Portal (WQP), which the report did not use.

**Workaround used this year:** the evidence was gathered in the R console and typed into the MANUAL answer and the `notes` column of the decisions file.

**Technique to carry to the template** (all year-agnostic; function and chunk names are the ones in this repo):

- `rpd_decision_context()` (chunk `q19-decision-context`): one row per pair with `needs_decision`, giving the field and trip blanks for the same characteristic, fraction and date (count, detections, largest detected value) and the number of laboratory QC records, failures and not-evaluable records in the pair's analytical or prep batch. The batch is found from `res$sample_batches` through the pair's laboratory sample IDs, then `lab_qc` rows with the same analyte. Clean blanks and lab QC only rule out contamination and lab problems; they do not confirm either result, and the text says so.
- `rpd_failure_rejections()` (a new `rejected_by_rpd_rule` column in the by-analyte table): results Rejected by the automatic rule, counted from `qc_fail_reason`. Manual Y rows are not counted there; the new `q19-decisions` chunk lists each pending pair with its Y or N and notes, like the Q18 decisions table.
- `summarise_rpd_history()` and `summarise_history_range()` (chunks `q19-history-rpd`, `q19-history-range`), fed by `read_wqp_history()`: for each characteristic with a failed pair, the RPD of the project's earlier duplicate pairs and the share that would have met this year's limit, and this year's primary results against the earlier 5th to 95th percentile by season (spring is January to June). The current year is excluded; non-detects are left out; a blank WQP sample fraction matches any fraction; the table is empty, not an error, when no history is available. The cache is `data/wqx_downloads/results/results.csv` (ignored by git); the first render downloads it with `dataRetrieval` if the package and network are available.
- The MANUAL prompt now asks for the evidence and the reason behind each Y or N, and for a statement on whether earlier results suggest the limit is unusually strict (a candidate for the next QAPP revision; add a row to `topics/qapp_revision_notes.md`).
- Tests: `tests/test_assess_rpd_context.R` (7 tests on invented 2030 values). No change to `assess_rpd()`, `finalize_qc_status()` or the export.

**Decision rationale recorded in the 2025 answer (year-specific, stays in the log):** the single detect-versus-non-detect pair (dissolved lead) was Rejected with Y: blanks and lab QC were clean, so contamination was not shown, but a lone detection could not be verified and no total measurement existed. All four total suspended solids pairs failed the 5% limit; earlier project duplicates met 5% for 14% of 29 pairs (median RPD 13.5%), and the 2025 results were within the earlier range, so the 5% limit is flagged for the next QAPP revision. The failing results stay Rejected under the QAPP as written.

**Related restructure (earlier in the Q19 work):** the Q19 rules table was restructured to show QAPP v3 (primary) and ADEC 2026 side by side; see also L2025-12 (TSS no-reject) and L2025-13 (in-situ pairs).

**Requested template change:** copy the function file and tests, add `assess_rpd_context` to `fn_files`, port the Q19 prose and chunks, render, and confirm the Q19 tables renumber (the new tables are 19.2 onward in document order, so check any text that cites a Q19 table by number; none found). Open point: the history download happens during a render when no cache exists; decide whether the template should gate it behind a config setting.

**Evidence:** `functions/assess_rpd_context.R`, `chapters/qaqc.qmd` Q19; 2025 example result: dissolved lead pair with 2 field blanks (no detections) and 19 lab QC records (0 failures, 3 not evaluable); TSS history from WQP (29 earlier pairs).

**Status in template:** open

## Reference data and config changes

| File | Change | Why |
|----|----|----|
| `config.yml` | `example_output: false`, `github_repo: "kenai-river-wqx-qaqc-2025"` | Real year, not a demonstration |
| `config.yml` | `draft: true` (new field) | Marks the unfinished draft in the book title; set to false for the final render |
| `config.yml` | `files: swwtp_coc` (new; spring and summer set) | Per-sample SWWTP receipt times from the chain of custody workbook (L2025-09) |
| `reference/sgs_dissolved_metals_limits.csv` | New: SGS standard and low-level 200.8 dissolved metals scan limits (L2025-20) | Reference for Q8, Q20 and the proposed scan check |

## Open questions for the QAPP or for agencies

- Field duplicates: is the intent 10% of samples, or 2 duplicate sites per event? With about 22 sites both cannot hold. Who could answer: the QAPP approver (EPA) and the project lead.

## L2025-12: TSS field duplicate fails report but do not reject (Q19)

**Decision (2026-12-23):** the QAPP v3 5% RPD limit for suspended solids is the Standard Methods 2540 D laboratory-duplicate criterion. Earlier project TSS duplicates on the WQP were Accepted or Final although few met 5%, so rejecting 2025 pairs would apply a stricter standard than earlier years. TSS pairs are still assessed and show Fail; they do not reject.

**Technique to carry to the template:** `rpd_rejects()` in `functions/assess_rpd.R` adds a `rejects` column to `assess_rpd()` output (FALSE for suspended solids); `finalize_qc_status()` rejects only fails with `rejects` TRUE (a missing column means TRUE). Q19 prose: the "Two project decisions" list and the rules-table restructure; citations `apha2540d`, `prep2024`, `epane2013` in `references.bib` (verify the edition and the PREP and EPA Region 1 details before the final render). Tests added to `tests/test_assess_rpd.R` and `tests/test_finalize_qc_status.R`. Year-specific answer text stays in the year repo. Q20 blank-fail rejections still apply to TSS results; the Q19 TSS bullet says so. The in-situ replicate rule is in L2025-13.

**Status in template:** open

## L2025-13: Q19 in-situ duplicate pairs: screening comparison with manual decisions

**Diagnosis (2026-12-23):** all 20 in-situ pairs (pH, temperature, specific conductance, dissolved oxygen, turbidity; 4 each) were "Not evaluable" because in-situ results have no LOQ (`Result Detection Limit Value 1` is NA) and `assess_rpd()` had no in-situ branch. Each original and duplicate result is the mean of the readings at that visit (activity comment "Mean of 2 replicate(s)"). Instruments: YSI ProQuatro (pH, temperature, conductance, DO) and Hach 2100P (turbidity).

**QAPP findings:** QAPP v3 and addendum Table 2 give sensitivity, precision and accuracy per instrument; the "precision" values (for example pH 0.01) are resolution-like, not duplicate limits, and the QAPP sets no pass or fail rule for in-situ field replicates (B.5 asks only for a comparability summary). ADEC guidance allows precision as an RPD or an absolute error.

**Decision (2026-12-26):** in-situ pairs are a separate screening comparison, not RPD. |original - duplicate| is compared with the manufacturer accuracy at the original's reading (YSI ProQuatro specification sheet XA00088-03: pH 0.1, temperature 0.3 C, DO 2% or 0.2 mg/L greater of, conductance 0.5% or 1 uS/cm greater of for 1- and 4-m cables; Hach 2100P manual page 9: 2% of reading plus stray light, 0.04 NTU used). Status "Within limit" or "Exceeds limit"; an exceedance needs a Y or N row in the flag decisions file and the pipeline stops until it exists; only Y rejects (both results, through the existing manual-flag path). The manufacturer figures were chosen over the QAPP addendum accuracy column because both are instrument precision figures. In-situ pairs leave the RPD tables (the lab "not evaluable" count no longer includes them). The within-visit reading spread is report only and never gates.

**Technique to carry to the template:**

- `reference/in_situ_tolerances.csv` (characteristic_name, analyte, unit, absolute, percent, combine = greater_of or sum, instrument, source_key, note); it also defines which characteristics are in-situ.
- `functions/assess_in_situ_replicates.R` (new): `read_in_situ_tolerances()`, `in_situ_limit()`, `assess_in_situ_replicates()`, `check_in_situ_decisions()`, `add_reading_ranges()`, `summarise_in_situ_readings()`. Tests: `tests/test_assess_in_situ_replicates.R` (invented 2030 values).
- `functions/assess_rpd.R`: new `exclude_characteristics` argument and a shared `decision_recorded()` helper (the Y/N matching formerly inline in `check_rpd_decisions()`).
- `functions/ingest_ysi.R` returns a new `replicates` element (per visit and parameter: n_readings, mean_value, min, max, reading_range) and `combine_dat()` passes it on as `ysi_replicates`; test added in `tests/test_ingest_ysi.R`. `dat` is unchanged.
- `functions/apply_qaqc_flags.R` creates `in_situ_tolerances` and `in_situ_pairs`, passes the exclusion to `assess_rpd()` and calls `check_in_situ_decisions()`.
- `chapters/qaqc.qmd` Q16: the in-situ duplicate section after the Table 16.1 paragraph (chunks `q16-in-situ-limits`, `q16-in-situ-pairs`, `q16-in-situ-decisions`, `q16-provisional`, `q16-in-situ-readings`; moved from Q19 on 2026-12-26 because the QAPP sets no RPD rule for in-situ results and the decisions are in-situ rejection reasons, see the restructure note below). Q19 keeps one sentence pointing to Q16 and its Outcome counts cover laboratory pairs only. Q16 reads the decisions file itself (`q16_decisions`) because it runs before Q19. `references.bib` gains `ysiproquatro` and `hach2100p`.
- `finalize_qc_status()` needed no change.
- Provisional decisions (a render workaround, 2026-12-26): the new gate stops the pipeline, and so the render, until every exceedance has a Y or N row, which blocked reviewing the new tables. Workaround: placeholder rows with flag `N` and a note starting `PROVISIONAL` in the decisions file. Two safeguards: `apply_qaqc_flags.R` warns about any row whose note starts with `PROVISIONAL` (hidden in the book because the pipeline chunk has `warning=FALSE`), and the chunk `q19-provisional` in Q19 (`output: asis`) prints a warning callout in the book while any remain. The callout uses `basename(cfg$flag_decisions_path)`. Decide for the template whether to keep this convention or add a config switch (for example `qc: allow_undecided`) that turns the stop into a warning; a switch weakens the gate for every year.
- Small edits made the same day, also to port: a bullet at the end of the Q19 TSS list saying Q20 blank-fail rejections still apply to TSS results; the Q16 sentence about Table 16.1 now names manual Y decisions on in-situ pairs instead of a failed RPD; one sentence in the Q19 intro saying the RPD rules cover laboratory results and in-situ pairs are assessed in Q16; the Q16 MANUAL prompt asks for the reason for each in-situ Y or N and a comment on the within-visit spread.

**Template port checklist for L2025-13 (files, in order):**

1. Copy new files: `reference/in_situ_tolerances.csv`, `functions/assess_in_situ_replicates.R`, `tests/test_assess_in_situ_replicates.R`.
2. Merge edits: `functions/assess_rpd.R` (`exclude_characteristics`, `decision_recorded()`, `check_rpd_decisions()` now calls it), `functions/ingest_ysi.R` (`replicates`), `functions/combine_dat.R` (`ysi_replicates`), `functions/apply_qaqc_flags.R` (source, tolerances, `in_situ_pairs`, `check_in_situ_decisions()`, PROVISIONAL warning), `tests/test_ingest_ysi.R` (replicates test), `references.bib` (`ysiproquatro`, `hach2100p`).
3. Port the Q16 and Q19 text from `chapters/qaqc.qmd` (Q16 chunks `q16-in-situ-limits`, `q16-in-situ-pairs`, `q16-in-situ-decisions`, `q16-provisional`, `q16-in-situ-readings`; the Q19 changes are in L2025-14). Keep the prose year-agnostic: the Outcome bullet and the MANUAL answers hold 2025 numbers and stay in the year repo. In the template, the example year's decisions file needs a Y or N row for any exceeding pair, or the example run will stop.
4. Add the row from `topics/qapp_revision_notes.md` (Q19 in-situ duplicates) to the template's copy.
5. Do not port `year_files/2025_data_flag_decisions.csv` rows; they are 2025 decisions (the 10 PROVISIONAL rows are placeholders).
6. After porting, run `testthat::test_dir("tests")` (the blank-config test in `test_check_config.R` fails only in a year repo with a filled config) and render the example with `render_example()`.
7. Verify the bibliography entries (YSI sheet: January 2026 from footer code 0126, document XA00088-03; Hach manual: DOC022.52.00641, edition 10, June 2004). The earlier "empty References chapter" problem is explained and fixed in L2025-16.

**Evidence (2025 example results):** 10 of the 20 pairs exceed the manufacturer limits (DO 3, pH 3, turbidity 3, conductance 1) and need decisions. The reading spread within a visit often exceeds the same accuracy limits (for example DO 21 of 41 visits), so the limits are tight relative to ordinary variation between readings; the report states the comparison and leaves judgment to the reviewer.

**Open:** the exceedance decisions for 2025 (10 PROVISIONAL `N` rows in `year_files/2025_data_flag_decisions.csv` to be replaced with reviewed decisions), the in-situ finding in the Q16 MANUAL answer (a bracketed placeholder bullet remains), and the docx check of the new Q16 and Q19 tables. Verify the YSI and Hach bibliography details (YSI sheet dated January 2026 from its footer code 0126; Hach edition 10 from the cover).

**Status in template:** open

## L2025-14: Q19 restructured into three parts; in-situ content moved to Q16

**What happened (2026-12-26):** Q19 had grown past its wording ("Are the duplicate sample(s) RPD within range described in QAPP?"). Its in-situ section answered a different question (the QAPP has no RPD rule for in-situ results) and duplicated the topic of Q16, and its decision evidence overlaps Q42 (blanks) and Q20 (laboratory QC).

**Decisions:**

- The in-situ duplicate assessment (limits, pairs, decisions, PROVISIONAL callout, within-visit reading spread) moved from Q19 to Q16, because the Y or N decisions are in-situ rejection reasons. Chunks were renamed `q19-in-situ-*` to `q16-in-situ-*` and `q19-provisional` to `q16-provisional`, so the table files renumber (`output/qaqc/tables/q16.*`; delete the stale `q19.8` to `q19.11` in-situ CSVs after a render). The code and `functions/` are unchanged.
- Q19 now covers laboratory pairs only and says so in a roadmap paragraph: "a long question, in three parts". The parts are bold run-in labels, not headings, so the question numbering and table of contents are unchanged: Part 1 of 3 (rules and automatic results), Part 2 of 3 (pairs that need a decision, with pointers to Q42 and Q20 for the full blank and laboratory QC assessments), Part 3 of 3 (annual context from earlier Water Quality Portal results, kept in full because it helps judge whether values are realistic). The MANUAL prompt follows the three parts. The project convention of no Part letters in QA/QC headings is unchanged; the parts here are numbered labels inside one question.
- The Q16 intro no longer lists a failed field duplicate RPD as an in-situ rejection reason.

**Template port:** apply together with L2025-13 (step 3 above). Place the in-situ section in Q16 after the Table 16.1 paragraph, define `q16_decisions` in the `q16-in-situ-decisions` chunk, add the Q19 roadmap and the three part labels, add the Q42 sentence to the Part 2 bullet, and change the Q19 intro sentence to point to Q16.

**Open:** revisit the manually written Q16 and Q19 MANUAL text for accuracy (the Q19 Outcome still repeats the TSS rationale given in the intro).

## L2025-15: Q16 intro made year-agnostic

**What happened (2026-12-26):** the Q16 text above the MANUAL line carried year-specific content inherited from the template's example text: a hard-coded `year_files/2025_data_flag_decisions.csv` (twice), an inline link to the 2025 YSI workbook, and the sentence "No in-situ result was Rejected by the automated pipeline in 2025". Rule: above the MANUAL line a question holds static text and generated tables only; year findings go in the MANUAL answer.

**Change to port to the template:** use `year_files/{year}_data_flag_decisions.csv` in both places; describe option 2 as "the source YSI workbook in `data/{year}/`" without a link; replace the 2025 sentence with static text saying readings removed in the workbook never enter the pipeline and are not in the export or the tables, that the reason is in the workbook's Notes column if recorded, and that the tables cover option 1 only. In the year repo the 2025 sentence moved into the Q16 MANUAL answer as a bullet, marked to confirm after the in-situ duplicate decisions are recorded.

**Audit (same day):** every question's text above its MANUAL line was searched for years, site IDs, "in 2025", counts and findings-style wording; Q16 was the only question with year-specific prose. The remaining hits are generic ("this year"), Q references, threshold values and tool names (for example ADEC 2026, the name of a guidance document).

## L2025-16: Empty References chapter in the HTML book (cause and fix)

**Symptom:** in the HTML book the References chapter was empty and hidden, the QA/QC chapter's citation list was hidden, and the full bibliography printed visibly at the end of the Preliminary report chapter.

**Cause (found 2026-12-26 by rendering variants):** `chapters/prelim_report/prelim_report.qmd` had a `::: {#refs}` div inside a `.content-visible when-format="docx"` block. The div still exists in the HTML build (hidden), and Quarto uses the first `#refs` it finds in the book as the single location of the book-wide bibliography, so the References chapter's own `#refs` was ignored. Quarto 1.6.40 does not support per-chapter reference lists in an HTML book: one combined list goes in one `#refs`, and the others are hidden.

**Fix (keeps one combined list in the References chapter):** in `prelim_report.qmd` keep only the docx-only heading (`## References {.unnumbered}` inside the `content-visible when-format="docx"` block) and remove the `#refs` div. Pandoc then appends the bibliography after that heading at the end of the Word file. `chapters/references.qmd` (heading plus `::: {#refs}`) stays in `_quarto-html.yml`. Verified: HTML References chapter lists all 8 sources; the docx lists the prelim chapter's 3 sources under its References heading. Cited sources are not repeated in each chapter; the HTML list is one combined list.

**Template port:** apply the same two-line change to the template's `prelim_report.qmd` and confirm both renders (HTML first, then `--profile docx --to docx`).

## L2025-17: Q16 streamlined for an agency reviewer (three routes, merged pairs table)

**Change (2026-12-27, `chapters/qaqc.qmd`, no code in `functions/` changed):** Q16 now opens with the three ways an in-situ reading is excluded: (1) removed at ingest by the `config.yml` plausibility limits (new generated table `q16-ingest-removed` from `res$ysi_excluded`; these are dropped before averaging and are not Rejected in the export), (2) blanked by hand in the source workbook (no trace in the pipeline; listed in the MANUAL answer as a table, taken from the workbook's General Notes column), (3) Rejected by a Y decision. The earlier text said ingest limits "Reject"; they remove.

The decisions table was merged into the pairs table (`q16-in-situ-pairs` now carries `decision` and `notes`; `q16-in-situ-decisions` is gone). The limits table moved after the pairs (`q16-in-situ-limits`), the spread table is labeled "Context" and stays report only, and the PROVISIONAL callout sits directly under the pairs table. Stale CSVs `q16.2-in-situ-limits.csv` and `q16.4-in-situ-decisions.csv` were deleted.

**Open for the template:** route 2 cannot be generated today. A possible helper would list workbook rows with a blank Value and a non-blank General Notes entry, but a blank value with a note can also mean "not sampled", so it needs a rule before it is automated.

**Template port:** copy the Q16 section, then confirm HTML then docx renders.

**Addendum (2026-12-27, second simplification):** Q16 was cut again. The report body now has two tables: `q16-exclusions` (one log of routes 1 and 3, with generated counts in the sentence above it) and `q16-pairs` (only pairs over the limit, with decision and notes). The summary-by-parameter table, the limits table and the spread table were removed from the body; the full pair table and the reading-spread table are written to `output/qaqc/tables/q16-in-situ-pairs-all.csv` and `q16-in-situ-readings.csv` by `show_table()` in a hidden chunk (`q16-pairs-data`). Route 2 stays a manual table in the MANUAL answer. Limits are described in one sentence plus `reference/in_situ_tolerances.csv`. Stale numbered q16 CSVs were deleted before the re-render.

## L2025-18: Q16 pairs table shows the project's earlier range (WQP)

**Change (2026-12-27):** new helper `add_history_range()` in `functions/assess_rpd_context.R` adds `earlier_p05`, `earlier_p95` and `outside_history` to the in-situ pair tables (`q16-pairs` in the body and `q16-in-situ-pairs-all.csv`). It uses the same WQP cache as Q19 (`data/wqx_downloads/results/results.csv`, via `read_wqp_history()`, which downloads and appends any missing characteristic). Range = 5th to 95th percentile of earlier primary results for the characteristic, unit and season (spring January to June, summer July to December), current year excluded. Context only. The `limit` column was dropped from the body table (it is in the full CSV).

**Limits seen in the 2025 run:** the WQP cache had no Dissolved oxygen (DO) results for the organization, so DO pairs have blank range cells; some earlier conductance records are in mS/cm and are excluded by the unit match; cached years are 2000 to 2013 and 2021.

**Template port:** copy the helper and the `q16-pairs-data` history lines; add a test for `add_history_range()` (invented values: range, outside flag, no-history row, unit mismatch).

**Addendum to L2025-18 (2026-12-27): no historic dissolved oxygen records on WQP.** A direct query of the Water Quality Portal for organization `KENAI_WQX` returned 0 records for "Dissolved oxygen (DO)" and 0 for "Dissolved oxygen saturation" and "Oxygen". The same organization has pH, water temperature, specific conductance and turbidity (cached years 2000 to 2013 and 2021). This is unexpected for a project that measures DO each season, so it is an open question, not a finding. To investigate: (1) whether earlier years measured DO at all and where those results are kept (field sheets, YSI workbooks, an older database); (2) whether DO was uploaded under another organization ID, project or characteristic name; (3) whether DO was never submitted to WQX; (4) how the 2025 DO results will be reviewed without a historic range until then. Consequence in the pipeline: DO pairs in Q16 have blank `earlier_p05`, `earlier_p95` and `outside_history`, and every render re-queries WQP for DO because nothing is cached for it (harmless, but it needs internet access; it is tolerated offline). Not yet discussed with the user: whether to back-fill historic DO from project files.

## L2025-19: Q19 MANUAL answer written to the three-part structure (2026-12-27)

**Change (`chapters/qaqc.qmd`, text only; no code changed):** the year-specific Q19 answer now has one bullet per part. Part 1: pair counts under both rules and which characteristics failed automatically (only TSS, which does not reject). Part 2: the one pair that needed a decision (dissolved lead, Y) with its evidence. Part 3: earlier-results context for TSS and for dissolved lead. The earlier draft had no lead entry in Part 3.

**Decisions recorded:**

- The lead Y rests on Q19 evidence only (RPD, field blanks, batch lab QC, no total lead to verify the detect). The Q19 text says so; other questions (for example dissolved lead in the dissolved metals field blanks, Q42) may add other reasons to doubt a high lead result, and those are assessed there.
- Earlier results do not show that the 20% limit is unusually strict for lead; no QAPP recommendation is made for lead (only TSS has one, see `topics/qapp_revision_notes.md`).
- `summarise_rpd_history()` drops non-detects (they have no WQP value), so the earlier lead pairs are detect-versus-detect pairs only and are not comparable to the 2025 detect-versus-non-detect pair. The answer states this.

**Template port:** none needed beyond L2025-11 and L2025-14. Year-specific numbers stay in the year repo.

## L2025-20: SGS dissolved metals scans: standard vs low-level, LLQC and reporting limits (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q1, Q8, Q20, Q41 (reporting limits and lab QC) |
| Type | lab information, QAPP interpretation |
| Scope | general (SGS offers both scans every year; which one is run is year-specific) |
| Severity | minor |
| Files affected | `reference/sgs_dissolved_metals_limits.csv` (new), `other/documents/md/SGS-Dissolved-Metals-Scan-Limits-2026.md` (new), `chapters/qaqc.qmd` (Q8 document list, Q20 LLQC sentence), `functions/assess_lab_qc.R` (comment only), `topics/known_issues.md`, `topics/qapp_revision_notes.md`, `topics/pending_tasks.md` |

**What happened:** The open LLQC question (Q20) was put to the SGS project manager, who replied on 2026-08-24 and attached a reporting limit comparison (sheet dated 2026-09-03) of SGS's two EPA 200.8 dissolved metals scans: the standard scan (ACODE MMDSCNDW.1, method label "EP200.8 Dissolved") and the low-level scan (ACODE MM.SCNLLD1, "200.8 Low Level Di..."). Answers and findings:

- The only QC difference between the scans is that the low-level scan has no LLQC. No LLQC acceptance limits were given for the standard scan, so Q20 still reports LLQC as Not evaluable.
- The sheet lists recovery limits 85 to 115 % and an RPD limit of 20 % (standard scan only). These are the scan's general QC limits, not LLQC limits (project lead, 2026-12-28); the 2025 EDD LCS rows carry 85 to 115 %, consistent with them. Terminology: LLQC is a QC sample type; the low-level scan is an analysis method.
- DL and LOQ of the six QAPP dissolved metals in the 2025 EDD (As, Cd, Cr, Cu, Pb, Zn) equal the standard scan values on the sheet (and QAPP v3 Table 4 for As, Cd and Zn). So 2025 used the standard scan (checked against `output/intermediate/2025_kwf_baseline_results_wqx.csv`). Zinc has the same limits in both scans; the other five are lower in the low-level scan, by about 6 to 10 times.
- The sheet gives LOD = 0.75 x LOQ for every analyte of both scans, which settles the LOD question for these scans (the QAPP and the 2013 SGS note say 1/2).

**Workaround used this year:** none needed; no data change. The sheet is stored as a reference table and a text version; Q8 lists it among the supporting documents; the Q20 text explains that no LLQC is expected with the low-level scan.

**Requested template change (text and reference data now; code awaiting approval):**

1. Port `reference/sgs_dissolved_metals_limits.csv` and the text version; port the Q8 bullet and the Q20 LLQC sentence (both year-agnostic). The SGS PDF is stored as `reference/lab_docs/SGS LLQC Vs Total Scan Limits 2025.pdf` and linked in Q8; copy it to the template too.
2. Proposed code, not yet written: (a) a Q8 or Q41 check that compares each SGS dissolved metals row's DL, LOD and LOQ with the reference table and reports which scan the laboratory evidently ran (standard, low-level or neither); (b) add the low-level scan's method string to `accepted_methods` in `reference/qapp_methods.csv` once the EDD spelling is known (Q1 would otherwise show "differs from QAPP"; the sheet truncates it to "200.8 Low Level Di"); (c) if SGS supplies LLQC limits, a reference table read by `assess_lab_qc()` where the EDD limits are blank.
3. Questions for SGS still open: LLQC acceptance limits for the standard scan; the exact method string the EDD uses for the low-level scan; whether the QAPP DL and LOQ values (standard scan) are the ones to keep if the project moves to the low-level scan.

**QAPP notes:** three rows in `topics/qapp_revision_notes.md` (LLQC, dissolved metals scan, LOD definition).

**Project decision to record (for the project lead):** whether KWF wants the low-level scan in future years (2026-12-28: KWF intends to run the standard scan unless project needs require the low-level scan; SGS may still deliver LLQC rows with standard runs, so LLQC interpretation must be ready). Lower limits would improve detection of arsenic, cadmium, copper and lead, but there would be no LLQC and no RPD limit on the sheet, and QAPP Table 4 limits would need revising.

**Evidence:** `reference/sgs_dissolved_metals_limits.csv`; SGS email 2026-08-24 and sheet dated 2026-09-03.

**Status in template:** open

**Addendum to L2025-20 (2026-12-28): LLQC screen implemented.** Decision by the project lead: screen LLQC recoveries against 50 to 150 %, because the project uses EPA Method 200.8 under an EPA-approved QAPP and EPA drinking water practice for a fortified blank at or near the MRL under 200.8 is 50 to 150 %. Report only: `qc_result` stays Not evaluable and nothing is rejected (the QAPP is silent; a binding rule would be new). Sources are in `other/documents/md/SGS-Dissolved-Metals-Scan-Limits-2026.md` (UCMR 4 Laboratory Approval document, Standard Methods 6020 QA/QC, EPA Method 533, EPA Method 200.8) and in the QAPP revision row "LLQC".

Code and files to port to the template:

- `functions/assess_lab_qc.R`: new arguments `llqc_screen` and `llqc_limits`, new columns `llqc_screen`, `llqc_screen_low`, `llqc_screen_high`, `llqc_screen_basis`, new `read_llqc_limits()`. Precedence: limits on the row (EDD), then `reference/llqc_limits.csv`, then the project window. A spike below the LOQ is "Spike below LOQ (not assessed)".
- `config.yml` (and `example_2025/config.yml`): `qc: llqc_screen_low: 50`, `llqc_screen_high: 150`, with a comment citing the practice.
- `reference/llqc_limits.csv`: new, header only (analytical_method, analyte, rec_low, rec_high, source, note); fill it if SGS supplies limits.
- `chapters/qaqc.qmd`: the `assess_lab_qc()` call passes the three settings; Q20 text explains the screen and cites the sources; new chunks `q20-llqc` (counts) and `q20-llqc-outside` (list for review).
- `tests/test_assess_lab_qc.R`: six new tests (invented values); 19 tests pass.

2025 example result (not an expectation): of 45 LLQC records, 18 (all 200.8, spiked at or above the LOQ) were within 50 to 150 %, none outside; the other 18 of the 36 200.8 records and all 9 nitrate/nitrite records were spiked below the LOQ and were not assessed, so 0 % recoveries there are not failures. Still to ask SGS: their own LLQC limits, and what a 0 % recovery means when the spike is below the LOQ.

## L2025-21: SGS nitrate/nitrite QC component rows had an empty analyte (2026-12-28)

**Problem.** In the SGS result files, each nitrate/nitrite QC record (blanks, LCS, CCV, ICV, LLQC and others) comes as three rows: Nitrate and Nitrite component rows with an empty `analyte` (the name sits in the `cas_number` column), and the reported Total Nitrate/Nitrite-N row. In Q20 the component rows looked like duplicates of the total row with a missing analyte. Sample rows are not affected: only QC rows carry the component layout.

**Check before changing.** `assign_qc_status()` matches by `q_analyte == analyte`, so an NA analyte matched nothing; the empty-analyte rows never rejected a sample result. No sample result carries the analyte Nitrate or Nitrite on its own, so the filled names also match nothing. The ingest change does not alter any rejection, only the labelling.

**Fix.** `functions/ingest_sgs.R` copies `cas_number` into `analyte` when `analyte` is empty and `cas_number` is "Nitrate" or "Nitrite" (guarded when the column is absent). Example result (not an expectation): no empty-analyte QC rows remain in either season, SGS QC row count and Fail count are unchanged, and all tests pass.

**Port to the template:** the `ingest_sgs.R` block after `remove_empty()`. Q20 now carries a note after the failed-records table (chunk `q20-fails`) that SGS reports components beside the total; port it too. Not yet done: a unit test.

## L2025-22: Appendix chapter for decision rules and rationale (2026-12-28)

**Decision (project lead).** The appendix takes only secondary detail (sources, precedence, vendor quirks, limitations); the rules and rationale a reader needs stay in the question. A first pass moved too much of Q20 and was redone. Results stay in the question. The docx is the prelim report only, so the appendix is HTML-only.

**Pilot (Q20).** `chapters/appendix.qmd` ("Appendix: Supporting Detail") has `app-q20-llqc`, `-scans`, `-components`. Q20 keeps its outcome, scope, blank and LLQC bullets, with one pointer line each to the LLQC basis and the nitrate components; `blank_multiple` and the LLQC window print from `config$qc`.

**Port to the template:** `chapters/appendix.qmd`; `appendices:` block in `_quarto-html.yml`; the Q20 text changes in `qaqc.qmd` (outcome, failed records, blanks, LLQC paragraphs, components pointer); `other/agent_context/topics/appendix_conventions.md`; the AGENTS.md rule and topic index row; README mention of the appendix. Not yet rendered: check that the `appendix.qmd#app-q20-*` links resolve in the HTML book.

**Addendum to L2025-22: Q1 to Q19 pass (2026-12-28).** Moved only secondary detail to `appendix.qmd` (sections `app-q03` through `app-q19`, listed in `topics/appendix_conventions.md`); each question keeps its rules, tables and a one-line pointer. Q1, Q2, Q5 to Q7 and Q10 to Q15 needed no change. MANUAL answers were not touched. Port to the template: `chapters/appendix.qmd` and the matching pointer-text edits in Q3, Q4, Q8, Q9, Q16, Q17, Q18, Q19 of `qaqc.qmd`. The Q9 enforcement table (formerly a collapsed `<details>` block) now lives in the appendix. Q18 also lost a stray comma ("one row,.").

**Addendum (cross-references):** appendix heading ids use the `sec-` prefix and `qaqc.qmd` cites them as `@sec-app-...`, so Quarto prints the section number dynamically (port both files together).

## L2025-23: Q20 answer: SGS narrative vs the project 5x blank rule (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q20 (laboratory QC), Q21 (rejections) |
| Type | QAPP interpretation, lab information |
| Scope | general (the blank multiple applies every year) |
| Severity | minor |
| Files affected | none changed; `config.yml` `qc: blank_multiple: 5` kept |

**What happened:** While drafting the Q20 MANUAL answer, the SGS case narratives were read for the first time. They flag the spring nitrate/nitrite method blank and say all associated sample results are below the LOQ or more than 10 times the blank. Other blanks (spring calibration blank, summer nitrate/nitrite, zinc) have no narrative. The narrative flagged every failed matrix spike (nitrate/nitrite, spring and summer) and says to refer to the LCS for accuracy; no LCS failed.

**Decision (project lead, 2026-12-28):** keep the 5x multiple. Not yet confirmed: whether the 10x wording is SGS's standard blank acceptance rule (SGS not contacted; deferred). The 2026-11-16 decision found no published source for either multiple.

**Two differences from SGS practice (2025 example results, not expectations):**

- Multiple: SGS narrative 10x, project 5x.
- LOQ floor: SGS treats results below the LOQ as unaffected; the project rejects any detected result below the multiple, including J-flagged traces below the LOQ.

Sensitivity of blank-rule rejections (all from nitrate/nitrite, TSS, zinc): 3x 45; 5x 49 (current); 10x 56; 5x with results below the LOQ kept 24; 10x with results below the LOQ kept 31. Going from 5x to 10x adds 7 rejections (2 nitrate/nitrite, 5 TSS) and no zinc. Of the 49 rejected at 5x, 25 are J-flagged, including all 8 zinc results. The LOQ floor changes the count more than the multiple does.

**Facts for the Q20 answer:** no sample was rerun at SGS (project lead). Matrix spikes are run on one sample per batch, and some parents belong to other SGS clients (spring 1251737001 and 1251876001); `n_matched` is 0 for those. Counts in Q20 tables are rows: SGS nitrate/nitrite QC records come as component rows plus the total (L2025-21), so the 10 failed SGS blank rows are 8 distinct blank results (hand count from the failed-record table; verify against `lab_qc`).

**Requested template change:** none now. If the rule is revisited: an optional LOQ floor in `assign_qc_status()` (off by default, tests with invented values), and updates to `topics/qapp_revision_notes.md` (blank criterion row), `topics/known_issues.md` (2026-11-16 decision) and `config.yml`.

**Status in template:** superseded by L2025-25 (blank failure now at or above the LOQ; 5x multiple kept)

**Addendum to L2025-22 (2026-12-28): Q20 appendix section on matrix spikes.** New `### Matrix spikes on samples from other projects {#sec-app-q20-spikes}` at the end of `chapters/appendix.qmd`, with a pointer sentence in the Q20 "Matrix spikes and duplicates" scope bullet of `qaqc.qmd` (`@sec-app-q20-spikes`) and an updated `app-q20` row in `topics/appendix_conventions.md`. Year-agnostic text; the 2025 MANUAL wording stays in the year repo. Port all three with the other appendix files.

## L2025-24: Sample fraction missing from Q20, Q39 and Q41 tables (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q20 (laboratory QC), Q39 (plausible ranges), Q41 (detection limits) |
| Type | report clarity |
| Scope | general (any metal measured as both dissolved and total) |
| Severity | minor |
| Files affected | `functions/assign_qc_status.R`, `tests/test_assign_qc_status.R`, `chapters/qaqc.qmd` |

**What happened:** While writing the Q20 answer, it was unclear whether the rejected zinc was dissolved or total, because the Q20 tables showed `analyte` without the sample fraction. A survey of the saved Q1 to Q42 tables found two more places that pool dissolved and total results of the same metal under one Characteristic: Q39 and Q41.

**Fraction rule (SGS):** metals by method 200.8 carry `dissolved` = `L` (Dissolved) or `.` (Unfiltered, i.e. total). The code `.` also appears on other methods (for example nitrate) and carries no fraction there, so the mapping must be limited to method 200.8, as `ingest_sgs.R` does. A first version of the Q20 chunk missed this and labelled nitrate rows "Unfiltered".

**Port to the template:**

- `functions/assign_qc_status.R`: new `lab_qc_fraction(dissolved, analytical_method)`; `lab_qc_actions` gains a `fraction` column after `analyte` (header comment updated).
- `tests/test_assign_qc_status.R`: one new test for the mapping and the actions column (14 tests pass).
- `chapters/qaqc.qmd`: Q20 chunks `q20-fails` and `q20-llqc-outside` add `fraction = lab_qc_fraction(dissolved, analytical_method)`; Q39 summary and `q39-outside` group and select by `result_sample_fraction`; Q41 `q41-limits` groups and sorts by `result_sample_fraction`.

**Reviewed, no change:** Q4, Q6 (analyte lists), Q16, Q17.3 and Q17.4, Q22.3 (in-situ, FC, TSS: no fraction); Q18 (compares fractions by design); Q19, Q21, Q23 to Q26, Q38 (already show a fraction); Q40 (groups by unit, and feeds the unit-scale stop check, so left alone).

**Year-specific text (stays in the year repo):** the Q20 MANUAL wording that names total zinc and says no dissolved zinc was rejected.

**Status in template:** open

## L2025-25: Q20 blank failure now follows the ADEC rule (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q20 (laboratory QC), Q21 (rejections) |
| Type | QAPP interpretation |
| Scope | general (every year) |
| Severity | moderate (changes which results are rejected) |
| Files affected | `functions/assess_lab_qc.R`, `tests/test_assess_lab_qc.R`, `chapters/qaqc.qmd` (Q20 Blanks text and MANUAL response), `topics/qapp_revision_notes.md` |

**Decision (project lead, 2026-12-28), supersedes the "keep" decision in L2025-23:** a laboratory blank fails only at or above the LOQ (ADEC 2026). The QAPP-style any-detection result stays in `blank_qapp` for comparison and no longer drives `qc_result`. The `blank_multiple` (5x) still sets which results a failing blank rejects. Reason: the goal is to reject as few results as reasonably possible, the QAPP sets no blank limit, ADEC uses the LOQ, and SGS's spring narrative treats blanks below the LOQ as having no effect.

**Effect (2025 example results, not expectations):** Q20 rejections fell from 49 to 17 of 858 (all SGS total nitrate/nitrite: 16 by the summer calibration blank at 0.239 mg/L, above its 0.1 LOQ; 1 by a failed matrix spike on a field sample that the blank rule no longer covers). Total zinc and TSS blank traces (below the LOQ) now pass. Failed blank rows: 1 under ADEC, 12 under the QAPP-style rule.

**Requested template change:** port the one-line change in `assess_lab_qc()` (`blk <- blk_adec`) with its comments, the updated and new tests, the Q20 "Blanks" bullets, and the `qapp_revision_notes.md` row. Rewrite any year's MANUAL response accordingly. A blank with a missing LOQ is Not evaluable and never rejects.

**Status in template:** open

## L2025-26: Q28 site notes: sampled_locations.csv is the source of truth (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q28 (monitoring locations and coordinates) |
| Type | Bug fix and workflow decision |
| Scope | general (every year) |
| Severity | minor (a note typed in `year_files/sampled_locations.csv` did not appear in the Q28 table) |
| Files affected | `chapters/qaqc.qmd` (Q28 text, chunks `q28-problems` and `q28-cue`), `chapters/appendix.qmd` (new Q28 section) |

**Problem:** `output/qaqc/q28_coordinate_differences.csv` carries its `notes` forward between renders, and `q28-problems` only seeded a note from `sampled_locations.csv` when the carried-over note was empty. A placeholder note already in the output file therefore hid the note the user later wrote in `sampled_locations.csv`. The output file is regenerated each render, and a typed note is also lost if its row stops being flagged or the file is cleared, so it was a poor place for site notes.

**Decision:** `year_files/sampled_locations.csv` (`notes` column) is the durable place for site notes. For the issue "Sampled location differs from QAPP-registered location", a non-blank note there overrides any carried-over output note; a blank source note keeps the carried-over one. Other issue types (unregistered location, non-numeric coordinates, wrong sign, export mismatch) have no source file; they are fixed, not annotated.

**Port to the template:**

- `chapters/qaqc.qmd`, chunk `q28-problems`: replace the "Seed empty notes" `mutate()` with one that sets `notes` to `sampled_note` when the issue is the sampled-location difference and `sampled_note` is non-blank (comment: the source note overrides the carried-over one).
- `chapters/qaqc.qmd`, Q28 text: the opening now has two paragraphs (policy; a short source and `sampled_locations.csv` paragraph linking `@sec-app-q28`); the paragraph after the counts table names `sampled_locations.csv` as the durable place for notes; the text under the download link says the output is regenerated; the `q28-cue` callout points to `sampled_locations.csv`.
- `chapters/appendix.qmd`: add the "Q28: Monitoring locations and coordinates" section (`#sec-app-q28`, subsections source, sampled, format, with the Notes paragraph) and the matching row in `topics/appendix_conventions.md`.
- The template's `year_files/sampled_locations.csv` stays header-only; the 2025 placeholder note belongs to the example only.

**Year-specific text (stays in the year repo):** the Slikok Creek note in this year's `sampled_locations.csv`.

**Status in template:** open

## L2025-27: Q28 and Q32 static text moved to the appendix (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q28 (monitoring locations), Q32 (time zones) |
| Type | Report structure |
| Scope | general (every year) |
| Severity | minor (no change to results or checks) |
| Files affected | `chapters/qaqc.qmd` (Q28 and Q32 opening text), `chapters/appendix.qmd` (new Q28 and Q32 sections), `topics/appendix_conventions.md` |

**Change:** following the rule in L2025-22 (rules and rationale a reader does not need to read the result move to the appendix), secondary static text left the two question openings. No code, table or finding moved.

- **Q28:** the `baseline_sites.csv` source paragraph, the `sampled_locations.csv` column layout and ID rules, the `config$sites$verified_date` assumption and the format-consistency rationale moved to `## Q28` (`#sec-app-q28`, subsections `-source`, `-sampled`, `-format`). The question keeps the project policy and a short paragraph that links `@sec-app-q28`.
- **Q32:** the daylight-saving date rule and the `akt_zone()` reference moved to `## Q32` (`#sec-app-q32-rule`), and the explanation of the WQX Web import configuration constant to `#sec-app-q32-import`. The question keeps what the check compares and what to do if a date is AKST.
- Left in place on purpose: Q28 count interpretation and the notes instructions; the Q32 `n_outside_window` definition.

**Port to the template:**

- `chapters/qaqc.qmd`: replace the Q28 opening (three paragraphs) with the policy paragraph and the short source paragraph ending in `@sec-app-q28`; replace the Q32 opening with the shortened paragraph linking `@sec-app-q32-rule`.
- `chapters/appendix.qmd`: add the Q28 and Q32 sections (inline R prints `config$sites$verified_date` and `config$cdx$import_config_time_zone`; the appendix loads `config` in its own setup chunk).
- `topics/appendix_conventions.md`: add the `app-q28` and `app-q32` rows to "Sections so far".
- No `qapp_revision_notes.md` rows: none of the moved text interpolates the QAPP.

**Year-specific text:** none.

**Status in template:** open

## L2025-28: Q33 domain-list sources moved to the appendix (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q33 (media types and characteristics) |
| Type | Report structure |
| Scope | general (every year) |
| Severity | minor (no change to results or checks) |
| Files affected | `chapters/qaqc.qmd` (Q33 opening), `chapters/appendix.qmd` (new Q33 section), `topics/appendix_conventions.md` |

**Change:** continuing L2025-22 and L2025-27, the detail on where the WQX domain lists come from left the Q33 opening: the `config.yml` setting name, the "accepted names only" rule, the copies in `reference/wqx_domains/`, the download date (`config$wqx$domain_download_date`) and the README pointer. It is now in `## Q33` (`#sec-app-q33-lists`). The question keeps what is checked and the single-media expectation, with a link to `@sec-app-q33-lists`. The Q34 paragraph that also cites the lists was left alone.

**Port to the template:** replace the Q33 opening paragraph in `chapters/qaqc.qmd` with the shortened one; add the Q33 section to `chapters/appendix.qmd` (inline R prints `config$wqx$domain_download_date`); add the `app-q33` row to `topics/appendix_conventions.md`. No `qapp_revision_notes.md` row (no QAPP interpolation).

**Year-specific text:** none.

**Status in template:** open

## L2025-29: Total iron planned at RM 30 and downstream only in the default plan (2026-12-28)

| Field | Value |
|----|----|
| Stage | Q38 (results per Characteristic vs the plan), Q23 |
| Type | Plan default did not match the sampling design |
| Scope | likely general (the template default and `example_2025/` carry the same row) |
| Severity | minor (no change to results; it inflated the "unplanned" counts) |
| Files affected | `year_files/planned_samples.xlsx` (`analyte_rules` sheet), `example_2025/year_files/planned_samples.xlsx`, `functions/` plan builder (`build_planned_samples_template()`) |

**What happened:** Q38 reported total (unfiltered) iron as a surplus against the plan, although iron was collected at every site. The `analyte_rules` row for Iron (Unfiltered) had `site_rule = range` and `rm_max = 30`, the same rule as the dissolved metals, while total calcium and magnesium were `all`. Nobody had edited the row, so the plan understated iron by the sites above RM 30. In the 2025 example results this made the primary iron results above RM 30 count as unplanned (19 results, 10 sites across both events); after the fix, iron is short of the plan by the same count as calcium and magnesium (the missed site visits and a missing bottle).

**Workaround used this year:** in `year_files/planned_samples.xlsx`, set Iron (Unfiltered) `site_rule` to `all` and cleared `rm_max`; no other cell changed. Backup of the original kept outside the repo. Re-rendered; Q38 shows iron at the same shortfall as calcium and magnesium.

**Not changed (decision):** total copper and zinc stay `range` with `rm_max = 30`, planned only where dissolved copper and zinc are planned (the QAPP design as understood by the project manager; confirm against the QAPP). In 2025 both fractions of both metals were collected at one extra site above RM 30 (RM 31) in both events, so they appear as unplanned in Q23 and Q38. The Q23 MANUAL answer currently names only dissolved metals at that site; it should also name total copper and zinc.

**Requested template change:** decide whether the default Iron (Unfiltered) row should be `all` (matching calcium and magnesium) or stay `range` with a `needs_confirm = Y` flag so the user must answer it each year; apply the same in `example_2025/` and the plan builder. Add a README note that `planned_samples.xlsx` should be checked against Q23 and Q38 surplus lines in the first render, since an unexpected surplus usually means the plan, not the data, is wrong.

**Evidence:** `year_files/planned_samples.xlsx` (`analyte_rules`, rows Iron, Copper and Zinc Unfiltered); Q23 and Q38 tables (`output/qaqc/tables/q38.3-differences.csv`).

**Status in template:** open

## L2025-30: Dissolved metals plan extent changed from RM 30 to RM 31 (2026-12-30)

| Field | Value |
|----|----|
| Stage | Q4, Q23, Q38 (plan) |
| Type | Plan default did not match the sampling design |
| Scope | general (the template default and `example_2025/` carried `rm_max = 30`) |
| Severity | minor (no change to results; RM 31 showed as an unplanned site in Q23 and Q38) |
| Files affected | `year_files/planned_samples.xlsx`, `example_2025/year_files/planned_samples.xlsx` (`analyte_rules` rows for dissolved metals and total Cu and Zn; `qc_samples` notes), `functions/build_planned_samples_template.R`, Q4 and Q23 MANUAL answers |

**What happened:** the default plan sampled dissolved metals at RM 30 and downstream, so the RM 31 (Morgan's Landing) samples collected in both events counted as unplanned. The project plan is RM 31 and downstream. The QAPP is inconsistent (RM 30 in most passages, Morgan's Landing in one; see `topics/qapp_revision_notes.md`).

**Workaround used this year:** set `rm_max` to 31 for the six dissolved metals and total Cu and Zn, updated the notes and the field blank note ("RM 31 or downstream"), re-rendered. Q23 and Q38 now show no unplanned results; the metals are short by the two spring sites not visited (RM 6.5, RM 10.1). The Q4 total metals sentence and the Q23 RM 31 bullet were rewritten.

**Requested template change:** the builder (`build_planned_samples_template.R`) is already changed to 31; apply the same to the template `year_files/` workbook. Iron in `example_2025/` is still `range` with `rm_max = 30` (see L2025-29); decide that separately.

**Status in template:** open

## L2025-31: Plain-language rewrite of Q39 to Q42; Q40 and Q41 detail moved to the appendix (2026-12-30)

| Field | Value |
|----|----|
| Stage | Report text (Q39, Q40, Q41, Q42), appendix |
| Type | Documentation; readability |
| Scope | general (all text is year-agnostic) |
| Severity | cosmetic (no change to results or code behavior) |
| Files affected | `chapters/qaqc.qmd` (Q39 to Q42 prose only; chunks unchanged except the config key in L2025-32), `chapters/appendix.qmd` (new sections `sec-app-q40`, `sec-app-q40-method`, `sec-app-q41`, `sec-app-q41-sources`, `sec-app-q41-limits`) |

**What happened:** the Q39 to Q42 prose was dense. Each was rewritten with short lists and bold lead-ins. Q39: summary table versus range check, bulleted range rules, bulleted table notes. Q40: three numbered checks and a "if the render stops" list. Q41: six checks with a nested list for value rules and a one-line source summary. Q42: "How the check works", "How to record a decision", "How to decide"; the typo "user edita" was fixed. Method detail moved out of Q40 (unit-list spelling differences, log10 gap method) and Q41 (definitions of the four problem sources, why the LOQ is exported as `Practical Quantitation Limit`, blank non-detect values). In the question text, the sentence "A jump of N orders of magnitude or more" and the threshold print from `config$qc$unit_scale_gap_orders` through inline R.

**Workaround used this year:** none; this was a direct edit.

**Addendum:** Q41 table note and MANUAL placeholder now point to a new appendix section `sec-app-q41-varying` (limits that vary within a Characteristic usually reflect sample dilution; confirm with the lab). Copy it with the rest.

**Requested template change:** copy the Q39 to Q42 prose and the new appendix sections. Q42 appendix has no section. The `@sec-app-q40-method` and `@sec-app-q41-sources` links resolve only in the HTML book (the docx profile has no appendix). Add the new sections to the table in `topics/appendix_conventions.md`. No QAPP interpolation; no `qapp_revision_notes.md` row needed.

**Evidence:** `git diff chapters/qaqc.qmd chapters/appendix.qmd`.

**Status in template:** open

## L2025-32: Config key `unit_scale_gap_decades` renamed `unit_scale_gap_orders` (2026-12-30)

| Field | Value |
|----|----|
| Stage | Q40, Q41 (unit scale check) |
| Type | Naming; "decades" is jargon for orders of magnitude |
| Scope | general |
| Severity | minor (a stale config key silently gives an empty threshold) |
| Files affected | `config.yml`, `example_2025/config.yml` (key and comment), `chapters/qaqc.qmd` (Q40 and Q41 chunks and prose), `chapters/appendix.qmd`, `functions/check_detection_limits.R` (argument `gap_decades` to `gap_orders`, message text), `tests/test_unit_scale.R` (test name), `topics/qaqc_question_notes.md` |

**What happened:** the project owner found "decades" unclear. The key `qc: unit_scale_gap_decades` became `qc: unit_scale_gap_orders` (value unchanged, 2 = a 100-fold jump) and the `gap_decades` argument of `assess_detection_limits()` became `gap_orders`. The `gap` column and `unit_scale_*` function names are unchanged. `tests/test_unit_scale.R` and `tests/test_check_detection_limits.R` pass.

**Workaround used this year:** none.

**Requested template change:** apply the rename everywhere (search `decade`). Year repos that copy an older `config.yml` must rename the key by hand; consider a `check_config()` error that names the old key and says to rename it (not done here). Update README or config comments if they mention the old key.

**Evidence:** `grep -rn "gap_orders" --include=*.R --include=*.qmd --include=*.yml .`

**Status in template:** open

## L2025-33: Table-of-contents titles in the HTML book (2026-12-30)

| Field | Value |
|----|----|
| Stage | Book layout (HTML) |
| Type | Presentation |
| Scope | general |
| Severity | cosmetic |
| Files affected | `_quarto.yml` (`format: html: toc-title`, `css`), new `reference/toc_titles.css` |

**What happened:** the right-margin list is titled "Chapter Table of Contents" with `toc-title` in `_quarto.yml`. Quarto books cannot retitle the left chapter list, so `reference/toc_titles.css` adds a "Book Table of Contents" label above it with a `::before` rule on `#quarto-sidebar .sidebar-menu-container`. Not yet checked in a render; the CSS selector may need adjusting.

**Workaround used this year:** CSS label (see above).

**Requested template change:** copy the two `_quarto.yml` lines and the CSS file after confirming the render looks right. If the label does not show, adjust the selector, or drop the left title.

**Evidence:** `_quarto.yml`, `reference/toc_titles.css`.

**Status in template:** open

## L2025-34: Manual flag decisions rejected blank QC samples at the same site; blanks now exempt (2026-12-30)

| Field | Value |
|----|----|
| Stage | Q42, Q21, Q26 (manual flag decisions) |
| Type | Bug (surprise in `finalize_qc_status()`; documentation did not match behavior) |
| Scope | general (any year with a site-specific "Y" decision at a site that also has a blank QC sample for that Characteristic) |
| Severity | minor (blank results were uploaded with Result Status `Rejected`; no change to any pass/fail outcome) |
| Files affected | `functions/finalize_qc_status.R`, `tests/test_finalize_qc_status.R`, `chapters/qaqc.qmd` (Q42 text and MANUAL answer; Q21 MANUAL counts) |

**What happened:** the Q42 text said a `Y` row never changes a blank QC sample result, but only a row with a blank `monitoring_location_id` skipped blank QC samples. A row naming a site matched every activity there, so the field blank at that site (and field duplicates) were also marked Rejected. In the 2025 example run this accounted for the gap between 18 primary rejections and the 23 zinc results in Q21: 18 primaries, 2 field duplicates and 3 field blank results.

**Fix (done in the 2025 repo):** `finalize_qc_status()` now exempts field and trip blank samples from every manual row (site-specific or not); a blank is the evidence for the decision, and a rejected blank would mislabel the diagnostic as a failed result. Field duplicates are still rejected with their primary result. New test: "a manual row rejects primary results and duplicates but never blank QC samples" (13 tests in the file pass). The Q42 text now says a decision row never rejects a blank itself but does reject duplicates of a rejected primary.

**Expected effect on the 2025 example (before re-render; verify after):** Q21 zinc 23 to 20 (14 dissolved, 6 total) and manual decisions 25 to 22; the rejected total 42 to 39 of 635 (6.6% to 6.1%); Q26 Field Blank 41 of 44 to 44 of 44, All planned 816 to 819 of 908, dissolved zinc 16 to 18 of 34 (52.9%, still below goal), unfiltered zinc 25 to 26 of 34; Q25 unchanged (primary results only); the three blank rows upload as `Accepted`. The Q21 and Q42 MANUAL answers were edited to these numbers in advance.

**Requested template change:** copy the `finalize_qc_status.R` change and its test, the Q42 sentence, and the header comment. Re-run Q21, Q26 and Q42 in the template example and update any MANUAL counts that interpolate the old figures. A decision row that only matches a blank now gives the "matched no result" warning; use the blank detection tables, not a decision row, to record a view on a blank.

**Evidence:** `functions/finalize_qc_status.R` (`is_blank_qc` handling); `output/qaqc/assessed_results.csv` before the change (`qc_status`, `activity_type`, `qc_fail_reason` for Zinc).

**Status in template:** open

## Template port checklist for L2025-31 to L2025-34 (2026-12-30)

Apply in this order; each item is year-agnostic. Tests to run afterwards: `tests/test_finalize_qc_status.R`, `tests/test_unit_scale.R`, `tests/test_check_detection_limits.R`, `tests/test_check_blanks.R`.

1. `functions/finalize_qc_status.R` and its new test (L2025-34); then the Q42 sentence about decision rows.
2. Rename `unit_scale_gap_decades` to `unit_scale_gap_orders` (and `gap_decades` to `gap_orders`) in `config.yml`, the template `example_2025/config.yml`, `functions/check_detection_limits.R`, `qaqc.qmd` and `appendix.qmd` (L2025-32). Consider a `check_config()` error for the old key.
3. Q39 to Q42 prose in `qaqc.qmd` and the new appendix sections `sec-app-q40`, `sec-app-q40-method`, `sec-app-q41`, `sec-app-q41-sources`, `sec-app-q41-limits`, `sec-app-q41-varying` (L2025-31); add them to `topics/appendix_conventions.md` (done in this repo; copy the row).
4. `_quarto.yml` (`toc-title`, `css`) and `reference/toc_titles.css`, after checking the render (L2025-33).
5. QAPP interpolations changed: one row in `topics/qapp_revision_notes.md` (Field and trip blanks, Q42: a blank result is never rejected by a decision row). Copy that row.

Not for the template (year-specific, stay here): the Q39 to Q42 MANUAL answers, the Q21 counts, the zinc decisions in `year_files/2025_data_flag_decisions.csv`.
