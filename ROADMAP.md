# studydesignflow roadmap

**Goal (user, 2026-11-24):** everyone can describe their data collection
process with figures, from lab experiments to surveys, scraping, machine
learning and testing. In one sentence: studydesignflow shows how any dataset came to
be. It draws publication-quality diagrams from short, pipe-able R code. This
file is the single record of the phases, what each one
delivers, how it is checked, and where it stands. It is updated at every
milestone step; the progress log at the bottom is append-only.

**Status legend:** ✅ done · 🟡 built, awaiting approval · ⏳ in progress ·
⬜ not started · ⏸ needs a decision

## At a glance

| # | Milestone | Status | Approved by user |
|---|---|---|---|
| 0 | Scaffold | ✅ public repo, CI green on 5 platforms | 2026-11-22 |
| 1 | Lab design | ✅ built, reviewed, merged into `main` | 2026-11-22 |
| 2 | Randomised trial with dropouts | ✅ built, reviewed, merged into `main` | 2026-11-22 |
| 3 | Multi-stage cluster survey | ✅ built, reviewed, merged into `main` | 2026-11-22 |
| 4 | Factorial design, pooling, several starting streams; counts from data | ✅ built, reviewed, merged into `main` | 2026-11-23 |
| 5 | Machine-learning designs, including time series | ✅ built, reviewed, merged into `main` | 2026-11-24 |
| 6 | Side-by-side test with other packages | ✅ done, merged into `main` | 2026-11-25 |
| 6b | Textbook designs: 117 listed, then drawn and graded | ✅ All 117 graded; the 46-picture core set seen and approved by the user. Source gaps stay documented. | 2026-12-09 |
| 7 | Check numbers, then describe any collection step | ✅ Features, workflow audit and targeted textbook regrading approved. | 2026-11-30 |
| 8 | Explain (long description, exports) | ✅ Pictures approved. Description structure and documentation checks verified. | 2026-12-02 |
| 9 | Time | ✅ Timeline and seven examples approved. | 2026-12-01 |
| 10 | Textbook vignettes, then gallery of 25 workflows | ✅ Textbook examples approved. All 25 workflow figures passed and were seen by the user. | 2026-12-01 (10a), 2026-12-02 (10b) |
| 11 | No-code: spreadsheet, browser form and demos | ✅ Spreadsheet and public builder verified with the documented trial and review. | — |
| 12 | Documentation, outside review, first release | ✅ Public documentation, the remaining compatible-case demos, final checks and tag `v0.1.0`. The outside `ship-reviewer` review moves into milestone 14. | 2026-12-09 |
| 13 | CRAN submission | ⏳ Not on CRAN. Four December uploads never confirmed (CRAN mail could not reach the university address). Maintainer address changed and package checked 2026-12-23; submit when CRAN reopens after 2027-01-07. See `notes/handoff-2026-12-23.md`. | 2026-12-23 |
| 14 | Journal of Statistical Software submission | Closed. Submitted 2026-12-10 (#7098), returned 2026-12-11 because CRAN submission must come first. | 2026-12-11 |
| 15 | Computational Statistics submission | Closed. Submitted 2026-12-14 (COST-D-26-01262), not accepted 2026-12-22. | 2026-12-22 |
| 16 | Research Synthesis Methods submission | ⏳ Submitted 2026-12-23 as a Software Focus article; waiting for the journal. | 2026-12-23 |

**First-release progress as of 2026-12-09:** all 14 milestones through the
first tagged release are complete (100%). The total includes the separate
textbook audit (6b). Counting CRAN and the JSS submission gives 14 of 16
(87.5%).
[Status, evidence and remaining work](notes/release-status-2026-12-09.md)

Plan revised on 2026-11-24 to follow the goal above; the evidence is in
`notes/scope-research-2026-11-24.md`. Milestones 6 to 13 replace the earlier
6 to 9 and track T (reporting-guideline templates dropped, paper examples
became part of the gallery, time-based designs became milestone 9).

**Three decisions, confirmed by the user on 2026-11-25** (yes to all three):

| # | Question | Decision |
|---|---|---|
| D1 | May the package check whether typed numbers add up? | Yes, as a separate `flow_check()` the user runs; it reports and never changes the picture |
| D2 | Is the no-code route part of the project? | Yes. Teach the spreadsheet and browser routes with worked examples and point-and-click demos. Revised 2026-12-02. |
| D3 | Start with the side-by-side test? | Yes; small, and may save building what exists |

**Order set by the user (2026-11-25):** textbook designs are tested before any
design is redrawn from a published paper.

## Locked decisions

| Topic | Decision |
|---|---|
| Name / licence | `studydesignflow` (named `DataFlow` until 2026-11-25), MIT |
| Release | Public GitHub repository from day one; CRAN later |
| Input | Short pipe-able R code, one verb per stage, verbs prefixed `flow_` |
| Counts | Typed by hand, drawn exactly as given, never checked while drawing (numbers only get thousands separators; `flow_check()`, milestone 8, will report when asked); or, optionally, computed from a data frame, each box keeping the rows behind it (decided 2026-11-23) |
| Output | A ggplot object (restyleable) plus saved PDF/PNG at the diagram's natural size |
| Stage definition | Each stage has a built-in type and a free-text label and note |
| Step types | split, apply-to-group (bracket), pool/merge, exclusion side box, cluster sampling, selection, assignment |
| Direction | Top to bottom with branches |
| Look | Text in boxes; stage names as row labels down the left margin; right-angled connectors by default |
| Large stages | Per-stage `display = "all"` / `"summary"` (summary = one box, e.g. "9 conditions each") |
| Dependencies | ggplot2 plus base R (grid, grDevices, stats, utils); boxes and brackets are our own code |
| Accessibility | Every diagram has a plain-language description, attached as alt text |
| Working method | Claude builds; the user reviews pictures and approves each milestone |

## Phases

### Milestone 0 — Scaffold ✅

**Delivers:** package skeleton (DESCRIPTION, MIT licence, roxygen2 docs,
testthat 3rd edition), git repository, pinned environment (renv),
GitHub Actions `R CMD check` workflow, `.gitignore` for the 6 MB reference
photo and scratch renders.

**Done when:** the package installs and checks locally; the public GitHub
repository exists and the CI check is green on it.

**Status:**
- ✅ Local scaffold, git, renv, CI workflow file (2026-11-22).
- ✅ Public GitHub repository `batestguy/studydesignflow` created and pushed
  (2026-11-22), author email changed to the user's university address first.
- ✅ First green CI run on GitHub (2026-11-22, run 44993834534).

### Milestone 1 — Lab design ✅

**Delivers:** `flow_start`, `flow_split`, `flow_apply` (with `over =` for
brackets), `flow_outcome`; layout engine `flow_layout()`; renderer
(`autoplot()`, `plot()`, `theme_studydesignflow()`, `flow_save()`);
`flow_describe()`; `flow_example("lab")` reproducing the hand-drawn design.

**Done when:** the rendered lab diagram looks journal-ready, Claude has
viewed it, and the user approves it.

**Checks:**
- Layout as data: no box overlaps, each split parent centred over its
  children, each bracket spans exactly its sources, every arrowhead lands on a
  box, no line or bracket passes through a box, row labels sit left of all
  boxes.
- Irregular designs (partial splits with `from =`, uneven branches, brackets
  over sources on different rows) under the same checks.
- Exact wording of the lab description.
- Picture snapshot of the lab diagram (local only; skipped on CI because
  fonts differ between machines).
- `devtools::check()`: 0 errors, 0 warnings, 0 notes.

**Status:** built, two review rounds passed (see log). Lab diagram renders at
6.75 × 6.26 in. Approved by the user on 2026-11-22 and merged into `main`.

### Milestone 2 — Randomised trial with dropouts ✅

**Delivers:** `flow_assign` (arms, `method = "random"` etc.),
`flow_exclude` (side box with reasons and counts), side-box layout to the
right of the arrow it hangs off; a CONSORT-style trial example.

**Done when:** a trial diagram with screening exclusions, randomisation into
arms, and losses to follow-up renders cleanly and the user approves it.

**Checks:** side boxes don't cover arrows or other boxes; exclusion reasons
and counts described in the alt text; validator requires every exclusion to
have a parent.

**Status:** built and reviewed (2026-11-22). Example follows the CONSORT
2025 flow diagram (Hopewell et al., BMJ 2025;389:e081123,
doi:10.1136/bmj-2024-081123) with invented numbers. Picture approved by the
user on 2026-11-22; merged into `main`.

### Milestone 3 — Multi-stage cluster survey ✅

**Delivers:** `flow_select` (sampling/selection, `method =`),
`flow_cluster` (cluster sampling), and `display = "summary"` for stages too
large to draw box by box.

**Done when:** a multi-stage survey (e.g. regions → districts → households
→ respondents) renders on one page using summary rows, and the user approves.

**Checks:** a summary stage draws one box per parent; the layout warns for
rows over about 20 boxes and now points to `display = "summary"`.

**Status:** built on branch `m3-survey` (2026-11-22). Example
`flow_example("survey")`: an invented two-stage household survey in the
style of a Demographic and Health Survey. Natural size 7.50 x 10.24 in at
9 pt; scaled to a 6.5 in text width the text is about 7.8 pt. Reviewed;
picture approved by the user on 2026-11-22; merged into `main`.

### Milestone 4 — Factorial design, pooling, several starting streams; counts from data ✅

**Delivers:** crossing splits (every level of one factor under every level
of another); `flow_pool` (several sources merging into one box with
converging arrows); several starting boxes in one diagram whose streams run
side by side and later join. The last one unlocks systematic reviews
(PRISMA 2020: databases and other sources in two columns), case-control
studies (cases and controls from different sources), external validation
datasets, and mixed-methods designs.

**Done when:** a 2 x 2 factorial with a pooled analysis and a two-stream
diagram that joins render cleanly, and the user approves.

**Also delivers (added 2026-11-23, user decision):** an optional data mode.
`flow_start(data =, count =)` stores the data once; `by =`, `where =` and
formula `reasons` compute counts; `flow_data()` returns the rows behind any
box; `flow_from_data()` draws a data frame's nested structure; `flow_edit()`
changes labels, counts, notes and row labels afterwards (edited counts are
marked as typed).

**Checks:** validator requires at least two sources per pool; pooled boxes
centred under their sources; parallel streams keep their own rows and
exclusion boxes without overlap; no crossings; random stress test extended.
Data mode: counts equal the rows (or distinct values) of the right subsets;
typed flows unchanged.

**Status:** built on branch `m4` (2026-11-23). Examples
`flow_example("review")` (PRISMA 2020 style), `"factorial"` and
`"trial_data"`. Independent review passed after fixes; pictures approved by
the user on 2026-11-23; merged into `main`.

### Milestone 5 — Machine-learning designs, including time series ✅

**Delivers:** dataset splits (train / validation / test) including grouped
splits (all records of a patient or site on one side) and time-ordered
splits (older data for training, newer for testing); external validation on
a second dataset; participant flow for prediction-model studies following
TRIPOD+AI item 20a (numbers and outcome events per analysis); a new grid
drawing for cross-validation folds (rows = folds, blocks = train / test),
which is a second diagram type next to the flow diagram. Added by the user
(2026-11-23): time-series designs in the grid, namely expanding-window and
rolling-window evaluation (initial training window, forecast horizon, step
between forecast origins, gap between training and test) and blocked k-fold
for time-ordered data. Principle: studydesignflow documents a split the user
already made; it never splits data at random or fits models. Anything drawn
from data stays editable by hand, with hand-typed counts marked as typed.

**Done when:** a model-development flow with a grouped split and external
validation, a 5-fold cross-validation grid and a time-series evaluation grid
render cleanly and the user approves.

**Checks:** the description says which data were used for what and that test
data were kept apart; fold grids are tested as data like the flow layout
(blocks add up to the data, test windows never overlap training, gaps sit
between them, time order kept).

**Status:** built on branch `m5` (2026-11-23): `flow_partition()`, outcome
events, `flow_folds()` fold grids (k-fold, blocked, expanding and rolling
windows) with `grid_layout()`, examples `"ml"`, `"cv"` and `"forecast"`.
Reviewed independently twice; findings fixed 2026-11-24, including grids of
the user's own split assignments. Approved by the user 2026-11-24.

### Milestone 6 — Side-by-side test ✅

**Delivers:** an honest written comparison, and a plan adjusted to it.

**Steps:**
1. Confirm D1 to D3 with the user (done 2026-11-25: yes to all).
2. Install `selecta`, `flowchart`, `dtrackr`, `consort` and `TrialFlowR` into
   a separate library in `dev/complib/` (git-ignored). Never into the renv
   project library. Record the versions.
3. Draw the same eight designs in each tool that claims to support them:
   parallel trial, PRISMA review with two streams, factorial with
   recombination, cluster household survey, nested lab design, grouped ML
   split with external validation, scraping to a labelled set, two-annotator
   labelling. Keep every script and picture.
4. Score each on: can it say it truthfully; lines of code; counts from data;
   catches a planted number that does not add up; editable after drawing;
   restyleable; description for screen readers; output formats; readable at
   page width.
5. Settle the open questions in section 6 of the research note that a test can
   settle (`triageR`, fold-grid packages).
6. Write `notes/comparison-<date>.md`, rewrite "Positioning" below, show the
   user.

**Done when:** the user has read the comparison and decided to keep, cut or
change milestones 7 to 12. If another package already does most of milestone
7, say so plainly and propose joining or building on it.

### Milestone 6b — Textbook designs ✅

**Delivers:** the designs taught in applied classical-statistics textbooks,
from one-sample and paired designs through every kind of ANOVA layout to
multilevel, longitudinal, case-control and survey designs, each drawn with the
package as it is and graded. No package code changes.

**Files:** `notes/textbook-designs.md` (method, grading, vignette rules),
`notes/textbook-designs-list.md` (the list), `.csv`, `.R` (the source of the
list) and `-output.txt`.

**Steps:**
1. ✅ List: 117 designs (46 core, 53 extended, 18 edge), each with a data set,
   a source where the help page names one, counts computed from the data, what
   the picture must say, and a prediction written before testing.
2. ✅ List approved by the user (2026-11-25), nothing added or dropped.
3. ✅ Sources, as far as they can be read. Help page of every core design read in full (23 state how units
   were assigned or chosen, 15 partly, 8 are silent). Books not read; two open
   sources were tried and could not be opened. Extended and edge help pages
   read in full (2026-11-26): 9 stated, 39 partly, 23 silent; H08 and H14
   name no source. Still to do: the designs listed without data.
4. ✅ Answer keys for the 46 core designs, written before drawing
   (`notes/textbook-keys.R`, `.csv`, `-output.txt`): structure, what is left
   open, and numbers implied by it; 46 of 46 agree with the data.
5. ✅ Draw, blind-read, grade: core done (31 true, 15 incomplete, 0 misleading in
   their best version; plain versions 26, 17, 3); extended and edge done
   (best 68, 3, 0; plain 47, 14, 10).
6. ✅ `notes/textbook-results-2026-11-25.md` (core) and
   `notes/textbook-ext-results-2026-11-26.md` (the other 71): grades beside
   predictions, and what they change.

**Done when:** all 117 have a grade, or "source not read", and the user has
seen the core pictures.

**Status:** all 117 designs have a grade and the answer keys agree with the
data. The user confirmed the full 46-picture core set on 2026-12-09, closing
the audit. The source gaps recorded in `notes/textbook-designs.md` stay
visible: books were not read and two open sources could not be opened. Six
core designs (C04, D05, D15, H04, I03, J03) sit outside the published review
sets; their grades come from the 117-design audit.

### Milestone 7 — Check numbers, then describe any collection step ✅

**Delivers:** every step can say what went in and in what unit, what was done,
who or what did it, when, and what came out or was lost. Built in this order,
each with tests, a picture the user approves, and a description that reads
correctly. Names below are proposals, settled in the design of each part.

| Part | What | Proposed form | Watch for |
|---|---|---|---|
| 7-0 Number check 🟡 (first; moved from milestone 8 on 2026-11-25) | Numbers that do not add up, reasons that do not sum, splits larger than their parent | `flow_check()`, run by the user; reports, never edits or blocks | Designed with 7a and 7b: copies and changes of unit must not be reported |
| 7a Copies (after 7i) ✅ approved 2026-11-26 | Every branch gets all the items (annotators, models, replicated tests, cloning in target-trial emulation) | `flow_copy()`, marked in the picture by more than colour, described as "each receives all 2,000 records" | Data mode: rows shared, pools of copies count distinct items; no warning about shared ids here |
| 7b Units (✅ done, approved 2026-11-27) | What each number counts | `unit =` on every verb; "(40 sites)" in place of "(n = 40)" | Default output must not change; `count =` in data mode |
| 7c Step details (✅ done, approved 2026-11-27) | Tool or instrument, who, dates, method | `step_details(who, tool, when, where, how)` given to `details =` on every verb and `flow_edit()`; per step, or per box where it differs (user, 2026-11-27); drawn as a numbered key (user, 2026-11-27); always in the description | Long text; layout height |
| 7d Physical and data steps (✅ done, approved 2026-11-27) | A step is done to things or to data | `kind =` per step, per box where it differs; data boxes get a dashed edge, lines stay solid; key explains dashed only (user, 2026-11-27) | Never colour alone; dashed already means gap in grids |
| 7e Linking (✅ approved 2026-11-29) | Two sources joined record by record | `flow_link()`: linked pairs plus unmatched from each side; typed counts or exact keys | GUILD read; one-to-many links; user-entered matching-error estimates |
| 7f Shared groups (✅ approved 2026-11-29) | One group in two analyses | `flow_pool(groups = ...)` accepts groups that share source boxes | Matching references identify shared pool membership; separate pools retain their lines |
| 7g Loops (✅ approved 2026-11-30) | Repeat until (label, check, improve; retries) | `flow_loop()` draws a return arrow, stopping rule, and reported rounds | Loop annotations preserve counts and source rows; one sentence per loop |
| 7h Planned and actual (✅ approved 2026-11-30) | One diagram for protocol and report | `planned =`; "(planned 100; n = 92)" | Data mode fills the actual number |
| 7i Method in the picture ✅ (added 2026-11-25, second; default on, user 2026-11-26) | How units were assigned or sampled, shown in the figure and not only in the description | `show_method =` on the layout, on by default | Changed four approved pictures (trial, survey, factorial, trial_data); reviewed and accepted |

| 7j One measurement box (added 2026-11-26 by the user; ✅ done, approved 2026-11-27) | When the same outcome is measured at the end of every branch, draw it once: one box, with arrows from every branch pointing into it, instead of the same box repeated under each branch (seen in D06: eight "Decrease in volume" boxes) | automatic in `flow_outcome()` (user, 2026-11-26: "the only time it shouldn't go to [one box] are repeated measurements and MANOVA"); repeated measurements detected from copies above, several outcomes declared by the user; branches with their own different counts kept separate until the user has seen pictures; converging arrows as in pools, but a measurement, not a pooling of units (own edge kind, described as "measured in every branch", not counted as a pool by `flow_check()`) | Not for designs where the measurement itself differs: repeated measurements of the same units (visits, periods, ages) and several outcomes on the same units (MANOVA) need a different picture: which units, how many times or how many outcomes. Recorded here; designed with 7b units and milestone 9 (time). The lab reference photo draws "600 each" under every branch: keep that possible |

**Order (user, 2026-11-25):** 7-0 with the description faults, 7i, 7a, then the
rest. The 71 extended and edge textbook designs are tested after 7a.
**2026-11-26 (user):** 7j next, before 7b.

**Checks:** existing diagrams identical (`dev/m5_reg.R` and `dev/m5_cmp.R`, 323
designs); stress test extended with copies, links, shared groups and loops
(0 overlaps, 0 lines through boxes); data-mode numbers checked against base R;
independent review.

**Done when:** all ten workflows in `notes/workflow-test.R` draw truthfully
(time axes excepted, milestone 9), the script is rewritten to use the new
steps, the core textbook designs that 7a to 7h were meant to fix are graded
again (milestone 6b), and the user approves the pictures.

### Milestone 8 — Explain ✅

**Delivers:**
1. `flow_check()` extended (its number check moved to 7-0): missing units,
   dates or tools. It reports; it never edits or blocks.
2. A long description as a nested list (text, Markdown, HTML), beside the
   short alt text, following the W3C complex-images tutorial; title and
   description inside saved SVG files.
3. Exports from the same object: a step table (CSV), methods text to edit, and
   Croissant RAI fields (names verified first). Exports mark typed, computed
   and missing values.

**Done when:** the checks catch every planted documentation mistake and
report none in complete examples. Verify the SVG titles and descriptions,
their linked IDs, and the HTML description lists for the three review diagrams.
These checks passed and the pictures were approved.

### Milestone 9 — Time ✅

**Delivers:** a third diagram type on a real time axis (calendar time, or time
since entry): panel waves with refreshment and attrition, crossover periods
and washout, stepped-wedge switch-over, platform trials, repeated scraping,
sensors with outages, study windows around an index date (Schneeweiss
framework). Axis to scale, breaks marked, every bar named by text.

**Before building:** read Schneeweiss et al. 2019, the CONSORT stepped-wedge
extension and the SPIRIT schedule figure; look at `swcrt` and `steppedwedge`.

**Done when:** each design above draws on a correct axis checked as data, and
the user approves.

### Milestone 10 — Textbook vignettes, then gallery of 25 workflows ✅

**10a. Textbook vignettes first.** Regrade all 117 textbook designs with the
finished package; write ten vignettes, one per family A to J, from the core
designs graded true; publish the rest as unsupported with the reason.

**Form of the examples (user, 2026-11-26).** One long examples page, not one
page per family: a table of contents, sections by topic, each example with a
sentence on the design, clearly commented code, the picture and the
description, in the manner of the tidyverse, table1 and gtsummary sites.
About 30 textbook designs, each different, loaded from R datasets so the
counts come from the data; then about 20 redrawn from published papers (the
user approves a shortlist; every number traced to the paper). Written after
the features they need (copies, time, explanation), in the plan's order.

**Gate:** The user approved the 10a examples on 2026-12-01 and the 11 openly
licensed papers before their workflows were drawn.

**10b. Gallery.**

The acceptance test for the goal. Each has code, picture, description, source
(invented, or citation and DOI), and a result: passes, or listed as
unsupported with the reason. At least eight are redrawn from open-access
papers the user approves from a shortlist.

| Family | Workflows |
|---|---|
| Lab | reference culture design; samples to assay with replicates; omics batches |
| Animal and field | animal study with cages; nested ecological sampling; split-plot field trial |
| Trials | parallel; crossover; stepped-wedge |
| Surveys | cluster household; panel with refreshment; mixed web and phone with dispositions |
| Interviews and reviews | interviews and focus groups; sequential mixed methods; systematic review |
| Web | scrape to labelled set; repeated scraping; API collection with limits |
| Sensors and records | sensors with outages; two linked registers; cohort from health records |
| Labelling, ML, testing | double labelling with adjudication loop; prediction model with external validation (checked against TRIPOD+AI); language-model evaluation (prompts, models, raters); software or A/B test |

**Done when:** all 25 have a result and the user has seen each picture.
This was confirmed on 2026-12-02.

### Milestone 11 — No-code ✅

**Delivers:** first a spreadsheet template (one row per step) and a reader
that turns it into a diagram, with error messages that name the row; then a
web form that runs in the visitor's browser (Shinylive on GitHub Pages),
showing the R code it used. Data stay on the visitor's computer. Check keyboard
use and verify zero axe violations on every view (WCAG 2.2 AA).

**Done when:** the spreadsheet and published browser form reproduce the
documented examples. The public guide includes a captioned point-and-click
demo, its written steps, and runnable R for the same design. Verify the
documented paths for drawing, reading, viewing code and downloading a
diagram, and show which cases require R.

The spreadsheet phase uses UTF-8 CSV, with a blank template and examples
for a trial and a systematic review. The browser form uses the same flow
functions and shows the exact R calls. See the
[preview and publishing instructions](web/README.md), the
[trial walkthrough](notes/study-builder-demo.md), and the
[builder documentation checks](notes/milestone-11-usability.md).

**Status (2026-12-03):** completed and verified on the public site. The
captioned walkthrough covers the blank-form trial and edited review.
[Public builder](https://batestguy.github.io/studydesignflow/builder/)

### Milestone 12 — Documentation, outside review, first release ✅

**Delivers:** a pkgdown website with Getting Started, task guides, worked
vignettes, a single browsable textbook example gallery, the workflow and
published-study gallery, a grouped function reference, and point-and-click
demos linked to the R code for each compatible case. Keep the comparison
with other packages and publish the current limits. The outside review
(OpenCode `ship-reviewer`) and tagged release follow the documentation
build and checks. The [documentation plan](notes/documentation-plan.md)
sets the article order, coverage and acceptance checks.

**Status (2026-12-09):** complete. The public site, both galleries, the
grouped reference and the browser builder were live and checked. The last
compatible-case demos are published: **Try a survey** (cluster sample with a
summary box, counted in villages, households and respondents) and **Try a
split** (training, validation and test counts from patient records), each
with written steps, field values, R code and count assertions in the
[browser and spreadsheet guide](vignettes/articles/browser-and-spreadsheet.Rmd).
Version `0.1.0` is packaged and tagged `v0.1.0`, with the release recorded in
`NEWS.md`.

The outside `ship-reviewer` review is the one item this milestone hands on:
it needs an interactive OpenCode session, so it becomes the first step of
milestone 14, before the JSS manuscript is assembled. The roadmap's open
risk about a cross-family review is unchanged until it runs.
[First-release status](notes/release-status-2026-12-09.md)

### Milestone 13 — CRAN submission ⏳ (submitted, confirmation pending)

A separate decision, taken after milestone 12. JSS prefers software that is
available from a standard repository rather than only GitHub, so this
decision now sits directly in front of the submission.

### Milestone 14 — Journal of Statistical Software submission ✅

**Delivers:** a software paper, its source package and reproduction materials
submitted to the *Journal of Statistical Software*. The [journal submission
handoff](notes/documentation-handoff.md#journal-submission-handoff) gives the
current state, instructions, references, and completion checks for each phase.

| Phase | Deliverable | Status |
| --- | --- | --- |
| 1. Shared comparison | Reproduce the published `vtree` trial, then compare a cluster survey and a prospective model evaluation using common inputs and a written answer key. | Three cases run. Independent review goes in phase 3. |
| 2. Release and CRAN decision | Verify a public install of the exact source version, check the package for CRAN, and record the distribution decision for milestone 13. | Public `v0.1.0` verified; `--as-cran` 0/0/2 NOTEs. Archive rebuilt from current source (credits + ORCID included) for the submission packet. CRAN submission itself awaits author approval. See `notes/jss/verification-2026-12-10.md`. |
| 3. Reproduction and outside review | Produce `code.R` and `code.html`. Have an outside reader reproduce the paper's results and check the comparison. Run the planned OpenCode `ship-reviewer` review with a reviewer from a different model family and record the findings. | Clean-room reproduction passed (~35 s, all assertions); `code.html` generated. Outside review **omitted by corresponding author's instruction** (2026-12-10); self-review recorded in `notes/jss/self-review-2026-12-10.md`. |
| 4. Manuscript | Prepare the JSS-style PDF and check its claims and results against the evidence. Byline order (corresponding author, 2026-12-10): Jerry Bannister, Esther Ben, and Yusuf Strong Mashat. | Compiles (9 pp.); affiliations, Bannister ORCID (0009-0002-3302-9558), CRediT (Ben/Mashat: ideas; Bannister: built it) and all bibliography entries verified from DOI records. Packet in `notes/jss/submission/` shown to authors before submission. |
| 5. Submission | Send the checked PDF, software, reproduction materials, and required data or access instructions after author approval. | Submitted 2026-12-10 via JSS OJS, submission #7098 (20 files: PDF manuscript, source tarball, LaTeX source, figures, replication materials). Awaiting prescreening. |

**Done when:** the journal's submission receipt and the versions of the
submitted materials are recorded. [JSS submission requirements](https://www.jstatsoft.org/about/submissions)

### Scope rules

- Every addition must answer "how did the data come to be?" and be needed by
  at least two gallery workflows.
- Left out on purpose: ready-made guideline templates (they exist elsewhere),
  causal diagrams (`ggdag`), free drawing, choosing a design or sample size,
  making splits or fitting models.

## Positioning (tested side by side 2026-11-25)

Evidence: `notes/comparison-2026-11-25.md` (with the limits of the test: the
grader built this package and knows it best). In short:

- **Ours after the test:** designs with many levels that rejoin, several kinds
  of source kept apart, outcome events, sampling stages, one picture type
  across fields, a restyleable ggplot, a written description.
- **No longer ours alone:** pooling a factorial one factor at a time
  (`selecta`), copies and joins (`dtrackr`, for data in R), pictures of folds
  (`timetk`, `spatialsample`, `blockCV`, `mlr3spatiotempcv`).
- **Others are better at:** warning about wrong typed numbers (`selecta`),
  PRISMA 2020 (`PRISMA2020`), following an R data pipeline (`dtrackr`).

### Earlier positioning notes (2026-11-22, corrected 2026-11-24)

**Correction (2026-11-24).** The 2026-11-22 note missed `selecta` (CRAN,
0.6.1): piped code, typed or computed counts, several converging sources,
split and recombine, factorial designs, arithmetic checking, and CONSORT,
STROBE, STARD, PRISMA and MOOSE layouts. Several things listed below as
studydesignflow's own are therefore shared. A search of its source found no
training/test splits, outcome events, fold grids or alternative text (see
`notes/scope-research-2026-11-24.md`); milestone 6 tests this properly. The
2026-11-22 note, kept for the record:

Other R packages that draw study-flow charts: `consort`, `flowchart` (on
CRAN since February 2024, pipe verbs `fc_filter`, `fc_split`, `fc_merge`,
`fc_stack`), `visR` (attrition charts), `GroupCONSORT` (per-site counts) and
`PRISMA2020` (systematic reviews, built on DiagrammeR). Most build CONSORT
or attrition charts and compute counts from a data frame.

Where DataFlow differs: design-shaped diagrams beyond attrition (nested
splits, brackets that rejoin groups, summary rows, cluster sampling); output
is a restyleable ggplot; every diagram carries a plain-language description
as alt text; layout tested as data (no overlaps, no lines through boxes,
random stress tests). Where others are ahead: counts computed from data, a
CRAN release, more users and a longer track record.

**Decision (user, 2026-11-23):** yes to an optional data-driven mode that
computes counts from a data frame, built in milestone 4; typed counts stay as
they are. A diagram drawn from data stays fully editable (`flow_edit()`),
since the data may not reflect the whole design.

## Known limitations (current)

- Typed counts are drawn as typed; `flow_check()` reports what does not add
  up, but a clean report does not show the numbers are right. It skips
  comparisons across a change of unit only when the units are given
  (`unit =`, part 7b); without them it still reports correct designs whose
  boxes count another unit (textbook designs D08 and E04, written before
  7b), and after an exclusion a next box that counts fewer of another unit
  is reported as a problem. Fold grids are not checked.
- Units (part 7b) are used as given: no singular or plural ("1 sites"),
  no translation. A box with a unit under a box without one counts as a
  change of unit, so `flow_check()` does not compare them. A box joined
  from boxes of different units (pool, bracket, outcome) has no unit unless
  given one; an outcome keeps one box per branch when the branches' units
  differ. A pool of sources that count different columns (data mode)
  counts the flow-level `count`, or rows. A custom `count_format` without
  "n = {n}" or `{unit}` drops the unit. A step's unit is inherited by every
  step below until changed, so forgetting `unit =` at a change of quantity
  labels the new count with the old unit. An exclusion box in data mode counts as the box it hangs off
  (`flow_exclude()` has `unit =` but no `count =`). `flow_from_data()` has
  one `count` for the whole flow, and fold grids have no units.
- A note whose lines start in lower case is described as one wrapped
  sentence, so a list of lower-case items on lines of their own is read
  without commas. In data mode counts are computed, but only for steps given
  `by =`, `where =`, formula `reasons`, or (apply, outcome, pool) no `n`;
  boxes made without data have no rows and counts below them stay blank.
  A typed exclusion in data mode also blanks the counts below it.
- In data mode, formula reasons count a row under the first reason it
  matches; with `count =` a column, reason counts need not add up to the
  box count (a person can have rows under two reasons), and boxes made from
  one box can share a person, so their counts add up to more than the box
  above (a warning says so).
- In data mode, a box with no rows (a planned group) gets no boxes below it
  unless `labels` are given for the next level. Values of a `by` column
  that print alike (0.3 and 0.1 + 0.2) are one group.
- `flow_edit()` changes text and counts only; boxes and branches cannot be
  removed or moved after they are built (use `from =` and the verbs).
- Every cell in the spreadsheet and browser routes is text, so the number of
  boxes a summary stage stands for cannot be given as a number
  (`labels = 12` in `flow_cluster()`). `{k}` in the summary label then
  counts one label and reads "1 villages selected". Type the count into the
  summary text, or use R.
- Box sizes are measured with the PDF device's standard font metrics. Other
  font families trigger one warning and may not fit their boxes exactly.
  Drawing far below the natural size can make text spill out of boxes.
- Top-to-bottom diagrams only.
- Several starting boxes and pools exist (milestone 4). A box can feed only
  one pool per call, so overlapping pools (for example both margins of a
  factorial design) are not supported.
- A pool whose sources sit either side of another line that continues
  downward (another stream, or interleaved `groups =`) crosses that line;
  the random test found such crossings in 22 of 800 layouts. Lines never
  pass through boxes.
- Outcome events are shown in flow boxes only, not in exclusion boxes.
- `flow_partition()` checks groups and time order only in data mode with
  `by =`; typed `group` and `time` are described as not checked. With
  `time`, the sets must be given in time order (`labels`).
- Fold grids draw time on a linear scale of periods (one period per
  distinct time value in data mode, however far apart the values are; the
  description says when the spacing is not regular). Very narrow blocks are
  drawn wider than scale, which the legend and the description say.
- Expanding, rolling and blocked grids draw the design their settings
  describe; they do not check the user's resampling code. Grids of the
  user's own assignments (`split =`, `role =`) do check it, but time values
  in no split are drawn only when `all_times` is given, and the warning
  that some may be missing relies on a step longer than usual.
- With `time`, own assignments must have training before validation before
  test in every split, so blocked cross-validation assignments can only be
  drawn without `time`.
- The group check of `flow_partition()` covers the boxes of one call, not
  sets made by separate calls on separate streams.
- `flow_edit()` on a fold grid changes block text and counts only (a fold's
  count changes in every split); the
  windows themselves are changed by calling `flow_folds()` again.
- Descriptions of repeated box names in parallel streams can be long
  ("Reports assessed for eligibility under Reports sought for retrieval
  under Records screened").
- `display = "summary"` works for steps that split boxes (`flow_split`,
  `flow_assign`, `flow_cluster`); the summary box shows a count, not the
  names of the boxes it stands for.
- Large designs can still exceed a page at 9 pt (the survey example is
  7.5 x 10.2 in); journals scale figures, or use a smaller `base_size`.
- Exclusion boxes always sit to the right of the line they hang off. Long
  reasons are not wrapped, so many wide exclusion boxes make wide diagrams.
- Reasons are listed with an ASCII "- " and a fixed "(n = ...)" (or
  "(5 households)" with a unit); they do not follow `count_format` or
  `side_format`.
- Where a bracket joins boxes that have exclusion boxes below them, the join
  is drawn as a plain horizontal line under the exclusion boxes (no end
  ticks).
- One measurement box (`flow_outcome()`, part 7j): repeated measurements are
  recognised only from copies (`flow_copy()`). Visits or periods drawn as
  ordinary splits are joined into one box; give `join = FALSE` for them.
  A pool of one copy with a split child of the sibling copy is also joined
  by mistake (start, copy c1/c2, split c2 into p/q, pool c1 + p, outcome:
  joins the pool and q).
- In data mode, branches join only when their computed counts happen to be
  equal (arms of 20 and 20 join as one box of 40; 20 and 21 do not).
- `flow_check()` accepts a joined count equal to the total or to any one
  branch, without saying which it took.
- The textbook scripts in `notes/` were graded with the pictures drawn before
  part 7j (one outcome box per branch); run today, some of them draw one
  shared box instead. The grades stand for the old pictures.
- Step details (part 7c): five fixed fields (who, tool, when, where, how),
  each one piece of text; no dates as dates, no structured people or
  tools. A box's own details are listed on their own, not merged with
  those of its step. Key headings use the row label of a step (its name
  when the label is hidden), and for boxes the name from the
  description, which can be long ("All members listed under 20 per village
  under Village B"). The key wraps at spaces only, so one very long word
  runs past the width (the diagram widens to hold it), and it is at least
  3 inches wide, so under a narrow diagram it is wider than the boxes. A
  box marker goes after the last line of a multi-line label. Step markers
  are drawn also with `row_labels = FALSE`. Drawing with details lays the
  flow out twice (to number the boxes left to right). `flow_check()` does
  not look at details, fold grids take none, and nothing is exported yet
  (milestone 8; the Croissant field names are still to be verified).

## Open risks

- Reviews so far were by the same model family as the builder; a
  cross-family review is advisable before the first public release.

## Progress log

Newest last. One entry per working step: what changed, how it was checked,
what is still open.

### 2026-11-22 — Milestone 0: scaffold
- Package skeleton written by hand (the usual helper names the package after
  the folder, which is not a valid package name). MIT licence, roxygen2,
  testthat 3e.
- renv project library; test tools (testthat, vdiffr) recorded in the lock
  file; `renv::status()` reports a consistent state.
- GitHub Actions check workflow added, with renv switched off on CI.
- Reference photo and `dev/` scratch folder are git-ignored; confirmed never
  committed.
- Commit `3cea810` on `main`.

### 2026-11-22 — Milestone 1: lab design built
- Verbs, layout engine, renderer, description and the lab example on branch
  `m1-lab-design` (commit `95a689c`).
- Design choices beyond the hand drawing: right-angled connectors (straight
  arrows available), counts as "(n = 50)" on a second line (format
  configurable), light grey fill on outcome boxes, wider gap between groups
  than between single boxes.
- Checked: 97 tests passing, `devtools::check()` 0/0/0, picture viewed.

### 2026-11-22 — Milestone 1: review round 1 and fixes
- Independent review confirmed all claims for the lab design and found
  problems in irregular designs: a long arrow could pass through an unrelated
  box; a bracket source on a higher row was left unconnected; large or
  decimal counts were rounded to 7 digits; descriptions were ambiguous for
  repeated labels and partial splits; an unknown font flooded warnings; the
  picture snapshot would fail on CI.
- Fixed in commit `636e896`: the layout reserves room for long connectors
  and bracket drop lines; counts keep 15 significant digits; descriptions
  name boxes by their parent ("Batch 1 under Type A"); stricter input checks;
  one font warning; snapshot skipped on CI.
- Each fix has a regression test; the new layout tests were confirmed to fail
  against the old code. 132 tests passing; `devtools::check()` 0/0/0.

### 2026-11-22 — Milestone 1: review round 2
- Focused re-review: all nine findings fixed; 400 randomly generated designs
  gave 0 overlaps and 0 lines through boxes; descriptions read correctly.
- Closed the last gap it noted: the crossing test now also covers bracket
  lines (commit `053a91d`).
- Open: user approval of the lab picture; go-ahead for the public GitHub
  repository.

### 2026-11-22 — Milestone 1 approved; public repository
- User approved the lab picture and gave the go-ahead for a public
  repository at `github.com/batestguy/DataFlow`.
- Author email changed from a personal address to `jzbannister@atbu.edu.ng`
  in DESCRIPTION, and in the author/committer fields of all earlier commits
  (rewritten before the first push, so nothing public changed). Commit ids
  in the log entries above refer to the old history; the new ids are:
  `3cea810` → `4f052ee`, `95a689c` → `1ecaf5b`, `636e896` → `868c061`,
  `053a91d` → `339381a`, `8d99630` → `48537fc`, `4d405c9` → `1e4a1b1`.
- `m1-lab-design` merged into `main`; both branches pushed.
- Open: result of the first CI run on GitHub.

### 2026-11-22 — Author name
- Author in DESCRIPTION set to Jerry Bannister (aka batestguy), at the
  user's request. Future commits in this repo use the same name.

### 2026-11-22 — First CI run green
- Pushes did not start the check workflow (0 runs after three pushes,
  although Actions was enabled and the workflow active). Added
  `workflow_dispatch` and started it by hand: run 44993834534 passed on all
  five platforms (macOS, Windows, Ubuntu release, devel, oldrel-1).
- Open: whether pushes now trigger runs on their own.

### 2026-11-22 — Push-triggered CI fixed
- Symptom: GitHub received every push (repository activity log) and other
  apps got check suites, but Actions created none for 7 pushes to `main`.
  Not explained by GitHub status (all operational), branch or path filters,
  token type, or turning the workflow off and on.
- Adding a second, minimal `on: push` workflow made both it and
  `R-CMD-check` start on that push; after removing it, an ordinary push
  started `R-CMD-check` by itself (run 44996079146, green on all 5
  platforms). Root cause on GitHub's
  side not established: most likely the push trigger was not registered for
  the new repository until a workflow file was added.
- The empty test commits (`3661372`, `88a62a9`) and the temporary workflow
  stay in history.

### 2026-11-22 — Milestone 2: trial design built
- New verbs `flow_assign()` (a split that records how boxes were assigned,
  e.g. randomly; shown in the description only) and `flow_exclude()`
  (exclusion box to the right of the line leaving each end box, with
  optional reasons and counts; the flow continues below the same boxes).
- New `row_label =` argument on `flow_split`, `flow_apply`, `flow_outcome`,
  `flow_assign` (`""` hides a row label). `flow_example("trial")`: an
  invented two-arm trial in the CONSORT 2025 layout.
- Layout: each exclusion has its own row; the exclusion box is reserved in
  its parent's outline so neighbouring branches make room for it; lines
  that branch out below a parent with exclusion boxes, and brackets below
  them, start under the exclusion boxes.
- Description: "Excluded (n = 112) after ...: reason (n = 68), ...";
  "randomly assigned to"; note lines joined with "; ".
- Checked: 244 tests pass (112 new); `devtools::check()` 0/0/0; lab
  picture snapshot unchanged; 9 awkward trial designs and 400 random designs
  mixing all steps (795 exclusion boxes) gave 0 overlaps and 0 lines
  through boxes in both connector styles. Random testing found two bugs
  (a line to a lower exclusion box crossing a neighbour's exclusion box;
  child lines skipping a row crossing their parent's own exclusion box),
  both fixed; their regression tests were confirmed to fail without the fix.
  Pictures viewed: the trial and all awkward designs.
- Open: independent review; user approval of the trial picture.

### 2026-11-22 — Milestone 2: review and approval
- Independent review (same model family) re-ran 244 tests and the check
  (0/0/0), reproduced the 400-design stress result, ran its own wider random
  designs (five seeds, varied font sizes and gaps: 0 problems) and hand-built
  awkward cases, and confirmed milestone 1 layouts are identical to `main`
  on 200 random designs. It could not check the claim that the regression
  tests fail without the fixes (single commit); that was checked in-session
  by swapping the old layout code back in (1 crossing each).
- Fixed from the review: CONSORT citation volume 388 -> 389 (verified
  against the BMJ record) with DOI; named reasons with a missing count are
  refused (the description read as if one count covered two reasons);
  `flow_exclude(stage = "")` refused; note lines joined with ", " in
  descriptions (was "; ", the same as the count separator); describe copes
  with objects that have no reasons table; CLAUDE.md and the known
  limitations brought up to date.
- Not changed (recorded as limitations): reasons ignore `count_format`; no
  wrapping of long reasons; the wide-row warning ignores exclusion boxes.
- User approved the trial picture. 247 tests pass; check 0/0/0. Merged
  into `main` (`4f8cd31`); CI run 44999943531 green on all 5 platforms.
- A cross-family review is still advisable before the first release.

### 2026-11-22 — Milestone 3: survey design built
- `display = "summary"` for `flow_split` and `flow_assign`, and the default
  for the new `flow_cluster()` (cluster sampling): one box per current box,
  labelled by a `summary` template with `{k}` (number of boxes it stands
  for; `labels` may be that number) and `{stage}`.
- New `flow_select()` (units selected within each box, e.g. households per
  EA) with `method =`. Methods of `flow_cluster`/`flow_select` are described
  as "<stage>, selected by <method>: ... from <box>".
- Descriptions of summary stages say each box stands for several boxes not
  drawn. The wide-row warning now points to `display = "summary"` and counts
  exclusion boxes. `display = "summary"` on `flow_apply`/`flow_outcome`
  is refused with an explanation.
- `flow_example("survey")`: invented household survey (frame of 9,200 EAs,
  3 regions x urban/rural, 270 EAs by PPS shown as 6 summary boxes, 25
  households per EA, non-response boxes for households and women). Region
  names are invented on purpose so the numbers cannot be mistaken for a real
  survey. Arithmetic: 3,100+2,800+3,300 = 9,200; strata sum to their
  regions; 270 EAs x 25 = 6,750 households; 6,750-412 = 6,338;
  8,211-307 = 7,904; reasons sum to their totals.
- Checked: 293 tests pass (46 new); `devtools::check()` 0/0/0; lab and
  trial picture snapshots unchanged; 400 random designs mixing every step
  including cluster, select and summary splits (seed 20261123,
  `dev/stress3.R`): 0 overlaps, 0 lines through boxes. Picture viewed.
- Open: independent review; user approval of the survey picture.

### 2026-11-22 — Milestone 3: review, approval and plan revision
- Independent review (same model family): 293 tests and the check re-run
  (0/0/0); stress script instrumented and confirmed it really produced
  cluster (181), select (188) and summary (344) stages; milestone 1 and 2
  layouts and descriptions identical to `main` on 300 random designs.
- Fixed from the review: repeated box names in descriptions are qualified by
  the parent's full name ("40 EAs selected under Urban under North", not
  the ambiguous "under Urban"); summary note reworded so it is also true for
  one box and avoids double brackets; "there is 1 box" grammar; docs say
  summary rows show a count, not labels; CLAUDE.md and README brought up to
  date; tests added for summary with `from =`, summary with exclusions and a
  bracket, the wide-row warning counting exclusion boxes. 307 tests pass.
- Not changed (nits): default summary templates do not handle singulars
  ("1 clusters selected"); "assigned by <method> to" reads oddly with a bare
  method word.
- User approved the survey picture.
- Plan revised after research: new milestones for several starting streams
  (in 4), machine-learning designs (5) and reporting-guideline templates
  (6); examples, documentation and CRAN move to 7 to 9; time-based designs
  become a later track. Positioning section added. Open decision: optional
  counts computed from data. Merged into `main` (`dca78c6`); CI run
  45002933135 green on all 5 platforms.

### 2026-11-23 — Milestone 4: streams, pools, counts from data built
- User decision recorded: optional counts computed from data, built in this
  milestone; later in the day the user added `flow_from_data()` and
  `flow_edit()` (a diagram drawn from data must stay editable).
- Part A (commit `02c5972`): `flow_start()` takes several labels (streams
  side by side, `group_gap` apart); validator relaxed to "at least one top
  box, all on the first stage"; `flow_pool()` (default, `over =`,
  `groups =`) drawn as converging lines into one arrow, pools across
  streams placed after the streams (no object change); descriptions "2
  boxes side by side" and "X and Y are combined into Z"; examples
  `"review"` (PRISMA 2020 layout, Page et al., BMJ 2021;372:n71, citation
  from memory, not re-checked online) and `"factorial"`. Random testing
  found one bug: a pool could join a box with a box below it when an
  earlier pool had joined streams; the check now follows the drawn lines.
  Its regression test was confirmed to fail with the old check, which
  accepted the bad pool.
- Part B (second commit on `m4`): data mode (`data =`, `count =`, `by =`,
  `where =`, formula `reasons`, automatic counts for apply/outcome/pool),
  `flow_data()`, `flow_from_data()` (rebuilds the lab design's first five
  rows of boxes and counts from a 100-row data frame), `flow_edit()` with
  `n_edited` in `flow_nodes()` and typed counts listed in the description,
  `labels` mapping readable names and planned groups, example
  `"trial_data"` (412 invented participants, fixed seed, caller's random
  state restored).
- Checked: 627 tests pass; `devtools::check()` 0/0/0; 315 typed designs
  (lab, trial and survey examples, irregular and trial designs, 300 random
  designs)
  give identical objects, descriptions and layouts to `main`; random stress
  test `dev/stress4.R` (seed 20261123): 400 designs x 2 connectors, 0
  overlaps and 0 lines through boxes; it produced 234 multi-start designs,
  259 one-stream steps, 119 pool boxes (81 across streams); line-on-line
  crossings in 22 of 800 layouts (also 4 of 630 on `main`). Pictures
  viewed: review, factorial, trial_data, lab, trial, survey, and six
  awkward stream designs.
- Open: independent review; user approval of the review, factorial and
  trial_data pictures; whether pools should reorder streams to avoid line
  crossings.

### 2026-11-23 — Milestone 4: review of the data mode, fixes
- Independent review (same model family) found three ways to get wrong
  numbers without an error, all fixed: `flow_edit()` applied values in the
  order of the boxes in the diagram, not the order given (swapped labels
  and counts); a factor in one data frame and text in another were combined
  as the factor's integer codes (bogus labels "1", "2"); values of a `by`
  column that print alike (0.3 and 0.1 + 0.2) made two boxes with the same
  label, counting rows twice. `by` now also stops with an internal error if
  its boxes ever hold a different number of rows than the box above.
- Also from the review: a warning when `count =` values sit in two boxes
  made from one box; `flow_edit(n = NA)` clears a count; typed reason counts
  under a computed exclusion box are listed as typed in the description;
  `flow_data()` returns a list whenever there are several data frames;
  clearer errors for a condition written without `~`, for reasons mixing
  formulas and numbers, and for empty text values in a `by` column; a box
  with no rows stays an end box instead of stopping `by` (so
  `flow_from_data()` copes with planned groups); summary `{k}` counts
  planned labels; the raw newline in the data sentence's pattern replaced
  by `
`.
- New `tests/testthat/test-data-random.R`: 60 random data flows (one or two
  data frames, factor and text) checking that boxes made by `by` hold
  exactly the rows of the box above, that box rows = continuing rows +
  excluded rows, and that every drawn count equals its rows. The review's
  `dev/rv4_rand.R` (300 flows): 893 steps, 0 problems.
- Checked: the new tests fail 25 times on the reviewed commit (at least
  once for every finding; the random test did not fail there) and pass
  now: 3423 expectations pass, 0 fail. 315 typed designs still identical
  to `main` (one false alarm on the way: evaluating `reasons` earlier
  changed the order in which the random test script drew its random
  numbers, so it built different designs; the original order is kept).

### 2026-11-23 — Milestone 4: each line drawn once
- Where connectors ran along the same line (an arrow and the stub down to
  an exclusion box beside it, a pool line), they were drawn on top of each
  other, which looked thicker in some PNGs (seen in the review and
  trial_data pictures). The layout now merges them: segments with an
  arrowhead are kept whole, other horizontal and vertical segments keep only
  the parts not already drawn (`merge_segments()` in `R/layout.R`).
- Checked: on 315 typed designs x 2 connector styles, boxes, exclusion
  boxes, brackets, row labels, sizes, objects and descriptions are
  identical to `main`; segments equal `main`'s after the merge (214 of 630
  layouts changed, 7,488 segments down to 7,157), and the stretch of line
  covered on every line, every arrowhead and every slanted line is
  unchanged (`dev/m4_cover.R`: 0 differences). New tests: a unit test of
  the merge and a check that no stretch of line is drawn twice in the
  examples and awkward designs.
- Picture snapshots of the trial, survey, review, factorial and trial_data
  diagrams changed: each new SVG only drops duplicate line elements
  (2 to 6 per picture, nothing added or moved); reviewed and accepted. The
  lab snapshot is unchanged (it had no doubled lines). PNGs of all six
  examples re-rendered and viewed: the thicker line under "Exercise
  programme" in trial_data is gone.
- Also re-run after both review commits: `dev/stress4.R` 400 designs x 2
  connector styles, 0 overlaps and 0 lines through boxes; line-on-line
  crossings 34 in the same 22 layouts (36 before: two crossings were
  counted twice through duplicate segments); `dev/rv4_rand.R` 893 steps, 0
  problems; 3519 test expectations pass.

### 2026-11-23 — Milestone 4 approved and merged
- User approved the review, factorial and trial_data pictures. Re-checked
  before merging: all tests pass on `m4` (9c5730a); review and trial_data
  PNGs viewed after the line fix.
- Merged into `main` (`3636687`); CI run 45102882569 green on all 5
  platforms. Open: a
  cross-family review before the first release; PRISMA 2020 citation not
  yet checked online.

### 2026-11-23 — Milestone 5: machine-learning designs built
- User approved starting milestone 5 and added time-series models to it;
  scope recorded in the milestone text (commit `ca90e08`). Principle kept:
  DataFlow documents a split the user made; it never splits data at random
  or fits models, and everything drawn from data stays editable by hand,
  with typed counts marked as typed.
- `flow_partition()`: a split of its own stage type. With data, `by =` the
  set column (readable names, planned sets, order as in `by` splits),
  `group =` checked (error naming which sets share how many groups),
  `time =` checked (each set ends strictly before the next starts) with
  each set's date range as its note. Typed `group`/`time` are described as
  "(not checked against data)".
- Outcome events (TRIPOD+AI item 20a): `flow_start(events = ~ died == 1)`
  computes events in every box with rows, drawn as "(n = 412; events =
  37)"; typed `events =` on start, split, partition, apply, outcome and
  pool; `flow_edit(events =)`; typed events listed as typed in the
  description; `{events}` usable in `count_format`; `flow_nodes()` has an
  `events` column.
- Fold grids, a second diagram type: `flow_folds()` for k-fold (typed, or
  from a fold column with a grouped check), blocked k-fold for
  time-ordered data, and expanding or rolling windows with rsample's
  rolling-origin vocabulary (`initial`, `assess`, `skip`, `gap`), typed or
  from a date column. `grid_layout()` (tested as data), `autoplot()`,
  `plot()`, `flow_save()`, `flow_describe()`, `flow_edit()` and
  `flow_data()` work on grids. Every block carries its role as text or an
  abbreviation with a legend; fills are greys, gaps dashed.
- Examples `"ml"` (two development hospitals pooled, exclusions with
  reasons, grouped training/test split, a third hospital as external
  validation stream; all counts and events from invented data), `"cv"`
  (grouped 5-fold from invented data) and `"forecast"` (expanding window
  with a one-month gap on invented monthly sales of three stores).
- Checked: 10,350 test expectations pass (new: test-ml.R, test-grid.R
  with 60 random grids); `devtools::check()` 0/0/0; 323 designs from
  `main` (typed and data examples, irregular, trial and stream designs,
  300 random designs) give identical objects, descriptions and layouts;
  `dev/stress4.R` 400 designs x 2 connector styles, 0 overlaps and 0 lines
  through boxes; `dev/rv4_rand.R` 893 steps, 0 problems;
  `dev/m5_grid_rand.R` 494 random grids built (153 expanding, 116 rolling,
  111 blocked, 114 k-fold; 252 from data; 6 impossible settings refused),
  0 problems (rows cover the data once, test after training plus gap,
  counts add up, every label fits its block). Pictures viewed:
  `dev/ml.png` (first version was 9.6 in wide; exclusions moved after the
  pooled development box, now 7.0 in), `dev/cv.png`, `dev/forecast.png`
  (first version had odd date ticks and hid the test counts; now year
  ticks and "Test / 18"), and four typed grids (k-fold, expanding,
  rolling, blocked).
- Open: independent review; user approval of the ml, cv and forecast
  pictures.

### 2026-11-24 — Milestone 5: review findings fixed
- Independent review of `abd6248` confirmed the builder's numbers and found
  two blocking faults and seven others; all fixed. The session that began
  the fixes stopped part-way; its code was saved as `3725d08` (6 test
  expectations failing there) and finished in this entry's commit.
- Blocking: the grouped-split check now runs across all boxes of the stage
  (a patient in training under one arm and test under another is an error);
  time columns must be dates, date-times or numbers (text sorted "10"
  before "9", so a wrong order could pass).
- Missing group values warn and are described; missing outcomes are neither
  events nor non-events, are described, and drawing warns when some are
  left in the end boxes. `{non_events}` in `count_format` (TRIPOD+AI item
  20a asks for both). Typed events outside 0 to n warn. `flow_folds(k =)`
  must agree with the data; blocked grids without training data are
  refused; wording on rsample vocabulary, on irregular times and on what is
  checked corrected.
- Own assignments: `flow_folds(split =, role =, roles =, all_times =)` draws
  the split actually made; group and time checks are real checks of it.
- Found while finishing, and fixed: a gap of time values that no split uses
  vanished from own-assignment grids (now `all_times`, else a warning and a
  sentence in the description); blocks with no rows in the data showed
  "(n = 0)" (now no count); a widened gap could hide a thin test block
  (`widen_blocks()` takes the room from wide neighbours, nothing is
  covered); grids with 10 folds wrote all counts at the row end (grids are
  now made wide enough, and a too narrow `width` warns); the ml example
  warned about missing outcomes that it excludes further down.
- Second independent review of the fixes: nothing blocking. Fixed from it:
  rows without the event were still drawn after a hand-typed `n` (now
  blank); "Checked" sentences when no split has two roles; equal fold sizes
  described once; both ends of a time range written alike; split names that
  are numbers stored as text keep number order. Left as they are: the
  all-times warning also appears for weekday-only data over a weekend; one
  very long hand-typed block label widens a whole fold grid.
- Checked: 12,630 test expectations pass; `devtools::check()` 0/0/0;
  test-grid.R and test-ml.R run against the old code (`abd6248`) fail as
  they should; `dev/m5_reg.R` + `dev/m5_cmp.R` 323 designs, 0 differing
  from `main`; `dev/m5_grid_rand.R` 494 grids, 0 problems;
  `dev/rv4_rand.R` 893 steps, 0 problems; `dev/stress4.R` 400 designs x 2
  connector styles, 0 bad layouts (the last two run before the second
  review's small fixes, which do not touch the flow layout). Reviewer:
  3000 random rows of thin blocks tile without overlap. Pictures viewed:
  ml, cv, forecast, own assignments with and without time, 10 folds from
  data, one-day test and gap over a year. The forecast snapshot was
  replaced (intended change).
- Open: user approval of the ml, cv and forecast pictures.

### 2026-11-24 — Milestone 5 approved
- User approved the ml, cv, forecast, own-assignment and 10-fold pictures;
  `m5` merged into `main`. Open: CI result (recorded in the next entry); a
  cross-family review before the first release.

### 2026-11-24 — CI green for milestone 5
- Merge `0dc147a` pushed to `main`; CI run 45323962438 green on all 5
  platforms. Open: a cross-family review before the first release. Next:
  milestone 6.

### 2026-11-24 — Plan rewritten around the goal
- User asked whether milestone 6 (guideline templates) was needed, stated the
  goal (see the top of this file), asked for proper research, and asked for
  the resulting plan to be documented for the next sessions.
- Evidence: CRAN scan (25,848 packages, 22 hits), text search of the `selecta`
  source, ten new workflows drawn with the current package (nine draw, one
  refused, one of the nine misleading), and reading of reporting guidance
  across fields. Scripts, outputs and sources, with what was read and what was
  only seen as a search summary: `notes/`.
- Milestones 6 to 13 replace the earlier 6 to 9 and track T. Decisions D1 to
  D3 recorded as open, with recommendations.
- No package code changed. Next: confirm D1 to D3, then milestone 6.

### 2026-11-25 — Renamed from DataFlow to studydesignflow
- User's choice, after comparing it with `studydesigngraphs`. Reasons:
  "dataflow" is a computing term and a Google product name; "design graph"
  already means something else in experimental statistics; the verbs already
  start with `flow_`. Name availability checked the same day: not on CRAN
  (current 25,850 or archived 28,609), not in Bioconductor software (2,385),
  no GitHub repository of that name. Trademarks not checked.
- Changed: package, S3 classes (`studydesignflow`, `studydesignflow_grid`),
  `theme_dataflow()` to `theme_studydesignflow()`, `validate_dataflow()` to
  `validate_studydesignflow()`, the `_size` attribute, help pages, documents
  and the GitHub repository. Verbs and arguments are unchanged. README gained
  one sentence stating the aim. Earlier entries of this log, the 2026-11-22
  positioning note and `notes/scope-research-2026-11-24.md` keep the old name.
- Objects saved to disk under the old name must be rebuilt; nothing had been
  released, so no compatibility layer was added.
- Checked: 12,630 test expectations pass, picture snapshots unchanged;
  `devtools::check()` 0/0/0; `notes/workflow-test.R` gives the recorded
  output; a search for the old name finds only the places listed above.
- Open: CI result under the new name (next entry); decisions D1 to D3; a
  cross-family review before the first release.

### 2026-11-25 — CI green under the new name
- Commit `96d7f49` pushed to `main`; CI run 45526765601 green on all 5
  platforms. Open: decisions D1 to D3; a cross-family review before the first
  release. Next: milestone 6.

### 2026-11-25 — D1 to D3 confirmed; textbook design list written
- User: yes to the recommendations (D1 to D3). Asked for a rigorous list of
  designs from applied textbooks for the vignettes, documented, to be done
  before testing on papers. Added as milestone 6b, after the side-by-side test
  (D3) and before milestone 7, with a gate in milestone 10.
- List: 117 designs in 11 families, from 23 R packages installed in
  `dev/complib/` (not the renv library). `notes/textbook-designs.R` computes
  every count from the data; 0 of 117 failed. The first run caught four
  mistakes in the list (rooms, states, a column name, a severity that was
  classified afterwards), now corrected.
- Not done: nothing drawn; the books were not read; predictions are not
  results. H08 and H14 have no source on their help page.
- No package code changed. README status line corrected (it said milestone 5
  of 9 in progress).
- Open: user reads the list; then milestone 6 and 6b. A cross-family review
  before the first release.

### 2026-11-25 — Textbook list approved; milestone 6 started
- User approved the textbook design list as it stands (nothing added or
  dropped) and asked to proceed. Milestone 6 started on branch `m6`.

### 2026-11-25 — Milestone 6: side-by-side test run
- Eight designs in `selecta`, `flowchart`, `dtrackr`, `consort` (and
  `PRISMA2020` for the review; `TrialFlowR` has no drawing function), same
  numbers, up to three tries each: `notes/comparison.R`, output and write-up
  in `notes/`. Pictures looked at one by one.
- Found against us: wrong typed numbers are drawn without a word; the sampling
  or allocation method is never in the picture; the description says "split"
  when each branch gets all records.
- Corrected claims: see Positioning. `triageR` does not draw a TRIPOD flow;
  other packages do draw fold pictures.
- Proposed, for the user to decide: move `flow_check()` to the front of
  milestone 7; a small new part 7i (show the method in the picture); 7a copies
  first; point readers to other packages in the README now.
- Open: user's decision on the four proposals and on milestones 7 to 12. The
  grading was done by one reader who built the package.

### 2026-11-25 — Milestone 6 approved; four proposals accepted
- User accepted all four proposals: `flow_check()` moved to the front of
  milestone 7 (7-0), 7a copies next, new part 7i (method in the picture, the
  user sees the pictures before the default is settled), and other packages
  named on the README now. `m6` merged into `main`.
- Milestone 6b continues: sources checked and answer keys written for the 46
  core designs before anything is drawn.

### 2026-11-25 — Milestone 6b: sources and answer keys for the core designs
- `notes/textbook-keys.R`: one key per core design, with the degrees of
  freedom or counts its structure implies, checked against the data by a
  separate route: 46 of 46 agree. Agreement shows the key fits the data as
  coded, not that the study was run that way.
- Sources: 23 help pages state the assignment or selection, 15 partly, 8 are
  silent; 31 keys leave something open, written down in the key. Tried and not
  readable: the 1931 Rothamsted report (page without text) and the 1948 BMJ
  streptomycin paper (page without text, PDF behind a robot check).
- Found: the streptomycin help page says placebo-controlled while secondary
  sources found by search describe bed rest without placebo (its arm is
  labelled Control: draw it so); the cake page leaves open whether replicates
  are days, which would make them blocks; crossover person 13 is missing from
  the numbering; the sex split of the hair and eye table was added for
  teaching.
- Open: draw the 46, blind reading, grades. Keys are by the same author as the
  list; nobody independent has checked them.

### 2026-11-25 — Milestone 6b: core designs drawn, read blind and graded
- 60 pictures of 46 designs (14 in plain and in careful words), three fresh
  readers who saw only coded pictures or only descriptions (the user agreed to
  a helper session as first blind reader). Files and limits:
  `notes/textbook-results-2026-11-25.md`.
- Best version of each design: 31 true, 15 incomplete, 0 misleading. Plain:
  26, 17, 3. Descriptions: 40, 2, 4.
- Main finding: in 13 designs the only fault is that the picture does not say
  how units were assigned or sampled. Predictions were wrong in both
  directions (12 of 27 predicted true were incomplete; 7 of 11 predicted
  misleading were read correctly).
- Data mode warned in all five counting traps tried. Readers found five faults
  in the descriptions, listed in the results.
- Proposed: 7i (method in the picture) before 7a; description faults fixed
  with 7-0. The user has not decided.
- Open: the user looks at the pictures; grades unchecked; extended and edge
  designs; a human reader. The user does not own Cochran and Cox (1957), so
  the cake question stays open.

### 2026-11-25 — Milestone 7: number check, description fixes, method option
- The user accepted the recommendations: 7-0 and the description faults, then
  7i, then 7a; the other 71 textbook designs afterwards.
- `flow_check()` (7-0): reports problems and notes, changes nothing, run by
  the user. Description faults from the blind reading fixed. `show_method`
  (7i): method in italics under the row label, off until the user has seen
  both pictures.
- Independent review (same model family): no blocking fault, four things to
  fix, all fixed with tests: typed and edited events in data mode were not
  compared; part of a report could print as a clean result; pools, selections
  and brackets were not held to what is left after an exclusion; one box with
  fewer was a problem in a split and a note elsewhere. Also: a long method
  stretched boxes and could overprint labels (gaps grow instead); a tall label
  on the first or last row was cut off.
- Found by looking at the pictures after the tests passed: lines of text are
  drawn 1.45 times the font size apart, the layout counted 1.2, so text with
  many lines (seen with 9 and 13) spilled out of its box, for example an
  exclusion box with many reasons. Present since milestone 1. Boxes with five
  or more lines are taller now; shorter ones are unchanged, and the test asks
  R for the drawn height. Examples and the 323 designs are identical.
- Checked: 132 single-number changes in six examples, 110 problems, 22 notes,
  0 silent (the changes were chosen by the author of the check); 0 problems in
  the built-in examples; in the 60 core textbook flows 2 false problems (D08,
  E04); 323 designs: objects and layouts identical to `main`, descriptions
  differ in 138 as intended. Description fixes have not been read blind again.

### 2026-11-26 — Method shown by default; form of the examples page
- The user accepted the recommendation: the method (for example "(random)")
  is shown under the row label by default (`show_method = TRUE`).
- Four approved pictures changed (trial, survey, factorial, trial_data): each
  rendered and looked at, then the snapshots replaced. Tests that compare
  with older layouts now ask for `show_method = FALSE`; the layouts of
  examples without a method are unchanged.
- The user set the form of the examples page (milestone 10a, recorded there)
  and kept the plan's order: features first, then the page.
- Checked: full test suite; package check (result in the commit message).
- Open: 7a copies next; the two false problems of `flow_check()` (D08, E04).

### 2026-11-26 — Milestone 7a: copies
- `flow_copy()`: every new box receives all the units left in the box above
  (stage type "copy"). Counts default to what is left (count minus exclusion
  boxes); in data mode every copy carries the rows left, and typed `n` is
  refused for boxes with rows. Summary boxes cannot be copied.
- Picture (chosen by the user from two mock-ups, 2026-11-26): an italic line
  inside each copied box, "the same 1,960 as above"; when the count is not
  what is left above, "copied from the box above" (`copy_format`,
  `copy_none` in `flow_layout()`).
- Description: "each of A (n = ..) and B (n = ..) receives all the units
  [left] in X"; a pool of copies adds "each unit counted once" when its count
  allows it.
- Number check: a copy larger than what is left above is a problem, smaller
  a note. Pools: the most and fewest different units are worked out through
  the tree (copies hold at most what was left in the box copied, shares add
  up); more than the most is a note (a change of unit, e.g. person-periods),
  fewer than the fewest a problem. Copies fix the false problem in textbook
  design D08 (now a note); E04 version 1 checks clean, version 2 needs units
  (7b).
- Independent review (same model family): no blocking fault; three things to
  fix, all fixed with tests: the line "the same 97 as above" under a box of
  100; false problems for pools mixing copies and other boxes, or copies
  under several parents; person-periods called a problem. Also: copies of
  copies, summary boxes refused.
- Checked: copy tests; 323 earlier designs identical to `main` (objects,
  layouts, descriptions); stress test with copies and pools, 400 designs,
  0 overlaps, 0 crossings; package check (result in the commit message).
- Added after drawing a real textbook design (`nlme::ergoStool`, one row per
  person and stool): `by =` on `flow_copy()`, so each copy holds only its own
  rows while counting the same units (`count =`); no shared-id warning there.
- The user looked at the pictures (labelling with adjudication; the stool
  design from data) and approved them on 2026-11-26.
- Checked: package check 0 errors, 0 warnings, 0 notes after the last change.
- Open: the 71 extended and edge textbook designs, now that copies exist.

### 2026-11-26 — Milestone 6b: extended and edge designs drawn, read blind and graded
- The 71 other textbook designs, with the package as it is after 7a. Two
  builders (A to F, G to K) read every help page (9 stated, 39 partly, 23
  silent) and wrote answer keys before drawing: 71 of 71 agree with the data,
  two (C10, G12) after one correction made before drawing.
- 126 pictures (a plain version of every design, a careful one of 55), none
  refused; six fresh readers, one folder each; a grader who wrote neither keys
  nor pictures; an independent review (same model family) re-graded 46
  pictures and 17 descriptions, re-ran the keys and scanned for leaks: no
  blocking fault, four grades lowered (H08 three times, E07 once), accepted.
- Plain pictures 47 true, 14 incomplete, 10 misleading; best version 68, 3, 0;
  descriptions 54, 13, 4. Edge designs 18 of 18 true in their best version,
  but three of them only because a sentence in a box says it (D07, D10, D11):
  rows by columns is still not drawn.
- Showing the method worked: no picture lacks a stated method. H08 says it
  too precisely (random step under each clinic; the source does not say).
- Main causes in plain pictures: wording 9 of 24 faults (fixed every time by
  careful words), crossing 7. Predictions too gloomy again.
- Found: 14 contradictions between help pages and data; 8 small package faults
  (listed in the results; none fixed). Data mode warned in the three counting
  traps tried (H08, H18, H11).
- Files: `notes/textbook-ext-*`; results in
  `notes/textbook-ext-results-2026-11-26.md`.
- Open: the user looks at a sample of pictures; a reader who is not the
  author; a cross-family review; decide rows by columns (recommendation: not
  supported for now); 7b units next.

### 2026-11-26 — User review of the samples; part 7j added
- The user looked at the sample pictures and found the measured row
  repetitive (D06: the same box under each of 8 rows). Asked for one
  measurement box with arrows from every branch when the same outcome is
  measured, and noted that repeated measurements and several outcomes
  (MANOVA) need a different picture. Recorded as part 7j (next, before 7b);
  the repeated and several-outcome cases are recorded there for 7b and
  milestone 9.
- The user said to begin; milestone 6b work (the 71 designs) merged.

### 2026-11-26 — Part 7j built, two decisions taken, not merged
- `flow_outcome(join = NULL)`: one measurement box joined from every branch
  (edge kind "measure"), automatic; kept separate when the branches are
  copies of the same units (repeated measurements, `measured_copies()`), or
  differ in count, events or note; `join = FALSE` for several outcomes
  (MANOVA), `join = TRUE` to force. Description and `flow_check()` know the
  new kind.
- Checked by the builder (not yet by the reviewer): new tests 96 pass; full
  suite 13,000 pass, 1 fail (the lab picture snapshot, left for the user);
  check 1 error (the same snapshot); with joining off, 323 designs identical
  to `main`; 69 joins in them all follow the rule; stress 800 designs, 0
  overlaps. D06 and the lab picture looked at.
- User decisions (2026-11-26), not yet applied in code:
  1. The lab example keeps one box per branch, as in the photo
     (`join = FALSE` in `flow_example("lab")`); the lab snapshot then stays
     as approved.
  2. A typed count keeps branches separate: on one shared box it would read
     as a total, while a count typed once for several branches means "each".
     Joining happens when no count is given, or when counts are computed from
     data (then the shared box shows the total). One line in
     `outcome_joins()` (`R/verbs.R`); tests and descriptions to follow.
- Open: apply the two decisions; independent review (started, see
  handover); README lab text unchanged; then merge, push, CI.

### 2026-11-27 — Part 7j: the two decisions applied, review findings fixed
- Lab example: `join = FALSE`, one box per branch as in the photo (also in
  README and the first `flow_outcome()` example); the lab snapshot passes
  unchanged. The test helper now builds the joined lab (`lab_joined()`).
- A typed count keeps branches separate unless `join = TRUE` (one line in
  `outcome_joins()`). Deviation from the handover note: with `join = TRUE`
  a typed count still joins (drawn as given) instead of being an error, so
  a total can be shown on purpose. Docs say so under `n` and in Details.
- Known limitations added: repeated measures detected from copies only; the
  pool-of-copy false join; data-mode joins only on equal counts;
  `flow_check()` accepting total or one branch; `notes/` textbook grades
  were made with the pictures from before 7j (scripts not pinned).
- Checked: full tests about 13,000 pass, 0 fail; renders looked at
  (`dev/m7j/*_final.png`: lab, D06, data-mode trial 20+20 joined as 40,
  20+21 separate, typed count separate). Package check 0 errors, 0
  warnings, 0 notes (after restoring the help for `note`, lost when `n`
  got its own help text).
- Approved by the user (2026-11-27); committed `cd7b4c1`, merged into `main`
  `db8ac5f` with 6b, pushed. CI run 45939805071 green on all 5 platforms.
  Today's small changes after the review were not reviewed again.
- Next: 7b units.

### 2026-11-27 — Part 7b: units built (not yet approved)
- What changed: `unit =` on every verb that makes boxes (`flow_start`,
  `flow_split`, `flow_assign`, `flow_cluster`, `flow_select`, `flow_apply`,
  `flow_outcome`, `flow_pool`, `flow_copy`, `flow_partition`,
  `flow_exclude`) and in `flow_edit()`; recycled like `n`. New file
  `R/units.R`. Units are stored only when given (`x$units`, `x$side_units`,
  named by box id) and resolved when read (`box_units()`, `side_units()`):
  a box without its own takes the unit of the box above; joined boxes take
  their sources' unit when all agree; `""` stops a unit. Boxes read
  "(50 cultures)", exclusion boxes "Refused (12 households)" with reasons
  "- Declined (5 households)", copies "the same 30 casks as above", events
  "(412 patients; events = 37)". In user formats `"n = {n}"` becomes
  `"{n} {unit}"`, and `{unit}` is a placeholder. `flow_nodes()` gets a
  `unit` column only when units are used. Descriptions use the units and
  add "; counted in casks" where a stage changes from one given unit to
  another. `flow_check()` skips (does not report or count) comparisons
  across a change of unit. Data mode: `count =` on the same verbs (not
  `flow_exclude()`) names the column whose distinct values a step counts,
  inherited down (`x$data$counts`, `box_count_cols()`); `count_rows()`,
  `count_events()` and `warn_shared_ids()` take the column; described as
  "from the Village row on, of distinct values of `household`".
- Checked: the 323-design capture (`dev/m7b/reg.R`, `dev/m7b/cmp.R`; `main`
  captured from a worktree) is identical on `main` and `m7b` for all 323
  designs in all four parts (object, elbow layout, straight layout,
  description). Full tests 13,084 pass, 0 fail, 0 warnings; no snapshot
  changed. New `tests/testthat/test-units.R` (78 expectations). Stress test
  with random units (`dev/m7b/stress.R`, seed 20261122): 400 designs, 1,375
  units given, 0 overlaps and 0 lines through boxes. Data-mode counts
  checked against base R (9 and 11 households, 20 and 25 adults). Renders
  looked at: `dev/m7b/f01_units.png`, `survey_units.png`,
  `trial_nounits.png`, `data_count_household.png` (`dev/m7b/render.R`).
  F01 with units checks clean (1 comparison); without units it gives the
  same 2 notes as on `main` (they are notes, not problems).
  `flow_check()` output identical on `main` and `m7b` for 324 designs
  without units (`dev/m7b/check_cap.R`; 60 have findings). Package check:
  0 errors, 0 warnings, 0 notes (`dev/m7b/check.log`).
- Open: user approval of the pictures and descriptions; independent review;
  the textbook scripts in `notes/` do not yet use units; commit, merge,
  push, CI.

### 2026-11-27 — Part 7b: review findings fixed
- Independent review (same model family): no blocking fault; core
  inheritance and data-mode `count =` confirmed by its own fuzz test (150
  data flows, 524 steps, every count equal to a base-R recount, 0 false
  problems in `flow_check()`). Four things to fix, all fixed with tests: a
  stray carriage-return byte in `R/check.R` (would have rewritten the file's
  line endings in git); outcomes joined across branches with different
  inherited units (now kept apart; `join = TRUE` is an error); a copy in a
  new unit called "the same ... as above"; `flow_edit(stage =, unit =)`
  ignoring box fields (now an error). The `count` help now says to give
  `unit` too when the count column changes; limitations updated.
- Checked after the fixes: 323 of 323 earlier designs identical to `main`
  (objects, both layouts, descriptions); full tests pass, 0 fail; package
  check 0 errors, 0 warnings, 0 notes.
- Approved by the user (2026-11-27); committed `8b2aefe`, merged into
  `main` `1294a09`, pushed. CI run 45946059422 green on all 5 platforms.
- Next: 7c step details.

### 2026-11-27 — Part 7c: step details built (not yet approved)
- User decisions (2026-11-27): in the picture, details are a numbered key
  (a marker such as "[1]" by the row label of a step, the details listed
  under the diagram, boxes keep their size); they are always in the
  description. Details belong to a step (one row) by default; a box may
  have its own where it differs (e.g. two sites with different tools).
- What changed: new `R/details.R`. `step_details(who, tool, when, where,
  how)` (exported, with a print method; at least one field, each one piece
  of text; mapped in its help to Datasheets for Datasets and Croissant RAI).
  `details =` on every verb that makes boxes (`flow_start`, `flow_split`,
  `flow_assign`, `flow_cluster`, `flow_select`, `flow_apply`,
  `flow_outcome`, `flow_pool`, `flow_copy`, `flow_partition`,
  `flow_exclude`): one `step_details()` for the step; or a list, either one
  entry per new box (`NULL` for none) or entries named by box label with the
  name `step` for the whole step, e.g. `list(step = ..., "Village B" =
  ...)` (named like `reasons` and `labels` elsewhere). Stored only when used
  (`x$details`: `steps` by stage id, `boxes` and `side` by box id) and
  checked by `validate_studydesignflow()`. `flow_edit(stage =, details =)`
  (with or without `row_label`) and `flow_edit(box =, details =)` (also
  exclusion boxes); `NA` removes; other box fields with `stage` are still
  an error. `flow_layout(show_details = TRUE)`: step marker under the row
  label (after the method), on its own in the label column for a row
  without a label; box marker after the label ("Village B [3]"); numbers
  top to bottom, left to right (the step first), taken from a first layout
  pass; the key (`lay$key`, one row per line) under the diagram, aligned
  with the row labels, "[k] <name>" in bold then "Who: ..." lines, wrapped
  by measured width to the diagram width (at least 3 inches) with a hanging
  indent; part of the natural size. Rows with a marker get a longer gap
  where needed, never taller boxes. `flow_describe()` adds after each step
  "Done by trained enumerators, with tablet questionnaire (CSPro), March to
  May 2025, in Kaduna State; how: two visits per household." and "For
  Village B: done with paper forms."; `print()` says how many steps and
  boxes have details.
- Checked: the 323-design capture (`dev/m7c/reg.R`, `dev/m7c/cmp.R`; `main`
  captured from a temporary worktree, since removed) is identical on `main`
  and `m7c` for all 323 designs in all four parts (object, elbow layout,
  straight layout, description). Full tests 13,229 pass, 0 fail, 0
  warnings; no snapshot changed. New `tests/testthat/test-details.R` (139
  expectations); `all_boxes()` in the test helpers now includes the key,
  and a new `label_rects()` gives the row-label column (labels, methods,
  markers). Stress test (`dev/m7c/stress.R`, seed 20261122): 400 designs,
  379 with details, 1,004 details given (some long, one a single very long
  word), `show_method` on or off at random; 0 overlaps or lines through
  boxes, key or labels, key always below and inside the picture and
  numbered in order, box heights unchanged. Renders looked at
  (`dev/m7c/render.R`): `survey_details.png`, `trial_details.png` (method
  shown), `D06_details.png` (a long value wrapped to the diagram's width),
  `survey_nodetails.png` (`show_details = FALSE`, layout identical to the
  flow without details). Package check: 0 errors, 0 warnings, 0 notes
  (`dev/m7c/check.log`).
- Open: user approval of the pictures and descriptions; independent review;
  commit, merge, push, CI. Exports and checks of details are milestone 8.

### 2026-11-27 — Part 7c: review findings fixed
- Independent review (same model family): no code bug in layout, numbering,
  storage or edits; regression re-done from a fresh export of `main` (323 of
  323 identical); its own numbering check (554 layouts) found the key order
  always matching the picture (the builder's stress check of the order was
  vacuous). Fixed with tests: key headings of exclusion boxes now name the
  box they hang off ("Out after b"); a step's heading uses its row label
  (its name when the label is hidden); `flow_edit()` refuses a named list
  or a list for a step instead of ignoring it. Not changed: `list(x)` on a
  one-box step means that box; "Done 2024." wording with `when` alone.
- Checked after the fixes: 323 of 323 earlier designs identical; full tests
  pass, 0 fail; package check 0 errors, 0 warnings, 1 note ("unable to
  verify current time": the machine could not reach a time server; not
  about the package).
- Approved by the user (2026-11-27); pictures `dev/m7c/survey_details.png`,
  `trial_details.png`, `D06_details.png`, `try.png`. Merged (`d8b81d0`),
  pushed; CI run 45954732138 green on all 5 platforms. Next: 7d.

### 2026-11-27 — Part 7d: physical and data steps built (not yet approved)
- Decided by the user (2026-11-27), from picture previews: a data step is
  drawn with a dashed box edge (lines stay solid); `kind =` is set per step
  with per-box overrides, the same rule as `details =`; without kinds every
  diagram is unchanged and has no key. After the review, the user chose to
  drop the key line for solid edges: unmarked boxes are solid too, so
  "solid = physical things" would call them physical. Physical steps are
  named in the description only.
- Built: `R/kind.R` (store, resolution, key, description), `kind =` on all
  11 box-making verbs and `flow_edit()` (NA removes), `show_kind_key` on
  the layout, dashed edges in the renderer, `print()` line, 165 test
  expectations in `tests/testthat/test-kind.R`. Fold grids refuse `kind`;
  `flow_check()` unchanged.
- Checked by the builder: 323 of 323 earlier designs identical to `main`
  (`dev/m7d/reg.R`, `cmp.R`); full tests 0 fail, 13,402 pass; package check
  0 errors, 0 warnings, 1 machine note; stress (`dev/m7d/stress.R`, seed
  20261122) 400 designs, 0 bad layouts; renders `dev/m7d/trial_kind.png`,
  `survey_kind_details.png`, `lab_kind.png` looked at.
- Independent review (same model family): no blocking fault; its own
  comparison with `main` of plot data, `print()`, layout size and saved PDF
  size for 7 examples found them identical. Fixed: the over-claiming solid
  key line (above); "1 entries" in an error message. Not changed: a box
  cannot opt out of its step's kind; a repeated label in `flow_edit(box =)`
  sets every matching box (as for units and details).
- Re-checked after the fixes: 323 of 323 earlier designs identical; stress
  400 designs, 0 bad layouts; full tests 0 fail, 13,403 pass; package check
  0 errors, 0 warnings, 1 note ("unable to verify current time": the
  machine). Renders redrawn in `dev/m7d/`.
- Approved by the user (2026-11-27); pictures `dev/m7d/lab_kind.png`,
  `survey_kind_details.png`, `trial_kind.png`. Merged (`7534edb`), pushed;
  CI run 45963540161 green on all 5 platforms. A cross-family review is still advised before the first
  release. Next: 7e linking.

### 2026-11-29 — Part 7e: record linking started

- Read [GUILD](https://doi.org/10.1093/pubmed/fdx037), Table 1, items 2a–2d.
  Report matched and unmatched records for each source, the linkage method,
  and how multiple matches were handled. Treat linkage-error estimates as
  separately reported evidence. Counting unmatched rows cannot establish
  how many true matches were missed.
- Added internal exact-key matching with paired row positions and unmatched
  rows from each source. One-to-many pairs may share a source row. Missing
  keys stay unmatched. Keys repeated on both sides require resolution before
  documenting the link.
- The 25 focused checks and the full package test suite passed. An independent
  comparison against direct matching passed on 250 generated composite-key
  examples.
- Open: public verb and typed counts, linkage diagram and description, row
  provenance in the resulting flow, and picture approval. The linked box
  should label the pair count and identify the distinct matches per source.

### 2026-11-29 — Part 7e: record linking built

- Added `flow_link()` for typed counts or exact keys. The diagram shows
  each source's unmatched records, the number of matched records from
  each source, and a separate count of linked pairs. The description names
  the method and any reported linkage errors. `flow_check()` compares
  source totals and checks whether the pair count is possible.
- `flow_data(..., pairs = TRUE)` returns original row numbers for the pairs.
  `flow_data()` can also return the original matched or unmatched records.
  Data-backed steps on the pairs start from a flow built with the joined data.
- Checked 323 saved designs against the previous version. Objects,
  descriptions, and layouts for both connector styles matched. Independent
  review checked geometry on 32 varied linkage designs and found no overlaps
  or lines through boxes. The exact-key example and the hospital and death
  register reference were rendered and inspected.
- Full package check passed with zero errors, warnings, or notes after
  selecting a UTF-8 locale supported by this Windows installation.
- Open: picture approval. Previews are `dev/m7e/linkage.png` and
  `dev/m7e/hospital-linkage.png`. The milestone changes are local.

### 2026-11-29 — Part 7e: picture approval

- The user approved the exact-key one-to-many preview and the hospital and
  death register preview and gave the go-ahead to merge. Next: 7f shared
  groups.

### 2026-11-29 — Part 7f: one group in several analyses

- Developed on `part-7f-shared-groups`. Added layout and provenance tests
  before lifting the one-pool restriction. A source remains one box and can
  feed any of the pools that name it. Every resulting pool is available to
  later steps.
- The ordinary converging lines can make two overlapping pools look like
  one. Shared pools display matching references in their source boxes and
  destination boxes. The written description names the shared inputs.
- Data-backed pools retain the source rows. If the pools are later combined,
  a shared row is counted once. For typed counts, `flow_check()` uses the
  largest source count and an upper bound. It tightens that bound when the
  original source counts or independent copies establish a lower maximum.
- The focused tests passed, including repeated input sets, later pooling,
  and an independent pool beside shared pools. Stress testing covered 72
  designs and both connector styles, with no overlaps, lines through boxes,
  or missing positions. All 323 regression designs matched `main`.
- Full package check passed with zero errors, warnings, or notes.
- Figure previews: `dev/m7f/shared-groups.png` and
  `dev/m7f/factorial-pools.png`. The previews await user approval.

### 2026-11-29 — Part 7f: merge approval

- The user gave the go-ahead to merge the shared-groups implementation
  after reviewing the two previews. Next: 7g loops.

### 2026-11-29 — Part 7g: return arrows for retries and repeated checks

- Added `flow_loop(from, to, until, rounds)` on `part-7g-loops`. It stores
  the return annotation separately. Counts, source rows, and the order of
  later steps follow the original flow. A loop may return to an earlier box
  on the same path, and the description narrates it once.
- The dashed right-margin arrow attaches to both boxes when the arms are
  clear. When a box or connector blocks the route, the margin arrow names
  both endpoints. The label gives the stopping rule and reported rounds.
- Independent review and 51 focused checks passed. Stress testing covered
  72 designs and both connector styles with no boxes or labels crossed and
  no overlaps. All 323 regression designs matched `main`.
- Full package check passed with zero errors, warnings, or notes.
- Both previews were inspected alongside the existing lab reference.
  Picture approval remains open for `dev/m7g/retry.png` and
  `dev/m7g/parallel-review.png`.

### 2026-11-30 — Part 7g: picture approval and local merge

- The user gave the go-ahead after both previews were presented and all
  51 focused checks were rerun. Merged into local `main` as `4b1bfdd`.

### 2026-11-30 — Part 7h: planned and actual counts

- Added `planned =` to the flow verbs that create boxes and to `flow_edit()`.
  A target appears in the figure and description with the typed or
  data-backed actual count, or on its own before data are available.
  Plans belong to specific boxes and leave actual counts and rows intact.
  Specify one target for a shared outcome with `join = TRUE`.
- Independent review prompted a wording fix to distinguish actual counts
  computed from data from the supplied plans. All 323 existing designs
  matched the loop milestone exactly. Stress testing checked actual counts
  against base R and found no overlaps or crossings in 144 layouts.
  All ten workflow examples rendered.
- The full Windows package check passed with zero errors, warnings or
  notes. All ten saved-image comparisons passed in a separate run with
  the optional snapshot package available.
- Inspected `dev/m7h/protocol.png`, `dev/m7h/report.png`, and the lab
  reference. The two new previews await user approval.

### 2026-11-30 — Part 7h: picture approval

- The user gave the go-ahead to commit, push, and move on after seeing the
  protocol and report previews. Implementation commit: `63f0774`.
- Next: audit all ten workflows and revisit the affected core textbook
  designs before closing milestone 7.

### 2026-11-30 — Milestone 7: workflow and textbook review

- Merged 7h into `main` and pushed through `992951d`. All five jobs in
  GitHub Actions run `46370534371` passed.
- Updated the ten illustrative workflows to use the milestone's verbs.
  All ten rendered and passed the count and box-crossing checks.
- Redrew 26 core designs, including all 13 with previously missing method
  labels. Separate picture-only and description-only readers revisited the
  17 revised cases. The description read caught a reversed assignment
  direction in the trainee example. Corrected the example and rerendered it.
  Results are in `notes/milestone-7-audit-2026-11-30.md`.
- The workflow and textbook pictures await user approval. Milestone 8
  follows this review.

### 2026-11-30 — Milestone 7 approved

- The user asked to document the work and proceed after reviewing the
  workflow and textbook previews. The milestone 7 audit and its
  reproduction instructions are in `notes/milestone-7-audit-2026-11-30.md`.
- Next: milestone 8, beginning with missing documentation checks.

### 2026-11-30 — Milestone 8: documentation checks, descriptions and exports

- `flow_check(required =, stages =)` reports missing units, dates or tools
  as notes. The number check still covers the full flow.
- `flow_long_description()` writes nested text, Markdown, or HTML for flows
  and fold grids. Saved SVGs carry a title and text description.
- `flow_export()` produces a CSV step table, editable methods text, or a
  Croissant RAI collection-description fragment. New data-backed steps
  record whether a matching count was typed or computed. Older ambiguous
  counts are marked unknown.
- The planted documentation omissions were all found and the complete
  examples reported none. All 323 regression designs kept their existing
  layouts and short descriptions. The three planned screen-reader examples
  have verified SVG metadata and HTML list structure.
- The Windows package check finished with zero errors, warnings or notes,
  including the full test suite.
- Implementation and reproduction notes are in
  `notes/milestone-8-explain-2026-11-30.md`. The screen-reader check remains
  open at `dev/m8/review/index.html`.

### 2026-12-01 — Milestone 9: time-axis references reviewed

- [Schneeweiss et al.](https://research-portal.uu.nl/files/62996660/schneeweiss.pdf)
  use cohort entry as day zero, with overlapping assessment windows on
  separate rows and explicit endpoint rules. The package should preserve
  real offsets and show the endpoint rules in the text when supplied.
- The [CONSORT stepped-wedge figure](https://wrap.warwick.ac.uk/id/eprint/100551/7/WRAP-reporting-stepped-wedge-cluster-trials-elaboration-Lilford-2018.pdf#page=2)
  separates cluster sequences, measurement periods, and transition periods.
  A transition can have its own duration. The [SPIRIT 2025 schedule](https://www.bmj.com/content/389/bmj-2024-081477.full)
  distinguishes discrete visits, acceptable visit windows, and continuous
  interventions. These call for named events and intervals on the same axis.
- `swcrt` draws a cluster-by-period design matrix and `steppedwedge` provides
  a design plot alongside analysis tools. The package's timeline should also
  represent irregular intervals and gaps at their actual dates or offsets.
  [swcrt example](https://mjg211.github.io/swcrt/) ·
  [steppedwedge reference](https://avi-kenny.github.io/steppedwedge/reference/index.html)
- Validate the seven roadmap examples by comparing plotted events and
  interval ends with their input dates or offsets. Include unequal visit
  spacing, separate switch and transition times, a marked sensor outage,
  and windows on both sides of day zero.

### 2026-12-01 — Milestone 8 pictures approved and Milestone 9 timeline built

- The user approved the three Milestone 8 pictures in chat. The separate
  screen-reader review remains open.
- `flow_timeline()` draws named events and intervals on a continuous axis
  using calendar dates, UTC date-times, or numeric offsets. Named gaps keep
  their duration. The long description lists the dates and offsets, plus any
  supplied endpoint rules.
- All seven roadmap examples rendered. Their plotted event positions and
  interval boundaries match the input. Rebuild the preview gallery with
  `Rscript --vanilla notes/timeline-review.R dev/m9/review`. The new pictures
  await approval.
- The Windows source-package check passed with zero errors, warnings or
  notes. The test suite passed all 13,792 checks, including image comparisons.

### 2026-12-01 — Milestone 9 approved and textbook examples drafted

- The user approved the seven time-axis diagrams and directed work to proceed.
- Milestone 10a has one examples page with 30 data-derived diagrams across
  families A to J. All 117 archived designs were rendered with the current
  package. The audit carries forward the archived picture and description
  grades and records zero current count or layout problems.
- The examples page awaits user review. The audit distinguishes past blind
  readings from the current checks and the new twelve-example reads. Thirty-eight
  current figures and short descriptions exactly reproduce paired true archive
  results. The remaining current regrade is open. See
  `notes/milestone-10a-textbook-review-2026-12-01.md` for reproduction details.
  Milestone 10b and the published-paper redraws follow the 10a approval gate.

### 2026-12-01 — First textbook example approved

- The user approved A02, the two observed groups in `ISwR::energy`, after
  seeing its figure in chat. Its 22 women are grouped as 13 lean and 9 obese,
  with 24-hour energy expenditure recorded for both groups.
- The broader examples page is at `dev/m10/examples/index.html`. Resume
  Milestone 10a with the remaining semantic review and review of the page.
  The Milestone 8 screen-reader check also remains open.

### 2026-12-01 — Textbook examples approved and workflow gallery started

- The user approved the full 30-example 10a gallery and asked to proceed.
  This opens 10b. The [current textbook regrade](notes/milestone-10a-current-regrade-2026-12-01.md)
  covers all 117 designs, with direct review of 79 current picture and
  short-description pairs and exact carry-forward evidence for the other 38.
  It documents remaining limits and three audit variants that need correction.
  The gallery version of I06 now names the time to death or censoring.
- The draft at `dev/m10/workflows/index.html` has all 25 workflow entries.
  The original lab reference and 13 invented cases have figures, runnable
  code, and written descriptions. All 14 passed count and layout or timeline
  checks. The page was checked at desktop and phone widths.
- The gallery exposed a failure in long descriptions for a plain ML
  partition. Fixed it and added a regression check.
- The [paper shortlist](notes/milestone-10b-paper-shortlist-2026-12-01.md)
  identifies the proposed workflows, the source locations for reported
  counts, and the limits of each redraw. Paper redraws start after shortlist
  approval. The Milestone 8 screen-reader check remains open.

### 2026-12-01 — Textbook audit corrections verified

- Corrected F04 to count boxes, preparations, and tests separately. F11
  now flags conflicting accounts of program assignment. H08 shows random
  treatment allocation and leaves its scope by clinic open.
- Rebuilt all 117 audit figures and descriptions. All passed the count
  and layout checks, and 38 still exactly match their paired archived
  results. Read the three corrected figures and descriptions against
  their keys and updated the regrade.
- Rebuilt the 14 finished workflow figures and their code and descriptions.
  All 14 passed. The 11 published-study diagrams await shortlist approval.
  The Milestone 8 review page is ready for a screen-reader user.
- The full package suite passed 13,794 checks in a separate copy with
  the tracked reference images present.

### 2026-12-01 — Six openly licensed studies added to the workflow gallery

- The user approved the original paper shortlist subject to openness.
  Verified public full text and a Creative Commons Attribution licence
  for six original papers. Recorded their licence evidence and the
  source location of each displayed fact in the shortlist.
- Built the nested ecological sampling, crossover trial, stepped-wedge
  trial, interviews and focus groups, sequential mixed methods, and
  systematic review figures with commented R scripts and descriptions.
  The local gallery has 20 checked diagrams and links each published
  example to its paper.
- Five original papers lack a verified licence permitting adaptation.
  The shortlist proposes five CC BY substitutes for the user's review,
  including new sources for the same SEQC project and Nigeria survey.
- The user paused work for a later session. The local handoff in
  `CLAUDE.local.md` records the current branch, rebuild commands, and
  verification results. Resume with the decision on the five substitutes.

### 2026-12-02 — All 25 workflow diagrams ready for review

- The user approved the five openly licensed substitutes. Added the
  sequencing benchmark, parallel trial, Nigeria household survey,
  OpenSAFELY cohort and prospective sepsis model evaluation.
- The [paper notes](notes/milestone-10b-paper-shortlist-2026-12-01.md#count-references-for-the-five-redraws)
  trace each displayed count and record the licence evidence. The sepsis
  example uses the abstract and Table 1 counts and distinguishes historical
  tuning from later evaluation.
- All 25 examples ran from their exported R code and passed applicable
  count, layout or timeline checks. Inspected the five new figures and
  checked the page's local links, alternative text and 11 paper references.
- Rebuild with `Rscript --vanilla notes/workflow-gallery.R dev/m10/workflows`
  and open `dev/m10/workflows/index.html` to review all 25 figures and their
  descriptions and R scripts. The gallery awaits picture approval.
- The [textbook audit](notes/milestone-10a-textbook-review-2026-12-01.md) and
  [screen-reader review](notes/milestone-8-explain-2026-11-30.md) have their
  own rebuild commands.

### 2026-12-02 — Five new gallery pictures reviewed

- The user reviewed the sequencing benchmark, parallel trial, Nigeria
  household survey, OpenSAFELY cohort and sepsis model evaluation one at a
  time in Brave and gave the go-ahead after the final picture.
- All 25 have a passing result. Confirmation that the user has seen the
  other 20 gallery figures remains open for the milestone's picture review.

### 2026-12-02 — Milestone 10 complete

- The user confirmed they had seen the other 20 gallery figures.
  All 25 workflows passed the applicable checks, including 11 redrawn
  from approved, openly licensed papers. This closes milestone 10b.

### 2026-12-02 — Milestone 11 spreadsheet reader built

- The user gave the go-ahead to start Milestone 11. Added a one-row-per-step
  CSV template and completed trial and review examples. CSV works with
  spreadsheet editors and the existing R dependencies.
- `flow_read_sheet()` reads typed counts as text, calls the existing flow
  functions, and identifies rows with invalid steps or cells. The package
  help lists supported columns and operations.
- Rendered and inspected the trial and review examples. The count checks
  found zero problems and zero notes across both designs. The browser form
  and the five-person usability review remain open.
- The full package test suite passed in a clean copy with the tracked SVG
  references present. Built and installed the package, then confirmed the
  installed reader could load and plot both bundled examples.

### 2026-12-02 — Milestone 11 browser form built

- Built the form with editable study steps, two bundled examples, a diagram,
  structured descriptions, PDF download, and the R code used. The app and
  spreadsheet use the same step compiler. Its 20 focused tests pass.
- Checked the local Shiny preview in Chromium at desktop and phone widths.
  Verified keyboard focus, step errors, both drawings, description and code
  access, and PDF download. Axe found zero violations in the empty, error,
  completed trial, and completed mobile review views.
- Exported the static Shinylive app and tested it in Chromium. The build
  expands WebR filesystem images to work around a startup failure observed
  with compressed images. The form drew again after browser networking
  was disabled. The final diagram preview renders at the diagram's natural
  size and scales to the viewport. Axe found zero violations in the static
  page, empty, error, trial, and mobile review states checked.
- Added the GitHub Pages workflow. Pages is disabled and the saved GitHub
  command-line login is invalid. Publishing and five unaided participant
  sessions remain open. The participant task and results sheet are ready.

### 2026-12-02 — Builder demo approved

- The user approved the captioned [browser demo](web/media/study-builder-demo.mp4).
  It builds a trial from a blank form and saves the diagram as PDF. The
  [written walkthrough](notes/study-builder-demo.md) lists the same inputs.
- Verified GitHub access as `batestguy` before committing the builder and
  demo on the current development branch.
- The next Milestone 11 work is to publish the builder and complete the five
  independent sessions. Milestone 12 covers documentation, outside review,
  and the first release.

### 2026-12-02 — Documentation becomes the next priority

- The user removed the requirement for five people to draw studies
  independently. The no-code milestone now uses verified walkthroughs
  and demos with matching R examples to teach the supported paths.
- Researched the teaching patterns in dplyr, ggplot2, gtsummary, table1,
  consort and the Shiny gallery. The [documentation plan](notes/documentation-plan.md)
  maps the existing example material onto the planned pkgdown site.
- The [trial walkthrough](notes/study-builder-demo.md) now includes the R
  translation and a matching spreadsheet. Running the published code and
  reading the CSV produced identical flow objects, with the three losses
  on the treatment branch. Public publishing remains open.

### 2026-12-02 — Documentation standard adopted

- Researched guidance on tutorial design, runnable examples, accessible
  diagrams and demos, and maintaining documentation. The
  [documentation standard](notes/documentation-standard.md) gives
  authoring and review checks for the planned site.
- Applied the standard to the trial lesson and added a repeatable check
  for its R example, CSV, counts and PDF. The
  [handoff](notes/documentation-handoff.md) starts with the local pkgdown
  site and trial and dataset lessons.

### 2026-12-02 — Local documentation site and first two lessons

- Built the local pkgdown site with a getting-started trial, a PlantGrowth
  counting lesson and a function reference grouped by task.
- Built and installed the package with both vignettes. Verified the trial's
  CSV and R counts, the rows behind each PlantGrowth group, and the local
  site on desktop and mobile. Followed the browser trial from a blank form
  through PDF download.
- The [documentation handoff](notes/documentation-handoff.md) records the
  build command and the next step of bringing across the galleries.

### 2026-12-02 — Complete the local documentation coverage

- Added five task guides for the browser and spreadsheet, flow structure,
  count tracing and checks, timing and evaluation, and sharing results.
- Integrated the 30 textbook cases and 25 workflows, including a source
  index for the 11 published studies. Preserved their case IDs and outputs.
- Linked every public function's reference page to a worked guide. The
  repeatable site build checks the topic coverage and guide targets. The
  expanded example check runs the guide code and verifies file exports.
- The [documentation handoff](notes/documentation-handoff.md) records the
  local build. The public site and release gates remain open.

### 2026-12-02 — Update the release checklist

- At the user's request, removed manual screen-reader testing from the
  remaining acceptance checks. The existing verified description checks
  satisfy Milestone 8 under the revised criteria.
- Next, assemble the documentation and browser builder as one site and
  verify the combined preview before public publishing.

### 2026-12-03 — Published documentation and browser builder

- Published the combined [documentation and browser builder](https://batestguy.github.io/studydesignflow/)
  from `website-publication` at `10c0721`. GitHub Actions built both
  galleries and passed the documentation examples.
  [Deployment run](https://github.com/batestguy/studydesignflow/actions/runs/47034319736)
- Verified the public builder, trial and review redraws, lesson links,
  CSV and PDF downloads, and captioned walkthrough in Chrome. The
  [documentation handoff](notes/documentation-handoff.md) records the
  published branch and checks.
- The public builder passed keyboard and phone checks. Axe found zero
  violations in the five checked views. Drawing still worked after
  browser networking was disabled. This completes Milestone 11.
- Additional captioned demos, outside review and the first release
  remain open.

### 2026-12-03 — Publish the revised walkthrough

- Published the [worked-examples walkthrough](https://batestguy.github.io/studydesignflow/articles/walkthrough.html)
  with five code-and-diagram examples, a soundtrack, matching English
  captions and a chapter transcript. The trial guide links to this video
  and keeps its written instructions and PDF.
- The former short video is excluded from the site and its public URL
  returns 404. The repository retains the earlier recording.

### 2026-12-03 — Redesign the documentation and expose R code

- Built a homepage around Jerry Bannister's worked trial, with the rendered
  diagram, runnable code, walkthrough and links to the guides.
- Made lesson examples visible alongside their results. All 55 gallery
  examples display complete scripts and keep their R downloads.
- Checked code visibility, keyboard copying and phone layout in the browser.
  Ran the lesson checks and all 55 downloaded gallery scripts.

### 2026-12-03 — Show example diagrams and embed the walkthrough

- Embedded the captioned walkthrough on the documentation home page and
  linked to its transcript and chapters.
- Added figures for the distinct study designs in the guides and for the
  rendered designs in the function reference examples. Inspection and
  export examples point to or show the design they use.

### 2026-12-03 — Record first-release progress

- Reconciled the roadmap with the deployed documentation and verified
  builder. Through the first release, 12 of 14 milestones are complete.
- The textbook audit has grades for all 117 designs. Confirmation of the
  complete core picture review is open, alongside the remaining demos,
  outside review and release tag.
  [First-release status](notes/release-status-2026-12-09.md)

### 2026-12-09 — Close the textbook audit (6b)

- The user confirmed the full 46-picture core set. All 117 designs keep
  their grades, and the recorded source gaps stay visible: books were not
  read and two open sources could not be opened.
- Six core designs sit outside the published review sets (C04, D05, D15,
  H04, I03, J03); their grades come from the 117-design audit.

### 2026-12-09 — Finish milestone 12 with the last browser demos

- Two packaged examples now back new builder buttons. `study-survey.csv`
  starts with 60 villages, draws 12 selected villages as one summary box,
  selects 300 households, excludes 28 and reaches 272 adult respondents,
  counted in villages, households and respondents. `study-partition.csv`
  splits 2,400 patient records into 1,680, 360 and 360.
- The app gained **Try a survey** and **Try a split**, and `web/prepare.R`
  stages both files. The browser guide gained two worked sections with the
  exact field values, the diagrams, the equivalent `flow_edit()` calls and
  count assertions, so a wrong count fails the documentation build.
- The documentation build now copies both CSVs into `media/` for the
  download links in those sections.
- New known limitation recorded: every spreadsheet and browser cell is text,
  so a numeric number of boxes cannot be passed to `flow_cluster()` and
  `{k}` reads "1". The survey demo therefore states the cluster count in the
  summary text.
- `DESCRIPTION` moves to `0.1.0` and `NEWS.md` records the first release.

### 2026-12-09 — Final checks and the first tag

- `R CMD build` produced `studydesignflow_0.1.0.tar.gz` and rebuilt both
  vignettes, including the new guide sections, without error.
- `R CMD check --as-cran --no-manual`: 0 errors, 0 warnings, 2 notes. The
  notes are "New submission" and "unable to verify current time" (this
  machine cannot reach a clock server). Two earlier notes were fixed: a
  localhost link in a vignette, and the `.freebuff` directory being packaged.
- testthat: 13,788 passing, 0 failures, 0 warnings, 10 skipped (9 on CRAN,
  1 because `{svglite}` is not installed).
- Tag `v0.1.0` created locally. Nothing was pushed.

### 2026-12-09 — Plan the JSS submission

- Recorded milestone 14: a submission to the *Journal of Statistical
  Software*, which charges no author fees and is indexed in Scopus (Q1).
  Added its checklist, the material the project already supplies (the
  2026-11-25 package comparison) and the material still to build (JSS-style
  manuscript, one replication script with an output log).
- The outside `ship-reviewer` review moved from milestone 12 to the first
  step of the submission, because it needs an interactive OpenCode session
  and should finish before the manuscript is assembled.
  [JSS submission status](notes/release-status-2026-12-09.md)

### 2026-12-10 — Turn the JSS plan into a handoff

- Reviewed the JSS requirements and the papers for `vtree`, `PRISMA2020`,
  and `dtrackr`. The existing comparison remains pilot evidence. The first
  new task is to reproduce the published trial used in the `vtree` paper
  with shared inputs and an expected result fixed before comparison.
- Moved the outside review after the comparison and reproduction materials
  are ready for a reviewer to run. Release checks can proceed in parallel.
  The [submission handoff](notes/documentation-handoff.md#journal-submission-handoff)
  records the five phases and completion checks. Comparison, review, and
  manuscript work are still open.

### 2026-12-10 — Run the shared comparisons

- Reproduced the published three-arm trial in `vtree` and `studydesignflow`
  with a shared seven-row input. Also rendered the survey and prospective
  model cases and recorded the parts represented by `selecta`, `dtrackr`,
  and `pycohortflow`. [Comparison inputs, scripts and results](notes/jss/comparison.md)

### 2026-12-10 — Verify the release, reproduce from materials alone, draft the manuscript

- Phase 2: the public `v0.1.0` archive downloads and installs cleanly;
  `R CMD check --as-cran` on current source is 0 errors, 0 warnings,
  2 NOTEs ("New submission"; unverifiable clock). Caveat found: the
  tagged archive predates the Yusuf/Esther credit edits, so it lists
  Jerry Bannister only. CRAN-vs-Zenodo decision still needs author
  approval.
- Phase 3: from a fresh folder with only the reproduction materials and
  a clean install of the public archive, `code.R` ran in ~35 s and
  produced all 13 outputs with every count assertion passing;
  `code.html` generated via `knitr::spin`. Figures inspected. The
  OpenCode `ship-reviewer` cross-family review remains open.
  (Superseded later that day: outside review omitted by the
  corresponding author's instruction; see the entry below.)
- Phase 4: drafted the JSS manuscript (`notes/jss/manuscript/`,
  official `jss.cls`) with the three verified figures; compiles to
  9 pages locally (missing `pzc` header font on this machine only).
  TODOs are author-only: affiliations/ORCIDs/CRediT, four bibliography
  entries to verify from DOI records, author read-through.
  [Verification record](notes/jss/verification-2026-12-10.md)

### 2026-12-10 — Fill author details, assemble the submission packet, show copies

- Byline order updated to Jerry Bannister, Esther Ben, Yusuf Strong
  Mashat (Esther before Yusuf) on the manuscript, `DESCRIPTION`,
  ROADMAP, handoff and site index. Id details from public records:
  Bannister, ORCID 0009-0002-3302-9558, Department of Statistics,
  Abubakar Tafawa Balewa University, Bauchi; corresponding e-mail
  jzbannister@atbu.edu.ng. Ben, Department of Statistics, ATBU Bauchi.
  Mashat, Plateau State College of Health Technology, Pankshin (both
  from their published AJPAS 2025 record). No public ORCID found for
  Ben/Mashat; none invented.
- Contributions (CRediT, corresponding author's words): Ben and Mashat
  gave the ideas; Bannister built the product. All four previously
  flagged bibliography entries verified from DOI records
  (Aliyu 2021, Wong 2026, Spinner 2020, Hopewell 2025).
- Outside review omitted by the corresponding author's instruction;
  labelled self-review recorded (`notes/jss/self-review-2026-12-10.md`).
- Submission packet assembled in `notes/jss/submission/` (PDF, source,
  figures, reproduction materials, rebuilt `studydesignflow_0.1.0.tar.gz`)
  and shown to the authors for approval before any external submission.
  Not yet submitted to JSS or CRAN: both need author approval and
  Ben/Mashat ORCID confirmation.

### 2026-12-10 — Fix PDF text-layer scramble, audit vs JSS, re-verify reproduction

- Quoted fragments splicing abstract tail into the Introduction were a
  raw-extraction artefact of the local build, not page order: visually the
  pages were always correct. Root cause found in the compile log:
  `\code{flow_check()}` inside `\Abstract` put `_` in math mode (spaces
  lost in extraction, abstract tail swallowed in the text layer). Fixed by
  using `\texttt{flow\_check()}` in the abstract and `\code{name()}`
  directly (no wrapper macro) in the body; also added T1 fontenc +
  glyphtounicode so extracted text keeps underscores/spaces. Rebuilt PDF
  is 8 pages; abstract tail present printed and extracted; only remaining
  local error is the missing Zapf Chancery header font on this machine
  (JSS production TeX has it).
- JSS compliance audit against https://www.jstatsoft.org/authors recorded
  in `notes/jss/submission/SUBMISSION-CHECKLIST.md`: passes PDF/source/
  MIT licence/replication/ASCII/S3/size requirements; CRAN availability
  is JSS's stated preference (not a hard rule) and is disclosed in the
  checklist's paste-ready editor comment.
- Reproduction re-run fresh from the packet payload: clean-lib install of
  the packet tarball (0.1.0), comparison deps installed locally
  (`vtree` 5.7.0, `selecta` 0.6.1, `dtrackr` 0.5.0, `pycohortflow` 0.2.0),
  `Rscript --vanilla code.R` exit 0, no Error/Warning lines, ~16 s,
  all 13 expected outputs present.
- Packet copies refreshed (8-page PDF/tex/bib) and opened for the authors.
  Web submission still pending: JSS OJS needs the corresponding author's
  own login; Milestone 14 stays open until the submission ID is recorded.

### 2026-12-10 — Correct Yusuf Strong Mashat affiliation (Bokkos)

- Corresponding author corrected Mashat's affiliation: Plateau State
  University, Bokkos, Nigeria (previously recorded from the AJPAS 2025
  record as Plateau State College of Health Technology, Pankshin).
  Updated in the manuscript (byline + Affiliation block), submission
  packet copies, SUBMISSION-CHECKLIST.md and
  `notes/documentation-handoff.md`; PDF rebuilt (8 pp., clean except the
  local `pzc` header font) and packet refreshed.

### 2026-12-10 — Submit to JSS (submission #7098)

- Submitted through the JSS OJS wizard after the corresponding author's
  go-ahead ("finish"): **submission #7098**, "studydesignflow:
  Publication-Quality Study-Design Flow Diagrams in R", by Jerry
  Bannister, Esther Ben and Yusuf Strong Mashat. JSS confirmed
  "Submission complete"; the article is now in editorial prescreening.
- Uploaded 20 files: the 8-page JSS-style PDF, rebuilt
  `studydesignflow_0.1.0.tar.gz`, LaTeX source (`.tex`/`.bib`/`jss.cls`/
  `jss.bst`/logo), three figures, and the replication materials
  (`code.R`, `code.html`, `replication.md`, `comparison.md`,
  `comparison.R`, trial scripts/data, `pycohortflow-trial.py`).
  Editor comment discloses that CRAN submission is planned as a
  follow-up (Milestone 13) and the tarball accompanies the article.
- Contributor e-mails: OJS requires an e-mail per contributor and no
  public addresses exist for Ben/Mashat, so both carry the
  corresponding author's `jzbannister@atbu.edu.ng`; Bannister is the
  sole primary contact. Add their real addresses when they confirm
  them. Milestone 14 is complete on submission; the journal's peer
  review follows separately.

### 2026-12-10 — Submit to CRAN (resubmission, pkg_id 366053)

- First CRAN attempt (same day) reached Step 3 with pkg_id 366050, but
  the maintainer confirmation email to `jzbannister@atbu.edu.ng` never
  arrived and the package never entered CRAN's incoming queue.
- Resubmitted at the corresponding author's request ("resubmit the
  CRAN") via https://xmpalantir.wu.ac.at/cransubmit/ with the comment
  referencing pkg_id 366050 and asking CRAN to cancel/ignore the
  unconfirmed attempt. New submission **pkg_id 366053**.
- Tarball unchanged: `studydesignflow_0.1.0.tar.gz`, 250,532 bytes,
  MD5 `ec3cbb29cd7d704c02facb5e222a404c`; `R CMD check --as-cran
  --no-manual` 0 errors, 0 warnings, 2 NOTEs ("New submission";
  "unable to verify current time").
- Still awaiting maintainer confirmation click on the emailed link;
  only then does the package pass to CRAN review.

### 2026-12-10 — Zenodo GitHub archiving pending GitHub sign-in in Playwright

- Corresponding author is logged into Zenodo; "Sync now" redirects the
  Playwright window to a fresh GitHub OAuth sign-in (separate session
  from Brave). Awaiting the author's GitHub sign-in in that window
  before enabling `batestguy/studydesignflow` and publishing a new
  GitHub release (existing `v0.1.0` predates `.zenodo.json`).

### 2026-12-10 — Zenodo DOI minted (10.5281/zenodo.25059599)

- Zenodo GitHub integration enabled for `batestguy/studydesignflow`
  (toggle ON) after the corresponding author's GitHub sign-in +
  **Authorize zenodo** in the Playwright session. Earlier sync hit a
  403 stale-state page, then synced normally (repo listed, ON).
- Two failed archive attempts diagnosed from Zenodo's Errors tab:
  (1) `resource_type` as an object -> "Not a valid string";
  (2) `resource_type` as a string -> "Missing data for required
  field" (GitHub agent ignores `resource_type`; official example
  uses `"upload_type": "software"`).
- Fixed `.zenodo.json` to `"upload_type": "software"`, deleted and
  recreated the canonical GitHub release/tag `v0.1.0` at commit
  `09a9d30` (the failed `v0.1.0-zenodo` release remains as a record
  and was not archived). CRAN wording in the metadata was also
  corrected to "submitted, confirmation pending" (not yet on CRAN).
- Published: **version DOI 10.5281/zenodo.25059599**
  (https://doi.org/10.5281/zenodo.25059599), concept DOI
  10.5281/zenodo.25059598. Record verified via the Zenodo API:
  Software, MIT, open access, 2026-12-10, creators Bannister
  (ORCID 0009-0002-3302-9558, ATBU) / Ben (ATBU) / Mashat (Plateau
  State University, Bokkos), file
  `batestguy/studydesignflow-v0.1.0.zip`.

### 2026-12-10 — README close-out and 30-second paper film

- README rewritten thoroughly: current status table (milestones 0–14),
  JSS submission #7098, Zenodo DOI 10.5281/zenodo.25059599, CRAN
  pkg_id 366053 awaiting maintainer confirmation, test/check/reproduction
  evidence, snapshot table of the three paper figures, and links to the
  site, browser builder, textbook and workflow galleries.
- New 30-second paper film `web/media/studydesignflow-paper-30s.mp4`
  (765 KB, H.264/AAC, verified 30.0 s; poster
  `studydesignflow-paper-30s-poster.png`) built from the paper figures
  with the same soundtrack as the existing captioned walkthrough.
  Frames at 3 s and 15 s extracted and inspected. Linked from the README
  hero and Watch section. No claim is made that it is published on the
  site until the Pages workflow next runs.
- Session closed out pending only external events: CRAN maintainer
  confirmation click (by the corresponding author), CRAN review, and
  JSS prescreening.

### 2026-12-10 — 30-second paper film replaced by a paper scroll-through

- `web/media/studydesignflow-paper-30s.mp4` replaced (same filename and
  links): the previous captioned figure-slides film is now a caption-free
  scroll through all eight pages of the submitted JSS paper
  (`notes/jss/submission/studydesignflow.pdf`), top page 1 to the bottom
  of page 8. No captions, overlays or subtitle stream.
- Specification kept: 1280x720, 30 fps, exactly 30.0 s, H.264/AAC, and the
  same opening 30 s of "My All" (Mariah Carey, performed by Polina
  Ponomaryova) as the walkthrough and previous film (audio correlation
  with the previous film 0.998). Poster regenerated from the first frame
  (paper title page) and the README film caption updated.
- Reproducible build: `dev/make-paper-scroll-video.py` (PyMuPDF + Pillow
  piping frames to ffmpeg). First, middle and final frames extracted and
  inspected; the old captioned film is backed up in `dev/` (gitignored).

### 2026-12-10 — Paper film published on the site

- The site build (`notes/build-documentation.R`) copied only the
  walkthrough film into `_site/media/`, so the paper film returned 404
  on GitHub Pages (seen when verifying the first publish of
  `1f2b3cc`). The build now also copies
  `studydesignflow-paper-30s.mp4` and its poster, and the homepage
  (`pkgdown/index.md`) gains a second `study-watch` section, "Scroll
  the paper" (30 seconds), whose player is filled by
  `add_home_walkthrough()`. No captions are added, matching the film.
  The film itself is unchanged (rebuilt earlier by
  `dev/make-paper-scroll-video.py`).

### 2026-12-10 — Paper film slowed down: pauses, and renamed

- The too-fast 30-second scroll (`1f2b3cc`) blurred past the figures.
  Rebuilt by `dev/make-paper-scroll-video.py` at a readable scroll
  speed (150 px/s) with pauses at the right moments: 4 s on the title
  page, 5 s on each figure (Figure 1 trial, Figure 2 survey, Figure 3
  model — located from the PDF's image/caption geometry), 4 s at the
  end. Film length 116 s; the song keeps playing and fades out over
  the last 3 s. Still caption-free, same Mariah Carey track.
- Renamed `studydesignflow-paper-30s.mp4` ->
  `studydesignflow-paper-scroll.mp4` (poster likewise): it is no
  longer 30 seconds. README, homepage section ("Scroll the paper",
  now "About 2 minutes") and the site-build copy list updated.
  Verified by motion: frame pairs inside pauses are static
  (mean|diff| ~0) while travel pairs move; pause frames inspected —
  each figure fills the screen with its caption.

### 2026-12-10 — Site fix: paper film/poster actually copied to _site/media/

- The build constructed the poster path as
  `studydesignflow-paper-scroll.png` (via paste0 with "png"), but the
  file is `studydesignflow-paper-scroll-poster.png` (matching the
  walkthrough's `...-poster.png` naming). `has_paper_film` was
  therefore FALSE in CI, neither file was copied, and the homepage
  player added in `6728080` pointed at a 404. Fixed by naming both
  files explicitly; aria-label updated to "about 2 minutes". The
  homepage section itself was already live ("Scroll the paper").

### 2026-12-11 — CRAN fixes for 0.1.0, and the steps to resubmit

- The two 2026-12-10 uploads (pkg_id 366050 and 366053) were never
  confirmed, and CRAN's incoming checks would have flagged them: three
  help pages (`flow_apply`, `flow_exclude`, `flow_outcome`) lacked
  `\value`, and 12 README and vignette links pointed to files not in
  the package. Fixed in `3f0b478`, which also adds the maintainer as
  copyright holder with the ORCID iD, a BugReports field, and an SVG
  test skip for machines where `grDevices::svg()` cannot open (GitHub's
  macOS runner has no XQuartz, which made the macOS check fail).
- Checked by GitHub Actions R CMD check on `3f0b478`: all five
  platforms pass, macOS included (0 failures, 13,786 tests passing).
- `CRAN-SUBMISSION-STEPS.md` (repository root, kept out of the package
  by `.Rbuildignore`) lists the remaining steps: build the tarball
  locally, `--as-cran` check, win-builder, Mac builder, fill
  `cran-comments.md`, submit, confirm the email. `cran-comments.md`
  now records the GitHub macOS result; win-builder and Mac builder
  results are still to be added.
- Open: the new tarball is not yet built or submitted (milestone 13).

### 2026-12-12 — CRAN confirmation lost; sysadmin mails sent; JSS editor decision

- JSS editor decision (2026-12-11, seen 2026-12-12): the manuscript
  (#7098) must be resubmitted only after CRAN submission. Do not
  resubmit to JSS until CRAN accepts the package.
- Third CRAN attempt pkg_id 366267 (2026-12-12) reached Step 3. No
  confirmation mail arrived for 366267, 366050, or 366053. Inbox and
  Spam searches for `cran`, `cransubmit`, and each id found nothing.
  The package is absent from CRAN incoming/newbies/pending.
- Mail to `cran-sysadmin@r-project.org` sent 2026-12-12 10:34 AM
  (subject: CRAN confirmation email not received - studydesignflow
  pkg_id 366050, 366053, 366267). Automatic out-of-office reply at
  10:35 AM from Günter Stohl directed urgent matters to
  `statmath-it@wu.ac.at`; short mail sent there the same morning.
  Both mails are in the Sent folder. Full text and next steps:
  `notes/cran-handoff-2026-12-12.md`.
- Decision: keep maintainer `jzbannister@atbu.edu.ng`; do not switch
  to Gmail. Reuse the verified tarball (MD5
  `ec3cbb29cd7d704c02facb5e222a404c`). Do not submit a fourth time.

### 2026-12-14 — Co-author emails added; clean rebuild; resubmit to CRAN

- Esther Ben email `benesther@atbu.edu.ng` and Yusuf Strong Mashat
  email `bwehlak61@gmail.com` added as ctb in `DESCRIPTION` (and
  regenerated `man/studydesignflow-package.Rd`, `README.md` authors).
  Maintainer stays Jerry Bannister <jzbannister@atbu.edu.ng>.
- `.Rbuildignore` now excludes `.playwright-cli`, `output/`, `.Rcheck`
  so browser logs stay out of the tarball. Fixed `<method>` HTML
  validation note in `flow_assign`.
- New tarball `studydesignflow_0.1.0.tar.gz` (248K, MD5
  `689f76f55faa688600727e1b3a1cd22e`): `R CMD check --as-cran
  --no-manual` 0 errors, 0 warnings, 2 NOTEs (new submission; unable
  to verify current time). Full manual check fails locally only:
  TinyTeX missing `pcrr8t` font — not a package error.
- Deleted stale R temp folders on C: incl. 2.4G `Rtmpm2XGwF` from the
  timed-out build. C: free space 66G -> 69G.
- Submitted to CRAN the same day (maintainer instruction): pkg_id
  366504, Step 3 reached — confirmation mail sent to the maintainer.
  Package enters the CRAN queue only after that mail's link is
  clicked; not yet on CRAN. Details: `notes/cran-handoff-2026-12-14.md`.

### 2026-12-14 — Computational Statistics submission COST-S-26-01517

- Completed the Editorial Manager draft started 2026-12-13:
  Software Article, Manuscript Data finished, proof built and
  approved. Manuscript number COST-S-26-01517 (internal id 11542).
  Main Menu: Submissions Being Processed (1).
- Added co-author emails in Manuscript Data: Esther Ben
  `benesther@atbu.edu.ng`, Yusuf Strong Mashat
  `bwehlak61@gmail.com`. Both records show "Author Institution is
  Unverified"; the system allowed proceed anyway.
- Proof checked: title page, Fig. 1-3, Table 1 and References
  render. One defect: 8 ?? cross-reference marks in the first
  copy of the proof PDF (local PDF has 0). Citations resolve.
  Subscription route only — no Open Choice / APC.
- Details: `notes/compstat-submission/submission-checklist.txt`.
- Still open: click the CRAN confirmation link for pkg_id 366504
  in the maintainer mailbox. The package is not on CRAN yet.

### 2026-12-14 — Paper scroll film remade from the Computational Statistics paper

- Rebuilt `web/media/studydesignflow-paper-scroll.mp4` and its poster
  from `notes/compstat-submission/studydesignflow.pdf` (9 pages,
  COST-S-26-01517), replacing the old JSS film. The film pauses on
  the title page, Fig. 1-3, Table 1 and the Declarations. Length
  114 seconds. Build script `dev/make-paper-scroll-video.py` now
  searches both "Figure 1:" and "Fig. 1" captions.

### 2026-12-22 to 2026-12-23 — Computational Statistics decision; Research Synthesis Methods rewrite

- 2026-12-17: Computational Statistics sent the submission back for
  technical fixes; it was re-approved the same day. Its number in the
  journal's mail is COST-D-26-01262 (earlier notes said COST-S-26-01517).
- 2026-12-22: Computational Statistics did not accept the paper; the
  editor's comment was that its contribution to computational
  statistics is limited.
- 2026-12-23: Rewritten as a Software Focus article for *Research
  Synthesis Methods* (Scopus Q1; no fee for Nigeria-based corresponding
  authors under Cambridge's Open Equity initiative; no CRAN requirement).
  Lead example: the PRISMA flow diagram of Mansfield et al. (2018, BMJ
  Open, CC BY), plus a reconstructed screening log, a `flow_check()`
  typing-error report, dual screening with adjudication, and the
  remdesivir trial. Comparison with PRISMA2020 (source of v1.1.5
  checked), PRISMAstatement and consort.
- Figures rerun with R 4.3.3 and ggplot2 3.5.2; outcome boxes drawn
  white (`outcome_fill = "white"`) because the journal asks for no tints.
- Packet in `notes/rsm-submission/`. The journal's ScholarOne site
  blocked the cloud browser at its human check; the corresponding author
  is submitting from his own device.
- Found while preparing: an empty-string `note` on one top box makes
  `flow_describe()` print "(6,587 records; )" (use `NA`); loop arrows give
  a ggplot2 3.5.2 warning that `arrow.fill` is ignored in `geom_path()`.

### 2026-12-23 — CRAN: maintainer address changed, tarball rebuilt, submission waits for 7 January

- Cause of the missing confirmation emails: Kurt Hornik (CRAN) wrote on
  2026-12-13 that mail to jzbannister@atbu.edu.ng was rejected with
  "Domain not found". The reply was in spam until today.
- Maintainer address is now batesthommie@gmail.com (user's decision, public).
  Changed in DESCRIPTION and the package help page. README links to
  `notes/` and `web/` made absolute, because those folders are not in the package.
- CRAN submissions are offline from 2026-12-22 to 2027-01-07 (notice on
  the submission page), so nothing was submitted.
- Tarball: `dev/cran-2027-01/studydesignflow_0.1.0.tar.gz` (git-ignored),
  MD5 9f6cca4970c218edc76a98f00ac7885a. Checked on Windows, R 4.5.2, in
  parts: `R CMD check --as-cran --no-manual --no-tests` and a separate run
  of the test suite. 0 errors, 0 warnings, 2 notes (new submission, with
  orcid.org status 403; current time not verified). Tests: 13,798 passed,
  0 failed, 9 skipped (skipped on CRAN by design).
- The GitHub check of 80434f4 is marked failed only because no macOS
  runner was available; the four Windows and Ubuntu jobs passed.
- Reviewed the Research Synthesis Methods packet: the example script gave
  the same results on Windows (R 4.5.2, ggplot2 4.0.3), and the Mansfield
  counts match that paper's own Figure 1. Four fixes are needed before
  submission.
- README status updated after the tarball was built, so rebuild and check
  again on the day of submission.
- Open: the four manuscript fixes, the journal submission, the CRAN
  submission after 7 January and the confirmation click in Gmail.
  Everything needed is in `notes/handoff-2026-12-23.md`.

### 2026-12-23: audit of published review flow diagrams

- Followed `notes/prisma-audit/protocol.md`. 43 articles taken in random order,
  3 excluded, 40 diagrams read.
- The result is held back here and in the paper until a person has checked the
  diagrams by eye.

### 2026-12-23: selecta and Schematex run on the paper's examples

- selecta 0.6.1 and Schematex 1.1.9 run on the Mansfield review, planted
  errors, dual screening and reports becoming studies. Results, scripts and
  output: `notes/rival-test/`.
- selecta also counts records across several sources and returns them, so the
  paper must not present that as new.
- Found in ours: naming a unit hides an impossible change (28 reports, 40
  studies), and section 3.4 of the manuscript calls a note an error.
- Open: the new lead claim, then the rewrite and Table 1.

- **2026-12-23, paper rewritten around how screening decisions were made.**
  The user asked to focus on what is new. Journal stays *Research Synthesis
  Methods*: its pages say Software Focus takes R packages, it is indexed in
  Scopus, and Nigeria is on the Cambridge Open Equity Initiative list. The
  invented examples were replaced by two real CC BY 4.0 screening logs from
  Zenodo (24035894 and 24238717). First: 79 of 96 full texts and 13 of 19
  included studies came from records on which the two reviewers' votes
  differed. Second: 43 of 800 records were screened by two reviewers. Every
  number comes from `notes/rsm-submission/supplementary/rsm_examples.R`, run
  with the archived 0.1.0. Table 1 now compares PRISMA2020, selecta and
  Schematex and has rows where they do better. Figures are 1000 dpi and about
  1 MB each. New runs: `notes/rival-test/selecta3.R`, `manual_search.R`.
  Package: `flow_check()` gives a note when studies outnumber their reports,
  or when reports differ from the records left (not in 0.1.0). Full test
  suite on the final code: 13,810 checks, 0 failed.
  The audit is not in the paper. Nothing committed or submitted.
  Review of the draft found that in the first log the first reviewer's vote
  matches every title and abstract outcome (1,823 of 1,823), so the paper says
  the conflicts show contested records, not that the second reviewer changed
  the result. It also corrected the Schematex entries (warnings are printed in
  its figure; it follows the template layout). Open: the Zenodo record and the
  README still mention earlier journals.

### 2026-12-23: public pages brought into line with the paper

- All three authors approved the paper (reported by the user).
- README, website home page, `.zenodo.json`, release notes and the profile
  page now describe the current paper; earlier journals stay only in this log.
- Development version numbered 0.1.0.9000. The archived 0.1.0 is unchanged.
- Trial counts in Figure S1 (612, 13 and 3 excluded, 596, 193, 191, 200)
  checked against the text of the trial report (PMC7442954): all match.
- The audit files stay out of git for now.
- Open: the description on the public Zenodo record, a person's check of the
  audit, the journal submission, CRAN after 7 January 2027.

- Paper film remade from the current Word paper: 15 pages, 189.5 s, 1280 x 720,
  5.1 MB, same soundtrack. Table 1 and both figures are taller than the screen,
  so each is held at the top, panned and held at the bottom. Frames at all 11
  stops were looked at.
- Zenodo record 25059599: description updated and read back from the public
  record. Files, version, date and DOI unchanged.

### 2026-12-23: submitted to Research Synthesis Methods

- Submitted as a Software Focus article through ScholarOne, on the
  corresponding author's instruction; the site showed its confirmation page.
  The corresponding author confirmed the declarations for all three authors.
  Open Data and Open Materials badges requested.
- "Use of AI tools" reworded before submission: it now states the authors'
  own writing and that Claude helped write the code, drafted parts of the
  text and corrected the English.
- Figure files reduced to 39 megapixels each, still tagged 1000 dpi: the
  journal's converter refuses more than 40. The first proof was read page by
  page; in the rebuilt proof the two figure images were checked.
- The files in `notes/rsm-submission/` are the ones submitted.
- Open: the journal's decision; the paper film still shows the earlier AI
  wording; a person's check of the audit; CRAN after 7 January 2027.

### 2026-12-23: paper film matches the submitted paper

- Rebuilt from the submitted Word file, so it shows the submitted "Use of AI
  tools" text. Same length (189.5 s), pauses, poster and soundtrack; 5.2 MB.
  Frames at all 11 stops and the AI paragraph were looked at.
- Open: the journal's decision; a person's check of the audit; CRAN after
  7 January 2027.
