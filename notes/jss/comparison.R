# From the repository root: Rscript --vanilla notes/jss/comparison.R
run_jss_comparison <- function(output = "dev/jss-comparison", source_dir = "notes/jss",
                               python = Sys.which("python")) {
  dir.create(output, recursive = TRUE, showWarnings = FALSE)
  trial_file <- file.path(source_dir, "trial-counts.csv")
  trial <- read.csv(trial_file)
  source(file.path(source_dir, "studydesignflow-trial.R"), local = TRUE)
  source(file.path(source_dir, "vtree-trial.R"), local = TRUE)
  source(file.path(source_dir, "survey-model.R"), local = TRUE)
  draw_studydesignflow_trial(trial, file.path(output, "trial-studydesignflow.png"))
  draw_vtree_trial(trial, file.path(output, "trial-vtree.png"))
  draw_secondary_cases(output)

  if (!nzchar(python)) stop("Python is required for the trial screening comparison.")
  args <- c(file.path(source_dir, "pycohortflow-trial.py"), trial_file,
            file.path(output, "trial-pycohortflow-screening.png"))
  status <- system2(python, shQuote(args), stdout = TRUE, stderr = TRUE)
  cat(paste(status, collapse = "\n"), "\n", sep = "")
  stopifnot(is.null(attr(status, "status")))

  cat("Comparison complete. R package versions:\n")
  for (package in c("studydesignflow", "vtree", "selecta", "dtrackr")) {
    cat(package, as.character(packageVersion(package)), "\n")
  }
}

if (sys.nframe() == 0L) {
  if (dir.exists("dev/complib")) .libPaths(c(normalizePath("dev/complib"), .libPaths()))
  if (dir.exists("dev/jss-python")) Sys.setenv(PYTHONPATH = normalizePath("dev/jss-python"))
  pkgload::load_all(quiet = TRUE, export_all = FALSE)
  run_jss_comparison()
}
