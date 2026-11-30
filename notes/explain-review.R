# Render the three diagrams for the milestone 8 screen-reader check.
# Rscript --vanilla notes/explain-review.R dev/m8/review
suppressMessages(pkgload::load_all(quiet = TRUE, export_all = FALSE))
args <- commandArgs(TRUE)
stopifnot(length(args) == 1L)
out <- args[1]
dir.create(out, recursive = TRUE, showWarnings = FALSE)

trial <- flow_start("Enrolled", n = 92, planned = 100, unit = "people") |>
  flow_assign("Allocation", c("Exercise", "Usual care"), n = c(48, 44)) |>
  flow_exclude("Lost to follow-up", n = c(3, 4)) |>
  flow_outcome("Follow-up", "Completed", n = c(45, 40),
               details = step_details(tool = "Telephone questionnaire",
                                      when = "Three months after enrolment"))
groups <- flow_start("Cells", n = 100, unit = "cells") |>
  flow_split("Groups", c("A", "B", "C"), n = c(30, 30, 40)) |>
  flow_pool("Analyses", c("A with B", "B with C"), n = c(60, 70),
            groups = list(c("A", "B"), c("B", "C")))
retry <- flow_start("Responses", n = 1000, unit = "responses") |>
  flow_split("First check", c("Passed", "Retry needed"), n = c(900, 100)) |>
  flow_loop("Retry needed", "Responses", until = "all responses pass",
            rounds = 3)

examples <- list(trial = trial, groups = groups, retry = retry)
titles <- c(trial = "Trial enrolment and follow-up",
            groups = "Shared groups in two analyses",
            retry = "Retrying responses after a check")
questions <- c(
  trial = "How many people were enrolled compared with the plan, and how many finished in each arm?",
  groups = "Which group contributes to both analyses, and how many cells are in each analysis?",
  retry = "Which responses are retried, where do they return, and when does the process stop?"
)

sections <- lapply(names(examples), function(id) {
  x <- examples[[id]]
  file <- paste0(id, ".svg")
  flow_save(x, file.path(out, file), device = grDevices::svg)
  c(paste0("<section><h2>", titles[[id]], "</h2>"),
    paste0("<p>", questions[[id]], "</p>"),
    "<figure>",
    paste0('<img src="', file, '" alt="', titles[[id]],
           '. The long description follows.">'),
    "<figcaption>",
    flow_long_description(x, "html"),
    "</figcaption></figure></section>")
})
writeLines(c(
  "<!doctype html>", '<html lang="en">', "<head>",
  '<meta charset="utf-8">', "<title>Accessible flow diagram review</title>",
  "<style>body{max-width:72ch;margin:2rem auto;padding:0 1rem;line-height:1.5;font:1rem/1.5 system-ui,sans-serif}figure{margin:1rem 0}img{max-width:100%;height:auto}li{margin:.3rem 0}</style>",
  "</head><body><main>", "<h1>Accessible flow diagram review</h1>",
  "<p>Use a screen reader to navigate the headings and lists. For each diagram, use its description to answer the question above it.</p>",
  unlist(sections, use.names = FALSE),
  "</main></body></html>"
), file.path(out, "index.html"), useBytes = TRUE)
