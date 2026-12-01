# Gallery examples for textbook families A to E.

example_case("A02", "Energy expenditure was compared between two observed groups of women.", {
  # Each row is one woman. The help page does not say how women were recruited.
  energy <- get_data("ISwR::energy")
  groups <- table(energy$stature)

  flow_start("Women", n = nrow(energy), unit = "women") |>
    flow_split("Observed body build", c("Lean", "Obese"), n = unname(groups)) |>
    flow_outcome("Measured", "24-hour energy expenditure", kind = "physical")
})

example_case("A04", "Energy intake was measured before and after menstruation in the same women.", {
  # One row pairs the two measurements for the same woman. The help page
  # does not say how the women were recruited.
  intake <- get_data("ISwR::intake")
  occasions <- c("Premenstrual", "Postmenstrual")
  measurements <- colSums(!is.na(intake[c("pre", "post")]))

  flow_start("Women", n = nrow(intake), unit = "women") |>
    flow_copy("Occasion", occasions) |>
    flow_outcome("Measured", "Energy intake", n = measurements, unit = "measurements")
})

example_case("A05", "Each boy wore one of two shoe materials on each foot, forming a pair within each boy.", {
  # Matching positions in A and B refer to the same boy.
  # The help page does not give the allocation rule for left and right feet.
  shoes <- get_data("MASS::shoes")
  pairs <- sum(stats::complete.cases(shoes$A, shoes$B))
  feet <- lengths(shoes)
  stopifnot(all(feet == pairs))

  flow_start("Boys", n = pairs, unit = "boys", note = "One pair of feet per boy") |>
    flow_copy("Same boys in both conditions", c("Material A", "Material B")) |>
    flow_apply("Material applied", "One foot per boy", n = feet, unit = "feet") |>
    flow_outcome("Measured", "Shoe wear")
})

example_case("B01", "Dried plant weights were measured for separate control and treatment groups of equal size.", {
  # The help page identifies the three groups and omits the assignment method.
  plants <- get_data("datasets::PlantGrowth")
  groups <- table(plants$group)
  labels <- c(ctrl = "Control", trt1 = "Treatment 1", trt2 = "Treatment 2")

  flow_start("Plants", n = nrow(plants), unit = "plants") |>
    flow_split("Treatment received", unname(labels[names(groups)]), n = unname(groups)) |>
    flow_outcome("Measured", "Dried plant weight", kind = "physical")
})

example_case("B03", "In this teaching example, people were assigned at random to three conditions and measured at baseline and follow-up.", {
  # Each row has a baseline and a follow-up Beck Depression Inventory score.
  study <- get_data("AMCP::chapter_9_table_7")
  arms <- c("SSRI", "Placebo", "Wait list")
  groups <- table(factor(study$Condition, levels = seq_along(arms)))
  stopifnot(all(stats::complete.cases(study[c("Pre", "Post")])))

  flow_start("People with depression", n = sum(groups), unit = "people") |>
    flow_apply("Before assignment", "People with a baseline score", n = sum(groups),
               note = "Beck Depression Inventory") |>
    flow_assign("Condition", arms, n = unname(groups)) |>
    flow_outcome("Follow-up", "Beck Depression Inventory\nSame people",
                 n = sum(groups), join = TRUE)
})

example_case("B05", "Several preparations from each manufacturing batch were measured for dye yield.", {
  # The help page identifies manufacturing batches and omits their sampling method.
  dye <- get_data("lme4::Dyestuff")
  preparations <- table(dye$Batch)
  stopifnot(length(unique(preparations)) == 1L)

  flow_start("Manufacturing batches", n = length(preparations), unit = "batches") |>
    flow_apply("Preparations", sprintf("%d per batch", preparations[1L]),
               n = sum(preparations), unit = "preparations", kind = "physical") |>
    flow_outcome("Measured", "Dye yield per preparation", kind = "physical")
})

example_case("C01", "In this teaching example, equally sized groups received one combination each of biofeedback and drug.", {
  # These are hypothetical data. Each person is in one cell.
  # The help page does not give an assignment method.
  study <- get_data("AMCP::chapter_7_table_5")
  feedback <- factor(study$Feedback, levels = c(1, 2), labels = c("Feedback", "No feedback"))
  drug <- factor(study$Drug, levels = 1:3, labels = c("X", "Y", "Z"))
  cells <- table(feedback, drug)
  labels <- as.vector(outer(rownames(cells), colnames(cells), paste, sep = "\nDrug "))

  flow_start("People", n = sum(cells), unit = "people",
             note = sprintf("%d per feedback condition\n%d per drug across conditions",
                            rowSums(cells)[1L], colSums(cells)[1L])) |>
    flow_split("Crossed biofeedback and drug", labels, n = as.integer(cells)) |>
    flow_outcome("Measured", "Blood pressure once per person", kind = "physical")
})

example_case("C02", "Salaries of newly hired employees were compared across unequal groups defined by sex and college degree in this teaching example.", {
  # The help page identifies 12 women, most of them college graduates.
  employees <- get_data("AMCP::chapter_7_table_16")
  cells <- table(employees$Sex, employees$Education)
  stopifnot(rowSums(cells)[1L] == 12L, cells[1L, 1L] > cells[1L, 2L])
  dimnames(cells) <- list(c("Women", "Men"), c("Degree", "No degree"))
  labels <- as.vector(outer(rownames(cells), colnames(cells), paste, sep = "\n"))
  margins <- sprintf("Women %d, men %d\nDegree %d, no degree %d",
                     rowSums(cells)[1L], rowSums(cells)[2L],
                     colSums(cells)[1L], colSums(cells)[2L])

  flow_start("New employees", n = sum(cells), unit = "employees", note = margins) |>
    flow_split("Crossed sex and degree groups", labels, n = as.integer(cells)) |>
    flow_outcome("Recorded", "Salary per employee")
})

example_case("C03", "In this teaching example, people were randomly assigned to psychotherapy and classified by depression severity after the fact.", {
  # The therapy labels follow the help page. It does not define the cutoffs
  # or explain how severity was determined.
  study <- get_data("AMCP::chapter_7_table_24")
  therapies <- c("Cognitive\nbehavioural", "Rogerian", "Assertiveness\ntraining")
  cells <- table(study$Therapy, study$Severity)
  severity <- apply(cells, 1L, function(counts) {
    paste(sprintf("Level %s: %d people", names(counts), counts), collapse = "\n")
  })

  flow_start("People with depression", n = sum(cells), unit = "people") |>
    flow_assign("Therapy", therapies, n = rowSums(cells)) |>
    flow_apply("Measured", "MMPI Depression\nScale", n = rowSums(cells), kind = "physical") |>
    flow_apply("Severity classified later", unname(severity), kind = "data")
})

example_case("D01", "Every seed rate was randomly assigned to one plot in each field block.", {
  # One data row is one plot. Confirm that every block contains every rate once.
  field <- get_data("agridat::gomez.seedrate")
  plots <- table(field$rep, field$rate)
  stopifnot(all(plots == 1L))

  flow_start("Field blocks", n = nrow(plots), unit = "blocks") |>
    flow_apply("Seed-rate allocation",
               sprintf("%d rates per block\nRandomly assigned, one rate per plot", ncol(plots)),
               n = sum(plots), unit = "plots", kind = "physical") |>
    flow_outcome("Measured", "Yield per plot", kind = "physical")
})

example_case("D02", "Every person tested every stool type, with one effort measurement for each person and stool.", {
  # The help page does not give the order in which people tried the stools.
  stools <- as.data.frame(get_data("nlme::ergoStool"))
  trials <- table(stools$Subject, stools$Type)
  stopifnot(all(trials == 1L))

  flow_start("People", n = nrow(trials), unit = "people") |>
    flow_apply("Stool trials", sprintf("Every person tries all %d stool types", ncol(trials)),
               n = sum(trials), unit = "person-stool trials", kind = "physical") |>
    flow_outcome("Measured", "One effort measurement per trial", kind = "physical")
})

example_case("D03", "Fertilisers were applied to plots within each field block and several hills were sampled from each plot.", {
  # Within a block, treatment identifies the plot. The help page identifies
  # the assigned unit and omits the method used to allocate fertilisers.
  field <- get_data("agridat::grover.rcb.subsample")
  hills <- table(field$block, field$trt)
  stopifnot(all(table(field$block, field$trt, field$unit) == 1L))

  flow_start("Field blocks", n = nrow(hills), unit = "blocks") |>
    flow_apply("Fertiliser applied", sprintf("All %d fertilisers in every block\nEach on one plot",
                                           ncol(hills)), n = length(hills),
               unit = "plots", kind = "physical") |>
    flow_apply("Hills sampled", sprintf("%d hills per plot", hills[1L, 1L]),
               n = sum(hills), unit = "hills", kind = "physical") |>
    flow_outcome("Measured", "Tillers per sampled hill", kind = "physical")
})

example_case("E01", "Oat varieties were applied to whole plots within blocks, and nitrogen rates were applied to their subplots.", {
  # The help page describes both levels of assignment but gives no randomisation rule.
  oats <- get_data("agridat::yates.oats")
  whole_plots <- unique(oats[c("block", "gen")])
  subplot_counts <- table(oats$block, oats$gen, oats$nitro)
  stopifnot(all(subplot_counts == 1L))

  flow_start("Field blocks", n = length(unique(oats$block)), unit = "blocks") |>
    flow_apply("Oat varieties", sprintf("%d varieties in each block\nOne per whole plot",
                                      length(unique(whole_plots$gen))),
               n = nrow(whole_plots), unit = "whole plots", kind = "physical") |>
    flow_apply("Nitrogen rates", sprintf("%d rates in each whole plot\nOne per subplot",
                                       length(unique(oats$nitro))),
               n = nrow(oats), unit = "subplots", kind = "physical") |>
    flow_outcome("Measured", "Oat yield per subplot", kind = "physical")
})

example_case("E02", "Chocolate cake recipes were applied to batches, and portions from every batch were baked at different temperatures.", {
  # Replicate labels are reused across recipes. The help page does not
  # establish whether matching labels also identify a shared day.
  cakes <- get_data("lme4::cake")
  batches <- unique(cakes[c("recipe", "replicate")])
  batches_per_recipe <- table(batches$recipe)
  portions_per_batch <- table(cakes$recipe, cakes$replicate, cakes$temperature)
  stopifnot(all(portions_per_batch == 1L), length(unique(batches_per_recipe)) == 1L)

  flow_start("Chocolate cake recipes", n = length(batches_per_recipe), unit = "recipes") |>
    flow_apply("Mixing", sprintf("%d separate batches per recipe", batches_per_recipe[1L]),
               n = nrow(batches), unit = "batches", kind = "physical") |>
    flow_apply("Baking temperature", sprintf("%d temperatures per batch\nOne per portion",
                                             length(unique(cakes$temperature))),
               n = nrow(cakes), unit = "portions", kind = "physical") |>
    flow_outcome("Measured", "Breakage angle per cake", kind = "physical")
})
