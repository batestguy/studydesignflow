# selecta on a real dual-screening log. Usage: Rscript --vanilla notes/rival-test/selecta3.R LIB
suppressWarnings(library(selecta, lib.loc = commandArgs(TRUE)[1]))
k <- read.csv("notes/rsm-submission/supplementary/crossmatch_log.csv")
run <- function(name, f) { cat("\n##", name, "\n"); w <- character()
  s <- tryCatch(withCallingHandlers(summary(f()), warning = function(c) { w <<- c(w, conditionMessage(c)); invokeRestart("muffleWarning") }), error = function(c) conditionMessage(c))
  cat("warnings:", if (length(w)) paste0("\n - ", unique(w)) else "none", "\n")
  if (is.character(s)) cat("ERROR:", s, "\n") else print(as.data.frame(s)[, c("role", "text", "n")]) }
run("11. Two reviewers on the same 1,823 records, typed", function()
  enroll(n = 1823, label = "Records screened") |> stratify(labels = c("Reviewer 1", "Reviewer 2"), n = c(1823, 1823)) |>
    combine("Decisions compared", n = 1823) |> stratify(labels = c("Agree", "Conflict"), n = c(1668, 155)) |>
    exclude("Excluded on title and abstract", n = c(1651, 76)) |> combine("Full texts assessed", n = 96) |> endpoint("End"))
run("12. From the log, split by agreement (no reviewer boxes)", function()
  enroll(k, id = "record_id", label = "Records screened") |> stratify("ta_agreement") |>
    exclude("Excluded on title and abstract", criterion = fulltext_assessed == "No") |> combine("Full texts assessed") |> endpoint("End"))
