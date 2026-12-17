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

**Workaround used this year:** {fill from the chains of custody if available, otherwise leave blank}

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

## Reference data and config changes

| File | Change | Why |
|----|----|----|
| `config.yml` | `example_output: false`, `github_repo: "kenai-river-wqx-qaqc-2025"` | Real year, not a demonstration |
| `config.yml` | `draft: true` (new field) | Marks the unfinished draft in the book title; set to false for the final render |

## Open questions for the QAPP or for agencies

- Field duplicates: is the intent 10% of samples, or 2 duplicate sites per event? With about 22 sites both cannot hold. Who could answer: the QAPP approver (EPA) and the project lead.
