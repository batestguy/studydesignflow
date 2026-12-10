# Study flow comparison for the journal paper

## Shared key fixed before drawing

| Case | Facts to recover from the output | Source |
| --- | --- | --- |
| Three-arm trial | 612 assessed, 16 excluded (13 ineligible and 3 withdrew consent), 596 randomised. The 10-day and 5-day arms allocate 197 and 199, with 4 and 8 who did not start and 193 and 191 who started. The standard-care arm allocates 200 and stays terminal at that count in the comparison. | [Spinner et al., Figure 1](https://doi.org/10.1001/jama.2020.16349) and [Barrowman and Webster, §4 and Figure 25](https://www.jstatsoft.org/article/view/v114i04) |
| Cluster household survey | A frame of 662,855 enumeration areas leads to 3,848 selected areas, 97,250 households and 186,405 adults interviewed. Selection is with probability proportional to size. The three units have to stay distinct. | [Aliyu et al., Methods and Results](https://doi.org/10.5334/aogh.3226) |
| Prospective model evaluation | Historical data lead to locally tuned models. A separate prospective stream reports 227,091 encounters (7,401 met Sepsis-3 criteria and 219,690 did not). Only that stream feeds the reported cohort. Both tuned and base models are compared using eligible prospective encounters. Leave unreported counts blank. | [Wong et al., Methods, Abstract and Table 1](https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2845595) |

Use the same facts in each tool. Check the direction and meaning of connections
as well as the labels, counts and units. Record the software versions, any
manual data shaping, and the features each tool handles well. Keep cases outside
a tool's documented scope out of its correctness score. A render is evidence
that a script runs, while an independent reader check tests whether the diagram
communicates the intended design.

The trial input contains seven aggregate rows reconstructed from the cited
study figure as simplified in the `vtree` paper. It has no participant records.
The `consent` field marks withdrawal among screened patients. The trial's later
follow-up and the reasons for withdrawal after randomisation are outside the
shared comparison, following the published `vtree` example.

## Reproduce the comparison

Run `Rscript --vanilla notes/jss/comparison.R` from the repository root. It
uses `dev/complib` and `dev/jss-python` if those local libraries exist. On a
different machine, install the R comparison packages and Python package in
their normal libraries. The runner writes figures, the secondary input
tables, and two text descriptions to `dev/jss-comparison/`.

## Results from the first run

| Tool and version | Case and generated figure | What the output establishes |
| --- | --- | --- |
| `studydesignflow` 0.1.0 | Trial, `trial-studydesignflow.png` | Both screening reasons, all three allocations and both pairs of start and non-start counts are shown. It takes the published counts directly and the standard-care branch stops at allocation. |
| `vtree` 5.7.0 | Trial, `trial-vtree.png` | The same allocation and start facts are recoverable. This reproduces the published nested-subset approach, with one reconstructed row per participant and node labels and branch options supplied in R. |
| `pycohortflow` 0.2.0 | Trial screening, `trial-pycohortflow-screening.png` | Its documented vertical sequence calculates the 16 exclusions from the 612 and 596 inputs and prints the two supplied reasons. The parallel allocations are outside this tested slice. |
| `studydesignflow` 0.1.0 | Survey, `survey-studydesignflow.png` | The full survey sequence retains the three counting units and the area selection method. |
| `selecta` 0.6.1 | Survey area selection, `survey-selecta-areas.png` | The area frame and sampled areas are expressible as a same-unit flow. The subsequent changes of unit are outside this comparison slice. |
| `studydesignflow` 0.1.0 | Model, `model-studydesignflow.png` | The historical and later streams stay separate until the comparison. The prospective cohort carries the reported event count, and unreported counts stay blank. |
| `selecta` 0.6.1 | Model cohort composition, `model-selecta-cohort.png` | A partition of the reported cohort preserves the with- and without-sepsis counts. It does not attempt the historical tuning and prospective analysis workflow. |
| `dtrackr` 0.5.0 | Model cohort summary, `model-dtrackr-cohort.png` | Its grouping and summary functions track the four published site aggregates and display the overall and site totals. The four rows represent sites and there are no individual encounter records. |

Wong et al.'s Results prose gives 221,695 encounters without sepsis. Their
Abstract and Table 1 agree on 219,690, which also reconciles with the site
counts and the overall 227,091. The scripts use that latter figure. The later
evaluation records come from the same four systems where the copies were
tuned, so the paper should describe this example as prospective evaluation of
locally tuned models. [Wong et al.](https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2845595)

The survey and model steps combine aggregate counts, changes of unit, or
different inputs that come together at evaluation. `vtree` is designed around
nested subsets of a data frame and was tested on the full trial where that
model fits. The specialist slices above illustrate useful overlap. They are
not scored as failed attempts at the full workflows. Independent review of the
case coverage and interpretation belongs to the next phase.
