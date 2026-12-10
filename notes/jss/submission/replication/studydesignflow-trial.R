draw_studydesignflow_trial <- function(trial, output) {
  arms <- c("10-day remdesivir", "5-day remdesivir", "Standard care")
  allocated <- vapply(seq_along(arms), function(i) sum(trial$n[trial$randgrp == i]), 0)
  started <- vapply(1:2, function(i) sum(trial$n[trial$randgrp == i & trial$started == 1]), 0)
  excluded <- trial$included == 0
  reasons <- c("Ineligible" = sum(trial$n[excluded & trial$elig == 0]),
               "Withdrew consent" = sum(trial$n[excluded & trial$consent == 0]))

  design <- flow_start("Patients assessed", n = sum(trial$n), unit = "patients") |>
    flow_exclude("Excluded", n = sum(reasons), reasons = reasons) |>
    flow_split("Randomisation", "Randomised", n = sum(allocated)) |>
    flow_assign("Allocation", arms, n = allocated, method = "random") |>
    flow_exclude("Did not start", n = allocated[1:2] - started, from = arms[1:2]) |>
    flow_outcome("Intervention start", "Started remdesivir", n = started, from = arms[1:2])

  nodes <- flow_nodes(design)
  stopifnot(
    identical(as.integer(nodes$n), c(612L, 596L, 197L, 199L, 200L, 193L, 191L)),
    identical(as.integer(design$side$n), c(16L, 4L, 8L)),
    identical(nodes$label[match(design$side$parent, nodes$id)], c("Patients assessed", arms[1:2])),
    identical(as.integer(design$reasons$n), c(13L, 3L)),
    identical(nodes$label[nodes$leaf], c("Standard care", rep("Started remdesivir", 2L))),
    nrow(flow_check(design)) == 0L
  )
  flow_save(design, output, dpi = 130)
  invisible(design)
}
