# Milestone 10a textbook examples and audit

The examples page contains 30 different study designs across families A to J.
Each entry has a dataset, a design summary, executable R code, a figure, and
a written description. The R code loads the named dataset and computes the
displayed counts. Where the source leaves a design detail open, the example
keeps that uncertainty visible. Dataset packages come from the existing
development library and do not become dependencies of studydesignflow.

## Reproduce the page and audit

```powershell
Rscript --vanilla notes/textbook-current-audit.R dev/m10/audit
Rscript --vanilla notes/textbook-examples.R dev/m10/examples dev/m10/audit/audit.csv
```

Open `dev/m10/examples/index.html`. The page includes a table of contents,
full-size figures, expandable code and descriptions, documented limitations,
and a link to the complete audit. The audit includes a figure and a long
description for every design, the matching archive grades where available,
source limits, and the current count and layout checks.

To check whether an archived grade applies to an identical current result,
extract `R/`, `DESCRIPTION` and `NAMESPACE` from Git revision `0f30876` to
`dev/m10/baseline/core` and from revision `32fb97e` to
`dev/m10/baseline/extended`. Pass `dev/m10/baseline` as the second argument
to `textbook-current-audit.R`. The two comparison columns check the figure
and short description separately against the selected archived version.

## Evidence and remaining reviews

- All 117 catalog datasets loaded. The answer keys and archived grades join
  to the catalog by ID. The archived descriptions have the same version as
  their paired picture. There are 80 designs with paired true grades in the
  archive. The 17 focused milestone 7 revisions and the additional checks of
  method labels cover specific changes.
- The selected strip-split schematic E05 previously compared the number of
  strips with the number of replicates at one split. The new schematic
  makes the unit change explicit. A field layout is still required to show
  the locations of individual strips and subplots.
- A fresh picture-only reader reviewed twelve examples. The review prompted
  clearer labels for the fertiliser-by-block design, the repeated X-ray
  measurements, the longitudinal socialisation scores, and the therapist
  ratings. Those examples use the source data and its help pages.
- A different reader reviewed the written descriptions for the same twelve
  examples. The crossover now shows response counts in each period and the
  shoe study names the boys and the feet in separate steps. Repeated visits
  without a socialisation score are identified in the long description.
- All 117 current diagrams rendered with zero count problems, overlapping
  boxes, or connectors through boxes. Thirty-two archive diagrams exceed
  seven inches at their natural size. Replaying the archived code confirmed
  that 38 current figures and their short descriptions exactly reproduce
  a version with paired true grades. The other 79 have current count and
  layout checks, with semantic evidence and gaps recorded in the audit.
- The examples page was opened at desktop and phone widths. The contents
  links, expandable code and descriptions, and all 30 images loaded.
- User review of the 10a page precedes the workflow gallery and any redrawing
  from a published paper.

## Resume here

On 2026-12-01 the user approved the first example, A02 (`ISwR::energy`),
after viewing its picture in chat. It compares 24-hour energy expenditure in
13 lean and 9 obese women. The rest of the page remains open for review.

Start with the current audit at `dev/m10/audit/audit.csv`. The 38 exact
matches carry their archived paired true grade for the picture and short
description. Continue reviewing the remaining 79 designs against their
answer keys. Open the examples at `dev/m10/examples/index.html`. For a
browser opened by the user, paste the local file address with `#A02` to
jump to the approved example. Chat inline images worked when launched
browser windows did not appear on the user's desktop.

The first example's approval leaves the 10a approval gate in place.
Milestone 8's human screen-reader check remains open. Milestone 9's seven
timeline pictures were approved after the Windows package check passed.
