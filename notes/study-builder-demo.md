# Build a trial diagram

This walkthrough starts with 100 participants, assigns 50 to treatment
and 50 to control, and shows three participants lost from the treatment
group before analysis.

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
