# Can studydesignflow describe these data-collection workflows? All numbers are invented.
# From the package folder: Rscript notes/workflow-test.R [output-directory]
suppressMessages(pkgload::load_all(quiet = TRUE, export_all = FALSE))
source("tests/testthat/helper-designs.R")
args <- commandArgs(TRUE)
out_dir <- if (length(args)) args[1] else "dev"
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

check_workflow <- function(name, x) {
  findings <- flow_check(x)
  if (any(findings$level == "problem")) {
    stop(name, ": ", paste(findings$message[findings$level == "problem"],
                            collapse = " "), call. = FALSE)
  }
  lay <- flow_layout(x)
  if (crossings(lay) || boxes_overlap(all_boxes(lay))) {
    stop(name, ": boxes overlap or lines run through boxes.", call. = FALSE)
  }
  flow_save(x, file.path(out_dir, paste0("goal_", name, ".png")), dpi = 110)
  writeLines(as.character(flow_describe(x)),
             file.path(out_dir, paste0("goal_", name, ".txt")))
  cat(sprintf("%s -> drawn (%.1f x %.1f in), no count problems\n",
              name, lay$size[[1]], lay$size[[2]]))
}

# Requests from different sources can enter the same downstream pipeline.
check_workflow("scraping",
  flow_start(c("News sites", "Social media API"), n = c(40, 1),
             unit = c("sites", "API"), stage = "Sources") |>
    flow_apply("Collection", "Pages requested", n = c(12400, 58000),
               unit = "pages", kind = "data",
               details = step_details(how = "One request per page")) |>
    flow_exclude("Pages not retrieved", n = c(1200, 4100), kind = "data",
                 reasons = list(c("Blocked by robots.txt" = 900, "Timeout" = 300),
                                c("Rate limit" = 4100))) |>
    flow_pool("Merged", "Retrieved pages", n = 65100, kind = "data") |>
    flow_exclude("Cleaning", n = 9100, kind = "data",
                 reasons = c("Duplicates" = 7000, "Wrong language" = 2100)) |>
    flow_apply("Corpus", "Clean pages", n = 56000, kind = "data") |>
    flow_select("Annotated sample", "Random sample", n = 2000,
                method = "simple random sampling", kind = "data") |>
    flow_partition(labels = c("Training", "Validation", "Test"),
                   n = c(1400, 300, 300), kind = "data"))

# Three annotators receive all 2,000 records; disagreements go to adjudication.
check_workflow("annotation",
  flow_start("Records to label", n = 2000, unit = "records") |>
    flow_copy("Annotators", c("Annotator 1", "Annotator 2", "Annotator 3"),
              kind = "data") |>
    flow_pool("Agreement", "Labels compared", n = 2000, kind = "data",
              details = step_details(how = "Compare labels by record ID")) |>
    flow_split("Result", c("Agree", "Disagree"), n = c(1700, 300)) |>
    flow_apply("Adjudication", "Reviewed disagreements", n = 300,
               from = "Disagree", kind = "data",
               details = step_details(who = "Senior reviewer")) |>
    flow_pool("Final", "Gold labels", n = 2000, kind = "data"))

# Each participant follows one sequence; later periods use those still enrolled.
check_workflow("crossover",
  flow_start("Participants randomised", n = 60) |>
    flow_assign("Sequence", c("A then B", "B then A"), n = 30) |>
    flow_apply("Period 1", c("Drug A", "Drug B"), n = 30, kind = "physical") |>
    flow_exclude("Withdrew before washout", n = 1, from = "Drug A") |>
    flow_apply("Washout", c("Washout after A", "Washout after B"),
               n = c(29, 30), note = "2 weeks", kind = "physical") |>
    flow_exclude("Withdrew during washout", n = 1, from = "Washout after A") |>
    flow_apply("Period 2", c("Drug B", "Drug A"), n = c(28, 30),
               kind = "physical") |>
    flow_outcome("Analysis", "Analysed", n = c(28, 30), kind = "data"))

check_workflow("linkage",
  flow_start(c("Hospital register", "Death register"), n = c(5000, 900),
             unit = "records") |>
    flow_link(n = 800, matched = c(800, 800), unmatched = c(4200, 100),
              method = "person identifier"))

# Group B appears in both analyses.
check_workflow("overlap",
  flow_start("Cells", n = 100, unit = "cells") |>
    flow_split("Group", c("A", "B", "C"), n = c(30, 30, 40)) |>
    flow_pool("Analysis", c("A with B", "B with C"), n = c(60, 70),
              groups = list(c("A", "B"), c("B", "C")), kind = "data"))

# Pass/fail counts are for the first check; the arrow describes subsequent retries.
check_workflow("loop",
  flow_start("Prompt set", n = 200, unit = "prompts") |>
    flow_apply("Model run", "Responses", n = 1000, unit = "responses",
               kind = "data", details = step_details(how = "Five responses per prompt")) |>
    flow_split("First check", c("Passed", "Retry needed"), n = c(900, 100),
               kind = "data") |>
    flow_loop("Retry needed", "Responses", until = "all responses pass the check",
              rounds = 3))

# Panel members continue; a separately recruited sample joins at wave 2.
check_workflow("panel",
  flow_start(c("Baseline sample", "Refreshment sample"), n = c(1000, 200),
             planned = c(1100, 200), unit = "participants") |>
    flow_exclude("No baseline interview", n = 100, from = "Baseline sample") |>
    flow_apply("Wave 1", "Interviewed", n = 900, planned = 1000,
               from = "Baseline sample", kind = "physical") |>
    flow_exclude("Lost before wave 2", n = 150, from = "Interviewed") |>
    flow_pool("Wave 2", "Interviewed at wave 2", n = 950, kind = "physical") |>
    flow_exclude("Lost before wave 3", n = 120) |>
    flow_outcome("Wave 3", "Interviewed at wave 3", n = 830, kind = "physical"))

# A pilot precedes the expansion, with both variants assigned in each stage.
check_workflow("abtest",
  flow_start("Site visitors", n = 100000, unit = "visitors") |>
    flow_exclude("Ineligible", n = 5000,
                 reasons = c("Bots" = 4000, "Opt-out" = 1000)) |>
    flow_split("Rollout", c("Pilot", "Expansion"), n = c(9500, 85500)) |>
    flow_assign("Variant", c("Control", "New page"),
                n = list(c(4750, 4750), c(42750, 42750)),
                method = "hash of user ID", kind = "data") |>
    flow_outcome("Conversion", "Converted", n = c(190, 210, 1710, 1890),
                 kind = "data"))

# Run every case in each suite on each browser. Counts of passes and failures
# are unavailable in this example.
check_workflow("testing",
  flow_start("Test cases", n = 480, unit = "cases",
             note = "300 unit, 120 integration, 60 end-to-end") |>
    flow_copy("Browser", c("Chrome", "Firefox", "Edge"), kind = "data") |>
    flow_outcome("Result", "Pass or fail\nby suite", kind = "data"))

check_workflow("qualitative",
  flow_start("Invited", n = 45, unit = "people") |>
    flow_exclude("Declined", n = 15) |>
    flow_split("Method", c("Interviews", "Focus groups"), n = c(18, 12),
               kind = "physical") |>
    flow_apply("Transcribed", "Transcripts", n = c(18, 3),
               unit = "transcripts", kind = "data") |>
    flow_pool("Coding", "Coded extracts", n = 640, unit = "extracts",
              kind = "data", details = step_details(how = "Code the interview and group transcripts")) |>
    flow_apply("Themes", "Themes", n = 7, unit = "themes", kind = "data"))
