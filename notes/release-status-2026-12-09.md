# First release status

As of 2026-12-09, **all 14 milestones through the first tagged release are
complete (100%)**. Version `0.1.0` is tagged locally and packaged. The
documentation, the browser builder and the two galleries are live. Work now
moves to the Journal of Statistical Software (JSS) submission.
[Public documentation](https://batestguy.github.io/studydesignflow/)

## How the percentage was calculated

Each milestone in the [roadmap](../ROADMAP.md) counts once. This includes
the scaffold (0) and the separate textbook audit (6b). The first-release
denominator covers milestones 0 through 12, including 6b. A milestone earns
one completion credit when its recorded acceptance conditions are met.

| Scope | Complete | Open | Deferred | Completion |
| --- | ---: | ---: | ---: | --- |
| Through the first tagged release | 14 | 0 | 0 | 14/14 = 100% |
| Entire roadmap, including CRAN and JSS | 14 | 1 | 1 | 14/16 = 87.5% |

CRAN submission (13) stays a separate decision. The JSS submission (14) is
open.

## What changed since 2026-12-03

- **6b closed.** The user confirmed the full 46-picture core textbook set on
  2026-12-09. All 117 designs keep their grades and recorded source gaps.
- **The remaining compatible-case demos are built.** The browser gained
  **Try a survey** and **Try a split**, matching two new packaged examples,
  `inst/examples/study-survey.csv` and `study-partition.csv`. The cluster
  survey and the training/validation/test split are worked through with
  written steps, field values, R code and count assertions in the
  [browser and spreadsheet guide](../vignettes/articles/browser-and-spreadsheet.Rmd).
- **First release prepared.** `DESCRIPTION` moves to `0.1.0`, `NEWS.md`
  records the release, and `v0.1.0` is tagged.
- **Outside review omitted (2026-12-10).** The corresponding author
  instructed that the OpenCode `ship-reviewer` review be omitted and the
  work done in-session; a labelled self-review was recorded instead
  (`notes/jss/self-review-2026-12-10.md`).

## What is complete

| Roadmap area | Delivered and checked |
| --- | --- |
| 0 to 5 | Public repository, core R package, lab and trial examples, survey sampling, pooled and data-backed flows, machine-learning splits, and fold grids. |
| 6 | Built and compared examples across competing packages, recorded the results, and used them to revise the roadmap. |
| 6b | 117 textbook designs listed, drawn and graded; 46 core pictures approved. |
| 7 to 9 | Count checks, recorded units and collection details, linking and repeat flows, written and machine-readable exports, and timelines whose axes were checked against the data. |
| 10 | Published 30 approved textbook examples and 25 approved workflows. The workflow source index documents 11 openly licensed studies. |
| 11 | Published the spreadsheet template, reader and in-browser builder. Verified the trial and review, including the treatment-only exclusion, counts, branch error recovery, generated R code and PDF download. |
| 12 | Live documentation and builder, the remaining browser demos, final checks and the `v0.1.0` tag. |

[Package comparison](comparison-2026-11-25.md)

[Textbook gallery](https://batestguy.github.io/studydesignflow/examples/textbook/index.html)

[Workflow gallery](https://batestguy.github.io/studydesignflow/examples/workflows/index.html)

[Builder checks](milestone-11-usability.md)

## What remains: JSS submission

Milestone 14 records the submission to the *Journal of Statistical Software*
(`https://www.jstatsoft.org/`), which charges no author fees and is indexed
in Scopus (Q1). Its checklist needs four things beyond the package itself:

| Requirement | Where the project stands |
| --- | --- |
| PDF manuscript in JSS LaTeX style | Not started. JSS templates are at `jstatsoft.org/style`. |
| Source code and help files, packaged | Done: `0.1.0`, documented exports, tests. A standard repository is preferred, so CRAN (13) becomes the natural next step. |
| Replication materials for every result, preferably one script with an output log | Partly: the galleries and `notes/check-documentation.R` reproduce the figures; they need collecting into one commented script with `code.html`. |
| GPL-2, GPL-3 or GPL-compatible licence | MIT, which is GPL-compatible. Confirm in the submission checklist. |

The [original package comparison](comparison-2026-11-25.md) provides pilot
evidence. The [journal submission handoff](documentation-handoff.md#journal-submission-handoff)
records the expanded comparison, starting with the published `vtree` trial,
and the phases for release preparation, independent reproduction and review,
manuscript drafting, and submission.

## Recheck this status

Run the documented examples from the checkout root:

~~~sh
Rscript --vanilla notes/check-documentation.R
~~~

Use the [documentation handoff](documentation-handoff.md) for the full site
build, the test history and public deployment information. Update the
percentage when a remaining milestone's acceptance conditions are recorded
in the roadmap.
