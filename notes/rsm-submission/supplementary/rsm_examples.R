# Reproduction script for "studydesignflow: checked, record-traceable and described flow diagrams for systematic reviews in R".
# Install: remotes::install_github("batestguy/studydesignflow") or the Zenodo archive (doi:10.5281/zenodo.25059599).
library(studydesignflow)
out <- "."  # folder for figures and console output
sink(file.path(out, "console-output.txt"), split = TRUE)

cat("## Example 1: published review, typed counts\n")
# Mansfield et al. (2018), BMJ Open 8:e020959, CC BY 4.0. Figure 1 and Results.
review <- flow_start(c("Records from database searches", "Full texts from other sources"),
                     n = c(6587, 60), unit = "records",
                     note = c(NA, "6 from reference lists, 12 from a call for evidence,\n33 grey literature, 9 theses")) |>
  flow_exclude("Duplicates removed", n = 990, from = "Records from database searches",
               kind = "data") |>
  flow_apply("Screening", "Titles and abstracts screened", n = 5597,
             from = "Records from database searches", kind = "data",
             details = step_details(who = "Two reviewers, independently",
                                    how = "Disagreements discussed; a third reviewer decided if needed")) |>
  flow_exclude("Excluded on title and abstract", n = 5454,
               from = "Titles and abstracts screened", kind = "data") |>
  flow_pool("Eligibility", "Full texts assessed", n = 203, kind = "data",
            from = c("Titles and abstracts screened", "Full texts from other sources"),
            note = "143 from databases, 60 from other sources") |>
  flow_exclude("Excluded at full text", n = 192, kind = "data") |>
  flow_outcome("Included", "Studies and reports included", n = 11,
               note = "7 RCTs, 1 cohort study, 3 grey-literature reports", kind = "data")
print(flow_check(review))
cat("\n--- written description ---\n")
cat(flow_describe(review), "\n")
flow_save(review, file.path(out, "Fig1.png"), dpi = 300, outcome_fill = "white")
flow_save(review, file.path(out, "Fig1.tiff"), dpi = 300, outcome_fill = "white")

cat("\n## Example 1b: the same diagram with one typing error\n")
typo <- flow_edit(review, "Excluded on title and abstract", n = 5445, excluded = TRUE)
print(flow_check(typo))

cat("\n## Example 2: counts computed from a screening log\n")
set.seed(20261223)
db <- data.frame(record_id = sprintf("DB%04d", 1:6587),
                 duplicate = c(rep(TRUE, 990), rep(FALSE, 5597)))
db$ta_decision <- NA_character_
db$ta_decision[!db$duplicate] <- sample(c(rep("exclude", 5454), rep("include", 143)))
db$ft_decision <- NA_character_
db$ft_decision[db$ta_decision %in% "include"] <- "exclude"
other <- data.frame(record_id = sprintf("OS%02d", 1:60),
                    source = rep(c("Reference lists", "Call for evidence", "Grey literature", "Theses"),
                                 c(6, 12, 33, 9)),
                    ft_decision = "exclude")
# 11 included in total, spread as in no particular source split (illustrative)
inc_db <- sample(which(db$ta_decision %in% "include"), 8)
db$ft_decision[inc_db] <- "include"
other$ft_decision[sample(60, 3)] <- "include"

logged <- flow_start(c("Records from database searches", "Full texts from other sources"),
                     data = list(database_log = db, other_sources_log = other),
                     unit = "records") |>
  flow_exclude("Duplicates removed", where = ~ duplicate,
               from = "Records from database searches", kind = "data") |>
  flow_apply("Screening", "Titles and abstracts screened",
             from = "Records from database searches", kind = "data") |>
  flow_exclude("Excluded on title and abstract", where = ~ ta_decision == "exclude",
               from = "Titles and abstracts screened", kind = "data") |>
  flow_pool("Eligibility", "Full texts assessed", kind = "data",
            from = c("Titles and abstracts screened", "Full texts from other sources")) |>
  flow_exclude("Excluded at full text", where = ~ ft_decision == "exclude", kind = "data") |>
  flow_outcome("Included", "Studies and reports included", kind = "data")
print(logged)
print(flow_nodes(logged)[, c("label", "n")])
print(logged$side[, c("label", "n")])
print(flow_check(logged))
rows <- flow_data(logged, "Studies and reports included")
print(lapply(rows, function(d) head(d[, c("record_id", "ft_decision")], 4)))
print(sapply(rows, nrow))

cat("\n## Example 3: dual screening with adjudication (invented counts)\n")
dual <- flow_start("Records to screen", n = 1200, unit = "records") |>
  flow_copy("Independent screening", c("Reviewer 1", "Reviewer 2"), kind = "data",
            details = step_details(who = "Two reviewers, blind to each other",
                                   tool = "Screening platform export",
                                   when = "Weeks 1 to 3")) |>
  flow_pool("Comparison", "Decisions compared", n = 1200, kind = "data") |>
  flow_split("Agreement", c("Agreed decisions", "Disagreements"), n = c(1104, 96)) |>
  flow_apply("Adjudication", "Third reviewer decides", n = 96,
             from = "Disagreements", kind = "data",
             details = step_details(who = "Senior reviewer")) |>
  flow_apply("Verification", "Decision checked against criteria", n = 96,
             from = "Third reviewer decides", kind = "data") |>
  flow_loop("Decision checked against criteria", "Third reviewer decides",
            until = "the decision meets the eligibility criteria") |>
  flow_pool("Final decisions", "One decision per record", n = 1200,
            from = c("Agreed decisions", "Decision checked against criteria"), kind = "data")
print(flow_check(dual))
flow_save(dual, file.path(out, "Fig2.png"), dpi = 300, outcome_fill = "white")
flow_save(dual, file.path(out, "Fig2.tiff"), dpi = 300, outcome_fill = "white")

cat("\n## Example 4: a trial from a published report (Spinner et al. 2020)\n")
trial <- flow_start("Patients assessed", n = 612, unit = "patients") |>
  flow_exclude("Excluded", n = 16, reasons = c("Ineligible" = 13, "Withdrew consent" = 3)) |>
  flow_split("Randomisation", "Randomised", n = 596) |>
  flow_assign("Allocation", c("10-day remdesivir", "5-day remdesivir", "Standard care"),
              n = c(197, 199, 200), method = "random") |>
  flow_exclude("Did not start", n = c(4, 8), from = c("10-day remdesivir", "5-day remdesivir")) |>
  flow_outcome("Intervention start", "Started remdesivir", n = c(193, 191),
               from = c("10-day remdesivir", "5-day remdesivir"))
print(flow_check(trial))
flow_save(trial, file.path(out, "Fig3.png"), dpi = 300, outcome_fill = "white")
flow_save(trial, file.path(out, "Fig3.tiff"), dpi = 300, outcome_fill = "white")
print(sessionInfo())
sink()
