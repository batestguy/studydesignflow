# Documentation handoff

Updated 2026-12-10. The public documentation builds from
`website-publication`. The [first-release status](release-status-2026-12-09.md)
records completion and the remaining work. The
[roadmap](../ROADMAP.md) records milestone status and the
[documentation plan](documentation-plan.md) defines coverage and checks.
Use the [documentation standard](documentation-standard.md) when editing
the lessons, task guides or galleries.

## Journal submission handoff

**Resume here:** the [three shared comparisons](jss/comparison.md) have run.
Use their saved inputs and scripts to assemble the paper's reproduction
materials and prepare the independent review. The direct trial comparison
follows [Section 4 of the vtree paper](https://www.jstatsoft.org/article/download/v114i04/4757)
and its [replication code](https://www.jstatsoft.org/article/download/v114i04/4759).

### Starting state

- The package has a local `v0.1.0` tag and source archive. The public download
  for that exact release remains unverified. The saved local package check
  passed the tests and reported two notes, one for a first submission and one
  because it could not verify the current time.
- The two galleries, browser builder, worked examples, and source index for
  11 published studies supply material for the paper. Use the published-study
  entries in [the workflow gallery script](workflow-gallery.R) to find the
  survey and external-validation cases, their citations, licences, and count
  sources. The existing examples can be checked with
  `Rscript --vanilla notes/check-documentation.R`.
- The [original eight-case comparison](comparison-2026-11-25.md) is a pilot.
  Its author selected and graded the cases without blinding, and some cases
  were chosen because the package was built for them. It did not include
  `vtree` or a Python comparison.
- The reviewed local site credits Jerry Bannister, Esther Ben, and Yusuf Strong Mashat in that
  order (corresponding author's updated instruction, 2026-12-10). Those
  credit edits still await publication. Affiliations confirmed from the
  published record: Bannister and Ben, Department of Statistics, ATBU
  Bauchi; Mashat, Plateau State College of Health Technology, Pankshin.
  Contributions (CRediT): Ben and Mashat --- conceptualization (ideas);
  Bannister --- software and writing (built the product). Bannister's
  ORCID is 0009-0002-3302-9558; no public ORCID found for Ben/Mashat. [CRediT role definitions](https://credit.niso.org/contributor-roles-defined/)
- The refreshed comparison has run; the reproduction script, `code.html`,
  self-review (outside review omitted by the corresponding author's
  instruction), and manuscript draft are complete. The submission packet
  is assembled in `notes/jss/submission/` and shown to the authors before
  submission. Remaining: author approval to submit, and CRAN/Zenodo
  publication of the credit-updated archive. The roadmap records status.
  [Roadmap](../ROADMAP.md)

### Phase 1 — Compare the tools on shared cases

1. Start with the published trial above. Transcribe the relevant source
   figure into a count and branch key. Label any reconstructed rows as such
   and cite the source figure or table for each count. Save the input, the
   expected result, both scripts, and the two rendered diagrams.
2. Apply the same procedure to a published cluster household survey and a
   prediction model with external validation from the workflow gallery.
   Test `selecta`, `dtrackr`, and Python's `pycohortflow` where their documented
   scope fits the case. Include a specialist tool such as `PRISMA2020` in the
   related-work discussion. It illustrates what a focused R package and
   browser demonstration can do for a single reporting standard.
3. Record tool versions, documented setup, and any manual edits. For each
   figure, check counts, units, exclusions, and branch or join meaning against
   the key. Record when a tool was outside its documented scope or when the
   team could not reproduce the result. Give credit for useful features and
   report where a specialist tool serves the case better.

**Done when:** the three cases have sourced, shared inputs and expected
outputs, the comparison runs from saved scripts, and a results table links
each finding to the relevant figure or output. Send that evidence to the
outside reviewer in Phase 3.

[vtree paper and materials](https://www.jstatsoft.org/article/view/v114i04) ·
[selecta comparison](https://phmcc.github.io/selecta/articles/feature_comparison.html) ·
[dtrackr paper and review](https://joss.theoj.org/papers/10.21105/joss.04707) ·
[pycohortflow package](https://pypi.org/project/pycohortflow/) ·
[PRISMA2020 paper and demo](https://journals.sagepub.com/doi/full/10.1002/cl2.1230)

### Phase 2 — Prepare the public package in parallel

1. Identify the exact source version for the paper. Confirm which commit and
   archive include the credit edits, and record the version, commit, and
   public download or installation command. Check the new credits on the
   published home page, contributor page, and both galleries when that site
   update is authorized and deployed.
2. Build the candidate archive and run `R CMD check --as-cran` on a current
   development version of R. Use Winbuilder for a Windows check if helpful.
   Save the output, resolve warnings and significant notes, and explain any
   remaining notes in the CRAN submission comments if that route is chosen.
3. Decide whether to submit to CRAN under milestone 13. JSS prefers a standard
   package repository where possible. A version-specific Zenodo DOI is a
   permanent citation for an archive. If CRAN is deferred, record the reason
   and the exact installation route the journal will receive.

**Done when:** the candidate can be downloaded and installed following the
written instructions, the check results are recorded, and the chosen
distribution route is recorded. Obtain authorization before publishing,
archiving, or submitting anything externally.

[CRAN submission checklist](https://cran.r-project.org/web/packages/submission_checklist.html) ·
[JSS author requirements](https://www.jstatsoft.org/authors) ·
[GitHub and Zenodo archiving](https://docs.github.com/en/repositories/archiving-a-github-repository/referencing-and-citing-content)

### Phase 3 — Assemble the reproduction materials and run the outside review

1. Reuse the checked gallery inputs and comparison scripts to make a single
   commented `code.R` that recreates each manuscript figure, table, and
   reported number. Document installation, data sources and redistribution
   terms, and platform requirements. Use paths relative to the materials,
   set any random seeds, and end with `sessionInfo()`. Generate `code.html`
   with `knitr::spin("code.R")` and record the run time and platform.
2. Ask a reviewer outside the project to install the package and reproduce
   the results using only the handoff materials. Give them the source key so
   they can also check whether the figures convey the study designs correctly
   and whether the comparison treats the other tools fairly. Run the planned
   OpenCode `ship-reviewer` review, including a reviewer from a different
   model family, to check the package and evidence. Record which review was
   actually completed and what it covered.
3. Record findings with the affected case or file, the correction or
   documented limitation, and the result of the recheck. Carry unresolved
   limitations into the paper and repeat the clean run after substantive edits.

**Done when:** an outside reviewer reproduces the results from the materials
alone, the planned software review is recorded, and material findings are
resolved or documented in the submission materials. Aim for a run under an
hour on a regular computer, in line with the journal's guideline.

[JSS reproduction and review guidance](https://www.jstatsoft.org/authors)

### Phase 4 — Draft and verify the manuscript

Use the JSS template. Explain what the package represents, show how a reader
can produce and verify each example, and discuss what the comparison shows
about the strengths and limits of each approach. A working claim to test is
that the same approach can describe how observations move through different
kinds of study, using checked counts and traceable source rows where those
rows are available. Identify reported aggregate counts and reconstructed
data in the examples. Include the browser route where it helps explain the
workflow and keep the article's claims within the verified evidence.

**Done when:** the PDF follows JSS style, all authors have reviewed it, and
each figure, table, and reported number matches the final reproduction run.

[JSS style guide and templates](https://www.jstatsoft.org/style)

### Phase 5 — Submit and handle reviews

Assemble the JSS-style PDF, the exact source archive with package help files,
the reproduction script and its HTML output, and any required data or access
instructions. Confirm the MIT licence entry, author metadata, and agreement
to submit. After an authorized submission, record the date, submission ID,
and version of each attachment. For revisions, keep a point-by-point reply
and rerun the materials after changes to the code or paper.

**Done when:** the submission is sent and its receipt is recorded in the
roadmap. Editorial acceptance is a later outcome.

[JSS submission checklist](https://www.jstatsoft.org/about/submissions) ·
[JSS submission guide](https://www.jstatsoft.org/guides/submission)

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
