# Run from the repository root in a fresh R process.
check_documentation <- function() {
  pkgload::load_all(quiet = TRUE, export_all = FALSE)

  # Run the executable code from the lessons, then check the PDF save step.
  work <- tempdir()
  trial_script <- knitr::purl("vignettes/studydesignflow.Rmd",
                              output = file.path(work, "trial.R"), quiet = TRUE)
  plants_script <- knitr::purl("vignettes/count-plants.Rmd",
                               output = file.path(work, "plants.R"), quiet = TRUE)
  guides <- list.files("vignettes/articles", pattern = "[.]Rmd$", full.names = TRUE)
  names(guides) <- tools::file_path_sans_ext(basename(guides))
  guide_scripts <- vapply(guides, function(guide) {
    knitr::purl(guide, output = file.path(work, paste0(basename(guide), ".R")),
                quiet = TRUE)
  }, character(1))
  previous <- setwd(work)
  on.exit(setwd(previous), add = TRUE)
  grDevices::pdf("lesson-plots.pdf")
  on.exit(grDevices::dev.off(), add = TRUE)

  trial <- new.env()
  sys.source(trial_script, envir = trial)
  flow_save(trial$design, "study-design.pdf")
  sheet <- trial$sheet_design
  stopifnot(
    identical(trial$design, sheet),
    identical(flow_nodes(sheet)$n, c("100", "50", "50", "47", "50")),
    identical(sheet$side$n, "3"),
    identical(sheet$nodes$label[match(sheet$side$parent, sheet$nodes$id)], "Treatment"),
    file.size("study-design.pdf") > 0
  )
  cat("Trial R and CSV designs match, with three losses on Treatment and a PDF.\n")

  plants <- new.env()
  sys.source(plants_script, envir = plants)
  nodes <- flow_nodes(plants$design)
  groups <- c("ctrl", "trt1", "trt2")
  stopifnot(
    identical(nodes$label[nodes$stage == "Treatment received"], groups),
    identical(nodes$n, c("30", rep("10", 6))),
    all(nodes$unit == "plants")
  )
  for (group in groups) {
    expected <- datasets::PlantGrowth[datasets::PlantGrowth$group == group, ]
    stopifnot(identical(flow_data(plants$design, group), expected))
  }
  cat("PlantGrowth shows 30 plants, with 10 traceable rows in each group.\n")

  guide_examples <- lapply(guide_scripts, function(script) {
    example <- new.env()
    sys.source(script, envir = example)
    cat(basename(script), "passed.\n")
    example
  })

  shared <- guide_examples[["share-diagrams"]]
  flow_save(shared$picture, "sample-flow.pdf")
  flow_save(shared$picture, "sample-flow.png", dpi = 300)
  flow_export(shared$design, "csv", file = "sample-flow-steps.csv")
  flow_export(shared$design, "methods", file = "sample-flow-methods.txt")
  writeLines(flow_long_description(shared$design, "text"), "sample-flow.txt")
  outputs <- c("sample-flow.pdf", "sample-flow.png", "sample-flow-steps.csv",
               "sample-flow-methods.txt", "sample-flow.txt")
  stopifnot(all(file.size(outputs) > 0))
  cat("The sharing guide wrote its figure, description and reporting exports.\n")
}

check_documentation()
