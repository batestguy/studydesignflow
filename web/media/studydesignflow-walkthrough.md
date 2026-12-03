# studydesignflow walkthrough transcript

The video captions describe each step and the counts in the diagrams.
The soundtrack is “My All” by Mariah Carey, performed by Polina Ponomaryova.

## Chapters

- 0:00 Introduction
- 0:04 Build the trial in the browser
- 1:00 Trial code and diagram
- 1:19 Read the diagram and save the PDF
- 1:37 Edit the two-source review
- 2:21 Spreadsheet rows and review in R
- 2:52 Count and trace PlantGrowth rows
- 3:12 Textbook example: observed groups
- 3:29 Workflow example: A/B test

## Transcript

**0:00 Study design walkthrough**\
Build a trial, fix a review, and run complete R examples.

**0:04 Build a 100-person trial**\
Follow participants from recruitment to analysis.

**0:10 Start from an empty form**\
We will enter known counts by hand in the study design builder.

**0:13 Enter the starting group**\
Stage name: Recruitment. Box labels: Participants. Counts: 100. Count units: participants.

**0:19 Assign participants to two groups**\
Add an Assign to groups step named Allocation. Use Treatment | Control and 50 | 50.

**0:28 Attach the loss to Treatment**\
Add Exclude cases. Use Lost to follow-up, count 3, and set Continue from to Treatment.

**0:35 Enter the analysis counts**\
Add Record an outcome. Use Analysis, Analysed, and 47 | 50 in the same branch order.

**0:43 Draw and check the flow**\
The treatment branch loses 3 and ends at 47. Control ends at 50.

**1:00 Assign 50 people to each group. The from argument attaches all three losses to Treatment.**

**1:09 Follow the arrow from Treatment to the three losses. The analysis boxes show 47 and 50.**

**1:19 Share what you drew**\
Read the flow, inspect its R code and save a PDF.

**1:21 Read the flow in words**\
Expand Read the diagram for the branch names, counts and the path to each outcome.

**1:26 Inspect the matching R commands**\
Expand View R code to copy the commands that produced this diagram.

**1:32 Save a PDF**\
Download PDF saves a copy of the diagram that you can open or share.

**1:34 Open the downloaded PDF**\
Check that it shows the 100-person trial and the 47 and 50 analysis counts.

**1:38 Edit a two-source review**\
Pool records, revise counts and fix a branch error.

**1:40 Load the two-source review**\
Select Try a review and draw. After 30 duplicates are removed, 170 records reach combined screening.

**1:53 Revise the final counts**\
Set Outside the review scope to 145 and Included studies to 25. Draw again.

**2:03 See a branch-name error**\
In Pool groups, change Continue from to Database records and redraw. That box already continued to screening.

**2:11 Restore the two live branches**\
Enter Screened database records | Screened register records in Continue from, then redraw.

**2:21 Take it into R**\
Read a spreadsheet and count plants from their rows.

**2:23 Download the matching review CSV**\
The guide links to the original review example. Keep its header and one row for each study step.

**2:27 One spreadsheet row per step**\
Keep exact earlier box labels in from. Separate multiple values in one cell with |.

**2:35 Save the original review CSV in your working folder. Import the file, list the counts, and plot it.**

**2:42 The original CSV pools 100 database records and 70 register records. The final box shows 30 studies.**

**2:52 Start with the data. Split by the recorded group and retrieve the rows behind the control box.**

**3:01 The diagram counts 30 plants. Each group has ten, and the control box traces back to ten ctrl rows.**

**3:12 Count each recorded body-build group before drawing the split. Each row represents one woman.**

**3:20 Of 22 women, 13 are in the Lean group and nine in the Obese group. Both groups have measurements.**

**3:29 Exclude ineligible visits, assign the remaining visitors to two variants, and enter the purchase counts.**

**3:38 Of 4,200 visitors, 4,000 are assigned. The existing and revised pages record 160 and 180 purchases.**

**3:48 Draw your own study.**\
Check the counts before you share.
