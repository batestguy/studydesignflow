# JSS submission checklist — studydesignflow

Prepared 2026-12-10. Packet in this folder (`notes/jss/submission/`) is ready to
upload. Actual submission goes through the Journal of Statistical Software OJS
login (https://www.jstatsoft.org/) and must be completed by the corresponding
author, who is the only person with account credentials. Do not paste your
password into any chat or email.

## Compliance audit (against https://www.jstatsoft.org/authors)

| JSS requirement | This packet | Verdict |
|---|---|---|
| PDF in JSS style (`jss.cls`) | `studydesignflow.pdf`, 8 pp., built with official `jss.cls` | Pass |
| Source tarball of the package | `studydesignflow_0.1.0.tar.gz` (rebuilt with all three authors), `R CMD check --as-cran --no-manual`: 0 errors, 0 warnings, 2 NOTEs (new submission; unable to verify current time) | Pass |
| Licence GPL-2/GPL-3/GPL-compatible only | MIT (`License: MIT + file LICENSE` in DESCRIPTION) | Pass |
| Single commented replication script + `code.html` with `sessionInfo()` | `replication/code.R` (commented, `sessionInfo()` at end) + `replication/code.html` built via `knitr::spin`; re-run 2026-12-10 from clean lib: exit 0, no errors/warnings, ~16 s, all 13 expected outputs | Pass |
| Figures embedded + also supplied | `figures/{trial,survey,model}-studydesignflow.png` | Pass |
| ASCII software source | R sources and `DESCRIPTION` ASCII-clean (verified) | Pass |
| S3 methods (print/plot/summary) | NAMESPACE registers S3 methods incl. `print`/`plot`/`autoplot` for the flow classes | Pass |
| < 50 MB per upload | Packet is a few MB total | Pass |
| No page limit; >30 pp slows review | 8 pp. | Pass |
| Replication runs < 1 hour | ~16 seconds | Pass |
| Package on CRAN "if at all possible... not just GitHub" | Package is on GitHub (public `v0.1.0` archive) but not yet on CRAN. This is JSS's stated preference, not a hard requirement. Disclose it in the submission comments (text below). CRAN/Zenodo-DOI route is a separate decision for the authors (Milestone 13). | **Gap — disclose** |

## Fix applied this round (PDF text-order scramble)

The quoted scrambled fragments came from raw `pdftotext` extraction of a local
build where `\code{flow_check()}` inside the abstract put the underscore in
math mode (spaces lost, abstract tail swallowed in the text layer; the printed
page order itself was always correct). Fix: the abstract uses
`\texttt{flow\_check()}`; body function names use `\code{name()}` directly.
Verified: rebuilt PDF compiles with no errors except the local missing Zapf
Chancery (`pzc`) header font (JSS production uses a full TeX install, so the
running head renders there); abstract tail ("...released under the MIT
licence. This article explains the design...") is present in both the printed
page and extracted text; introduction begins "studydesignflow takes a
different route..." in correct order.

## OJS fields — paste-ready answers

- **Title:** studydesignflow: Publication-Quality Study-Design Flow Diagrams in R
- **Abstract:** (copy from the manuscript PDF page 1 — starts "Study reports
  need a figure that shows how the analysed data came to be...")
- **Keywords:** study design, flow diagram, CONSORT, PRISMA, cluster sample,
  cross-validation, alternative text, R
- **Authors (in order):**
  1. Jerry Bannister — Dept. of Statistics, Abubakar Tafawa Balewa University,
     Bauchi, Nigeria. ORCID 0009-0002-3302-9558 (Jerry's own only — do not
     assign it to co-authors).
  2. Esther Ben — Dept. of Statistics, Abubakar Tafawa Balewa University, Bauchi.
  3. Yusuf Strong Mashat — Plateau State University, Bokkos.
- **Corresponding author:** Jerry Bannister, jzbannister@atbu.edu.ng
- **Licence:** MIT
- **Funding / conflicts:** none declared — **confirm with both co-authors
  before submitting**.
- **CRAN-gap comment (paste into "Comments for the editor"):**
  "The studydesignflow 0.1.0 source tarball is included with this submission
  and also archived publicly on GitHub (tag v0.1.0). CRAN submission is
  planned as a follow-up; we submit to JSS now with the tarball attached, per
  the journal's guidance that source should accompany the article."

## Upload order in OJS

1. Main PDF: `studydesignflow.pdf`
2. Source: `studydesignflow.tex`, `studydesignflow.bib`, `jss.cls`, `jss.bst`,
   `jsslogo.jpg`, `figures/` (or a single zip of the manuscript sources)
3. Software: `studydesignflow_0.1.0.tar.gz`
4. Replication: `replication/code.R`, `replication/code.html`,
   `replication/replication.md`, helpers (`comparison.R`, `trial-counts.csv`,
   `studydesignflow-trial.R`, `vtree-trial.R`, `survey-model.R`,
   `pycohortflow-trial.py`)

## After submitting

Record the OJS submission ID and date here and in ROADMAP.md. JSS acknowledges
receipt, assigns an associate editor, and runs its own peer review (the omitted
outside ship-reviewer pass is a local step only; it does not replace JSS review).

## Update 2026-12-12 — editor decision, CRAN first

The JSS editor replied on 2026-12-11: for R packages, the software must be
submitted to CRAN before JSS will consider the manuscript. Resubmit only
when this requirement is fulfilled. CRAN attempts 366050 and 366053
(2026-12-10) and 366267 (2026-12-12) received no confirmation mail;
`cran-sysadmin@r-project.org` and `statmath-it@wu.ac.at` were written to
on 2026-12-12. Full state and next steps: `notes/cran-handoff-2026-12-12.md`.
Do not resubmit to JSS until CRAN accepts the package.
