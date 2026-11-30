# Milestone 7 workflow and textbook review

The ten workflows in [workflow-test.R](workflow-test.R) rendered with zero count
problems, overlapping boxes, or lines crossing boxes. All workflow numbers are
illustrative. The file writes a diagram and a written description for each
workflow. It now shows all three annotators receiving the same records, both
stages of the A/B rollout, both sequences and withdrawals in the crossover,
and the distinction between panel targets and observed counts. Time is shown
through labeled steps and notes. A scaled time axis is scheduled for milestone 9.

## Core textbook cases

[textbook-core-regrade.R](textbook-core-regrade.R) redraws 26 of the 46 core
designs. It covers all 13 cases originally marked incomplete because the
allocation or sampling method was missing from the picture. All 13 now show a
method where the source states one. A fixed seed assigns separate codes to the
pictures and descriptions. The original diagrams, keys and grades from
[November 25](textbook-results-2026-11-25.md) remain the comparison record.

Two fresh AI readers reviewed the 17 revised cases, one from the pictures and
one from the descriptions. This regrade covers the design features shown in
the table. The earlier grades evaluated the whole design. The sources are
the package help pages checked for the existing keys. This exercise does not
establish how well an outside reader would understand the pictures at page
width.

| Core design | Prior picture / description | Finding from the focused regrade |
|---|---|---|
| A04 | True / true | Same 11 women at both occasions, with 11 measurements each time. |
| A05 | True / misleading | Each material is on one foot of every boy. Both readings recovered feet as the measured units. Allocation to left or right is unspecified. |
| B03 | Incomplete / true | 10 people randomly assigned to each condition. The Beck Depression Inventory appears at baseline and follow-up. |
| C01 | True / true | Six crossed cells of five people. The readers recovered 15 for each biofeedback margin and 10 for each drug margin. |
| C02 | Incomplete / true | Sex and degree are crossed. Both readers recovered the four cell counts and distinguished them from the margins. |
| C03 | Incomplete / true | Random therapy assignment, the MMPI Depression Scale and classification after the fact were distinguishable. The source does not give the classification criteria. |
| D02 | True / true | The same nine people are in all four stool conditions. The data contain one effort measurement per person and stool. |
| D03 | True / misleading | Four blocks of nine plots, with four hills sampled per plot. That gives 36 hills per block and 144 in the field. |
| D08 | Incomplete / incomplete | Both readers recovered two recipes per person, six tastings per recipe and two panellists per recipe pair. The data confirm all six pair counts. |
| E04 | True / incomplete | Both readers distinguished the strips from the 54 crossings. The crossing rule is stated in words. |
| F06 | True / true | Each of three operators measures every one of the ten parts twice. The help page does not identify the quantity measured. |
| F10 | Incomplete / true | Three trainees are randomly selected from each gender pool, with four clients per trainee. The first written description reversed the client allocation. The revised description explicitly says clients were randomly assigned to trainees. The source specifies the targets, and the teaching data match them. |
| G01 | True / true | The same 12 children are measured at all four ages. The final figure names the cognitive test from the help page. |
| G02 | True / true | Each person completes every noise-by-angle combination. |
| G03 | True / true | Each person completes all three angles within their age group. Counts describe person-angle means. |
| H06 | True / true | Both readers recovered the same 27 children at ages 8, 10, 12 and 14. The final figure names the distance measured on the X-ray. |
| J01 | Incomplete / true | Simple random sampling is visible. The stated sample size and observed count both equal 300 counties. |

The remaining nine cases were revisited for the formerly missing method
labels. There was no documented two-source linkage or repeat-until rule in
these core examples. The workflow examples exercise those two features.
The widest figures are the repeated angle designs G02 and G03, at 12.3 inches
each. The image reader could read them at full size. Review at page width and
user approval of the new pictures remain open.

## Reproduce the review

```powershell
Rscript --vanilla notes/workflow-test.R dev/m7-closeout/workflows
Rscript --vanilla notes/textbook-core-regrade.R dev/m7-closeout/core
```

The textbook script uses the same local dataset packages as the historical core
script. It saves the code map and dimensions in
`dev/m7-closeout/core/codes.csv`, alongside the pictures and descriptions.
