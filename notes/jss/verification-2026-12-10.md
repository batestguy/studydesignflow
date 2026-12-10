# JSS verification record — 2026-12-10

Evidence for Milestone 14 Phases 2–4. Machine: Windows 11 x64, R 4.5.2,
Python 3.14.4, Pandoc 3.8.

## Phase 2 — public release verified

- The public `v0.1.0` GitHub release asset downloads (250,407 bytes,
  HTTP 200) and installs from source into a clean library:
  `studydesignflow 0.1.0` loads correctly.
- **Version caveat:** tag `v0.1.0` points at `d32f5ec`, which predates the
  co-author credit edits (`8f38037`: Yusuf Strong Mashat, Esther Ben).
  The public archive therefore lists Jerry Bannister only. Before journal
  submission, either cut a new archive/DOI containing the credits or
  record `d32f5ec` as the submitted version with the credits carried in
  the manuscript byline. Needs an author decision.
- `R CMD build` + `R CMD check --as-cran --no-manual` on the current
  source: **0 errors, 0 warnings, 2 NOTEs** — "New submission" and
  "unable to verify current time" (this machine cannot reach a clock
  server). Full test suite passed inside the check.
- Distribution decision (CRAN Milestone 13 vs version-specific Zenodo
  DOI): **not yet taken** — requires author approval for an external
  action. The check above is the evidence CRAN would need.

## Phase 3 — reproduction from materials alone

- Copied `code.R`, `comparison.R`, `studydesignflow-trial.R`,
  `vtree-trial.R`, `survey-model.R`, `pycohortflow-trial.py`,
  `trial-counts.csv`, `replication.md` into a fresh folder
  (`dev/jss-verify/materials/`), installed the public tarball into a
  clean library, comparison packages at the tested versions
  (`vtree` 5.7.0, `selecta` 0.6.1, `dtrackr` 0.5.0, `pycohortflow` 0.2.0).
- `Rscript --vanilla code.R`: **exit 0 in ~35 s**. All 13 expected
  outputs produced (`figures/`): 8 PNGs, 2 descriptions, 3 input CSVs.
  Every count/graph assertion in the scripts passed, including the
  trial key (612 / 16 = 13+3 / 596 / 197, 199, 200 / 193, 191), the
  survey units (662,855 / 3,848 / 97,250 / 186,405), and the model
  cohort (227,091 = 7,401 + 219,690 across the four site rows).
- `code.html` generated with `knitr::spin` + `rmarkdown::render`
  (611 KB) and saved as `notes/jss/code.html`.
- Figures inspected after rendering: trial, survey and model diagrams
  show the intended labels, counts, units, exclusions and dashed
  data-step edges; `vtree` figure matches its published counterpart's
  facts.
- **Outside review still open:** the planned OpenCode `ship-reviewer`
  cross-family review has not run (needs an interactive session).
  This clean-room re-run is a reproduction check by the project
  session, not a substitute for that independent review.

## Phase 4 — manuscript draft

- `notes/jss/manuscript/studydesignflow.tex` (+ `.bib`, official
  `jss.cls`/`jss.bst`, three rendered figures) compiles to a 9-page
  PDF. Local compile caveats only: TinyTeX here lacks the `pzc`
  (Zapf Chancery) metrics the class uses for its header, so first-page
  header glyphs drop locally; and `orcidlink` is made optional until
  real ORCIDs exist. Body, figures, tables and references resolve.
- Claims are limited to the verified runs above. Marked TODO in the
  draft: author affiliations, ORCIDs, CRediT contributions, funding/
  acknowledgements, exact bibliography details for Aliyu 2021, Wong
  2026, Spinner 2020 and Hopewell 2025 (verify author lists/titles
  from DOI records), and the distribution-route sentence.

## Remaining blockers (author actions, not yet done)

1. Confirm affiliations, ORCIDs and CRediT roles for all three authors.
2. Decide distribution route: CRAN (Milestone 13) or Zenodo DOI; and
   settle the credits-in-archive caveat above. Then publish the site
   credit edits when authorised.
3. Run the OpenCode `ship-reviewer` cross-family review; record findings.
4. Verify the four flagged bibliography entries; all authors read the
   draft PDF.
5. Submit via the JSS system after author approval; record the receipt
   in `ROADMAP.md`.

## Supplement (2026-12-10, author details and packet)

- Byline order changed to Bannister, Ben, Mashat at the corresponding
  author's instruction. Bannister ORCID 0009-0002-3302-9558 from his
  GitHub profile link and ORCID record; verified e-mail
  `jzbannister@atbu.edu.ng` used as the corresponding-author address.
- Ben/Mashat affiliations from their shared published record
  (Asian J Probab Stat 2025, doi:10.9734/ajpas/2025/v27i7779).
  CRediT: Ben/Mashat conceptualization (ideas); Bannister software
  lead and writing lead (built the product).
- Outside review omitted by instruction; see
  `notes/jss/self-review-2026-12-10.md`.
- Submission packet: `notes/jss/submission/` (19 files). Archive
  rebuilt from current source so the submitted package lists all
  three authors.
- Status: NOT submitted. JSS and CRAN (or Zenodo) submission await
  the authors' approval after reviewing these copies.

## Submission record (2026-12-10)

- Submitted via the JSS OJS wizard on the corresponding author's
  confirmation: **submission #7098**, "Bannister et al." JSS showed
  "Submission complete" and placed the article in prescreening.
- 20 files uploaded and classified (PDF manuscript, source tarball,
  LaTeX source, 3 figures, replication materials). Ben/Mashat
  contributor e-mails were set to the corresponding author's address
  (no public addresses found; OJS requires one per contributor);
  replace with theirs when confirmed. Mashat's affiliation in the
  submitted record is Plateau State University, Bokkos (corresponding
  author's correction, 2026-12-10).
