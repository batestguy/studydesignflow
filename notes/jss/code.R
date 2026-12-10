#' # Reproduce the study flow comparisons
#'
#' Run this script from the extracted reproduction folder. It uses a clean
#' installation of the public `studydesignflow` 0.1.0 release, three R comparison
#' packages, and Python with `pycohortflow` 0.2.0. See `replication.md` for setup.
#'
#' ## Trial, survey and prospective model evaluation
#'
#' The inputs are published aggregates. Only the `vtree` trial adapter expands
#' aggregate frequencies to reconstructed rows. The generated `figures` directory
#' contains the full cases and the explicitly scoped specialist comparisons.

library(studydesignflow)
stopifnot(packageVersion("studydesignflow") == "0.1.0")
source("comparison.R")

started <- proc.time()[["elapsed"]]
output <- Sys.getenv("JSS_OUTPUT_DIR", unset = "figures")
run_jss_comparison(output, source_dir = ".")

#' ## Published counts and output inventory

trial <- read.csv("trial-counts.csv")
print(xtabs(n ~ randgrp + started, data = trial[trial$included == 1L, ]))
for (file in c("survey-inputs.csv", "model-inputs.csv", "model_sites-inputs.csv")) {
  print(read.csv(file.path(output, file)))
}

expected <- c(
  "trial-studydesignflow.png", "trial-vtree.png", "trial-pycohortflow-screening.png",
  "survey-studydesignflow.png", "survey-selecta-areas.png", "survey-description.txt",
  "model-studydesignflow.png", "model-selecta-cohort.png", "model-dtrackr-cohort.png",
  "model-description.txt", "survey-inputs.csv", "model-inputs.csv", "model_sites-inputs.csv"
)
stopifnot(all(file.info(file.path(output, expected))$size > 0L))
cat(paste(sort(expected), collapse = "\n"), "\n", sep = "")
cat("Elapsed seconds:", round(proc.time()[["elapsed"]] - started, 1), "\n")

#' ## Session details

sessionInfo()
