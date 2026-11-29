# Repository Guidelines

## Project Structure

`studydesignflow` is an R package for documenting study designs with ggplot2 flow
diagrams and cross-validation grids. Package code lives in `R/`. Start with
`R/flow.R` for the flow object, `R/verbs.R` for core verbs, and `R/data.R` for counts
and row tracking. Layout and rendering live in `R/layout.R`, `R/render.R`, and
`R/grid_draw.R`. Generated help lives in `man/`. Tests, fixtures, and SVG snapshots
live under `tests/testthat/`. Use `dev/` for scratch renders and `notes/` for
tracked research scripts and evidence.

## Build, Test, and Develop

Use R 4.1 or later. Run these commands from the repository root. Install
`devtools` and `roxygen2` locally if needed, since the lockfile omits them.

- `Rscript -e "renv::restore()"` restores dependencies from `renv.lock`.
- Run `devtools::load_all()` in an interactive R session to try local changes.
- `Rscript -e "devtools::document()"` regenerates `man/` and `NAMESPACE`.
- `Rscript -e "devtools::test()"` runs the suite. Use `devtools::test(filter = 'layout')` in R to run just the layout tests.
- `Rscript -e "devtools::check()"` builds and checks the source package. Aim for zero errors, warnings, and notes.

## Coding Style

Use two-space indentation, `<-` for assignment, and snake_case names. Follow the
`flow_*` naming pattern for new public flow verbs. Edit roxygen comments in
`R/` and regenerate the help files. Preserve user-entered counts and keep
data-backed counts traceable to their source rows.

## Testing Guidelines

Use testthat edition 3 and name files by behavior, such as `test-layout.R`.
Check layout coordinates and overlap separately from rendering. After layout or
renderer changes, render the reference diagram to PNG and inspect it. Review
intended vdiffr snapshot changes with `testthat::snapshot_review()`.

## Commits and Pull Requests

Use concise, descriptive subjects. Recent feature commits identify the roadmap
part, such as `Part 7c: step details (who, tool, when, where, how)`. In pull
requests, summarize the change, link the relevant issue or roadmap item, report
checks run, and include a before-and-after render for visual changes. Record
milestone progress in `ROADMAP.md` with a new dated entry.
