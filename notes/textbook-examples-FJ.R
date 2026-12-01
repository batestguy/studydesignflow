example_case("F02", "Each treatment has its own rats, with liver preparations nested in rats and two readings per preparation.", {
  source <- get_data("GAD::rats")
  # Rat and preparation labels restart within the enclosing groups.
  rats <- unique(source[c("treat", "rat")])
  preparations <- unique(source[c("treat", "rat", "liver")])
  treatment <- table(rats$treat)
  flow_start("Rats", n = nrow(rats), unit = "rats") |>
    flow_split("Treatment received", paste("Treatment", names(treatment)), n = as.integer(treatment)) |>
    flow_apply("From each rat", "Liver preparations", n = as.integer(table(preparations$treat)),
               unit = "preparations") |>
    flow_outcome("Measured", "Glycogen readings", n = as.integer(table(source$treat)), unit = "readings")
})

example_case("F03", "Each source contributes lots, with wafers sampled within lots and measurement sites within wafers.", {
  source <- get_data("nlme::Oxide")
  # Count distinct combinations at each level of the nested sampling design.
  lots <- unique(source[c("Source", "Lot")])
  wafers <- unique(source[c("Source", "Lot", "Wafer")])
  groups <- table(lots$Source)
  flow_start("Lots", n = nrow(lots), unit = "lots") |>
    flow_split("Source", paste("Source", names(groups)), n = as.integer(groups)) |>
    flow_select("Within each lot", "Wafers", n = as.integer(table(wafers$Source)), unit = "wafers") |>
    flow_outcome("Within each wafer", "Sites measured for oxide thickness",
                 n = as.integer(table(source$Source)), unit = "sites")
})

example_case("F06", "Each operator measures every part twice, so the operator and part factors are crossed.", {
  source <- get_data("daewr::gagerr")
  # The cross-tab verifies that every pair is observed with equal replication.
  readings <- with(source, table(part, oper))
  stopifnot(all(readings > 0), length(unique(as.vector(readings))) == 1)
  flow_start("Parts", n = nrow(readings), unit = "parts") |>
    flow_copy("Same parts for each operator", paste("Operator", colnames(readings))) |>
    flow_outcome("Measured", paste(readings[1, 1], "measurements\nper part"),
                 n = as.integer(colSums(readings)), unit = "measurements")
})

example_case("F10", "In this teaching example, trainees are sampled within gender, and clients are assigned to trainees for a severity rating.", {
  source <- get_data("AMCP::chapter_10_table_9")
  # The same trainee number appears in each gender pool.
  trainees <- unique(source[c("Gender", "Trainee")])
  groups <- table(trainees$Gender)
  clients <- with(source, table(Gender, Trainee))
  stopifnot(length(unique(as.vector(clients))) == 1)
  flow_start(paste("Trainee pool, gender code", names(groups))) |>
    flow_select("Sampled", "Trainees", n = as.integer(groups), method = "random selection", unit = "trainees") |>
    flow_apply("Clients randomly assigned to trainees",
               paste(clients[1, 1], "clients per trainee"), n = as.integer(rowSums(clients)), unit = "clients") |>
    flow_outcome("Measured", "Trainee rates client severity", n = as.integer(rowSums(clients)), unit = "ratings")
})

example_case("G01", "The same children take a cognitive test at four ages.", {
  source <- get_data("AMCP::chapter_11_table_5")
  # Each row is one child. The age is encoded in the measurement column name.
  ages <- as.integer(sub("Months", "", names(source)))
  observed <- colSums(!is.na(source))
  stopifnot(all(observed == nrow(source)))
  flow_start("Children", n = nrow(source), unit = "children") |>
    flow_copy("Same children at all ages", paste(ages, "months")) |>
    flow_outcome("Measured", "Cognitive test score", n = as.integer(observed), unit = "scores")
})

example_case("G03", "People are grouped by age, and each person completes every angle condition within their age group.", {
  source <- get_data("AMCP::chapter_14_table_9")
  # Each angle column contains one person-angle mean for each row.
  angles <- grep("^Angle", names(source), value = TRUE)
  groups <- table(source$Group)
  observed <- tapply(rowSums(!is.na(source[angles])), source$Group, sum)
  flow_start("People", n = nrow(source), unit = "people") |>
    flow_split("Observed age group", paste("Group", names(groups)), n = as.integer(groups)) |>
    flow_apply("Within each person", paste("All", length(angles), "angles"),
               n = as.integer(observed), unit = "person-angle means") |>
    flow_outcome("Measured", "Mean reaction time", n = as.integer(observed), unit = "person-angle means")
})

example_case("G05", "Each participant receives both treatments in one of two orders.", {
  source <- get_data("daewr::antifungal")
  # Sort the two observations per person before assembling the sequence.
  source <- source[order(source$Subject, source$Period), ]
  sequence <- tapply(as.character(source$Treat), source$Subject, paste0, collapse = "")
  groups <- table(sequence)
  responses <- tapply(!is.na(source$pl),
                      list(sequence[as.character(source$Subject)], source$Period), sum)
  flow_start("Participants", n = length(sequence), unit = "people") |>
    flow_split("Sequence received", names(groups), n = as.integer(groups)) |>
    flow_apply("Period 1", paste("Drug", substr(names(groups), 1, 1), "\nResponse recorded"),
               n = as.integer(responses[, 1]), unit = "responses") |>
    flow_outcome("Period 2", paste("Drug", substr(names(groups), 2, 2), "\nResponse recorded"),
                 n = as.integer(responses[, 2]), unit = "responses")
})

example_case("H01", "Pupils belong to schools whose sectors are observed.", {
  source <- get_data("mlmRev::Hsb82")
  # Count schools once, then use the pupil rows for the outcome counts.
  schools <- unique(source[c("school", "sector")])
  school_counts <- table(schools$sector)
  pupil_counts <- table(source$sector)
  flow_start("Schools", n = nrow(schools), unit = "schools") |>
    flow_split("Observed sector", names(school_counts), n = as.integer(school_counts)) |>
    flow_apply("Within schools", "Pupils", n = as.integer(pupil_counts), unit = "pupils") |>
    flow_outcome("Measured", "Pupil mathematics score", n = as.integer(pupil_counts), unit = "scores")
})

example_case("H06", "The same children in each observed sex group have their orthodontic distance measured every two years.", {
  source <- get_data("nlme::Orthodont")
  # Use one record per child and age, and verify that each child has every visit.
  visits <- unique(source[c("Subject", "Sex", "age")])
  ages <- sort(unique(visits$age))
  stopifnot(all(table(visits$Subject) == length(ages)))
  counts <- aggregate(Subject ~ Sex + age, visits, length)
  marks <- data.frame(lane = as.character(counts$Sex), start = counts$age, end = counts$age,
                      label = paste(counts$Subject, "children"),
                      detail = "Same children in this group. Orthodontic distance measured on an X-ray.")
  flow_timeline(marks, title = "Orthodontic distance on X-rays of the same children",
                time_label = "Age in years", breaks = ages)
})

example_case("H07", "The study reports 214 children. The available records show visits by age and by the language group recorded at age two.", {
  source <- get_data("WWGbook::autism")
  # Count visits and scores separately. Some visits lack a socialisation score.
  source$scored <- !is.na(source$vsae)
  visits <- unique(source[c("childid", "age", "sicdegp", "scored")])
  ages <- sort(unique(visits$age))
  groups <- factor(visits$sicdegp, levels = 1:3,
                   labels = c("Low language group", "Medium language group", "High language group"))
  counts <- as.data.frame(table(groups, visits$age), stringsAsFactors = FALSE)
  missing <- as.vector(table(groups, visits$age, factor(visits$scored, levels = c(TRUE, FALSE)))[, , 2])
  marks <- data.frame(lane = counts$groups, start = as.numeric(counts$Var2),
                      end = as.numeric(counts$Var2), label = paste(counts$Freq, "children"),
                      detail = paste("Children can appear at several ages.",
                                     ifelse(missing > 0, paste(missing, "missing socialisation scores."),
                                            "Socialisation scores are available for all these visits.")))
  flow_timeline(marks, title = paste("Socialisation follow-up of", length(unique(visits$childid)), "children"),
                time_label = "Age in years", breaks = ages)
})

example_case("I01", "A cross-section of students is classified by both hair and eye colour.", {
  source <- get_data("datasets::HairEyeColor")
  # The table cells are frequencies. Sum over sex before plotting the joint counts.
  counts <- margin.table(source, c(1, 2))
  eye_counts <- apply(counts, 1, function(row) {
    paste(paste0(names(row), " ", row), collapse = "\n")
  })
  flow_start("Students", n = sum(counts), unit = "students") |>
    flow_split("Observed hair colour", rownames(counts), n = as.integer(rowSums(counts))) |>
    flow_apply("Eye colour in each observed hair group", unname(eye_counts))
})

example_case("I02", "Cases and controls were sampled separately, with exposure and age recorded for both groups.", {
  source <- get_data("datasets::esoph")
  # Each row summarises an age-by-exposure group. Add its case and control counts.
  group_counts <- c(sum(source$ncases), sum(source$ncontrols))
  flow_start(c("Cases", "Controls"), stage = "Sampled separately", n = group_counts, unit = "people") |>
    flow_outcome("Recorded", "Alcohol, tobacco and age group")
})

example_case("I06", "Patients were randomly assigned to one of two regimens. Follow-up recorded the time to death or censoring and the final status.", {
  source <- get_data("survival::veteran")
  # Recode the event status before counting events within the two arms.
  status <- factor(source$status, levels = c(1, 0), labels = c("Died", "Censored"))
  counts <- table(source$trt, status)
  flow_start("Patients", n = nrow(source), unit = "patients") |>
    flow_assign("Regimen", c("Standard", "Test"), n = as.integer(rowSums(counts))) |>
    flow_split("Status at end of follow-up", colnames(counts),
               n = lapply(seq_len(nrow(counts)), function(i) as.integer(counts[i, ])),
               details = step_details(how = "Record time to death or censoring"))
})

example_case("J01", "Counties were selected by simple random sampling and their agricultural acreage was recorded.", {
  source <- get_data("SDAResources::agsrs")
  # Count counties using the state and county together.
  counties <- nrow(unique(source[c("state", "county")]))
  flow_start("County sampling frame", unit = "counties") |>
    flow_select("Sample", "Counties", n = counties, method = "simple random sampling") |>
    flow_outcome("Recorded", "County agricultural acreage", n = counties, unit = "county records")
})

example_case("J02", "Schools were sampled separately within each school-type stratum.", {
  population <- get_data("survey::apipop")
  sample <- get_data("survey::apistrat")
  # Use the population for frame counts and the sample for observed counts.
  frame_counts <- table(population$stype)
  selected <- table(sample$stype)
  flow_start("School sampling frame", n = sum(frame_counts), unit = "schools") |>
    flow_split("School type", c("Elementary", "Middle", "High"), n = as.integer(frame_counts[c("E", "M", "H")])) |>
    flow_select("Sample", "Schools", n = as.integer(selected[c("E", "M", "H")]),
                method = "simple random sampling within type") |>
    flow_outcome("Recorded", "School performance")
})

example_case("J04", "Districts were selected first, then schools were sampled within the selected districts.", {
  source <- get_data("survey::apiclus2")
  # The first-stage population size comes from the sample's frame column.
  frame <- unique(source$fpc1)
  districts <- length(unique(source$dnum))
  schools <- nrow(unique(source[c("dnum", "snum")]))
  stopifnot(length(frame) == 1)
  flow_start("District sampling frame", n = frame, unit = "districts") |>
    flow_select("First stage", "Districts sampled", n = districts) |>
    flow_select("Within each sampled district", "Schools sampled", n = schools, unit = "schools") |>
    flow_outcome("Recorded", "School performance", n = schools, unit = "school records")
})
