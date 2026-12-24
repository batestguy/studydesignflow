# studydesignflow

<!-- badges: start -->
<!-- badges: end -->

**Flow diagrams that show how the data came to be, and how the decisions were made** —
draw a study or a systematic review in R, check that the counts fit each other,
and get a full written description for readers who cannot see the figure.

| **▶ Paper film — scroll through** | **▶ Walkthrough — full captioned film** |
|---|---|
| [![Paper scroll film poster](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/studydesignflow-paper-scroll-poster.png)](https://cdn.jsdelivr.net/gh/batestguy/studydesignflow@main/web/media/studydesignflow-paper-scroll.mp4) | [![Walkthrough video poster](https://raw.githubusercontent.com/batestguy/studydesignflow/main/web/media/studydesignflow-walkthrough-poster.png)](https://cdn.jsdelivr.net/gh/batestguy/studydesignflow@main/web/media/studydesignflow-walkthrough.mp4) |
| [▶ Play the paper film](https://cdn.jsdelivr.net/gh/batestguy/studydesignflow@main/web/media/studydesignflow-paper-scroll.mp4)<br>A caption-free scroll through all 15 pages of the current paper (3 min 10 s, with music), pausing on the highlights, the main result, Table 1 and both figures. | [▶ Play the walkthrough](https://cdn.jsdelivr.net/gh/batestguy/studydesignflow@main/web/media/studydesignflow-walkthrough.mp4)<br>Builds a 100-person trial in the browser, fixes a two-source review, reads a spreadsheet in R, counts `PlantGrowth` rows, and ends with the textbook and A/B-test examples. [Captions (.vtt)](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.vtt) · [Transcript](https://github.com/batestguy/studydesignflow/blob/main/web/media/studydesignflow-walkthrough.md) · [Watch it on the site](https://batestguy.github.io/studydesignflow/articles/walkthrough.html) |

- **No-code builder (runs in your browser):** https://batestguy.github.io/studydesignflow/builder/
- **Builder demo video:** [`web/media/study-builder-demo.mp4`](https://cdn.jsdelivr.net/gh/batestguy/studydesignflow@main/web/media/study-builder-demo.mp4)

## Why another flow diagram package

A review's flow diagram normally shows how many records were kept. It does
not show how those decisions were made. studydesignflow draws that too:

- **Two reviewers on the same records**, their disagreements, and how each
  was settled, without counting the records twice.
- **Who did each step, with what tool, when, where and how**, in a numbered
  key under the figure.
- **A full description in words**, with every step and count.
- **Counts typed by hand or computed from a screening log**, with the records
  behind any box returned by `flow_data()`.
- **A check that never changes the figure**: `flow_check()` lists counts that
  do not fit each other.

## Two real reviews

Both figures are drawn from screening logs published by their authors under
CC BY 4.0.

| Kidney review ([log](https://doi.org/10.5281/zenodo.24035894)) | Classroom lighting review ([log](https://doi.org/10.5281/zenodo.24238717)) |
| --- | --- |
| [![Flow diagram of the kidney review: two reviewers screened the same 1,823 records and disagreed on 155](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/rsm-submission/figures/Fig1.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/rsm-submission/figures/Fig1.png) | [![Flow diagram of the classroom lighting review: 43 of 800 records were screened by two reviewers and 757 by one](https://raw.githubusercontent.com/batestguy/studydesignflow/main/notes/rsm-submission/figures/Fig2.png)](https://github.com/batestguy/studydesignflow/blob/main/notes/rsm-submission/figures/Fig2.png) |
| Two reviewers screened the same 1,823 records. Their votes differed on 155, and 13 of the 19 included studies came from those. | Two reviewers screened 43 of the 800 records; one reviewer screened the other 757. |

The script that draws both, its printed output and the reduced logs are in
[`notes/rsm-submission/supplementary/`](https://github.com/batestguy/studydesignflow/tree/main/notes/rsm-submission/supplementary).

It also draws trials, surveys, laboratory designs, prediction-model studies,
timelines and cross-validation folds:

- **Textbook study designs:** https://batestguy.github.io/studydesignflow/examples/textbook/
- **Study workflow gallery (25 workflows):** https://batestguy.github.io/studydesignflow/examples/workflows/
- **Function reference with pictures:** https://batestguy.github.io/studydesignflow/reference/flow_example.html

## The paper

Bannister, Ben and Mashat, "studydesignflow: an R package for showing how
screening decisions were made in systematic review flow diagrams". Submitted
to *Research Synthesis Methods* (Software Focus) on 23 December 2026; it is not
under review at any other journal. The manuscript, figures and supplement are in
[`notes/rsm-submission/`](https://github.com/batestguy/studydesignflow/tree/main/notes/rsm-submission).

## Status

| | |
| --- | --- |
| Release | 0.1.0, archived on Zenodo: [10.5281/zenodo.25059599](https://doi.org/10.5281/zenodo.25059599). The paper uses this release. |
| Since the release | `flow_check()` also gives a note when a review has more studies than reports, or a number of reports that differs from the records left. See [`NEWS.md`](NEWS.md). |
| CRAN | Not on CRAN yet. It will be submitted when CRAN reopens after 7 January 2027. |
| Tests | 13,810 checks passed, 0 failed, 10 skipped (2026-12-23) |
| Authors | Jerry Bannister (author and maintainer, ORCID [0009-0002-3302-9558](https://orcid.org/0009-0002-3302-9558)), with contributions from Esther Ben and Yusuf Strong Mashat |

The dated record of all work, including earlier versions of the paper, is in
[`ROADMAP.md`](https://github.com/batestguy/studydesignflow/blob/main/ROADMAP.md).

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

- The official PRISMA 2020 template, filled in and with links:
  [PRISMA2020](https://cran.r-project.org/package=PRISMA2020).
- Standard clinical and review flows with counts from one table and warnings
  while you build (studydesignflow reports them only when you run
  `flow_check()`): [selecta](https://cran.r-project.org/package=selecta).
- A flow chart made automatically from a dplyr pipeline, with joins:
  [dtrackr](https://cran.r-project.org/package=dtrackr).
- Pictures of existing resampling objects:
  [timetk](https://cran.r-project.org/package=timetk) and
  [spatialsample](https://cran.r-project.org/package=spatialsample)
  (seen in their help pages, not tried).

The tests behind this list, and their limits:
`notes/comparison-2026-11-25.md` and `notes/rival-test/results-2026-12-23.md`.

## Cite this software

Bannister, Jerry, Esther Ben, and Yusuf Strong Mashat (2026). *studydesignflow: Publication-Quality Study-Design Flow Diagrams in R* (Version v0.1.0) [Computer software]. Zenodo. https://doi.org/10.5281/zenodo.25059599 (concept DOI: https://doi.org/10.5281/zenodo.25059598).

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
- Paper manuscript, replication script and submission packet: `notes/rsm-submission/`
- Package comparison behind the design choices: `notes/jss/comparison.md`
- Released version history: [`NEWS.md`](NEWS.md)

## Licence

MIT. See `LICENSE.md` / the `LICENSE` file in the Zenodo archive.
