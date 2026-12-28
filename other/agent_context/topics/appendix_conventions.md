# Appendix conventions (decision rules and rationale)

`chapters/appendix.qmd` ("Appendix: Supporting Detail") holds supporting detail a reader does not need to follow a question: sources, precedence rules, vendor data quirks, limitations. Keep the rules and rationale a reader needs in the question itself; move only what is secondary. Registered under `book: appendices:` in `_quarto-html.yml` only; the docx profile (prelim report) does not include it.

## What goes where

- **Question section (`qaqc.qmd`)**: the question, the rules and rationale needed to read the result, tables, findings, decisions and MANUAL answers. A reader never has to leave the section to understand the outcome.
- **Appendix**: rules, scopes, sources, assumptions, limitations, project conventions (not QAPP rules), vendor data-layout quirks. No results, counts or findings; year-agnostic (invented examples only). Settings from `config.yml` are printed with inline R (`r config$qc$...`) so text follows the config.
- Test for moving: would a typical reader miss it? If yes, keep it. Leave a one-line pointer where text moves.

## Mechanics

- One `## Qnn: topic {#app-qnn}` section per question (or group); subsections `### topic {#app-qnn-topic}`. Link from the question with `[the appendix](appendix.qmd#app-qnn-topic)` (from `chapters/qaqc.qmd`; same folder).
- Each chapter renders in its own R session: `appendix.qmd` loads `config` in its own setup chunk. Do not rely on objects from `qaqc.qmd`.
- Every QAPP interpolation in the appendix still needs a row in `topics/qapp_revision_notes.md`.

## Sections so far

| Section | Question | Content |
|----|----|----|
| `app-q20` | Q20 | LLQC window basis, precedence and limitations; SGS scans; nitrate/nitrite component rows (outcome, scope and blank rules stay in Q20) |

## Porting to the template

The template repo needs: `chapters/appendix.qmd`, the `appendices:` entry in `_quarto-html.yml`, the Q20 pointer text in `qaqc.qmd`, this topic file, and the AGENTS.md rule. See L2025-22 in `lessons_learned/2025_lessons_learned.md`.
