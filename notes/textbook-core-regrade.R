# Revisit the core designs affected by milestone 7 using the archived answer keys.
# Rscript --vanilla notes/textbook-core-regrade.R dev/m7-closeout/core
args <- commandArgs(TRUE)
stopifnot(length(args) == 1L)
out <- args[1]
dir.create(file.path(out, "pictures"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out, "descriptions"), showWarnings = FALSE)

# Load the original definitions without regenerating the archived blind exercise.
src <- readLines("notes/textbook-core.R", encoding = "UTF-8")
code_start <- match("D <- list()", src)
code_end <- grep("^# Codes ", src)
stopifnot(!is.na(code_start), length(code_end) == 1)
eval(parse(text = c(src[grepl("^\\.libPaths|^suppressMessages|^src <-|^eval", src)],
                    src[seq.int(code_start, code_end - 1L)])))

revised <- list()
revised$A04 <- flow_start("Women", n = 11, unit = "women") |>
  flow_copy("Occasions", c("Premenstrual", "Postmenstrual")) |>
  flow_outcome("Measured", "Energy intake", n = 11, unit = "measurements")
revised$A05 <- flow_start("Boys", n = 10, unit = "boys") |>
  flow_copy("Within each boy", c("Foot for material A", "Other foot, material B")) |>
  flow_outcome("Measured", "Shoe wear", n = 10, unit = "feet", kind = "physical")
revised$B03 <- flow_start("People with depression", n = 30, unit = "people") |>
  flow_apply("Before treatment", "Baseline score", n = 30, kind = "physical",
             details = step_details(tool = "Beck Depression Inventory")) |>
  flow_assign("Condition", c("SSRI", "Placebo", "Wait list"), n = 10) |>
  flow_outcome("After treatment", "Follow-up score", n = 10, kind = "physical",
               details = step_details(tool = "Beck Depression Inventory"))

biofeedback_cells <- c("Biofeedback + X", "Biofeedback + Y", "Biofeedback + Z",
                       "X only", "Y only", "Z only")
revised$C01 <- flow_start("People", n = 30, unit = "people",
                          note = "Blood pressure measured once per person") |>
  flow_split("Biofeedback by drug (crossed)", biofeedback_cells, n = 5) |>
  flow_pool("Marginal counts", c("Biofeedback", "No biofeedback", "Drug X", "Drug Y", "Drug Z"),
            n = c(15, 15, 10, 10, 10),
            groups = list(biofeedback_cells[1:3], biofeedback_cells[4:6],
                          biofeedback_cells[c(1, 4)], biofeedback_cells[c(2, 5)],
                          biofeedback_cells[c(3, 6)]), kind = "data")
employee_cells <- as.vector(outer(rownames(t2), colnames(t2), paste))
revised$C02 <- flow_start("New employees", n = sum(t2), unit = "employees",
                          note = "Salary recorded once per employee") |>
  flow_split("Sex by degree (crossed)", employee_cells, n = as.integer(t2)) |>
  flow_pool("Marginal counts", c(rownames(t2), colnames(t2)),
            n = c(rowSums(t2), colSums(t2)),
            groups = list(employee_cells[c(1, 3)], employee_cells[c(2, 4)],
                          employee_cells[1:2], employee_cells[3:4]), kind = "data")
revised$C03 <- flow_start("People with depression", n = 45, unit = "people") |>
  flow_assign("Therapy", c("Cognitive-behavioural", "Rogerian", "Assertiveness training"),
              n = 15) |>
  flow_apply("Outcome", "Depression score", n = 15, kind = "physical",
             details = step_details(tool = "MMPI Depression Scale")) |>
  flow_split("Post-hoc severity", c("1", "2", "3"), kind = "data",
             n = lapply(seq_len(nrow(t3)), function(i) as.integer(t3[i, ])),
             details = step_details(how = "All three severity levels occur in each therapy"))

stools <- as.data.frame(nlme::ergoStool)
stools$measurement <- seq_len(nrow(stools))
stopifnot(all(table(stools$Subject, stools$Type) == 1L))
revised$D02 <- flow_start("People", data = stools, count = "Subject", unit = "people") |>
  flow_copy("Stool type", by = "Type") |>
  flow_outcome("Measured", "Effort", count = "measurement", unit = "measurements",
               kind = "physical")
revised$D03 <- flow_start("Field", n = 36, unit = "plots") |>
  flow_split("Blocks", paste("Block", 1:4), n = 9) |>
  flow_apply("Fertiliser", "Nine fertilisers,\none per plot", n = 9) |>
  flow_apply("Samples", "Four hills per plot", n = 36, unit = "hills") |>
  flow_outcome("Measured", "Tillers per hill", n = 36)
taste <- get_data("daewr::taste")
panellists <- table(taste$panelist, taste$recipe)
pair_counts <- crossprod(panellists)
stopifnot(all(rowSums(panellists) == 2), all(colSums(panellists) == 6),
          all(pair_counts[upper.tri(pair_counts)] == 2))
revised$D08 <- flow_start("Panellists", n = nrow(panellists), unit = "panellists") |>
  flow_apply("Tastings", "Two different recipes per panellist",
             n = sum(panellists), unit = "tastings",
             note = "Each recipe pair tasted by two panellists") |>
  flow_split("Recipes", LETTERS[1:4], n = colSums(panellists)) |>
  flow_outcome("Measured", "Score per tasting")
revised$E04 <- flow_start("Replicates", n = 3, unit = "replicates") |>
  flow_split("Strips", c("Six horizontal per replicate\nOne variety per strip",
                        "Three vertical per replicate\nOne nitrogen rate per strip"),
             n = c(18, 9), unit = "strips") |>
  flow_pool("Crossings", "Every variety strip crosses every\nnitrogen strip in its replicate",
            n = 54, unit = "crossings") |>
  flow_outcome("Measured", "Yield per crossing", n = 54)
revised$F06 <- flow_start("Parts", n = 10, unit = "parts") |>
  flow_copy("Operators", paste("Operator", 1:3)) |>
  flow_apply("Measure", "Each part measured twice", n = 20,
             unit = "measurements", kind = "physical")
clients <- get_data("AMCP::chapter_10_table_9")
client_counts <- table(clients$Gender, clients$Trainee)
stopifnot(identical(dim(client_counts), c(2L, 3L)), all(client_counts == 4))
revised$F10 <- flow_start(c("Male trainee pool", "Female trainee pool"), unit = "trainees") |>
  flow_select("Select trainees", "Trainees", n = ncol(client_counts), planned = 3,
              method = "random selection within gender") |>
  flow_split("Individual trainees", paste("Trainee", 1:3)) |>
  flow_apply("Client allocation", "Clients", n = as.integer(t(client_counts)),
             planned = 4, unit = "clients",
             details = step_details(how = "Four clients randomly assigned to each trainee")) |>
  flow_outcome("Measured", "Client severity rating", join = FALSE)
revised$G01 <- D$G01$c |>
  flow_edit("Children", unit = "children",
            note = "The same 12 children are measured at all four ages") |>
  flow_edit("Score", label = "Age-normed cognitive score") |>
  flow_edit(stage = "30 months",
            details = step_details(tool = "McCarthy Scales of Children's Abilities"))
revised$G02 <- flow_start("People", n = 10, unit = "people") |>
  flow_copy("Noise conditions", c("No noise", "Noise")) |>
  flow_copy("Angles", c("0", "4", "8")) |>
  flow_outcome("Measured", "Reaction time", n = 10, unit = "measurements")
revised$G03 <- flow_start("People", n = 20, unit = "people") |>
  flow_split("Age group", c("Young", "Old"), n = 10) |>
  flow_copy("Angles", c("0", "4", "8")) |>
  flow_outcome("Measured", "Reaction time", n = 10, unit = "person-angle means")
revised$H06 <- D$H06$p |>
  flow_edit("Children", unit = "children", note = "Same children at all four ages") |>
  flow_edit("X-ray", label = "Distance on X-ray") |>
  flow_edit(stage = "Age 8", kind = "physical",
            details = step_details(tool = "Lateral skull X-ray",
                                   where = "UNC Dental School",
                                   how = "Pituitary to pterygomaxillary fissure (mm), every two years"))
revised$J01 <- D$J01$p |> flow_edit(2, planned = 300, unit = "counties")

archive <- utils::read.csv("notes/textbook-grades.csv")
method_ids <- unique(archive$id[archive$why_picture == "method"])
ids <- sort(union(method_ids, names(revised)))
cases <- setNames(lapply(ids, function(id) {
  if (id %in% names(revised)) revised[[id]] else D[[id]]$p
}), ids)
set.seed(20261130)
codes <- data.frame(id = sample(ids), picture = sprintf("P%02d", seq_along(ids)),
                    description = sample(sprintf("T%02d", seq_along(ids))),
                    width = NA_real_, height = NA_real_)
for (i in seq_len(nrow(codes))) {
  id <- codes$id[i]
  x <- cases[[id]]
  errors <- flow_check(x)
  if (any(errors$level == "problem")) stop(id, ": ", paste(errors$message, collapse = " "))
  lay <- flow_layout(x)
  if (id %in% method_ids) stopifnot(any(!is.na(lay$row_labels$method)))
  codes$width[i] <- round(lay$size[["width"]], 1)
  codes$height[i] <- round(lay$size[["height"]], 1)
  flow_save(x, file.path(out, "pictures", paste0(codes$picture[i], ".png")), dpi = 120)
  writeLines(as.character(flow_describe(x)),
             file.path(out, "descriptions", paste0(codes$description[i], ".txt")))
}
utils::write.csv(codes[order(codes$id), ], file.path(out, "codes.csv"), row.names = FALSE)
cat(nrow(codes), "core designs redrawn, including all", length(method_ids),
    "previously missing method labels. No count problems.\n")
