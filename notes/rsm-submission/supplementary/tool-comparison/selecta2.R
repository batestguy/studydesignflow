# Follow-up checks on selecta. Usage: Rscript --vanilla notes/rival-test/selecta2.R LIB
suppressWarnings(library(selecta, lib.loc = commandArgs(TRUE)[1]))
show <- function(name, e) { cat("\n##", name, "\n"); w <- character()
  s <- tryCatch(withCallingHandlers(summary(e), warning = function(c) { w <<- c(w, conditionMessage(c)); invokeRestart("muffleWarning") }), error = function(c) conditionMessage(c))
  cat("warnings:", if (length(w)) paste0("\n - ", unique(w)) else "none", "\n"); if (is.character(s)) cat("ERROR:", s, "\n") else print(as.data.frame(s)[, c("role", "text", "n")]) }
show("7. Typing error (5,445) when built as one start split by source",
  enroll(n = 6647) |> stratify(labels = c("Databases", "Other"), n = c(6587, 60)) |> exclude("Duplicates", n = c(990, 0)) |>
  exclude("Title and abstract", n = c(5445, 0)) |> combine("Full texts assessed", n = 203) |> endpoint("End"))
show("8. A stated next count (published diagram 37: 297 - 229, 67 printed) in one stream", enroll(n = 297, label = "Screened") |> exclude("Excluded", n = 229) |> combine("Reports sought", n = 67) |> endpoint("End"))
show("9. Reports to studies in one stream, by combine(n =)", enroll(n = 62, label = "Reports assessed") |> exclude("Reports excluded", n = 34) |> combine("Studies included", n = 27) |> endpoint("End"))
show("10. Reasons (published diagram 40)", enroll(n = 150) |> exclude("Reports excluded", n = 79, reasons = c(a = 7, b = 27, c = 5, d = 37, e = 1)) |> endpoint("End"))
