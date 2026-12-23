# Reproduction script for the studydesignflow article: every printed result
# and figure. Run it from the folder that holds this file and the two logs.
# Install: remotes::install_github("batestguy/studydesignflow@v0.1.0") or the
# Zenodo archive (doi:10.5281/zenodo.25059599).
#
# Logs (both CC BY 4.0; identifiers and decisions only, columns renamed):
# crossmatch_log.csv  Elhadedy, Korkor, Halawa. doi:10.5281/zenodo.24035894
# light_log.csv       Pramono, Zakaria.         doi:10.5281/zenodo.24238717
library(studydesignflow)
out <- Sys.getenv("RSM_OUT", ".")   # folder for the figures
dpi <- as.numeric(Sys.getenv("RSM_DPI", "300"))

cat("## Example 1: dual screening drawn from a real screening log\n")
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
print(flow_nodes(crossmatch)[, c("label", "n")])

cat("\n--- where the full texts and the included studies came from ---\n")
print(table(flow_data(crossmatch, "Full texts assessed")$ta_agreement))
included <- flow_data(crossmatch, "Studies included")
print(table(included$ta_agreement))
print(table(reviewer1 = included$ta_reviewer1, reviewer2 = included$ta_reviewer2))

cat("\n--- written description ---\n")
cat(strwrap(flow_describe(crossmatch), 78), sep = "\n")
flow_save(crossmatch, file.path(out, "Fig1.png"), dpi = dpi, outcome_fill = "white")

cat("\n## Example 2: a PRISMA 2020 flow whose sources were screened differently\n")
light <- flow_start(c("Original search", "Updated search", "Citation searching"),
                    n = c(43, 709, 56), unit = "records",
                    note = c("Scopus", "Scopus", "reference lists")) |>
  flow_exclude("Duplicates removed", n = 8, from = "Citation searching") |>
  flow_apply("Screening", c("Screened by two reviewers", "Screened by one reviewer",
                            "Screened by one reviewer"), n = c(43, 709, 48),
             details = list(
               step_details(who = "Both authors, independently"),
               step_details(who = "First author", how = "From AI-assisted drafts"),
               step_details(who = "First author", how = "From AI-assisted drafts"))) |>
  flow_exclude("Records excluded", n = c(9, 677, 37)) |>
  flow_pool("Retrieval", "Reports sought for retrieval", n = 77, unit = "reports") |>
  flow_exclude("Reports not retrieved", n = 3) |>
  flow_apply("Eligibility", "Reports assessed", n = 74) |>
  flow_exclude("Reports excluded", n = 17,
               reasons = c("No non-visual light metric" = 7, "Not a learning space" = 5,
                           "No extractable results" = 3, "Outside date or language limits" = 2)) |>
  flow_outcome("Reports", "Reports included", n = 57) |>
  flow_outcome("Studies", "Studies included", n = 55, unit = "studies")
print(flow_check(light))
cat("\n--- written description ---\n")
cat(strwrap(flow_describe(light), 78), sep = "\n")
flow_save(light, file.path(out, "Fig2.png"), dpi = dpi, outcome_fill = "white")

cat("\n--- the typed counts against the published log ---\n")
ll <- read.csv("light_log.csv")
in_ft <- ll$ft_reviewer1 != ""
inc <- ll[ll$ft_reviewer1 == "Include", ]
stopifnot(table(ll$search)[c("#1", "#2", "Backward")] == c(43, 709, 48),
          table(ll$search[!in_ft])[c("#1", "#2", "Backward")] == c(9, 677, 37),
          sum(in_ft) == 77, sum(ll$ft_reviewer1 == "Not retrieved") == 3,
          table(ll$ft_code)[c("FT1", "FT2", "FT3", "Other (IC4)")] == c(7, 5, 3, 2),
          nrow(inc) == 57, length(unique(inc$study_id)) == 55)
cat("All typed counts match the log.\n")
cat("Records screened by two reviewers:", sum(ll$ta_reviewer2 != "not screened (update)"),
    "of", nrow(ll), "\n")
cat("Included reports from records screened by one reviewer:",
    sum(inc$ta_reviewer2 == "not screened (update)"), "of", nrow(inc), "\n")

cat("\n## Example 3: one mistyped count\n")
typo <- flow_edit(light, "Reports assessed", n = 47)
print(flow_check(typo))

cat("\n## Supplementary example: a trial report (Spinner et al. 2020)\n")
trial <- flow_start("Patients assessed", n = 612, unit = "patients") |>
  flow_exclude("Excluded", n = 16, reasons = c("Ineligible" = 13, "Withdrew consent" = 3)) |>
  flow_split("Randomisation", "Randomised", n = 596) |>
  flow_assign("Allocation", c("10-day remdesivir", "5-day remdesivir", "Standard care"),
              n = c(197, 199, 200), method = "random") |>
  flow_exclude("Did not start", n = c(4, 8), from = c("10-day remdesivir", "5-day remdesivir")) |>
  flow_outcome("Intervention start", "Started remdesivir", n = c(193, 191),
               from = c("10-day remdesivir", "5-day remdesivir"))
print(flow_check(trial))
flow_save(trial, file.path(out, "FigS1.png"), dpi = min(dpi, 300), outcome_fill = "white")
print(sessionInfo())
