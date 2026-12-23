# Protocol: do the numbers in published review flow diagrams fit each other?

Written 2026-12-23, before any article was sampled or any diagram opened.

**Question.** In what share of recent open-access systematic reviews does the
flow diagram contain at least one pair of numbers that cannot both be right,
as reported by `flow_check()`?

**Frame.** Europe PMC records with "systematic review" in the title, open
access, full text in Europe PMC, CC BY licence, published in 2025. The query,
date and number of hits are recorded.

**Sample.** All identifiers in the frame are sorted and put in random order
with a fixed seed (20261223). Articles are taken in that order until 40 are
eligible. No article is replaced for any reason other than those below, and
every exclusion is listed with its reason.

**Eligible.** The article reports a completed systematic review and has a flow
diagram of study selection, in English, readable, with at least one stage where
a count can be compared with the counts next to it. Excluded: protocols,
corrections, umbrella reviews of reviews, and articles without such a diagram.

**Reading.** Every number is copied as printed, with its box label. No number
is corrected or inferred. Every number in a diagram with a reported mismatch
is read a second time from the image.

**Comparisons.** (1) Sources add up to the stated total identified. (2) Records
after removals equal records before minus those removed. (3) Records screened
minus excluded equals the next stage. (4) Reports sought minus not retrieved
equals reports assessed. (5) Reports assessed minus excluded equals those
included, only if both are in the same unit. (6) Exclusion reasons add up to
their stated total. Streams joined from other sources are added in.

**Classes.**
- *Mismatch*: a comparison in one unit fails and nothing printed in the
  diagram or its legend explains it.
- *Explained*: it fails, but the diagram or legend explains it, for example a
  reason list that allows several reasons per report.
- *Unit change*: the numbers differ where reports become studies. Not an error.
- *Fits*: all comparisons hold.

**Main result.** Number and percentage of diagrams with at least one mismatch,
with a 95% Wilson interval. Secondary: which comparison fails, size of the
difference, and number of comparisons per diagram.

**Reporting.** The result is reported whatever it is. Articles with a mismatch
are not named in the paper's text; the full data table is supplementary. A
mismatch shows that numbers do not fit; it does not show that the review's
conclusions are wrong.

**Limits known in advance.** One reader (an AI model), with a second reading of
mismatches only; a person must check the mismatches before publication. The
sample covers open-access CC BY articles from one year.
