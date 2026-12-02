# studydesignflow walkthrough transcript

The walkthrough demonstrates the documentation site and the study design builder. The instructions also appear on screen.

## Chapters

- 0:00 Start here
- 0:14 Build a trial
- 1:18 Share a diagram
- 1:39 Edit a review
- 2:28 CSV and R
- 3:08 Explore

## Transcript

**0:00 See the whole study**\
From the first participants to the final diagram.

**0:03 Start at the documentation home**\
Get started follows one trial through the browser, a spreadsheet and R.

**0:08 Follow one worked trial**\
The guide includes every field value and shows what the finished trial should look like.

**0:14 Build a 100-person trial**\
Follow participants from recruitment to analysis.

**0:22 Start from an empty form**\
We will enter known counts by hand in the study design builder.

**0:24 Enter the starting group**\
Stage name: Recruitment. Box labels: Participants. Counts: 100. Count units: participants.

**0:32 Assign participants to two groups**\
Add an Assign to groups step named Allocation. Use Treatment | Control and 50 | 50.

**0:41 Attach the loss to Treatment**\
Add Exclude cases. Use Lost to follow-up, count 3, and set Continue from to Treatment.

**0:50 Enter the analysis counts**\
Add Record an outcome. Use Analysis, Analysed, and 47 | 50 in the same branch order.

**0:58 Draw and check the flow**\
The treatment branch loses 3 and ends at 47. Control ends at 50.

**1:18 Share what you drew**\
Read the flow, inspect its R code and save a PDF.

**1:20 Read the flow in words**\
Expand Read the diagram for the branch names, counts and the path to each outcome.

**1:25 Inspect the matching R commands**\
Expand View R code to copy the commands that produced this diagram.

**1:32 Save a PDF**\
Download PDF saves a copy of the diagram that you can open or share.

**1:34 Open the downloaded PDF**\
Check that it shows the 100-person trial and the 47 and 50 analysis counts.

**1:39 Edit a two-source review**\
Pool records, revise counts and fix a branch error.

**1:41 Load the two-source review**\
Select Try a review and draw. After 30 duplicates are removed, 170 records reach combined screening.

**1:56 Revise the final counts**\
Set Outside the review scope to 145 and Included studies to 25. Draw again.

**2:07 See a branch-name error**\
In Pool groups, change Continue from to Database records and redraw. That box already continued to screening.

**2:17 Restore the two live branches**\
Enter Screened database records | Screened register records in Continue from, then redraw.

**2:28 Take it into R**\
Read a spreadsheet and count plants from their rows.

**2:30 Download the matching review CSV**\
The guide links to the original review example. Keep its header and one row for each study step.

**2:34 One spreadsheet row per step**\
Keep exact earlier box labels in from. Separate multiple values in one cell with |.

**2:43 Import your saved CSV into R**\
Use flow_read_sheet() with the file path. Inspect the imported labels and counts with flow_nodes().

**2:50 Calculate counts from the data**\
PlantGrowth has one row per plant. The diagram counts 30 plants, ten in each of three groups.

**2:56 Split by the recorded group**\
Give flow_start() the plants as data. Set by = "group" in flow_split() to count rows in each group.

**3:02 Trace a box back to its rows**\
flow_data(design, "ctrl") returns the ten control rows. flow_nodes() lists the displayed counts.

**3:08 Find your next design**\
Browse worked examples, task guides and the function reference.

**3:10 Open the study workflow gallery**\
Browse diagrams and runnable R examples across trials, surveys, evidence reviews and other workflows.

**3:15 Find a worked textbook example**\
Each example pairs a diagram with a named dataset, an explanation and R code.

**3:19 Find guides by task**\
See how to link records, trace counts, draw timelines and fold grids, or style and export a diagram.

**3:24 Look up a function**\
The reference groups functions by task. Open any entry for its arguments and examples.

**3:30 Draw your own study**\
Start with the trial guide. Then try a workflow with your own study.
