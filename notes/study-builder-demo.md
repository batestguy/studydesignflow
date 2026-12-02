# Build a trial diagram

This walkthrough starts with 100 participants, assigns 50 to treatment
and 50 to control, and shows three participants lost from the treatment
group before analysis.

The finished diagram has a 100-person starting box, two 50-person
branches, and a side box for three losses connected to Treatment.
The two analysis boxes show 47 in Treatment and 50 in Control.
[View the finished PDF](../web/media/example-study-design.pdf) ·
[Watch the captioned demo](../web/media/study-builder-demo.mp4)

## Use the browser builder

Open a blank form in the browser. For local setup, see the
[builder instructions](../web/README.md).

| Step | Step type | Stage name | Box labels | Counts | Other fields |
|---|---|---|---|---|---|
| 1 | Starting group | Recruitment | Participants | 100 | Set **Count units** to participants |
| 2 | Assign to groups | Allocation | Treatment \| Control | 50 \| 50 | |
| 3 | Exclude cases | Leave blank | Lost to follow-up | 3 | Set **Continue from** to Treatment |
| 4 | Record an outcome | Analysis | Analysed | 47 \| 50 | |

1. Fill in the starting group. Select **Add step** for each later row.
2. Type the vertical bar character between two labels or counts in a
   single field. In this example, the treatment label comes first, so the
   treatment count comes first too.
3. Select **Draw diagram**. Check that the exclusion is on the treatment
   branch and the analysis boxes contain 47 and 50 participants.
4. Open **Read the diagram** for a written description or **View R code**
   to see the commands. Select **Download PDF** to save the picture.

**Try a trial** and **Try a review** load examples you can edit.

## Use the same inputs in a spreadsheet

Open the [matching CSV](study-builder-demo.csv) to see the four steps as
spreadsheet rows. Save a copy as UTF-8 CSV after editing. In R, load
`studydesignflow` and run `flow_read_sheet("study-builder-demo.csv")`
from the folder containing the file. Use `plot()` to draw the returned
design. **Try a trial** in the browser loads a different example with
screening exclusions and losses in both groups.

## Draw the same trial in R

Install `studydesignflow` first if needed. [Installation instructions](../README.md#install)

Load `studydesignflow` and run the four calls in order. Each call creates
the same step as its row in the browser form. `from = "Treatment"`
places the exclusion on the treatment branch. The outcome counts follow
the Treatment, Control order set by `flow_assign()`.

```r
library(studydesignflow)

design <- flow_start("Participants", n = "100", stage = "Recruitment",
                     unit = "participants") |>
  flow_assign("Allocation", c("Treatment", "Control"), n = c("50", "50")) |>
  flow_exclude("Lost to follow-up", n = "3", from = "Treatment") |>
  flow_outcome("Analysis", "Analysed", n = c("47", "50"))

plot(design)
flow_save(design, "study-design.pdf")
```
