# Run selecta on the paper's examples. Usage (repository root):
# Rscript --vanilla notes/rival-test/selecta.R LIB OUTDIR   (LIB holds selecta 0.6.1)
a <- commandArgs(TRUE); suppressWarnings(library(selecta, lib.loc = a[1])); out <- a[2]
cat("selecta", as.character(packageVersion("selecta", a[1])), "\n")
try_it <- function(name, expr, file = NULL) {
  cat("\n##", name, "\n"); w <- character()
  r <- tryCatch(withCallingHandlers({ f <- force(expr); s <- summary(f); f },
    warning = function(e) { w <<- c(w, conditionMessage(e)); invokeRestart("muffleWarning") }),
    error = function(e) { cat("ERROR:", conditionMessage(e), "\n"); NULL })
  cat("warnings:", if (length(w)) paste0("\n - ", unique(w)) else "none", "\n")
  if (!is.null(r)) { print(suppressWarnings(summary(r)))
    if (!is.null(file)) tryCatch({ suppressWarnings(flowsave(r, file.path(out, file), dpi = 110)); cat("drawn:", file, "\n") },
      error = function(e) cat("DRAWING ERROR:", conditionMessage(e), "\n")) }
  invisible(r)
}
review <- function(ta = 5454) sources(databases = c("Database searches" = 6587),
    other = c("Reference lists" = 6, "Call for evidence" = 12, "Grey literature" = 33, "Theses" = 9)) |>
  exclude("Duplicates removed", n = c(990, 0), included_label = c("Titles and abstracts screened", "Other sources")) |>
  exclude("Excluded on title and abstract", n = c(ta, 0)) |>
  combine("Full texts assessed", n = 203) |>
  exclude("Excluded at full text", n = 192, reasons = c("Not intervention" = 48, "Not outcomes" = 19,
    "Not study design" = 36, "Not population" = 68, "Year" = 18, "Unavailable" = 3)) |>
  endpoint("Studies and reports included")
try_it("1. Two streams joining after screening, typed counts", review(), "selecta-review.png")
try_it("2. One typing error (5,445 for 5,454)", review(5445))
try_it("1b. Same, but built as one start split by source",
  enroll(n = 6647, label = "Records") |> stratify(labels = c("Databases", "Other sources"), n = c(6587, 60), label = "Source") |>
  exclude("Duplicates removed", n = c(990, 0), included_label = c("Titles and abstracts screened", "Other sources")) |>
  exclude("Excluded on title and abstract", n = c(5454, 0)) |> combine("Full texts assessed", n = 203) |>
  exclude("Excluded at full text", n = 192) |> endpoint("Studies and reports included"), "selecta-review-split.png")
set.seed(20261223)
db <- data.frame(id = sprintf("DB%04d", 1:6587), source = "Databases", duplicate = rep(c(TRUE, FALSE), c(990, 5597)))
db$ta <- ifelse(db$duplicate, NA, "exclude"); db$ft <- "exclude"
k <- sample(which(!db$duplicate), 143); db$ta[k] <- "include"; db$ft[sample(k, 8)] <- "include"
ot <- data.frame(id = sprintf("OS%02d", 1:60), source = "Other sources", duplicate = FALSE, ta = "include", ft = "exclude")
ot$ft[sample(60, 3)] <- "include"
f <- try_it("3. Counts from records of two sources (one table, split by a source column)",
  enroll(rbind(db, ot), id = "id", label = "Records") |> stratify("source", label = "Source") |>
  exclude("Duplicates removed", duplicate, included_label = "Screened") |>
  exclude("Excluded on title and abstract", ta == "exclude") |> combine("Full texts assessed") |>
  exclude("Excluded at full text", ft == "exclude") |> endpoint("Studies and reports included"), "selecta-records.png")
co <- tryCatch(cohorts(f), error = function(e) { cat("cohorts() ERROR:", conditionMessage(e), "\n"); NULL })
if (!is.null(co)) { cat("cohorts():", paste(names(co), collapse = " | "), "\n")
  last <- co[[length(co)]]$included; if (is.data.frame(last)) print(table(last$source))
  str(lapply(co, function(z) if (is.data.frame(z$included)) nrow(z$included) else lapply(z$included, nrow)), max.level = 2) }
r <- try(sources(databases = db, other = ot), silent = TRUE)
cat("\n## 3b. sources() given record tables:", if (inherits(r, "try-error")) conditionMessage(attr(r, "condition")) else {
  z <- try(suppressWarnings(summary(combine(r, "x"))), silent = TRUE); if (inherits(z, "try-error")) conditionMessage(attr(z, "condition")) else "accepted" }, "\n")
try_it("4. Two reviewers, same 1,200 records, then compared",
  enroll(n = 1200, label = "Records to screen") |> stratify(labels = c("Reviewer 1", "Reviewer 2"), n = c(1200, 1200), label = "Independent screening") |>
  combine("Decisions compared", n = 1200) |> stratify(labels = c("Agreed", "Disagreements"), n = c(1104, 96), label = "Agreement") |>
  combine("One decision per record") |> endpoint("Final decisions"), "selecta-dual.png")
try_it("5. Reports become studies (28 reports, 27 studies)",
  enroll(n = 62, label = "Reports assessed") |> exclude("Reports excluded", n = 34) |> endpoint("Studies included", breakdown = c("Studies" = 27)))
cat("\n## 6. Exported functions:", paste(ls("package:selecta"), collapse = ", "), "\n")
