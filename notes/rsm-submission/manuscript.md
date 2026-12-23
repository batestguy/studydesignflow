---
title: "studydesignflow: checked, record-traceable and described flow diagrams for systematic reviews in R"
---

**Article type:** Software Focus

**Authors:** Jerry Bannister^1^\*, Esther Ben^1^, Yusuf Strong Mashat^2^

^1^ Department of Statistics, Abubakar Tafawa Balewa University, Bauchi, Nigeria
^2^ Plateau State University, Bokkos, Nigeria

\* Corresponding author: Jerry Bannister, jzbannister@atbu.edu.ng. ORCID: 0009-0002-3302-9558

**Keywords:** flow diagram; PRISMA 2020; reproducibility; R package; data visualization; accessibility

**Research Synthesis Keywords:** reporting of systematic reviews; study selection; screening; software; transparency

# Abstract

Every systematic review must show how thousands of retrieved records became a handful of included studies, and the PRISMA 2020 flow diagram is the standard way to do so. Yet these diagrams are usually typed by hand into templates, so their numbers cannot be traced to the screening records behind them, arithmetic slips go unnoticed, and the screening process itself (who screened, how disagreements were settled) is described only in the text. The R package studydesignflow builds flow diagrams from short pipe-able code, one verb per step. Counts can be typed, or computed from a record-level screening log, in which case every box keeps the records behind it and can return them on request. A separate checking function reports counts that do not fit each other, such as a pooled box that does not equal what reached it, without ever altering the figure. Steps can record who did them, with what tool, when and how, and dual independent screening with adjudication can be drawn as part of the flow. Every diagram also returns a plain-language written description for use as alternative text. We demonstrate it on a published review's flow diagram, a reconstructed screening log, a mistyped count and a dual-screening workflow. Because the same verbs also draw trial, survey and prediction-model flows, review teams can use one tool for the flow diagrams of their review and of the primary studies they appraise. The package is open source under the MIT licence and archived on Zenodo.

# 1 Introduction

A systematic review's flow diagram tells the reader how the evidence base was assembled: how many records were retrieved from each source, how many were removed as duplicates, how many were screened and excluded, how many reports were sought and assessed, and how many studies were finally included. PRISMA 2020 made the diagram more detailed, separating databases and registers from other sources, and records, reports and studies as different units.^1^ That detail is valuable, but it also makes the diagram harder to get right. Rethlefsen and Page describe the practical difficulties: records from non-database sources often fall outside the main screening workflow, searches are rerun and must be combined, and reports and studies must be counted separately.^2^ Audits of published reviews have found that only about half included a flow diagram at all, and that items such as the number of records per database or the reasons for full-text exclusion were often missing.^3^

Software already helps reviewers draw these diagrams. The PRISMA2020 R package and Shiny app produce PRISMA 2020 diagrams from a template of typed counts, with optional interactive links and tooltips.^4^ PRISMAstatement draws PRISMA-style charts from typed counts and stops or warns when the numbers are impossible or unlikely.^5^ Screening platforms also export diagrams from their own records. Research Synthesis Methods has published visualization software for evidence synthesis before, for example robvis for risk-of-bias plots.^6^

What these tools do not offer together is a diagram whose every number can be traced to the screening records behind it, a check of the arithmetic that never alters the figure, a way to show how the screening was done inside the figure itself, and an accessible written description. studydesignflow was written to provide these. In particular, it:

- computes counts from a record-level screening log, with one log per source if needed, and returns the records behind any box;
- reports counts that do not fit each other, naming the box and the conflicting numbers, without changing the figure;
- draws dual independent screening, adjudication and rechecking as part of the flow, with who, what tool, when and how printed under the figure;
- returns a plain-language written description of every diagram for screen readers and journal alternative text;
- keeps counting units (records, reports, studies) separate, and never compares counts across a change of unit;
- draws trials, surveys and prediction-model studies with the same verbs, so a review team can redraw and check the flow of an included study. Its design rests on two commitments. First, counts are never silently changed: typed counts are drawn exactly as typed, and counts computed from data keep their source records, which `flow_data()` returns for any box. Second, every diagram has a plain-language description, returned by `flow_describe()`, for screen-reader users and journal alternative text.

This article describes the package for the research synthesis community. Section 2 outlines its design. Section 3 works through four examples: a PRISMA flow redrawn from a published review, the same flow rebuilt from a reconstructed screening log, the report produced by a single mistyped count, and a dual-screening workflow. Section 4 compares the package with existing tools, and Section 5 discusses limitations.

# 2 Software design

## 2.1 Flows and verbs

A flow is an ordered list of steps. Each step records its label, count, counting unit, parent boxes and optional details of how it was done. Verbs append steps and return the flow, so code reads in the order of the review through the native pipe `|>`. The verbs most used in reviews are `flow_start()` (one or more starting streams, such as databases and other sources), `flow_exclude()` (an exclusion box hanging beside the step it leaves, with optional reasons), `flow_apply()` (a step applied to all records, such as screening), `flow_pool()` (joining streams, as in the PRISMA 2020 "Studies included" box) and `flow_outcome()` (the final box). Further verbs cover splits, assignments, copies (the same records handled by several people), loops (a step repeated until a condition holds), record linkage and machine-learning data splits. A layout engine places the boxes so that none overlap, no connector passes through a box and exclusion boxes sit beside the step they leave. The renderer returns a ggplot2 object^7^ that can be restyled before saving as PDF, PNG, TIFF or SVG.

## 2.2 Typed and record-backed counts

Counts have two sources. Typed counts (`n =`) are drawn exactly as given. Alternatively, a review team can pass its screening log, one row per record, to `flow_start(data = ...)`, with one data frame per starting stream if needed. Later steps then compute their counts from the rows, using a logical condition (`where =`) for exclusions or a column (`by =`) for splits. Each box records which rows are behind it, and `flow_data()` returns them, so a reader or co-author can see exactly which records make up the 203 full texts assessed or the 11 studies included. `flow_edit()` can correct a label or override a count afterwards; edited counts are marked as typed, so the source of every number stays clear.

## 2.3 Checking without editing

`flow_check()` compares neighbouring boxes and reports what does not fit: exclusion reasons that do not sum to their total, a box after an exclusion that is not what was left, a pooled box that differs from the boxes joined into it, and similar problems. It only reports; it never changes a count or blocks drawing, because the authors, not the software, know which of two conflicting numbers is wrong. A clean result means only that the numbers fit each other, and the printed result says so. Counts are not compared across a change of counting unit, for example from records to reports, so diagrams that follow PRISMA 2020's distinction between units are not flagged wrongly.

## 2.4 Describing how steps were done

`step_details()` records who carried out a step, with what tool, when, where and how. Details are printed as a numbered key under the figure and are always included in the written description. Steps done to data rather than to people or physical items, such as deduplication and screening, can be marked with `kind = "data"` and are drawn with a dashed edge, never by colour alone. `flow_copy()` and `flow_loop()` let a team draw dual independent screening and adjudication as part of the flow rather than leaving it to the methods text.

## 2.5 Written descriptions

`flow_describe()` returns a short plain-language description of the whole diagram, and `flow_long_description()` a nested version that follows the W3C guidance for complex images. Saved SVG files embed a title and description. The description is generated from the same object as the figure, so the two cannot disagree.

## 2.6 Use without programming

`flow_read_sheet()` reads a spreadsheet with one row per step and calls the same verbs, and a browser-based builder on the documentation website runs the same calls in the visitor's browser, shows the equivalent R code and keeps data on the visitor's computer. Review team members who do not use R can therefore build or check a diagram that a colleague later reproduces in code.

# 3 Illustrative examples

All code and output below come from one script in the supplementary materials, run with studydesignflow 0.1.0, R 4.3.3 and ggplot2 3.5.2.

## 3.1 A PRISMA flow redrawn from a published review

Mansfield and colleagues reviewed sport and dance interventions to promote well-being in young people.^8^ They report 6,587 records from database searches, 5,597 titles and abstracts screened after removing duplicates, 143 full texts from databases and 60 from other sources (6 from reference lists, 12 from a call for evidence, 33 from grey literature and 9 theses), 203 full texts assessed and 11 included studies and reports. Titles and abstracts were screened independently by two reviewers, with disagreements discussed and a third reviewer deciding if needed. The following code redraws their diagram (Figure 1); counts not stated directly in the text (990 duplicates, 5,454 exclusions at title and abstract, 192 exclusions at full text) are the differences between reported counts.

```r
library(studydesignflow)
review <- flow_start(
    c("Records from database searches", "Full texts from other sources"),
    n = c(6587, 60), unit = "records",
    note = c(NA, "6 from reference lists, 12 from a call for evidence,\n33 grey literature, 9 theses")) |>
  flow_exclude("Duplicates removed", n = 990,
               from = "Records from database searches", kind = "data") |>
  flow_apply("Screening", "Titles and abstracts screened", n = 5597,
             from = "Records from database searches", kind = "data",
             details = step_details(
               who = "Two reviewers, independently",
               how = "Disagreements discussed; a third reviewer decided if needed")) |>
  flow_exclude("Excluded on title and abstract", n = 5454,
               from = "Titles and abstracts screened", kind = "data") |>
  flow_pool("Eligibility", "Full texts assessed", n = 203, kind = "data",
            from = c("Titles and abstracts screened", "Full texts from other sources"),
            note = "143 from databases, 60 from other sources") |>
  flow_exclude("Excluded at full text", n = 192, kind = "data") |>
  flow_outcome("Included", "Studies and reports included", n = 11,
               note = "7 RCTs, 1 cohort study, 3 grey-literature reports",
               kind = "data")
flow_check(review)
```

```
Number check: 0 problems, 0 notes (6 comparisons made)

The numbers fit each other. That does not show they are right.
```

The screening details appear as a numbered key under the figure, so a reader sees how the largest exclusion step was carried out without searching the methods section. `flow_describe(review)` returns the written description, which begins:

```
Flow diagram with 7 stages, read from top to bottom. It starts with 2 boxes
side by side: Records from database searches (6,587 records) and Full texts
from other sources (60 records; 6 from reference lists, 12 from a call for
evidence, 33 grey literature, 9 theses). Duplicates removed (990 records)
after Records from database searches. Screening: Titles and abstracts
screened (5,597 records), after Records from database searches. Done by Two
reviewers, independently; ...
```

## 3.2 One mistyped count

Typing errors are easy to make when a diagram has many boxes. Suppose 5,454 had been typed as 5,445 in the box of records excluded on title and abstract:

```r
typo <- flow_edit(review, "Excluded on title and abstract",
                  n = 5445, excluded = TRUE)
flow_check(typo)
```

```
Number check: 1 problem, 0 notes (6 comparisons made)

Problems
- Eligibility: "Full texts assessed" has 203, but the boxes joined in it add up
  to 212 (5,657 minus 5,445 excluded).
```

The report names the box, the two conflicting numbers and where the second came from. The figure itself is still drawn exactly as typed; the authors decide which number to correct.

## 3.3 Counts computed from a screening log

Most review teams keep their screening decisions in a spreadsheet or a platform export. To show how studydesignflow uses such a log, we reconstructed record-level logs consistent with the counts Mansfield and colleagues published: 6,587 database records with a duplicate flag and title-and-abstract and full-text decisions, and 60 records from other sources with their source type. The split of the 11 included reports between the two streams (8 from databases, 3 from other sources) is our assumption, chosen to match the three grey-literature reports; the published article does not report it. The logs are invented at record level and do not reproduce the review's actual records.

```r
logged <- flow_start(
    c("Records from database searches", "Full texts from other sources"),
    data = list(database_log = db, other_sources_log = other),
    unit = "records") |>
  flow_exclude("Duplicates removed", where = ~ duplicate,
               from = "Records from database searches", kind = "data") |>
  flow_apply("Screening", "Titles and abstracts screened",
             from = "Records from database searches", kind = "data") |>
  flow_exclude("Excluded on title and abstract",
               where = ~ ta_decision == "exclude",
               from = "Titles and abstracts screened", kind = "data") |>
  flow_pool("Eligibility", "Full texts assessed", kind = "data",
            from = c("Titles and abstracts screened",
                     "Full texts from other sources")) |>
  flow_exclude("Excluded at full text", where = ~ ft_decision == "exclude",
               kind = "data") |>
  flow_outcome("Included", "Studies and reports included", kind = "data")
```

No count is typed. The computed counts match the published ones (6,587; 990; 5,597; 5,454; 203; 192; 11), so the figure matches Figure 1 apart from the notes and the screening key. Any box can now be traced to its records:

```r
rows <- flow_data(logged, "Studies and reports included")
sapply(rows, nrow)
```

```
     database_log other_sources_log
                8                 3
```

`flow_data()` returns a list with one data frame per starting stream, holding the record identifiers and decisions behind the box. When a review is updated, rerunning the same code on the updated log redraws the diagram with the new counts and the same layout.

## 3.4 Drawing dual screening and adjudication

PRISMA 2020 asks authors to report how many reviewers screened each record and whether they worked independently, but this information usually sits in the methods text.^1^ Figure 2 draws a common workflow instead: two reviewers screen the same records independently, their decisions are compared, a senior reviewer decides on disagreements, and each decision is checked against the eligibility criteria and revisited if it fails. The counts in this example are invented for illustration.

```r
dual <- flow_start("Records to screen", n = 1200, unit = "records") |>
  flow_copy("Independent screening", c("Reviewer 1", "Reviewer 2"),
            kind = "data",
            details = step_details(who = "Two reviewers, blind to each other",
                                   tool = "Screening platform export",
                                   when = "Weeks 1 to 3")) |>
  flow_pool("Comparison", "Decisions compared", n = 1200, kind = "data") |>
  flow_split("Agreement", c("Agreed decisions", "Disagreements"),
             n = c(1104, 96)) |>
  flow_apply("Adjudication", "Third reviewer decides", n = 96,
             from = "Disagreements", kind = "data",
             details = step_details(who = "Senior reviewer")) |>
  flow_apply("Verification", "Decision checked against criteria", n = 96,
             from = "Third reviewer decides", kind = "data") |>
  flow_loop("Decision checked against criteria", "Third reviewer decides",
            until = "the decision meets the eligibility criteria") |>
  flow_pool("Final decisions", "One decision per record", n = 1200,
            from = c("Agreed decisions", "Decision checked against criteria"),
            kind = "data")
```

`flow_check()` knows that a copy holds the same records rather than new ones, so the two reviewer boxes of 1,200 records each are not reported as an error, while a pooled box with more records than were copied would be.

## 3.5 Flow diagrams of included primary studies

Review teams also read and appraise the flow diagrams of the trials, cohorts and surveys they include. The same verbs draw these designs, so a team can redraw a primary study's flow from its reported numbers and check whether they add up. Figure 3 redraws the participant flow of a published three-arm randomised trial of remdesivir^9^ from its reported counts, and `flow_check()` reports no problems in its eight comparisons. The documentation website shows further examples, including a two-stage cluster survey, a prediction-model study with separate development and validation streams, and cross-validation fold grids.

# 4 Comparison with existing tools

Table 1 compares studydesignflow with tools that draw flow diagrams for systematic reviews or related designs, based on each tool's documentation at the versions listed and, for PRISMA2020, its source code. We report a feature as present only where the documentation describes it; "not documented" does not mean the feature is absent. Compared with PRISMA2020, the most widely used R tool for review flow diagrams, studydesignflow adds counts computed from a screening log with the records behind each box, a consistency check that leaves the figure unchanged (PRISMA2020's code warns only about missing template values), screening steps and their details drawn inside the figure, a written description for screen readers, and support for designs other than reviews. PRISMA2020 in turn offers interactive diagrams with links and tooltips and follows the official PRISMA 2020 template exactly, which studydesignflow does not.

The comparison suggests a division of labour. PRISMA2020 is the natural choice when a team wants an exact PRISMA 2020 template with interactive links to supporting files.^4^ PRISMAstatement offers quick PRISMA-style charts with checks for impossible numbers.^5^ consort builds CONSORT diagrams from trial disposition data,^10^ and flowchart builds cohort flowcharts from filters over a data frame.^11^ Screening platforms draw diagrams from their own records but only for reviews screened in that platform. studydesignflow is most useful when a team wants its diagram tied to its own screening log, wants the arithmetic checked without the figure being edited, wants to show how screening was done inside the figure, or needs a written description for accessibility. It does not replace a fixed PRISMA template for teams who want exactly that layout and nothing more.

# 5 Discussion

studydesignflow treats the flow diagram as a reproducible output of the review rather than a drawing made at the end. When counts come from the screening log, the diagram and the records cannot drift apart, and rerunning the code after a search update redraws it. When counts are typed, `flow_check()` catches slips that readers would otherwise find, or miss. Recording who screened, with what and how, inside the figure supports the transparency that PRISMA 2020 asks for, and the written description makes the diagram usable by readers who cannot see it.

The package has limitations. It draws and checks diagrams; it does not search, deduplicate or screen records, and its record-backed counts are only as good as the log they come from. A clean check shows that numbers are consistent, not that they are correct. The layout follows the structure of the code, so a team that needs the exact box positions of the PRISMA 2020 template may prefer PRISMA2020. Using the package directly requires R, although the spreadsheet reader and browser builder lower that barrier. The package is distributed through GitHub and a Zenodo archive rather than CRAN. Reading screening-platform exports directly is a natural next step.

The package has been tested on a gallery of 25 study workflows, 11 of them redrawn from published papers, and on a set of textbook study designs, and its automated test suite checks layout coordinates separately from rendering, so that a layout change cannot hide behind a picture. These are the authors' own checks; independent use by review teams will be the real test.

# Highlights

**What is already known**

- PRISMA 2020 requires a flow diagram that tracks records, reports and studies from every source, and many published diagrams are incomplete.
- Existing tools draw PRISMA diagrams from typed counts in fixed templates.

**What is new**

- An open-source R package that draws review flow diagrams from code, with counts typed or computed from a record-level screening log, and every box traceable to its records.
- A checking function that reports inconsistent counts without editing the figure, screening details shown inside the figure, and an automatic written description for accessibility.

**Potential impact for Research Synthesis Methods readers**

- Review teams can produce flow diagrams that stay consistent with their screening records through updates, and document dual screening and adjudication in the figure itself.
- The same tool draws the flow diagrams of trials, surveys and prediction-model studies included in a review.

# Acknowledgements

The authors thank the maintainers of the PRISMA2020, PRISMAstatement, consort, flowchart, vtree, selecta and dtrackr packages for openly documented software.

**Use of AI tools.** The package code, tests and documentation, and earlier drafts of this manuscript, were written with the help of Claude Code (Anthropic), an AI coding assistant, working under the corresponding author's direction between November and December 2026. This version of the manuscript was restructured and edited with Claude (Anthropic) in December 2026; Claude also drafted the code examples in Section 3, ran them to produce the figures and printed output, and helped search the literature and the documentation of the compared packages. The models used were those offered by Anthropic's Claude products in November and December 2026; no modifications were made to them. All text, code, numbers and references were checked by the authors, who take full responsibility for the content. No figure was generated by an AI image tool; all figures are drawn by the package from the code in the supplementary material.

# Author contributions

Jerry Bannister: Software (lead); Investigation (lead); Validation (lead); Writing – original draft (lead); Writing – review and editing (lead). Esther Ben: Conceptualization (lead); Writing – review and editing (supporting). Yusuf Strong Mashat: Conceptualization (lead); Writing – review and editing (supporting).

# Competing interest statement

The authors declare none.

# Data availability statement

All counts in the examples come from the cited published studies, except the record-level logs in Section 3.3 and the dual-screening counts in Section 3.4, which are invented for illustration and are generated by the reproduction script. studydesignflow 0.1.0 is archived on Zenodo (https://doi.org/10.5281/zenodo.25059599) under the MIT licence, and the source code is at https://github.com/batestguy/studydesignflow. The reproduction script and its console output are provided as supplementary material.

# Funding statement

This research received no specific grant from any funding agency, commercial or not-for-profit sectors.

# Ethics statement

This software article uses only published aggregate counts and invented data. No human participants were involved and no ethics approval was required.

# Supplementary material

The supplementary material contains the reproduction script (rsm_examples.R), its console output and session information.

# References

1. Page MJ, McKenzie JE, Bossuyt PM, et al. The PRISMA 2020 statement: an updated guideline for reporting systematic reviews. BMJ. 2021;372:n71. doi:10.1136/bmj.n71
2. Rethlefsen ML, Page MJ. PRISMA 2020 and PRISMA-S: common questions on tracking records and the flow diagram. J Med Libr Assoc. 2022;110(2):253-257. doi:10.5195/jmla.2022.1449
3. Vu-Ngoc H, Elawady SS, Mehyar GM, et al. Quality of flow diagram in systematic review and/or meta-analysis. PLoS One. 2018;13(6):e0195955. doi:10.1371/journal.pone.0195955
4. Haddaway NR, Page MJ, Pritchard CC, McGuinness LA. PRISMA2020: an R package and Shiny app for producing PRISMA 2020-compliant flow diagrams, with interactivity for optimised digital transparency and Open Synthesis. Campbell Syst Rev. 2022;18(2):e1230. doi:10.1002/cl2.1230
5. Wasey J. PRISMAstatement: plot flow charts according to the "PRISMA" statement. R package version 1.1.1; 2019.
6. McGuinness LA, Higgins JPT. Risk-of-bias VISualization (robvis): an R package and Shiny web app for visualizing risk-of-bias assessments. Res Synth Methods. 2021;12(1):55-61. doi:10.1002/jrsm.1411
7. Wickham H. ggplot2: Elegant Graphics for Data Analysis. 3rd ed. Springer; 2016.
8. Mansfield L, Kay T, Meads C, et al. Sport and dance interventions for healthy young people (15-24 years) to promote subjective well-being: a systematic review. BMJ Open. 2018;8(7):e020959. doi:10.1136/bmjopen-2017-020959
9. Spinner CD, Gottlieb RL, Criner GJ, et al. Effect of remdesivir vs standard care on clinical status at 11 days in patients with moderate COVID-19: a randomized clinical trial. JAMA. 2020;324(11). doi:10.1001/jama.2020.16349
10. Dayim A. consort: create consort diagram. R package version 1.2.1; 2023.
11. Satorra P, Carmezim J, Pallarès N, Taylor KA, Tebé C. flowchart: an R package for data flowchart generation. J Open Res Softw. 2026;14(1):20. doi:10.5334/jors.649
12. Barrowman N, Webster R. vtree: visualizing decision trees. J Stat Softw. 2025;114(4). doi:10.18637/jss.v114.i04
13. McClelland PH. selecta: declarative EQUATOR-style flow diagrams for clinical studies. R package version 0.6.1; 2026. doi:10.32614/CRAN.package.selecta
14. Challen R. dtrackr: track the flow of rows through a data pipeline. R package version 0.5.0; 2025. doi:10.32614/CRAN.package.dtrackr

# Tables

**Table 1.** Features of tools for drawing review and study flow diagrams. Entries come from each tool's documentation; for PRISMA2020 we also read the source code of version 1.1.5. "Not documented" means the documentation we read does not describe the feature; "No" means we confirmed it is absent.

| Feature | studydesignflow 0.1.0 | PRISMA2020 1.1.5^4^ | PRISMAstatement 1.1.1^5^ | consort 1.2.1^10^ |
|---|---|---|---|---|
| Main purpose | Any study or review flow | PRISMA 2020 diagrams | PRISMA-style charts | CONSORT diagrams |
| Counts typed by hand | Yes | Yes (arguments or CSV template) | Yes | Yes (text labels) |
| Counts computed from records | Yes, with records returned for each box | No (typed counts in a template) | Not documented | Yes (disposition data) |
| Arithmetic checks | Reported, figure unchanged | No | Errors or warnings for impossible or unlikely numbers | Not documented |
| Two or more starting streams | Yes | Yes (PRISMA 2020 columns) | Not documented | Not documented |
| Dual screening and adjudication in the figure | Yes (copy and loop) | No (fixed PRISMA 2020 boxes) | Not documented | Not documented |
| Who, tool, when and how of a step | Yes (key under figure) | Tooltips and links (interactive) | Not documented | Not documented |
| Written description for screen readers | Yes | No | Not documented | Not documented |
| Interactive output | No | Yes (links and tooltips) | Not documented | Not documented |
| Use without R | Spreadsheet and browser builder | Shiny app | Not documented | Not documented |
| Designs other than reviews | Trials, surveys, prediction models, fold grids, timelines | No | Generic exclusion chart | Trials |

Other tools in this area include flowchart,^11^ vtree,^12^ selecta^13^ and dtrackr,^14^ which build cohort or nested-subset diagrams from data frames or typed counts and are not designed specifically for review flows.

# Figure legends

**Figure 1.** The flow diagram of a published systematic review of sport and dance interventions for young people,^8^ redrawn with studydesignflow. Dashed edges mark steps done to data. The numbered key under the figure records how title and abstract screening was done.

**Figure 2.** Dual independent screening with adjudication drawn as part of the flow. Both reviewers screen the same 1,200 records; disagreements go to a senior reviewer, and each decision is checked against the eligibility criteria and revisited if it fails. Counts are invented for illustration.

**Figure 3.** The participant flow of a published three-arm randomised trial of remdesivir,^9^ redrawn from its reported counts, as a review team might do when appraising an included trial.
