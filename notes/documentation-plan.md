# Documentation plan for studydesignflow

Help readers identify their design, see what a correct diagram looks
like, and reproduce it. Start with a trial that works in the browser,
spreadsheet and R. Use textbook datasets to teach design ideas, then
use published studies to teach what to draw and how to trace the counts.
Use the [documentation standard](documentation-standard.md) to write and
review each page.

## What to borrow from other packages

| Source | Observed pattern | Apply it here |
|---|---|---|
| [dplyr articles](https://dplyr.tidyverse.org/articles/) | A first lesson, then articles on operations readers need together, such as grouping and joins. | Teach a small flow through to a result before grouping advanced articles by task. |
| [ggplot2 introduction](https://ggplot2.tidyverse.org/articles/ggplot2.html) | Code and rendered figures alternate as the author adds parts to the same plot. | Show the start box, the split and the new result as the reader adds stages. Explain what the lines and boxes represent. |
| [gtsummary tutorial](https://www.danieldsjoberg.com/gtsummary/articles/tbl_summary.html) and [FAQ and gallery](https://www.danieldsjoberg.com/gtsummary/articles/gallery.html) | A familiar dataset supports a basic result and realistic variations. The gallery answers specific questions with code and output. | Keep a coherent tutorial and a gallery readers can scan by question. Use the same checked case in the browser, spreadsheet and R where practical. |
| [table1 examples](https://cran.r-project.org/web/packages/table1/vignettes/table1-examples.html) and [consort vignette](https://adayim.github.io/consort/articles/consort_diagram.html) | Show the data or counts before building the result. The consort vignette illustrates data-backed and step-by-step construction. | Start each example with the counted unit and input. Demonstrate typed counts and counts computed from records, and explain when to choose each. |
| [Shiny gallery](https://shiny.posit.co/r/gallery/) | Small feature demos pair a working interface with source code. | Pair each point-and-click demo with its field values, diagram and R code. |

Use pkgdown to build the site from the package help and articles.
Ship a short introductory vignette with the package. Render the larger
galleries, paper redraws and videos on the site so the package installation
stays small. Name the introductory vignette for the package so pkgdown
provides a Get Started link. Group the function reference by purpose.
[pkgdown introduction](https://pkgdown.r-lib.org/articles/pkgdown.html) ·
[R Packages on vignettes](https://r-pkgs.org/vignettes.html)

## Site structure

| Section | What readers should find |
|---|---|
| **Get started** | Pick Browser, Spreadsheet or R. Draw a 100-participant trial with one exclusion, check its result, and save a PDF. Give an install command, a complete R example, the captioned video and the exact inputs. |
| **Guides and vignettes** | Teach one design question at a time. Include a runnable opening example, a more realistic variation and a link to a related study. Include task guides on counting from data, connecting branches, checking a result and exporting. |
| **Examples** | Keep one textbook examples page with a table of contents and stable links for all 30 approved examples. Give the 25 workflow cases their own index, with published studies clearly attributed. Make cases findable by design question, visual form and available inputs. |
| **Point-and-click demos** | Put a short video, written steps and the result next to the case. Offer the live form or spreadsheet wherever the current tool can reproduce the case. Link to R for advanced work. |
| **Function reference** | Group the help pages into building steps, data and validation, time and evaluation, drawing and styling, and descriptions and exports. Link from each public function to a relevant example. |
| **Limits and alternatives** | Describe what each input route covers. Explain when a design can be shown as a flow and also needs a field plan or schedule. Link to dedicated reporting tools such as consort or PRISMA2020 where appropriate. |

## Vignettes and case coverage

These article families connect introductory examples to realistic
workflows. The letter and number labels are IDs in the textbook catalog.

| Vignette or guide | Textbook or starter case | Workflow and published case links |
|---|---|---|
| Simple groups, assignment and exclusions | Demo trial, *PlantGrowth* (B01), *energy* (A02) | Parallel trial (McManus et al.), software A/B test |
| Laboratory, factorial and blocked designs | Factorial biofeedback and drug (C01), seed rates in blocks (D01), oats in split plots (E01) | Reference cultures, samples to assays, SEQC sequencing batches (Xu et al.), split-plot field trial |
| Nested and crossed units | Rats (F02), gauge repeatability and reproducibility (F06) | Cages and animals, ecological trapping (Li et al.) |
| Repeated measures, crossover and time | Antifungal crossover (G05), orthodontic growth (H06), irregular visits (H07) | Crossover trial (Dicken et al.), stepped-wedge trial (Fuller et al.), panel with refreshment, companion timelines |
| Survey sampling and response | Clustered school sample (J04) | Nigeria household survey (Aliyu et al.), mixed web and phone, panel with refreshment |
| Interviews, mixed methods and evidence reviews | Small data-collection example and a two-source screening flow | Interviews and focus groups (Namey et al.), sequential mixed methods (McIlfatrick et al.), systematic review (Mansfield et al.) |
| Observational data and record linkage | Case–control tables (I02), time to death or censoring (I06) | Linked registers, OpenSAFELY cohort (Mathur et al.) |
| Web, sensors and annotation | Invented scraping or sensor examples | Scrape to labelled set, repeated scraping, API collection, sensor outages, adjudication loops, language-model evaluation |
| Train, validate and test | Built-in prediction, cross-validation and forecast examples | Prospective evaluation (Wong et al.), with companion fold grids to teach grouping, time order and gaps |
| Count from data, audit and publish | Data-backed built-in trial and its typed counterpart | Inspect contributing rows and count units, show planned versus actual counts, style a diagram, describe it and export it |

The [textbook gallery evidence](milestone-10a-textbook-review-2026-12-01.md)
covers 30 approved examples across ten families. The larger audit has
117 entries, including three special field designs in family K. Use the
audit to document limits such as field geometry and weighted memberships.
Keep existing source uncertainties visible in the teaching examples.
[Textbook catalog](textbook-designs-list.md) ·
[Current regrade](milestone-10a-current-regrade-2026-12-01.md)

The [workflow gallery source](workflow-gallery.R) has 25 cases, including
11 approved published studies, 13 invented examples and the original
culture diagram. Reuse its executable scripts, figures and descriptions.
Keep each paper's citation, DOI, licence, source for every count and
the limits of the redraw. Check that each article distinguishes facts
reported in the paper from choices about how to depict them.
[Paper source notes](milestone-10b-paper-shortlist-2026-12-01.md) ·
[Timeline examples](timeline-review.R)

## Browser, spreadsheet and R

Show the same input, diagram and count units across the three routes
where the inputs match. State the available routes beside each example.

| Task | Browser and spreadsheet | R |
|---|---|---|
| Draw a typed study flow | Both support starting groups, splits, assignment, clustering, selection, exclusions, applying a procedure, outcomes, copies, pools and partitions. Cases can use multiple starting streams or continue from named end boxes. | Add details such as per-box notes, structured exclusion reasons and overlapping pool groups. |
| Calculate counts and trace them to rows | Enter counts already obtained from another source. | Use data-backed verbs and inspect contributing rows. |
| Draw record linkage, a return loop, a timeline or a fold grid | Use the R route for these displays. | Use `flow_link()`, `flow_loop()`, `flow_timeline()` or `flow_folds()`. |
| Read, check and share | The browser draws, shows a written description and R code, and downloads a PDF. R reads the spreadsheet's UTF-8 CSV with `flow_read_sheet()`. | Audit with `flow_check()`, customise and save figures, and export descriptions and metadata. The CSV from `flow_export()` is a reporting table with a different structure from the one-row-per-step input. |

The form opens four bundled examples (trial, review, cluster survey and
data split) and has no spreadsheet upload control. The written demos start
with the approved blank-form trial and the editable two-stream review, then
cover editing counts, recovering from a branch-name error, drawing a cluster
survey and drawing a training, validation and test split. Use the advanced R
version of the published trial to demonstrate structured exclusion reasons.
Label any simplified browser example and explain the detail that changed.
[Builder implementation](../web/app.R) ·
[Spreadsheet reader](../R/read_sheet.R)

## What goes on each example page

1. State what the diagram answers and show the expected result early.
   Name the counted units and explain meaningful changes, arrows or
   repeated participation.
2. Give the input and complete R code that runs in a fresh session. Explain
   each decision next to its code and link to the function help. Offer a
   downloadable script for longer cases.
3. Include alt text and a structured diagram description. Give demos
   playback controls and an equivalent written route with the field
   values. Caption audio when present. [W3C media guidance](https://www.w3.org/WAI/media/av/)
4. List the input routes, data dependencies, expected result, source and
   scope. For a published study, show where the counts came from and
   leave unknown quantities explicit.
5. Link to a variation, a relevant published study and the function
   reference. Address common mistakes such as ambiguous box labels or
   mixing counts with different units.

## Build order and checks

1. Build the pkgdown skeleton and first vignette from the
   [100-person trial](study-builder-demo.md). Verify the browser, R and
   spreadsheet versions. Add a built-in textbook dataset such as
   *PlantGrowth* next so readers can learn how to count from rows.
2. Bring across the approved galleries with stable case IDs. Use a
   coverage index that maps case, question, input route, data, R functions,
   expected result and source. Check coverage against all 32 public
   exports and link each user task to a worked case.
3. Add standalone guides where the workflow gallery has gaps, including
   fold grids, data-backed authoring and row tracing, editing, styling
   and exports. Link from the vignettes and generated reference to these
   examples.
4. Build the docs and browser tool into one GitHub Pages deployment,
   with documentation at the root and the builder below it. Verify
   worker startup under that nested URL, links to videos and downloads,
   and working redraws. [GitHub Pages custom workflows](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages)
5. Run the published code with its declared data, confirm the displayed
   counts and links, and compare videos with the current interface. Check
   keyboard and mobile use. Correct or record problems
   before the outside review and first release.

The [published site](https://batestguy.github.io/studydesignflow/) has two
vignettes, five task guides, both approved galleries, a published-study
source index and worked-guide links for every public function. The browser
guide includes written demos for editing a review, fixing a branch
selection, drawing a cluster survey and drawing a training, validation and
test split, each with its field values, diagram and R code.

The first release is tagged `v0.1.0`. Two items remain, both recorded in the
[JSS submission status](release-status-2026-12-09.md): the outside review and
the submission itself. Additional captioned video clips were not needed once
every compatible case had written steps beside its diagram. See the
[documentation handoff](documentation-handoff.md) for the build command and
verification results.
