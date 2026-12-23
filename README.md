# studydesignflow

<!-- badges: start -->
<!-- badges: end -->

**Publication-quality study-design flow diagrams in R** — draw how your data
came to be, check that the counts add up, and describe the result in plain
sentences for alternative text.

| **▶ Paper film — scroll through (about 2 minutes)** | **▶ Original walkthrough — full captioned film** |
|---|---|
| [![Paper scroll film poster](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/studydesignflow-paper-scroll-poster.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-paper-scroll.mp4) | [![Original walkthrough video poster](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/studydesignflow-walkthrough-poster.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.mp4) |
| [▶ Play the paper scroll film](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-paper-scroll.mp4)<br>A caption-free scroll through all nine pages of the earlier *Computational Statistics* version of the paper (not accepted, 2026-12-22), pausing on the title page, each figure, Table 1 and the Declarations. Same soundtrack as the walkthrough. Build script: `dev/make-paper-scroll-video.py` (kept outside the repository). | [▶ Play the original walkthrough MP4](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.mp4)<br>Builds a 100-person trial in the browser, fixes a two-source review, reads a spreadsheet in R, counts `PlantGrowth` rows, and ends with the textbook and A/B-test examples. [Captions (.vtt)](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.vtt) · [Transcript](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.md) · [Watch it on the site instead](https://batestguy.github.io/studydesignflow/articles/walkthrough.html) |

### More to watch

- **Builder demo video:** [`web/media/study-builder-demo.mp4`](https://github.com/batestguy/studydesignflow/blob/main/web/media/study-builder-demo.mp4) — the shorter builder-only demo.
- **No-code builder (live, runs in your browser):** https://batestguy.github.io/studydesignflow/builder/

Click either thumbnail above to play its MP4 directly from this repository.

## Snapshots

The three figures below are the paper’s figures, drawn by the package from
the shared comparison data (replication script: `notes/jss/code.R`).

| Trial (randomised) | Survey (two-stage) | Model-named population |
| --- | --- | --- |
| [![Trial flow diagram](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/jss/submission/figures/trial-studydesignflow.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/jss/submission/figures/trial-studydesignflow.png) | [![Survey flow diagram](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/jss/submission/figures/survey-studydesignflow.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/jss/submission/figures/survey-studydesignflow.png) | [![Model population flow diagram](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/jss/submission/figures/model-studydesignflow.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/jss/submission/figures/model-studydesignflow.png) |

### Research Synthesis Methods manuscript (Software Focus, December 2026)

The paper has been rewritten for *Research Synthesis Methods* as a Software
Focus article, with a PRISMA 2020 flow diagram from a published review as
the lead example. Files are in [`notes/rsm-submission/`](https://github.com/batestguy/studydesignflow/tree/main/notes/rsm-submission/):
the Word manuscript, figures (TIFF and PNG), the reproduction script
(`supplementary/rsm_examples.R`) with its console output, the cover letter
and a field-by-field submission sheet.

| Fig. 1 — Published review, PRISMA 2020 | Fig. 2 — Dual screening with adjudication | Fig. 3 — Published trial |
| --- | --- | --- |
| [![RSM Figure 1](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/rsm-submission/figures/Fig1.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/rsm-submission/figures/Fig1.png) | [![RSM Figure 2](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/rsm-submission/figures/Fig2.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/rsm-submission/figures/Fig2.png) | [![RSM Figure 3](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/rsm-submission/figures/Fig3.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/rsm-submission/figures/Fig3.png) |

### Paper pages — earlier *Computational Statistics* version (COST-D-26-01262)

Screenshots from the earlier 9-page paper
([`notes/compstat-submission/studydesignflow.pdf`](https://github.com/batestguy/studydesignflow/blob/main/notes/compstat-submission/studydesignflow.pdf)).
Click a picture to open it full size.

| Title page (p. 1) | Fig. 1 — Trial (p. 4) | Fig. 2 — Survey (p. 5) |
| --- | --- | --- |
| [![Paper title page](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/paper-title.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/paper-title.png) | [![Paper Figure 1, trial](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/paper-fig1-trial.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/paper-fig1-trial.png) | [![Paper Figure 2, survey](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/paper-fig2-survey.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/paper-fig2-survey.png) |

| Fig. 3 — Model evaluation (p. 6) | Table 1 — Tool comparison (p. 7) |  |
| --- | --- | --- |
| [![Paper Figure 3, model evaluation](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/paper-fig3-model.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/paper-fig3-model.png) | [![Paper Table 1](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/paper-table1.png)](https://github.com/batestguy/studydesignflow/blob/main/web/media/paper-table1.png) |  |

More pictures, live on the site:

- **Textbook study designs:** https://batestguy.github.io/studydesignflow/examples/textbook/
- **Study workflow gallery (25 workflows):** https://batestguy.github.io/studydesignflow/examples/workflows/
- **Function-by-function reference pictures:** https://batestguy.github.io/studydesignflow/reference/flow_example.html

## Progress so far

Version **0.1.0** is tagged (`v0.1.0`), documented, and submitted. The full
append-only record is in [`ROADMAP.md`](https://github.com/batestguy/studydesignflow/blob/main/ROADMAP.md).

| Milestone / work | Status |
| --- | --- |
| 0–6 · Core flow verbs, layout, rendering | ✅ done |
| 7 · Extensions: pools, copies, linked records, loops, step details, ML splits, timelines, fold grids, planned/actual counts | ✅ done |
| 8 · Explain: plain-language and long descriptions, exports | ✅ done |
| 9 · Comparison with vtree / selecta / dtrackr / pycohortflow | ✅ done — see `notes/jss/comparison.md` |
| 10 · Textbook vignettes + gallery of 25 workflows | ✅ done — all 25 figures passed user review |
| 11 · No-code routes: spreadsheet reader + browser builder (Shinylive) | ✅ done, live on the site |
| 12 · Documentation site, first release tag `v0.1.0` | ✅ done (2026-12-09) |
| 13 · CRAN submission | ⏳ **not yet on CRAN**. Package rebuilt and checked 2026-12-23 with a new maintainer address; it will be submitted when CRAN reopens submissions after 7 January 2027 |
| 14 · Journal article | ⏳ being submitted to a new journal, *Research Synthesis Methods* (Software Focus), after four fixes to the manuscript packet; not submitted yet. *Computational Statistics* (COST-D-26-01262) did not accept it on 2026-12-22; the *Journal of Statistical Software* (#7098) returned it on 2026-12-11 because it requires CRAN submission first |
| Zenodo software archive | ✅ DOI minted 2026-12-10 — `10.5281/zenodo.25059599` |
| Tests | testthat suite: 13,798 passed, 0 failed, 9 skipped by design on CRAN (2026-12-23); `R CMD check --as-cran` in two parts, without the PDF manual: **0 errors, 0 warnings, 2 NOTEs** (new submission; current-time check) |
| Reproducibility | Clean-room rerun of the paper’s `code.R`: exit 0, all 13 outputs, all count assertions passed (trial 612 → 16 excluded → 596 randomised; survey 662,855 → 186,405; model 227,091 = 7,401 + 219,690) |

### Paper and software submissions (as of 2026-12-23)

- **Research Synthesis Methods.** The paper was rewritten as a Software
  Focus article for *Research Synthesis Methods* (Scopus Q1), leading with
  a PRISMA 2020 flow diagram redrawn from a published review, a
  record-level screening log, a checked typing error and a dual-screening
  workflow. Packet in `notes/rsm-submission/`. **Not submitted yet:** four
  fixes come first (highlights after the abstract, alternative text for
  every figure, higher figure resolution, and corrections to the main
  example). They are listed in `notes/handoff-2026-12-23.md`.
- **Earlier journal article (not accepted).** Bannister, Ben & Mashat, "studydesignflow:
  Publication-Quality Study-Design Flow Diagrams in R", submitted to
  *Computational Statistics* on 2026-12-14 (**COST-D-26-01262**) and not
  accepted on 2026-12-22, with the
  PDF + sources, three figures, the rebuilt `studydesignflow_0.1.0.tar.gz`,
  and the single commented replication script (`code.R` + `code.html`).
  The earlier *Journal of Statistical Software* submission (#7098) was
  returned on 2026-12-11 because CRAN submission must come first. The packet is in
  `notes/compstat-submission/`; checklist in `submission-checklist.txt` there.
- **Zenodo DOI minted.** Version DOI https://doi.org/10.5281/zenodo.25059599
  (concept DOI `10.5281/zenodo.25059598`) for release `v0.1.0`: Software,
  MIT, open access; creators Jerry Bannister (ORCID
  `0009-0002-3302-9558`, Abubakar Tafawa Balewa University) · Esther Ben
  (ATBU) · Yusuf Strong Mashat (Plateau State University, Bokkos).
  Shorthand citations in this README link the DOI, not this paragraph.
- **CRAN: waiting for submissions to reopen.** The package is **not on
  CRAN**. Four uploads in December 2026 (`366050`, `366053`, `366267`,
  `366504`) were never confirmed. For `366267`, CRAN reported that its
  confirmation emails could not be delivered to the maintainer's
  university address. The maintainer address is now
  `batesthommie@gmail.com`, and the package was rebuilt and checked on
  2026-12-23. CRAN is closed to submissions from 22 December 2026 to
  7 January 2027; we will submit when it reopens.
- **Authors.** Jerry Bannister (builder / corresponding author,
  `jzbannister@atbu.edu.ng`, ORCID `0009-0002-3302-9558`), Esther Ben
  (`benesther@atbu.edu.ng`) and Yusuf Strong Mashat
  (`bwehlak61@gmail.com`) (ideas credited, in that byline order). Jerry’s
  ORCID is never reused for the co-authors; their ORCIDs are not public
  yet and will be added when they confirm them.

## Features at a glance

Splits, bracket merges (`flow_pool()`), outcomes, random assignment,
exclusion boxes with reasons, cluster sampling, selection, summary rows,
several starting streams, pooling, copies (every branch gets all the
units), the method of assignment or sampling shown in the picture, a
number check (`flow_check()`), counts computed from a data frame (every
box traceable to its rows via `flow_data()`), machine-learning data
splits with outcome events (`flow_partition()`), study timelines
(`flow_timeline()`), and fold grids for cross-validation and time-series
evaluation (`flow_folds()`).

Built-in examples: `flow_example("lab")`, `"trial"`, `"survey"`,
`"review"`, `"factorial"`, `"trial_data"`, `"ml"`, `"cv"` and `"forecast"`.

What comes next is in `ROADMAP.md`.

## When another package fits better

- PRISMA 2020 review diagrams: [PRISMA2020](https://cran.r-project.org/package=PRISMA2020).
- Standard clinical flows with automatic warnings when typed numbers do not
  add up (studydesignflow reports them only when you run `flow_check()`):
  [selecta](https://cran.r-project.org/package=selecta).
- A flow chart made automatically from a dplyr pipeline, with joins:
  [dtrackr](https://cran.r-project.org/package=dtrackr).
- Pictures of existing resampling objects:
  [timetk](https://cran.r-project.org/package=timetk) and
  [spatialsample](https://cran.r-project.org/package=spatialsample)
  (seen in their help pages, not tried).

The test behind this list, and its limits: `notes/comparison-2026-11-25.md`.

## Cite this software

Bannister, Jerry, Esther Ben, and Yusuf Strong Mashat (2026). *studydesignflow: Publication-Quality Study-Design Flow Diagrams in R* (Version v0.1.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25059599 (concept DOI: https://doi.org/10.5281/zenodo.25059598).

An accompanying article is being prepared for submission to *Research Synthesis Methods* (Software Focus). Version 0.1.0 will be submitted to CRAN when submissions reopen after 7 January 2027.

## Install

```r
# install.packages("remotes")
remotes::install_github("batestguy/studydesignflow")
```

Or download the archived release from Zenodo:
https://doi.org/10.5281/zenodo.25059599

CRAN: not available yet; to be submitted after 7 January 2027 — once
accepted it will be:

```r
# install.packages("studydesignflow")   # not yet live — see Progress above
```

Requires R ≥ 4.1.0 and ggplot2 ≥ 3.5.0.

## Example

```r
library(studydesignflow)

design <- flow_start("Cultures", n = 100) |>
  flow_split("Experiment ID", c("Ex. 1", "Ex. 2"), n = c(50, 50)) |>
  flow_split("Culture type", list("Type A", "Type B"), n = 50) |>
  flow_split("Batch", c("Batch 1", "Batch 2"), n = 25) |>
  flow_split("Cell culture composition", c("A", "B", "C")) |>
  flow_apply("Condition", "9 conditions each", over = "Experiment ID") |>
  flow_apply("Task", "2 tasks each\n(per condition)") |>
  flow_outcome("Number of trials", "600 each", join = FALSE)

plot(design)                       # draw it
flow_save(design, "design.pdf")    # save at its natural size
flow_describe(design)              # plain-language description
```

## Start from a spreadsheet

Open the [blank template](inst/examples/study-template.csv) or copy the
[trial](inst/examples/study-trial.csv) or
[review](inst/examples/study-review.csv) example. Use one row per step,
starting with `start`. Separate multiple labels or counts in a cell with
`|`, as in `Treatment | Control` and `50 | 50`. Save as UTF-8 CSV.

```r
library(studydesignflow)
design <- flow_read_sheet("my-study.csv")
plot(design)
```

If a step cannot be read, the message gives the row to fix. See
`?flow_read_sheet` for supported steps and columns.

## Build a diagram in a browser

No R needed: the [study design builder](https://batestguy.github.io/studydesignflow/builder/)
has fields for adding steps, drawing the diagram, reading its description,
downloading a PDF, and viewing the R code. Everything runs in your
browser; your data stays on your computer. See the
[browser build instructions](https://github.com/batestguy/studydesignflow/blob/main/web/README.md) for local preview and
publishing, and the [walkthrough video](#watch) above to see it in action.

## Several starting streams and pools

Give `flow_start()` several labels to start several columns side by side,
for example the two columns of a PRISMA 2020 flow diagram. Continue one
stream with `from =`; the other waits and continues on a later row.
`flow_pool()` merges boxes into one, drawn with converging lines:

```r
flow_start(c("Records from databases", "Records from other sources"),
           n = c(1954, 77), stage = "Identification") |>
  flow_exclude("Duplicates removed", n = 452,
               from = "Records from databases") |>
  flow_apply("Screening", "Records screened", n = 1502,
             from = "Records from databases") |>
  flow_pool("Included", "Studies included in review", n = 43)
```

`flow_pool(over = "Drug")` makes one pool per box of an earlier stage (for
example the cells of a factorial design pooled per drug group), and
`groups = list(...)` lists the boxes of each pool. See
`flow_example("review")` and `flow_example("factorial")`.

A group can feed several pools. For example, `groups = list(c("A", "B"),
c("B", "C"))` includes B in both analyses. The diagram uses matching
references in the source and pool boxes to show which groups feed each pool.

## Link records from two sources

`flow_link()` shows the unmatched records from each source and the number
of linked pairs. In a one-to-many link, a source record can appear in several
pairs. The linked box shows the number of distinct records matched in each
source as well.

```r
registry <- data.frame(id = c("A", "B", "C"))
visits <- data.frame(person = c("A", "A", "B", "D"))
d <- flow_start(c("Registry", "Visits"), data = list(registry, visits)) |>
  flow_link(by = "id", right_by = "person")
flow_data(d, "Linked records", pairs = TRUE)
```

To document a linkage done elsewhere, supply `n`, `matched`, and `unmatched`
in place of the keys. Give any known linkage error estimates in `errors`.

## Show a retry or review loop

Add a return arrow from a later step to an earlier step on the same path.
The arrow labels the stopping rule and any recorded rounds. Use the usual
flow steps to report the counts.

```r
flow_start("Records to review", n = 50) |>
  flow_apply("Labelling", "Labelled records", n = 50) |>
  flow_apply("Review", "Checked labels", n = 50) |>
  flow_loop(from = "Checked labels", to = "Labelled records",
            until = "all labels pass review", rounds = 3)
```

## Copies: every branch gets all of them

`flow_split()` divides units between boxes. When every box gets all of
them (two people label the same records, every person tries every
treatment), use `flow_copy()`. Each copied box then says so in the picture
(“the same 1,960 as above”), in the description (“each of Annotator 1 and
Annotator 2 receives all the units left in Records”), and to the number
check:

```r
flow_start("Records", n = 2000) |>
  flow_exclude("Removed", n = 40) |>
  flow_copy("Labelling", c("Annotator 1", "Annotator 2")) |>
  flow_pool("Adjudication", "Disagreements resolved", n = 1960)
```

With data in one row per unit and treatment, `flow_copy(by = "treatment")`
gives each copy its own rows, and `count =` in `flow_start()` counts the
units (see Counts computed from data).

## How units were assigned or sampled

The method given to `flow_assign()`, `flow_cluster()` or `flow_select()`
(for example `"random"` or `"probability proportional to size"`) is written
in italics under the row label, and always in the description. Turn it off
with `plot(design, show_method = FALSE)`.

## Checking counts and documentation

`flow_check()` reports counts that cannot all be right (boxes of a split
that do not add up to the box above, reasons that do not add up to their
exclusion box, more excluded than there were) and, as notes, counts that
may be right but are worth a look. It never changes the diagram:

```r
flow_start("Assessed", n = 500) |>
  flow_exclude("Excluded", n = 100,
               reasons = c("Not eligible" = 60, "Declined" = 30)) |>
  flow_split("Randomised", "Randomised", n = 400) |>
  flow_assign("Allocation", c("Drug", "Placebo"), n = c(200, 190)) |>
  flow_check()
```

Use `required =` to check for a count unit, a date or time frame, or a tool.
For example, check only the interview step for a tool and time frame.

```r
flow_start("Participants", n = 40, unit = "people") |>
  flow_outcome("Follow-up", "Interview",
               details = step_details(tool = "Telephone questionnaire")) |>
  flow_check(required = c("when", "tool"), stages = "Follow-up")
```

This reports the missing `when` field. A field supplied through
`step_details()` on the step applies to its boxes. Each box can also
supply a field through `flow_edit()`.

## Long descriptions and exports

`flow_long_description()` lists each stage, its boxes and the connections
between them. Use the text or Markdown version in documents. Put the HTML
version next to the figure so readers can navigate its lists. Saved SVGs
have a title and a text description. [W3C guidance for complex images](https://www.w3.org/WAI/tutorials/images/complex/)

```r
cat(flow_long_description(design, "markdown"))
flow_save(design, "design.svg", device = grDevices::svg)
flow_export(design, "csv", file = "design-steps.csv")
flow_export(design, "methods", file = "design-methods.txt")
```

The step table records how each count was supplied. Use the methods text as
a draft. `flow_export(design, "croissant")` returns the collection text
recorded in the starting step as a named list for use in a dataset's
metadata. Pass `collection_stages =` to select other collection steps.
[MLCommons Croissant RAI specification](https://docs.mlcommons.org/croissant/docs/croissant-rai-spec.html)

## Counts computed from data

Counts are typed by hand unless you start the flow from a data frame. Then
each box remembers which rows are behind it, the counts are computed, and
`flow_data()` returns the rows behind any box:

```r
d <- flow_start("Assessed for eligibility", data = trial_data) |>
  flow_exclude("Excluded", reasons = list("Under 18" = ~ age < 18,
                                          "Declined" = ~ consent == "no")) |>
  flow_apply("Randomisation", "Randomised") |>
  flow_assign("Allocation", by = "arm") |>
  flow_exclude("No outcome recorded", where = ~ is.na(outcome_score)) |>
  flow_outcome("Analysis", "Analysed")

flow_data(d, "Randomised")   # the rows behind that box
flow_describe(d)             # ends "Counts were computed from the data
                             # frame `trial_data` (412 rows)."
```

- `by = "column"` (in `flow_split()`, `flow_assign()`, `flow_cluster()`)
  makes one box per value present. `labels` can fix the order, give
  readable names (`c("Ex. 1" = "exp1")`) and add planned groups with no
  rows yet (count 0); a value in the data that `labels` leaves out is an
  error, so nothing is dropped silently. A group with no rows gets no boxes
  below it unless you give `labels` for the next level too.
- `where = ~ condition` selects rows (`flow_select()`) or excludes them
  (`flow_exclude()`). Formula `reasons` in `flow_exclude()` count each row
  under the first reason it matches.
- `count = "patient_id"` in `flow_start()` counts distinct patients rather
  than rows. If one patient has rows in two boxes made from the same box,
  their counts add up to more than the box above, and studydesignflow warns.
- `flow_data()` returns a data frame when the flow started from one data
  frame, and always a named list (one data frame per source) when it
  started from several.
- `flow_from_data(data, c("site", "ward"))` draws the whole nested
  structure of a data frame, one row of boxes per column.
- `flow_edit()` changes any box's text, count or note, or a row label,
  without rebuilding the flow. Counts changed by hand are marked in
  `flow_nodes()` and listed in the description as typed, not computed.
  It does not remove boxes; change the structure with the verbs and
  `from =`.

A typed `n` always wins, and boxes made without data (typed labels) have no
rows, so counts below them stay blank rather than guessed. See
`flow_example("trial_data")`.

## Planned and actual counts

Use `planned =` for a box's target and `n =` for its actual count. When the
flow counts from data, give the target and let the data supply the actual.
Both appear in the diagram and its written description.

```r
enrolment <- data.frame(arm = rep(c("Exercise", "Usual care"), c(46, 46)))
flow_start("Enrolled", data = enrolment, planned = 100) |>
  flow_assign("Allocation", by = "arm", planned = 50)
# Enrolled reads "(planned 100; n = 92)"
```

For a protocol, supply the plan on its own. Use `flow_edit()` with
`planned = NA` to clear a target from an existing box.

## Machine-learning designs

studydesignflow documents the split you made; it never splits data at random or
fits a model. `flow_partition()` draws the split into training, validation
and test sets. From data, `by =` names the column holding each row's set;
`group = "patient_id"` checks that no patient is in two sets, and
`time = "date"` (dates or numbers, not text) checks that the sets follow
each other in time and adds each set's date range. Outcome events, asked for by TRIPOD+AI (item 20a),
are shown with every count:

```r
flow_start(c("Development data", "External validation data"),
           data = list(development, validation),
           events = ~ died_30d == 1) |>
  flow_exclude("Excluded", reasons = list("Under 18" = ~ age < 18)) |>
  flow_partition(labels = c("Training set" = "train", "Test set" = "test"),
                 by = "set", group = "patient_id", from = 1)
# boxes read e.g. "Training set (n = 763; events = 38)"
```

Without data, type the numbers: `flow_partition(labels = c("Training",
"Test"), n = c(800, 200), events = c(64, 16), group = "patient")`; the
description then says the grouping was not checked against data. External
validation is a second starting stream. See `flow_example("ml")`.

## Cross-validation and time-series grids

`flow_folds()` draws a second kind of diagram: one row per split, showing
which part of the data is used for training, validation and testing.

```r
flow_folds(k = 5, n = 82)                                  # 5-fold CV
flow_folds(cv_data, fold = "fold", group = "patient_id")   # from data
flow_folds(type = "expanding", n = 48, initial = 24, assess = 3,
           skip = 2, gap = 1, time_unit = "months")
flow_folds(sales, type = "rolling", time = "month", initial = 36,
           assess = 6, skip = 5, time_unit = "months")
flow_folds(type = "blocked", n = 60, k = 5, gap = 2)
```

Time-series designs have `initial` training periods, `assess` periods in
each test window, origins `skip + 1` periods apart, and a `gap` left out
between training and test. `initial`, `assess` and `skip` mean what they
mean in rsample's `rolling_origin()`; `gap` is an embargo, like
`assess_start = gap + 1` in its `sliding_*()` functions, not
`rolling_origin(lag =)`. Expanding windows grow, rolling windows move;
blocked cross-validation cuts time into contiguous blocks and also trains on
later data, so it does not evaluate forecasting. From data, each distinct
time value is one period and counts are computed. These grids draw the
design your settings describe, so check them against your resampling code.

Or draw the split you actually made, from a data frame with one row per
record per split; then the group and time checks are real checks of it:

```r
flow_folds(assignments, split = "split", role = "role",
           roles = c(Training = "analysis", Test = "assessment"),
           time = "week", all_times = unique(sales$week))
```

Every block carries its role as text, or is explained in a legend, so the
grid does not rely on colour. Blocks too thin to see are drawn wider than
scale, and the legend says so.
Plot, save and describe grids like flow diagrams; `flow_edit()` changes a
block's text or count (marked as typed). See `flow_example("cv")` and
`flow_example("forecast")`.

## Study timelines

Use `flow_timeline()` when the spacing between visits, phases or outages
matters. Give each named item a lane, start and end. Use equal endpoints
for an event and `kind = "gap"` for an interruption with a known duration.

```r
phases <- data.frame(
  lane = "Sequence AB",
  label = c("Treatment A", "Washout", "Treatment B"),
  start = c(0, 14, 21),
  end = c(14, 21, 42),
  kind = c("interval", "gap", "interval")
)
timeline <- flow_timeline(phases, time_label = "Days since first treatment")
plot(timeline)
cat(flow_long_description(timeline))
```

Use `Date` for calendar dates or `POSIXct` for clock times displayed in UTC.

## What it does not do

- Typed counts are drawn exactly as you type them. `flow_check()` reports
  counts that do not add up, but numbers that fit each other can still be
  wrong, and a change of unit or a group used twice can look like an error.
  With data, counts are computed, but the data must hold what the diagram
  claims.
- Box sizes come from text measured with the PDF device's standard fonts. If
  you draw with a very different font, or much smaller than the natural size,
  text can spill out of boxes.
- It does not split data or fit models: it draws and checks the split you
  made.

## Development and records

- Roadmap and dated progress log: [`ROADMAP.md`](https://github.com/batestguy/studydesignflow/blob/main/ROADMAP.md)
- Paper manuscript, replication script and submission packet: `notes/rsm-submission/` (earlier packets: `notes/compstat-submission/`, `notes/jss/`)
- Package comparison behind the design choices: `notes/jss/comparison.md`
- Released version history: [`NEWS.md`](NEWS.md)

## Licence

MIT. See `LICENSE.md` / the `LICENSE` file in the Zenodo archive.
