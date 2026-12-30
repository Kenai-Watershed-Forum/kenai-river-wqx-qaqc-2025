# Appendix conventions (decision rules and rationale)

`chapters/appendix.qmd` ("Appendix: Supporting Detail") holds supporting detail a reader does not need to follow a question: sources, precedence rules, vendor data quirks, limitations. Keep the rules and rationale a reader needs in the question itself; move only what is secondary. Registered under `book: appendices:` in `_quarto-html.yml` only; the docx profile (prelim report) does not include it.

## What goes where

- **Question section (`qaqc.qmd`)**: the question, the rules and rationale needed to read the result, tables, findings, decisions and MANUAL answers. A reader never has to leave the section to understand the outcome.
- **Appendix**: rules, scopes, sources, assumptions, limitations, project conventions (not QAPP rules), vendor data-layout quirks. No results, counts or findings; year-agnostic (invented examples only). Settings from `config.yml` are printed with inline R (`r config$qc$...`) so text follows the config.
- Test for moving: would a typical reader miss it? If yes, keep it. Leave a one-line pointer where text moves.

## Mechanics

- One `## Qnn: topic {#sec-app-qnn}` section per question (or group); subsections `### topic {#sec-app-qnn-topic}`. Give the heading id the `sec-` prefix (`{#sec-app-qnn-topic}`) and cite it from the question with `@sec-app-qnn-topic`, which Quarto renders as a numbered link to that section (for example "Section A.2.1"), so the pointer names the section dynamically.
- Each chapter renders in its own R session: `appendix.qmd` loads `config` in its own setup chunk. Do not rely on objects from `qaqc.qmd`.
- Every QAPP interpolation in the appendix still needs a row in `topics/qapp_revision_notes.md`.

## Sections so far

| Section | Question | Content |
|----|----|----|
| `app-q03`, `app-q04`, `app-q09`, `app-q16`, `app-q17`, `app-q18`, `app-q19` | Q3, Q4, Q9, Q16 to Q19 | Q3 counting unit; Q4 source assignment and label mapping; Q9 enforcement table; Q16 tolerance sources and earlier range; Q17 SWWTP receipt workbook; Q18 fraction flags; Q19 TSS rationale sources and earlier-results context (Q1, Q2, Q5 to Q7, Q10 to Q15 needed none) |
| `app-q28` | Q28 | Coordinate source (`baseline_sites.csv`), `sampled_locations.csv` layout, verification-date assumption, format-consistency rationale |
| `app-q32` | Q32 | Expected-zone rule (`akt_zone()`), import configuration time zone constant |
| `app-q40`, `app-q41` | Q40, Q41 | Q40 unit-list spelling and log10 scale-gap method; Q41 problem-source definitions and limit type names (Q39 and Q42 need none) |
| `app-q33` | Q33 | WQX domain list sources, download date and configured media name |
| `app-q20` | Q20 | LLQC window basis, precedence and limitations; SGS scans; nitrate/nitrite component rows; matrix spikes on other projects' samples (outcome, scope and blank rules stay in Q20) |

## Porting to the template

The template repo needs: `chapters/appendix.qmd`, the `appendices:` entry in `_quarto-html.yml`, the Q20 pointer text in `qaqc.qmd`, this topic file, and the AGENTS.md rule. See L2025-22 in `lessons_learned/2025_lessons_learned.md`.
