# Documentation handoff

Recorded 2026-12-02. Resume on the `milestone-8-explain` branch. The
[roadmap](../ROADMAP.md) records milestone status and the
[documentation plan](documentation-plan.md) defines coverage and checks.
Use the [documentation standard](documentation-standard.md) when editing
the lessons, task guides or galleries.

## Local documentation

Run `Rscript --vanilla notes/build-documentation.R` from the repository root,
then open `docs/index.html` for the documentation by itself. For the combined
site, run `Rscript --vanilla notes/build-documentation.R --with-builder` and
serve `docs/` over HTTP on localhost. For example, use
`python -m http.server 8767 --bind 127.0.0.1 --directory docs`. Open
`http://127.0.0.1:8767/`. The combined site needs Shinylive, Shiny and bslib
and an initial download of the browser runtime and its R dependencies.

The documentation build needs the package's regular R
dependencies plus pkgdown, knitr, rmarkdown, pkgload, commonmark, xml2 and
Pandoc. The textbook examples use ISwR, MASS, AMCP, lme4, agridat, nlme, GAD,
daewr, mlmRev, WWGbook, survival, SDAResources and survey. These dataset
packages are needed to build the textbook gallery and run its downloads.
The renderer can use the existing development library under `dev/complib`.

Two vignettes ship with the package, the
[100-person trial](../vignettes/studydesignflow.Rmd) and the
[PlantGrowth lesson](../vignettes/count-plants.Rmd). The five task guides and
both galleries are built for the website. Each public reference topic has a
worked-guide link from [the topic map](documentation-topics.csv), which the
build checks against the exported functions and rendered section anchors.

The gallery build uses the 30 approved textbook cases and the 25 approved
workflows. The published-study index preserves the citations, DOI, licences
and reported count sources for 11 studies. For the historical 117-design
audit, use the separate [textbook audit commands](milestone-10a-textbook-review-2026-12-01.md).

In the combined build, the **Open builder** link and lesson links open
`builder/`. The builder links back to the documentation. In a
documentation-only build, the lessons give the separate builder preview
command. The browser and spreadsheet guide includes the editable review
and recovery steps for a branch-name error.

## Start next time

Enable GitHub Pages with GitHub Actions as the source and publish the
combined build. Verify the deployed lesson links, the browser worker at
`builder/`, the example redraws, the video player, and PDF download on the
public URL. Outside review and the first tag follow. See the
[documentation plan](documentation-plan.md).

## Verified and open

- The builder and approved captioned video were pushed in `1a00cab`.
  The video, example PDF and source are in [the builder folder](../web/README.md).
- The trial R example and CSV produced identical flow objects and saved a
  PDF. The exclusion connects to Treatment, and the analysis counts are
  47 and 50. The PlantGrowth branches each trace back to ten original
  rows. Both vignettes built and were available after installing the source
  package. Run `Rscript --vanilla notes/check-documentation.R` from the
  repository root to rerun the lesson and guide examples, including the file
  exports. Ten pre-existing SVG reference deletions in the working copy were
  excluded from the documentation work.
- Chrome checks covered both diagrams, lesson links, video playback metadata,
  the CSV and PDF downloads, mobile layout and keyboard focus. The blank-form
  trial produced the expected counts and downloaded a PDF in the local builder.
- The expanded build rendered 55 gallery figures. Local links and section
  anchors passed across 48 pages. Chrome also verified the gallery and
  reference navigation, phone layout, edits to the preset review, recovery
  from its branch-name error and PDF download. A source-package build
  included both vignettes and excluded the five website-only guides.
- The five-person drawing requirement was removed at the user's request.
  [Builder documentation checks](milestone-11-usability.md) now cover the
  documented routes, keyboard and mobile use. The Milestone 8 description
  checks passed under the revised acceptance criteria.
- GitHub Pages was disabled when last checked. Public publication, the
  remaining demos and the first release remain open.
