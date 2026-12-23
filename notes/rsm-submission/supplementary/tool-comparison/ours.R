# The same cases in studydesignflow. Usage (repository root): Rscript notes/rival-test/ours.R OUTDIR
library(studydesignflow); out <- commandArgs(TRUE)[1]
cat("## 5. Reports become studies (28 reports, 27 studies)\n")
mk <- function(u) flow_start("Reports assessed", n = 62, unit = "reports") |> flow_exclude("Reports excluded", n = 34) |>
  flow_outcome("Included", "Studies included", n = 27, unit = u)
cat("unit named:\n"); print(flow_check(mk("studies"))); cat("unit not named:\n"); print(flow_check(mk(NULL)))
cat("\n## 5b. An impossible unit change: 28 reports, 40 studies\n"); print(flow_check(flow_edit(mk("studies"), "Studies included", n = 40)))
cat("\n## 4. Two reviewers, compared count one too high\n")
dual <- function(n) flow_start("Records to screen", n = 1200, unit = "records") |> flow_copy("Independent screening", c("Reviewer 1", "Reviewer 2")) |>
  flow_pool("Comparison", "Decisions compared", n = n)
print(flow_check(dual(1200))); print(flow_check(dual(1201)))
cat(flow_describe(dual(1200)), "\n")
cat("\n## 3. Records in two tables with different columns\n")
A <- data.frame(id = 1:10, dup = rep(c(TRUE, FALSE), c(3, 7))); B <- data.frame(ref = letters[1:4], origin = "Theses")
f <- flow_start(c("Databases", "Other"), data = list(a = A, b = B)) |> flow_exclude("Duplicates", where = ~ dup, from = "Databases") |> flow_pool("All", "Assessed")
print(flow_nodes(f)[, c("label", "n")]); str(flow_data(f, "Assessed"))
