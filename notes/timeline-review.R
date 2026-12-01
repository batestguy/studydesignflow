# Render and verify the Milestone 9 diagram gallery.
# Rscript --vanilla notes/timeline-review.R dev/m9/review
suppressMessages(pkgload::load_all(quiet = TRUE, export_all = FALSE))
args <- commandArgs(TRUE)
stopifnot(length(args) == 1L)
out <- args[1]
dir.create(out, recursive = TRUE, showWarnings = FALSE)

panel <- data.frame(
  lane = rep(c("Original panel", "Refreshment sample"), c(3, 2)),
  label = c("Wave 1 (120)", "Wave 2 (98)", "Wave 3 (87)", "New sample (35)", "Wave 3 (30)"),
  start = c(0, 6, 15, 6, 15), end = c(0, 6, 15, 6, 15)
)
crossover <- data.frame(
  lane = rep(c("Sequence AB", "Sequence BA"), each = 3),
  label = c("Treatment A", "Washout", "Treatment B", "Treatment B", "Washout", "Treatment A"),
  start = rep(c(0, 14, 21), 2), end = rep(c(14, 21, 42), 2),
  kind = rep(c("interval", "gap", "interval"), 2)
)
wedge <- data.frame(
  lane = rep(c("Clinic 1", "Clinic 2", "Clinic 3"), each = 3),
  label = rep(c("Control", "Transition", "Intervention"), 3),
  start = c(0, 2, 3, 0, 5, 6, 0, 8, 9), end = c(2, 3, 12, 5, 6, 12, 8, 9, 12)
)
platform <- data.frame(
  lane = c("Shared control", "Arm A", "Arm A", "Arm B", "Arm B"),
  label = c("Control recruitment", "Recruitment", "Arm closes", "Recruitment", "Data lock"),
  start = as.Date(c("2025-01-01", "2025-01-01", "2025-05-01", "2025-03-15", "2025-08-01")),
  end = as.Date(c("2025-07-15", "2025-05-01", "2025-05-01", "2025-07-15", "2025-08-01"))
)
scraping <- data.frame(
  lane = c(rep("Daily listings", 4), rep("Weekly index", 2)),
  label = c("Run 1", "Run 2", "Site maintenance", "Run 3", "Run 1", "Run 2"),
  start = as.Date("2025-03-01") + c(0, 1, 2, 6, 0, 7),
  end = as.Date("2025-03-01") + c(0, 1, 5, 6, 0, 7),
  kind = c("event", "event", "gap", "event", "event", "event")
)
sensor <- data.frame(
  lane = c(rep("Sensor A", 3), "Sensor B"),
  label = c("Recording", "Power outage", "Recording resumes", "Recording"),
  start = as.POSIXct("2025-01-01 06:00:00", tz = "UTC") + c(0, 3, 6, 0) * 3600,
  end = as.POSIXct("2025-01-01 06:00:00", tz = "UTC") + c(3, 6, 12, 12) * 3600,
  kind = c("interval", "gap", "interval", "interval")
)
windows <- data.frame(
  lane = c("Eligibility", "Baseline characteristics", "Cohort entry", "Follow-up"),
  label = c("Treatment washout", "Covariate assessment", "First qualifying prescription", "Outcome observation"),
  start = c(-183, -90, 0, 1), end = c(-1, -1, 0, 180),
  detail = c("Both endpoints included", "Both endpoints included", NA,
             "Ends at the outcome, disenrolment, or day 180, whichever comes first")
)

diagrams <- list(panel, crossover, wedge, platform, scraping, sensor, windows)
ids <- c("panel", "crossover", "wedge", "platform", "scraping", "sensor", "windows")
titles <- c("Panel waves and refreshment", "Crossover with washout", "Stepped-wedge rollout",
            "Platform trial", "Repeated scraping", "Sensor recording and outage", "Study windows around cohort entry")
axis_titles <- list("Months since first wave", "Days since first treatment", "Weeks since trial start",
                    NULL, NULL, NULL, "Days relative to cohort entry")
axis_breaks <- list(c(0, 3, 6, 9, 12, 15), c(0, 7, 14, 21, 28, 35, 42), 0:6 * 2,
                    NULL, NULL, sensor$start[1] + seq(0, 12, 3) * 3600,
                    c(-180, -90, 0, 90, 180))

sections <- vector("list", length(diagrams))
for (i in seq_along(diagrams)) {
  d <- diagrams[[i]]
  x <- flow_timeline(d, title = titles[i], time_label = axis_titles[[i]], breaks = axis_breaks[[i]])
  plot <- autoplot(x)
  built <- ggplot2::ggplot_build(plot)$data
  kind <- if (is.null(d$kind)) ifelse(d$start == d$end, "event", "interval") else d$kind
  endpoints <- function(left, right) sort(paste(as.numeric(left), as.numeric(right)))
  for (layer in 1:2) {
    selected <- kind == c("interval", "gap")[layer]
    stopifnot(identical(endpoints(built[[layer]]$xmin, built[[layer]]$xmax),
                        endpoints(d$start[selected], d$end[selected])))
  }
  stopifnot(identical(sort(as.numeric(built[[3]]$x)), sort(as.numeric(d$start[kind == "event"]))),
            identical(sort(built[[4]]$label), sort(d$label)))
  flow_save(plot, file.path(out, paste0(ids[i], ".png")), dpi = 140)
  sections[[i]] <- c(paste0("<section><h2>", titles[i], "</h2>"),
                    paste0('<img src="', ids[i], '.png" alt="', titles[i], '. The description follows.">'),
                    "<details><summary>Read the diagram description</summary>",
                    flow_long_description(x, "html"), "</details></section>")
  cat(titles[i], "- plotted times and labels match the input\n")
}
writeLines(c("<!doctype html>", '<html lang="en"><head><meta charset="utf-8">',
             "<title>Study timeline gallery</title>",
             "<style>body{font:1rem/1.5 system-ui,sans-serif;max-width:1080px;margin:2rem auto;padding:0 1rem}section{margin:2rem 0}img{display:block;max-width:100%;height:auto}</style>",
             "</head><body><main><h1>Study timeline gallery</h1>",
             unlist(sections, use.names = FALSE), "</main></body></html>"),
           file.path(out, "index.html"), useBytes = TRUE)
