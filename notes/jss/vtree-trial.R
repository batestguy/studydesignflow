# Barrowman and Webster (2025), section 4 and Figure 25.
# https://doi.org/10.18637/jss.v114.i04
# https://www.jstatsoft.org/article/download/v114i04/4759
# Source this file and call draw_vtree_trial(trial, "path/to/vtree-trial.png").
draw_vtree_trial <- function(trial, output) {
  variables <- c("included", "elig", "consent", "randgrp", "started")
  # Expand the published frequencies to the participant rows vtree expects.
  participants <- trial[rep(seq_len(nrow(trial)), trial$n), variables]

  labels <- list(
    included = c("Randomized" = "1", "Excluded" = "0"),
    randgrp = c(
      "Randomized to receive 10 d of remdesivir" = "1",
      "Randomized to receive 5 d of remdesivir" = "2",
      "Randomized to continue standard care" = "3"
    ),
    started = c("Did not start remdesivir" = "0", "Started remdesivir" = "1")
  )

  tree <- vtree::vtree(
    participants, "included randgrp started",
    labelnode = labels,
    follow = list(included = "1", randgrp = c("1", "2")),
    summary = c(
      "consent=0 \n(Withdrew consent %sum%%var=included%%node=0%)",
      "elig=0 \n(Ineligible %sum%%var=included%%node=0%)"
    ),
    cdigits = 0, showvarnames = FALSE, title = "patients screened",
    horiz = FALSE, fillcolor = "lightsteelblue1", showpct = FALSE
  )

  vtree::grVizToImageFile(
    tree, width = 1800, format = "png",
    folder = dirname(output), filename = basename(output)
  )
}
