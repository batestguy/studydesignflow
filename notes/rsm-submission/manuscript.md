---
title: "studydesignflow: an R package for showing how screening decisions were made in systematic review flow diagrams"
---

**Article type:** Software Focus

**Authors:** Jerry Bannister^1^\*, Esther Ben^1^, Yusuf Strong Mashat^2^

^1^ Department of Statistics, Abubakar Tafawa Balewa University, Bauchi, Nigeria

^2^ Plateau State University, Bokkos, Nigeria

\* Corresponding author: Jerry Bannister, jzbannister@atbu.edu.ng. ORCID: 0009-0002-3302-9558

**Keywords:** flow diagram; PRISMA 2020; dual screening; reproducibility; R package; accessibility

**Research Synthesis Keywords:** study selection; screening; reporting of systematic reviews; software; transparency

# Abstract

A systematic review's flow diagram shows how many records were kept or removed, but not how those decisions were made. PRISMA 2020 asks authors to report how many reviewers screened each record and whether they worked independently, yet its flow diagram has no place for this. The R package studydesignflow draws the screening process as part of the diagram. Two reviewers can be shown screening the same records, with their disagreements followed to the final decision. Who did each step, with what tool, when and how is printed in a key under the figure. Counts can be typed or computed from a screening log, and the records behind any box can be returned. A separate function reports counts that do not fit each other and never changes the figure, and each diagram can be described in words, with every count, for readers who cannot see it. We applied the package to two openly published screening logs. In the first, 13 of 19 included studies came from records on which the two reviewers' votes differed, although the first reviewer had voted include or maybe on all 19. In the second, two reviewers had screened 43 of 800 records and one reviewer the other 757. A standard PRISMA 2020 diagram has no place for either fact. Of two other tools that check counts, one counted the records twice when two reviewers were drawn and the other had no boxes for reviewers. The package is open source under the MIT licence.

# Highlights

**What is already known**

- PRISMA 2020 asks authors to report how many reviewers screened each record and whether they worked independently, but its flow diagram has no place for this.
- Several tools draw review flow diagrams, and some compute counts from records or check that the numbers add up.

**What is new**

- studydesignflow draws dual independent screening, disagreement and its resolution inside the flow diagram, with counts that recognise that both reviewers saw the same records.
- It prints who did each step, with what tool, when and how under the figure, and generates a full written description with every count.

**Potential impact for Research Synthesis Methods readers**

- Readers can see from the figure how much of a review was screened by two people and on how many records they disagreed.
- Review teams can compute the counts from the screening log they already keep, and trace any box back to its records.

# 1 Introduction

A systematic review's flow diagram is where readers look to see how the evidence was assembled. It answers one question well: how many? How many records were found, removed as duplicates, screened, excluded, assessed in full and included. It does not answer a second question that matters just as much for trust in the result: how were those decisions made?

The second question has consequences. In a crowd-based randomised trial of abstract screening, single reviewers missed 13% of relevant studies, while pairs of reviewers missed 3%.^1^ A methodological review of four evaluations concluded that single screening is not equivalent to double screening, although experienced reviewers missed fewer studies.^2^ PRISMA 2020 asks authors to state how many reviewers screened each record and each report, whether they worked independently, and what automation tools were used.^3^ That information goes in the methods text. The PRISMA 2020 flow diagram has boxes for records, reports and studies, and can state how many records automation tools removed, but it has no place for the number of reviewers, their disagreements or how these were resolved. If two people judged every record, or one person screened nearly all of them, the diagram looks the same.

Software for flow diagrams has concentrated on the numbers. The PRISMA2020 package and web app fill the official template from typed counts and add links and tooltips.^4^ selecta computes counts from a data frame, returns the records at each stage and checks the arithmetic without altering the figure.^5^ Schematex, a JavaScript library, also checks the counts of a PRISMA diagram.^6^ consort and flowchart draw participant flows from data.^7,8^ These are useful tools, and some are better than ours at particular tasks (Section 4). To our knowledge, however, none has a documented feature for showing two reviewers screening the same records, or for recording in the figure who did each step. We did not assess screening platforms.

studydesignflow, a general package for diagrams of how data came to be, addresses this gap. For reviews, it provides:

- **the process as well as the counts:** two reviewers screening the same records, the comparison of their decisions, disagreements and their resolution, and steps that were repeated;
- **who, with what tool, when, where and how,** for a whole step or a single box, in a numbered key under the figure;
- **a full description in words** of the same diagram, with every step and count, for people who use screen readers.

Counts can come from the team's own screening log, so the counts shown are the ones recorded; the team states how the steps were done. The rest of this article outlines the design, applies the package to two real screening logs, compares it with existing tools and sets out its limits.

# 2 Software design

## 2.1 A flow is a list of documented steps

A diagram is built by adding steps with the native R pipe, one verb per step. The verbs most used in reviews are `flow_start()` (one or more sources), `flow_exclude()` (an exclusion box, with reasons if wanted), `flow_apply()` (a step such as screening), `flow_split()` (a division, such as agreement and conflict), `flow_pool()` (streams joining) and `flow_outcome()` (the final box). A layout engine places the boxes, and the result is a ggplot2 object^9^ that can be saved as PDF, PNG, TIFF or SVG.

## 2.2 Several people, the same records

In dual screening, 1,000 records given to two reviewers are still 1,000 records. A tool that treats the two reviewers as branches of a split sees 2,000. `flow_copy()` draws the boxes as copies: each reviewer receives every record, the figure says so under each box, and when the copies are joined again each record is counted once. `flow_loop()` draws a step that is repeated until a stated condition holds, such as a decision that is rechecked against the eligibility criteria.

## 2.3 Who, tool, when, where and how

`step_details()` records these five facts for a step, or for single boxes when parts of a step were done differently. They appear as a numbered key under the figure and are always included in the written description.

## 2.4 Counts, typed or from the screening log

Typed counts are drawn exactly as given. Alternatively, `flow_start(data = )` takes a screening log with one row per record, or one log per source. Later steps then compute their counts from conditions (`where =`) or columns (`by =`), and `flow_data()` returns the records behind any box.

## 2.5 Checking without changing

`flow_check()` compares neighbouring boxes and lists numbers that do not fit. It never edits a count or blocks the drawing, because only the authors know which of two conflicting numbers is wrong. Boxes can name what they count (`unit =`), so 57 reports can become 55 studies without a false warning.

## 2.6 The same diagram in words

`flow_describe()` returns a plain-language description of the whole diagram, generated from the same object as the figure. `flow_long_description()` returns a nested version suited to complex images. Saved SVG files carry a title and description.

## 2.7 Use without programming

`flow_read_sheet()` builds a diagram from a spreadsheet with one row per step, and a browser-based builder on the documentation website makes the same calls without installing R. These routes take typed counts and do not yet record step details or repeated steps.

# 3 Two real screening logs

We looked in the Zenodo repository for systematic reviews that had published record-level screening decisions with each reviewer's vote under an open licence, and chose two that show different screening processes. The search was made with an AI assistant in December 2026 and was not systematic, so the logs are illustrations, not a sample. Everything below is produced by one script in the supplementary material, run with studydesignflow 0.1.0, R 4.5.2 and ggplot2 4.0.3. The supplementary logs contain only record numbers and decisions.

## 3.1 Where did the included studies come from?

Elhadedy and colleagues published the screening log of a review in kidney transplantation.^10^ Two blinded reviewers voted on 1,823 titles and abstracts in Rayyan,^11^ and conflicts were resolved by discussion. The log has one row per record, with both votes and the outcome of each stage.

```r
library(studydesignflow)
log <- read.csv("crossmatch_log.csv")
crossmatch <- flow_start("Records screened", data = log, unit = "records",
                         note = "3,170 identified, 1,347 duplicates removed") |>
  flow_copy("Independent screening", c("Reviewer 1", "Reviewer 2"),
            details = step_details(who = "Two reviewers, blinded",
                                   tool = "Rayyan")) |>
  flow_pool("Comparison", "Decisions compared") |>
  flow_split("Agreement", by = "ta_agreement") |>
  flow_exclude("Excluded on title and abstract",
               where = ~ fulltext_assessed == "No",
               details = step_details(how = "Conflicts resolved by discussion")) |>
  flow_pool("Eligibility", "Full texts assessed", unit = "reports") |>
  flow_exclude("Excluded at full text", where = ~ to_extraction == "No") |>
  flow_apply("Extraction", "Data extraction") |>
  flow_exclude("Excluded at extraction", where = ~ included == "No") |>
  flow_outcome("Included", "Studies included", unit = "studies")
```

No box count is typed; only the note about the 3,170 records identified is. The computed counts match those the authors state (1,823 screened, 96 full texts, 19 studies). Figure 1 also shows what a standard diagram would leave out. The votes differed on 155 records (8.5%), and discussion sent 79 of these forward, against 17 of the 1,668 on which the votes agreed. So 79 of the 96 full texts came from conflicts. Because each box keeps its records, conflicts can be followed to the end of the review:

```r
included <- flow_data(crossmatch, "Studies included")
table(included$ta_agreement)
```

```
   Agree Conflict 
       6       13 
```

Thirteen of the 19 included studies came from records on which the votes differed. (The log counts "maybe" against "include" as a conflict; for 12 of the 13, the second reviewer had voted to exclude.) This raises a natural question: which vote prevailed? The same records answer it. The first reviewer had voted include or maybe on all 19, and in this log every title and abstract outcome agrees with the first reviewer's vote. The counts therefore show that many records were contested, not that the second reviewer changed the result. The log holds final votes and not the discussions, so it cannot say why.

None of this is a criticism of the review, whose authors made these questions answerable by publishing their log. The point is that the usual diagram, going from 1,823 records to 96 reports to 19 studies, would not prompt them. Figure 1 shows dual screening at title and abstract only; both reviewers also assessed the 96 full texts, and their votes differed on 14.

`flow_describe(crossmatch)` puts the same process into words. Part of it reads:

```
Independent screening: each of Reviewer 1 (1,823 records) and Reviewer 2
(1,823 records) receives all the units in Records screened. Done by Two
reviewers, blinded, with Rayyan. [...] Agreement: Decisions compared is split
into Agree (1,668 records) and Conflict (155 records). Excluded on title and
abstract (1,651 records) after Agree; Excluded on title and abstract (76
records) after Conflict. How: Conflicts resolved by discussion.
```

## 3.2 Were all sources screened in the same way?

Pramono and Zakaria published the log of a PRISMA 2020 review of lighting in classrooms.^12^ Two authors independently screened the 43 records of the original search. After peer review, a broader search and citation searching added 757 records, which the first author screened alone from AI-assisted drafts. The authors state this openly and list it as a limitation.

Figure 2 draws the review with typed counts and the wording of the PRISMA 2020 boxes, though not the layout of its template: records from each source, reports sought and not retrieved, reports assessed and excluded with reasons, reports included and studies included. The screening step carries different details for each source:

```r
flow_apply("Screening", c("Screened by two reviewers", "Screened by one reviewer",
                          "Screened by one reviewer"), n = c(43, 709, 48),
           details = list(
             step_details(who = "Both authors, independently"),
             step_details(who = "First author", how = "From AI-assisted drafts"),
             step_details(who = "First author", how = "From AI-assisted drafts")))
```

The reader sees at once that two reviewers screened 43 of 800 records. The log adds that 29 of the 57 included reports came from records screened by one reviewer. The script confirms that every typed count from screening onwards matches the log. The review included 57 reports of 55 studies; because the last box is counted in studies, `flow_check()` does not mistake this for an error:

```
Number check: 0 problems, 0 notes (12 comparisons made)

The numbers fit each other. That does not show they are right.
```

As reviews combine searches, sources and automation tools, uneven screening of this kind may become more common. A diagram that states it lets readers judge it.

## 3.3 A mistyped count

Suppose 74 reports assessed had been typed as 47:

```r
flow_check(flow_edit(light, "Reports assessed", n = 47))
```

```
Number check: 1 problem, 1 note (12 comparisons made)

Problems
- Eligibility: "Reports assessed" has 47, not 74 (77 minus 3 excluded).

Notes
- Reports: "Reports included" has 57, more than the 30 above it. Fine if the
  unit changes; the label should say so.
```

The figure is still drawn as typed. The report names the box, and the authors decide what to correct.

# 4 Comparison with existing tools

Table 1 compares studydesignflow with three tools that draw PRISMA diagrams. For PRISMA2020 we read the documentation and source code. We ran selecta 0.6.1 and Schematex 1.1.9, which also check counts, on our own test cases: a review with two sources, planted errors, dual screening, and reports that become studies. These runs were carried out with an AI assistant (see Acknowledgements); the scripts and their output are in the supplementary material. The test cases were ours, which favours our design, and we may have missed another way of using a tool.

Much of what studydesignflow does with numbers is shared. selecta computes counts from records, including records from several sources marked by a column, and returns the records at each stage. Both selecta and Schematex found the errors we planted, and neither changes a count; by default Schematex prints its warnings under the diagram. Schematex compares the reports sought with the records left after screening, which studydesignflow 0.1.0 does not do when the two boxes name different units. PRISMA2020 fills the official template and offers interactive links and tooltips, and Schematex follows the template's layout; ours does neither.

The difference lies in the process. When the 1,823 records of Section 3.1 were given to two reviewers in selecta, the step was counted as 3,646 records and two warnings were raised, although the numbers were right. selecta can split the log by agreement, but we found no way to show the reviewers themselves without those warnings. Schematex's PRISMA diagram has no boxes for reviewers. We also searched the help pages of PRISMA2020, selecta, consort and flowchart for terms about reviewers and screeners, adjudication, and screen readers or alternative text, and found none that described such a feature. Schematex does add a description to its figure, but in our runs it gave only the number of boxes and arrows and any warnings, not the steps or their counts.

The choice depends on the need. PRISMA2020 suits teams that want the exact template with links. selecta suits teams that work from one data frame and need diagrams that follow reporting guidelines for clinical studies. studydesignflow suits teams that want readers to see how screening was done, or that need a complete description in words.

# 5 Discussion

A flow diagram that shows only counts treats screening as a filter. Screening is a series of judgements made by people, increasingly with help from software, and the two logs above show that the counts alone do not reveal how those judgements were made. studydesignflow puts that information where readers look first. This fits a wider move towards reporting how software takes part in reviews, such as the PRISMA-trAIce checklist for artificial intelligence.^13^

This has a practical use for peer review and appraisal. A reader who sees that a late search was screened by one person, or that many records were contested, knows what to ask. We do not suggest that a high share of conflicts is a fault.

The package has limitations. It draws, checks and describes; it does not search, deduplicate or screen. The figure is only as good as the log. The package does not work out agreement from the votes, so the log must hold it, and the reviewer boxes show who received which records, not how each person voted. A clean check shows that the numbers fit each other, not that they are right. Counts are not compared where the unit changes, so in version 0.1.0 a slip between records left and reports sought, or a number of studies larger than the number of reports, is not reported when both units are named. Diagrams that show the process are taller than the PRISMA 2020 template, which some journals require; such a diagram can then serve as a supplementary figure. The package is distributed through GitHub and Zenodo rather than CRAN. No review team outside the authors has yet evaluated it, and we have not tested the descriptions with people who use screen readers.

The same verbs draw trials, surveys and prediction-model studies, so a review team can also redraw and check the flow of a study it appraises; Figure S1 gives a trial example.^14^ Reading the exports of screening platforms directly is the natural next step.

# Acknowledgements

The authors thank the teams who published the two screening logs, and the maintainers of the tools compared here.

**Use of AI tools.** The authors conceived the work, and the corresponding author wrote, rewrote and corrected parts of the manuscript. Claude (Claude Code, including Claude Opus 5.6; Anthropic), an AI assistant working under the corresponding author's direction between November and December 2026, helped write the package code, tests and documentation, drafted parts of the text, and corrected English spelling and wording. It also searched Zenodo for the two screening logs, wrote and ran the example code, ran the compared tools and searched their help pages, and checked bibliographic details against Crossref. No modifications were made to the models. The authors checked all text, code, numbers and references and take full responsibility for the content. No figure was generated by an AI image tool; all figures are drawn by the package from the code in the supplementary material.

# Author contributions

Jerry Bannister: Software (lead); Investigation (lead); Validation (lead); Writing – original draft (lead); Writing – review and editing (lead). Esther Ben: Conceptualization (lead); Writing – review and editing (supporting). Yusuf Strong Mashat: Conceptualization (lead); Writing – review and editing (supporting).

# Competing interest statement

The authors declare none.

# Data availability statement

studydesignflow 0.1.0 is archived on Zenodo (https://doi.org/10.5281/zenodo.25059599) under the MIT licence, and the source code is at https://github.com/batestguy/studydesignflow. The two screening logs were published by their authors under CC BY 4.0 (https://doi.org/10.5281/zenodo.24035894 and https://doi.org/10.5281/zenodo.24238717); the reduced copies used here, with the reproduction script and its output, are in the supplementary material.

# Funding statement

This research received no specific grant from any funding agency, commercial or not-for-profit sectors.

# Ethics statement

This article uses only openly published screening decisions about publications and published aggregate counts. No human participants were involved and no ethics approval was required.

# Supplementary material

The supplementary material contains the reproduction script (rsm_examples.R), its console output with session information, the two reduced screening logs, Figure S1 (the participant flow of a published trial^14^), and the scripts and output of the tool comparison (folder tool-comparison).

# References

1. Gartlehner G, Affengruber L, Titscher V, et al. Single-reviewer abstract screening missed 13 percent of relevant studies: a crowd-based, randomized controlled trial. J Clin Epidemiol. 2020;121:20-28. doi:10.1016/j.jclinepi.2020.01.005
2. Waffenschmidt S, Knelangen M, Sieben W, Bühn S, Pieper D. Single screening versus conventional double screening for study selection in systematic reviews: a methodological systematic review. BMC Med Res Methodol. 2019;19(1):132. doi:10.1186/s12874-019-0782-0
3. Page MJ, McKenzie JE, Bossuyt PM, et al. The PRISMA 2020 statement: an updated guideline for reporting systematic reviews. BMJ. 2021;372:n71. doi:10.1136/bmj.n71
4. Haddaway NR, Page MJ, Pritchard CC, McGuinness LA. PRISMA2020: an R package and Shiny app for producing PRISMA 2020-compliant flow diagrams, with interactivity for optimised digital transparency and Open Synthesis. Campbell Syst Rev. 2022;18(2):e1230. doi:10.1002/cl2.1230
5. McClelland PH. selecta: declarative EQUATOR-style flow diagrams for clinical studies. R package version 0.6.1; 2026. doi:10.32614/CRAN.package.selecta
6. Schematex. JavaScript package version 1.1.9; 2026. https://www.npmjs.com/package/schematex
7. Dayim A. consort: create consort diagram. R package version 1.2.4; 2026. https://cran.r-project.org/package=consort
8. Satorra P, Carmezim J, Pallarès N, Taylor KA, Tebé C. flowchart: an R package for data flowchart generation. J Open Res Softw. 2026;14(1):20. doi:10.5334/jors.649
9. Wickham H. ggplot2: Elegant Graphics for Data Analysis. 2nd ed. Springer; 2016.
10. Elhadedy MA, Korkor MS, Halawa A. Dataset for: Positive flow cytometry crossmatch in the absence of HLA donor-specific antibodies in kidney transplantation: a systematic review. Zenodo. 2026. doi:10.5281/zenodo.24035894
11. Ouzzani M, Hammady H, Fedorowicz Z, Elmagarmid A. Rayyan: a web and mobile app for systematic reviews. Syst Rev. 2016;5(1):210. doi:10.1186/s13643-016-0384-4
12. Pramono A, Zakaria SA. Search, screening and evidence data for "Melanopic light in classrooms: a systematic review of metrics and learner outcomes" (PRISMA 2020). Zenodo. 2026. doi:10.5281/zenodo.24238717
13. Holst D, Moenck K, Koch J, Schmedemann O, Schüppstuhl T. Transparent reporting of AI in systematic literature reviews: development of the PRISMA-trAIce checklist. JMIR AI. 2025;4:e80247. doi:10.2196/80247
14. Spinner CD, Gottlieb RL, Criner GJ, et al. Effect of remdesivir vs standard care on clinical status at 11 days in patients with moderate COVID-19: a randomized clinical trial. JAMA. 2020;324(11):1048. doi:10.1001/jama.2020.16349

# Tables

**Table 1.** Tools that draw flow diagrams for systematic reviews. selecta and Schematex (its PRISMA diagram) were run on our test cases; PRISMA2020 was assessed from its documentation and source code. "None found" means we did not find the feature in the documentation or in our runs.

| Feature | studydesignflow 0.1.0 | PRISMA2020 1.1.5^4^ | selecta 0.6.1^5^ | Schematex 1.1.9^6^ |
|---|---|---|---|---|
| **Showing the process** | | | | |
| Two reviewers, same records | Yes, each record counted once | No (fixed boxes) | Records counted twice, with false warnings | No such boxes |
| Repeated or rechecked step | Yes | No (fixed boxes) | None found | No such boxes |
| Who, tool, when, where, how | Yes, key under the figure | No field; tooltips and links can be edited | No field; labels only | None found |
| Description for screen readers | Every step and count | None found | None found | Number of boxes and arrows, and warnings |
| **Numbers** | | | | |
| Counts computed from records | Yes | No | Yes | No |
| Records returned for a stage | Yes | No | Yes | No |
| Arithmetic checks, counts unchanged | Yes | No | Yes | Yes; warnings printed in the figure |
| Records left compared with reports sought | Not when units are named | No | Next count is computed | Yes |
| Reports become studies | Yes, when the unit is named | Yes (template box) | No separate count found | Yes, when included reports are given |
| **Format** | | | | |
| PRISMA 2020 template layout | No | Yes | Not assessed | Yes, main features |
| Interactive links and tooltips | No | Yes | None found | Not assessed |
| Use without programming | Spreadsheet, browser builder (typed counts, no step details) | Web app | None found | Not assessed |

# Figure legends

**Figure 1.** Dual screening of titles and abstracts in a review of kidney transplantation,^10^ drawn from its published screening log. Both reviewers voted on the same 1,823 records. Of the 155 conflicts, 76 were excluded, so 79 of the 96 full texts came from that path. The numbered key records how the steps were done.

**Figure 2.** A review whose sources were screened differently.^12^ The key shows that two reviewers screened the 43 records of the original search and one reviewer the other 757. The last box is counted in studies, not reports.

# Alternative text

**Figure 1.** Flow diagram read from top to bottom. 1,823 records screened (3,170 identified, 1,347 duplicates removed). Reviewer 1 and Reviewer 2 each receive the same 1,823 records. Their decisions are compared: 1,668 agree and 155 conflict. 1,651 records are excluded after agreement and 76 after conflict. The two paths join at 96 full texts assessed. 73 reports are excluded, leaving 23 for data extraction; 4 more are excluded, leaving 19 studies included. Key: two blinded reviewers used Rayyan; conflicts were resolved by discussion.

**Figure 2.** Flow diagram with three sources side by side. Original search: 43 records, screened by two reviewers, 9 excluded. Updated search: 709 records, screened by one reviewer, 677 excluded. Citation searching: 56 records, 8 duplicates removed, 48 screened by one reviewer, 37 excluded. The sources join at 77 reports sought; 3 not retrieved; 74 assessed; 17 excluded (no non-visual light metric 7, not a learning space 5, no extractable results 3, outside date or language limits 2). 57 reports of 55 studies are included. Key: both authors independently screened the original search; the first author screened the rest from AI-assisted drafts.
