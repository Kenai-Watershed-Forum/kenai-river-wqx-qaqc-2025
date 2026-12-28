# SGS 200.8 dissolved metals scans: reporting limit comparison

*Text version of "LL Vs Total Scan.pdf" (SGS North America Inc., Anchorage; page date 2026-09-03). Machine-readable copy: `reference/sgs_dissolved_metals_limits.csv`. Transcribed 2026-12-28; check values against the PDF before relying on them.*

## Context

SGS project manager Curtis Whisman sent this comparison by email on 2026-08-24, in reply to a follow-up question from KWF. Paraphrase of the email: the only difference in QC between the standard dissolved metals scan and the low-level dissolved metals scan is that the low-level scan does not have an LLQC (low-level quantitation check). The email gives no LLQC acceptance limits. Do not confuse the LLQC (a QC sample) with the low-level scan (an analysis method); the 85 to 115 % and 20 % values on the sheet are the standard scan's general limits, not LLQC limits.

## The two scans

| | Standard scan | Low-level scan |
|----|----|----|
| SGS name | 200.8 Diss Metals Scan (W) | 200.8 Diss LL Metals Scan (W) |
| ACODE | MMDSCNDW.1 | MM.SCNLLD1 |
| Method label on the sheet | EP200.8 Dissolved | 200.8 Low Level Di (truncated on the sheet) |
| Analytes | 27 (includes titanium) | 28 (includes bismuth and boron; no titanium) |
| Unit | ug/L | ug/L |
| Recovery limits on the sheet (general scan limits, not LLQC limits) | 85 to 115 % | 85 to 115 % |
| RPD limit on the sheet | 20 % | none listed |
| LLQC (low-level quantitation check, a QC sample spiked near the LOQ) | may appear in the data; no limits given | not run (per SGS email) |

Limits for the six dissolved metals the QAPP lists (ug/L):

| Analyte | Standard DL | Standard LOD | Standard LOQ | Low-level DL | Low-level LOD | Low-level LOQ |
|----|----|----|----|----|----|----|
| Arsenic | 1.5 | 3.75 | 5 | 0.2 | 0.6 | 0.8 |
| Cadmium | 0.15 | 0.375 | 0.5 | 0.015 | 0.0375 | 0.05 |
| Chromium | 2.5 | 3.75 | 5 | 0.15 | 0.375 | 0.5 |
| Copper | 1 | 2.25 | 3 | 0.2 | 0.375 | 0.5 |
| Lead | 0.5 | 1.5 | 2 | 0.031 | 0.075 | 0.1 |
| Zinc | 3.1 | 7.5 | 10 | 3.1 | 7.5 | 10 |

## Observations (documented, not SGS statements)

- LOD equals 0.75 x LOQ for every analyte in both scans. The 2013 SGS note (`DL-LOD-LOQ-Interpretation-SGS.md`) and QAPP v3 Table 7 say LOD is 1/2 of the LOQ. This confirms the pattern seen in the EDD.
- Standard-scan DL and LOQ for arsenic, cadmium and zinc equal the QAPP v3 Table 4 values (DL 1.5, 0.15, 3.1; LOQ 5.0, 0.50, 10.0 ug/L). The QAPP limits therefore describe the standard scan.
- The low-level scan has lower limits for most analytes (zinc is the same in both). Page footer on the sheet: limits are dynamic and may change with sample mass or matrix; non-DoD projects are reported to the LOQ.
- The sheet lists no LLQC acceptance limits for either scan.

## LLQC screening window (project decision, 2026-12-28)

The project screens LLQC recoveries (report only) against 50 to 150 %, `config.yml` `qc: llqc_screen_low` and `llqc_screen_high`. Rationale: the project analyzes by EPA Method 200.8 under an EPA-approved QAPP that gives no LLQC limit, and EPA drinking water practice for a fortified blank at or near the minimum reporting level under Method 200.8 is 50 to 150 %. Sources (snippets read via web search 2026-12-28; read the full documents before citing page numbers):

- U.S. EPA, UCMR 4 Laboratory Approval Requirements and Information Document, Version 1.0: LFB fortified at or below the MRL, Method 200.8 recovery 50 to 150 %. https://downloads.regulations.gov/EPA-HQ-OW-2015-0218-0057/content.pdf
- Standard Methods for the Examination of Water and Wastewater, 6020 Quality Assurance/Quality Control: control limits for a low-level LFB are method dependent and typically expected to be 50 to 150 %. https://www.standardmethods.org/doi/10.2105/SMWW.2882.116
- U.S. EPA, Method 533 (815-B-19-020): analytes fortified at or near the MRL (within 2 x MRL) within 50 to 150 %; 70 to 130 % above that. https://www.epa.gov/sites/default/files/2019-12/documents/method-533-815b19020.pdf
- U.S. EPA, Method 200.8 Rev. 5.4: requires an LFB per batch (limits 85 to 115 % at mid range) but no near-LOQ check. https://www.epa.gov/sites/default/files/2015-06/documents/epa-200.8.pdf

Stricter alternatives that were considered and not chosen: 80 to 120 % (DoD data validation guidance for ICP metals, low-level check at the LOQ) and about +/- 35 % (EPA RCRA methods update, Federal Register 2015-20030, LLOQ verification mean recovery). Rows spiked below their LOQ are not assessed.
