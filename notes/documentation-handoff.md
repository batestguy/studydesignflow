# Documentation handoff

Updated 2026-12-03. The public documentation builds from
`website-publication`. The [first-release status](release-status-2026-12-09.md)
records completion and the remaining work. The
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

## Public site

GitHub Pages published the [documentation and browser builder](https://batestguy.github.io/studydesignflow/)
on 2026-12-03 from `website-publication`, initially at `10c0721`. The `github-pages`
deployment rules allow `main` and `website-publication`.
[Deployment run](https://github.com/batestguy/studydesignflow/actions/runs/47034319736)

The first release is tagged and the remaining browser demos are published.
The outside review and the JSS submission remain open; see the
[JSS submission status](release-status-2026-12-09.md) and the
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
- The hosted build passed the documentation examples. Chrome verified the
  public builder startup, the blank trial and review redraws, correction
  of a branch-name error, the PDF and CSV downloads, and links between
  the builder and lessons. The walkthrough played and sought correctly,
  with captions, transcript and phone layout available.
- The public builder passed keyboard and phone checks. Axe found zero
  violations on the outer page, blank form, error, trial and mobile
  review. Drawing also worked with browser networking disabled after
  startup. Startup on a fresh visit was slow during verification.
- The revised 3:53 walkthrough was published from `website-publication`
  at `b83d297`. The live video, caption track, poster and example PDF
  match the release files. The old short-video URL returns 404.
  [Deployment run](https://github.com/batestguy/studydesignflow/actions/runs/47038338856)
- The redesigned documentation is live from `website-publication` at
  `8d77be3`. The home page features Jerry Bannister's byline and the
  worked trial. Browser checks covered visible and copyable R code,
  keyboard use and phone layout across the primary docs and galleries.
  All 55 downloadable gallery scripts ran and rendered their diagrams.
  [Deployment run](https://github.com/batestguy/studydesignflow/actions/runs/47040519176)
- The homepage now embeds the captioned walkthrough and links to its
  transcript. The diagrams update published from `website-publication`
  at `25c5097`. The guides add five figures and all 31 reference pages
  with examples show their designs, for 56 reference figures total.
  Verified the figures, copyable examples and homepage playback online.
  [Deployment run](https://github.com/batestguy/studydesignflow/actions/runs/47042637016)
