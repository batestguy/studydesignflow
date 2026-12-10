# Self-review — JSS submission (2026-12-10)

The planned OpenCode `ship-reviewer` outside review is **omitted by the
corresponding author's instruction** ("omit review and do it yourself").
This file records the review performed in its place: a clean-room
reproduction plus a claim-by-claim cold read of the manuscript against
the evidence. It is a self-review, and is labelled as such everywhere it
is mentioned; it does not claim independence.

## Reproduction (independent of the manuscript text)

- Fresh folder, materials only, clean install of the public 0.1.0
  archive, pinned comparison versions. `code.R` exit 0 in ~35 s.
- All 13 expected outputs present; every assertion passed:
  - Trial key: 612 assessed; 16 excluded (13 ineligible + 3 withdrew);
    596 randomised; arms 197/199/200; started 193/191.
  - Survey: 662,855 → 3,848 (PPS) → 97,250 households → 186,405 people;
    three units distinct.
  - Model: 227,091 = 7,401 + 219,690; site rows sum to cohort, sepsis
    and non-sepsis totals; unreported counts blank.
- Figures read after rendering: trial, survey, model and vtree diagrams
  convey the intended designs; dashed edges mark data steps in the
  model figure; step-detail key (dates, four sites) present.

## Claim check (manuscript vs evidence)

| Manuscript claim | Evidence | Verdict |
|---|---|---|
| Layout guarantees (no overlaps etc.), test suite checks as data | Package tests; `R CMD check` 13,788 tests pass (2026-12-09 record), re-verified in `--as-cran` check | Supported |
| Typed counts drawn as given; data-backed counts keep source rows | `flow_data()` behaviour in vignettes/tests | Supported |
| `flow_check()` reports, never edits | README/DESCRIPTION/tests | Supported |
| 117 textbook designs graded; 25 workflows; 11 openly licensed | Roadmap milestones 6b/10 close-outs (2026-12-09) | Supported |
| Trial/survey/model numbers in text and captions | `comparison.md` key + reproduction assertions above | Supported |
| Wong prose 221,695 vs Abstract/Table 1 219,690 discrepancy | Recorded in `comparison.md`; arithmetic reconciles to 227,091 | Supported, disclosed |
| Comparison scoping (slices, not failures) | `comparison.md` results table; scripts assert slice counts | Supported |
| "An independent reader re-ran…" (earlier draft wording) | Clean-room rerun was by the project session | **Fixed:** reworded to "The script was re-run…" |
| CRAN distribution route | No CRAN submission made; package on GitHub release | **Fixed:** manuscript states public release archive; CRAN/Zenodo decision left to authors, not claimed |

## Bibliography verification (from DOI records, 2026-12-10)

- Aliyu et al. 2021, *Annals of Global Health* 87(1):53,
  doi:10.5334/aogh.3226 — Nigeria AIDS Indicator and Impact Survey.
  Matches the survey frame/sample used.
- Wong et al. 2026, *JAMA Network Open* 9(2):e260181,
  doi:10.1001/jamanetworkopen.2026.0181 — full author list verified.
- Spinner et al. 2020, *JAMA* 324(11):1048–1055,
  doi:10.1001/jama.2020.16349.
- Hopewell et al. 2025, *BMJ* 389:e081123, doi:10.1136/bmj-2024-081123.
- Barrowman & Webster 2025, *JSS* 114(4); Collins et al. 2024, *BMJ*
  385:e078378; Page et al. 2021, *BMJ* 372:n71.

## Author metadata (public records)

- Jerry Bannister — ORCID 0009-0002-3302-9558 (GitHub profile link and
  ORCID record); Statistician, Department of Statistics, Abubakar
  Tafawa Balewa University, Bauchi; verified email
  jzbannister@atbu.edu.ng (used as corresponding-author address).
- Esther Ben — Department of Statistics, Abubakar Tafawa Balewa
  University, Bauchi (published record, AJPAS 2025). No public ORCID
  found; none invented.
- Yusuf Strong Mashat — Plateau State College of Health Technology,
  Pankshin (same published record). No public ORCID found; none invented.
- Byline order per corresponding author: Bannister, Ben, Mashat.
- CRediT per corresponding author: Ben and Mashat supplied the ideas
  (conceptualization); Bannister built the product (software, writing).

## Residual risks (disclosed, not hidden)

1. Self-review is not independent; editor/reviewer may still find issues.
2. Public 0.1.0 archive predates the co-author credits in DESCRIPTION;
   the submitted archive should be rebuilt from current source (done
   for this packet; see `submission/` and the verification record).
3. Ben/Mashat ORCIDs unknown publicly — add if they provide them.
4. Fonts/connector pixels vary by platform; scripts assert counts and
   graph structure, not pixels.

## Post-submission addendum (2026-12-10)

- Submitted to JSS as submission #7098. The journal's prescreening and
  peer review are separate from this self-review and remain mandatory.
- Mashat's affiliation was corrected by the corresponding author to
  Plateau State University, Bokkos, before submission (superseding the
  Pankshin record above).
- Ben/Mashat OJS contributor e-mails use the corresponding author's
  address (no public addresses found); update when they confirm theirs.
