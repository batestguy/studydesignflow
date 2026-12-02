# Documentation handoff

Recorded 2026-12-02. Resume on the `milestone-8-explain` branch. The
[roadmap](../ROADMAP.md) records milestone status and the
[documentation plan](documentation-plan.md) defines coverage and checks.
Apply the [documentation standard](documentation-standard.md) to the
first two lessons before extending the same approach to the galleries.

## Start next time

1. Build a local pkgdown site with a Getting Started vignette based on the
   [100-person trial](study-builder-demo.md). Put the browser demo, matching
   [CSV](study-builder-demo.csv), runnable R and expected diagram on the
   same path through the lesson.
2. Add a short `PlantGrowth` example that teaches how to calculate counts
   from the dataset. Use these first two lessons to settle the article
   layout before bringing across the galleries.
3. Reuse the [30 textbook examples](milestone-10a-textbook-review-2026-12-01.md)
   and [25 workflows](workflow-gallery.R), including 11 published studies.
   Keep stable case IDs and each paper's count sources and licence.

## Verified and open

- The builder and approved captioned video were pushed in `1a00cab`.
  The video, example PDF and source are in [the builder folder](../web/README.md).
- The trial R example and CSV produced identical flow objects and saved a
  PDF. The exclusion connects to Treatment, and the analysis counts are
  47 and 50. Run `Rscript --vanilla notes/check-documentation.R` from the
  repository root to repeat the check. Start with `git status --short --branch` and
  `git diff --check`. Ten pre-existing SVG reference deletions in the
  working copy were excluded from the builder and documentation work.
- The five-person drawing requirement was removed at the user's request.
  [Builder documentation checks](milestone-11-usability.md) now cover the
  documented routes and accessibility. The earlier Milestone 8
  screen-reader check remains open.
- GitHub Pages was disabled when last checked. Public publication,
  installation-ready vignettes, the remaining demos and the first
  release remain open. Start with a local site build.
