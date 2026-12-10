# Published inputs and expected diagrams for the two secondary comparisons.
# Each input row represents a workflow step or published aggregate.

secondary_case_inputs <- function() {
  list(
    survey = data.frame(
      id = c("frame", "areas", "households", "interviews"),
      parent = c("", "frame", "areas", "households"),
      label = c("Census sampling frame", "Census areas in the survey",
                "Households within sampled areas", "Adults interviewed at home"),
      n = c(662855L, 3848L, 97250L, 186405L),
      unit = c("enumeration areas", "enumeration areas", "households", "people"),
      source = c("Methods: Sampling", rep("Results: Survey response rates", 3L))
    ),
    model = data.frame(
      id = c("historical", "later", "tuned", "eligibility", "cohort", "analysis", "comparison"),
      parent = c("", "", "historical", "later", "eligibility", "cohort", "tuned|analysis"),
      label = c("Historical adult inpatient data\nat each site",
                "Later adult encounters\nafter model implementation", "Locally tuned version 2",
                "Adult emergency or inpatient encounters\nwith scores from both models",
                "Encounters described in Table 1", "Eligible encounters and scores",
                "Compare version 2 and the original model"),
      n = c(NA_integer_, NA_integer_, NA_integer_, NA_integer_, 227091L, NA_integer_, NA_integer_),
      unit = c("encounters", "encounters", "models", "encounters", "encounters",
               "encounters and scores", "comparisons"),
      source = c(rep("Methods", 4L), "Abstract and Table 1", rep("Methods", 2L))
    ),
    model_sites = data.frame(
      site = c("University of Michigan", "Oregon Health & Science University",
               "Emory Healthcare", "MetroHealth"),
      short_name = c("Michigan", "OHSU", "Emory", "MetroHealth"),
      encounters = c(32642L, 36211L, 54420L, 103818L),
      sepsis = c(1345L, 2326L, 1880L, 1850L),
      no_sepsis = c(31297L, 33885L, 52540L, 101968L)
    )
  )
}

check_secondary_flow <- function(flow, expected) {
  nodes <- studydesignflow::flow_nodes(flow)
  matched <- match(expected$label, nodes$label)
  stopifnot(nrow(nodes) == nrow(expected), !anyNA(matched),
            !anyDuplicated(matched),
            identical(as.integer(gsub(",", "", nodes$n[matched], fixed = TRUE)), expected$n),
            identical(nodes$unit[matched], expected$unit),
            !any(studydesignflow::flow_check(flow)$level == "problem"))

  # Match the rendered diagram's parent nodes to the published design key.
  ids <- stats::setNames(expected$id, nodes$id[matched])
  edges <- flow$edges
  actual <- paste(ids[as.character(edges$from)], ids[as.character(edges$to)], sep = " -> ")
  parents <- strsplit(expected$parent, "|", fixed = TRUE)
  wanted <- unlist(Map(function(parent, id) {
    if (length(parent)) paste(parent, id, sep = " -> ") else character()
  }, parents, expected$id), use.names = FALSE)
  stopifnot(identical(sort(actual), sort(wanted)))
}

secondary_studydesignflow <- function(inputs) {
  survey <- inputs$survey
  model <- inputs$model
  sites <- inputs$model_sites
  stopifnot(identical(sites$sepsis + sites$no_sepsis, sites$encounters),
            sum(sites$encounters) == model$n[5L], sum(sites$sepsis) == 7401L,
            sum(sites$no_sepsis) == 219690L)
  compose_count <- function(n) format(n, big.mark = ",", trim = TRUE, scientific = FALSE)

  # Aliyu et al. (2021), DOI 10.5334/aogh.3226, Methods and Results.
  # Use the realised household count. Methods describes the target of 25 per
  # area and an increase to 28 per area to allow for anticipated non-response.
  survey_flow <- studydesignflow::flow_start(survey$label[1L], survey$n[1L],
                                             unit = survey$unit[1L], note = "2006 census") |>
    studydesignflow::flow_select("Stage 1", survey$label[2L], survey$n[2L],
                                unit = survey$unit[2L],
                                method = "Probability proportional to size") |>
    studydesignflow::flow_apply("Stage 2", survey$label[3L], survey$n[3L],
                               unit = survey$unit[3L], kind = "physical",
                               note = "Selection from updated household lists") |>
    studydesignflow::flow_outcome("Adult interview", survey$label[4L], survey$n[4L],
                                 unit = survey$unit[4L], kind = "physical",
                                 note = "Residents and overnight visitors aged 15 to 64\nJuly to December 2018")

  # Wong et al. (2026), DOI 10.1001/jamanetworkopen.2026.0181, Abstract, Methods and Table 1.
  # Results prose gives 221,695 without sepsis. The Abstract and Table 1 agree on 219,690.
  # The authors report site-level first-hour exclusion percentages in Table 2.
  # The historical, initial prospective and overall model-analysis counts remain unspecified.
  model_flow <- studydesignflow::flow_start(
    model$label[1:2], unit = model$unit[1:2], kind = "data",
    note = c("Epic developed the version 2 base model", "Four US health systems")
  ) |>
    studydesignflow::flow_apply("Site-specific model tuning", model$label[3L],
                               from = model$label[1L], unit = model$unit[3L], kind = "data") |>
    studydesignflow::flow_select("Prospective eligibility", model$label[4L],
                                from = model$label[2L], unit = model$unit[4L], kind = "data",
                                note = "Exclude if sepsis, discharge or death preceded the first score") |>
    studydesignflow::flow_apply(
      "Reported prospective cohort", model$label[5L], model$n[5L],
      from = model$label[4L], unit = model$unit[5L],
      events = sum(sites$sepsis), kind = "data",
      note = paste0("Events are Sepsis-3 cases. ", compose_count(sum(sites$no_sepsis)), " without sepsis."),
      details = studydesignflow::step_details(
        when = "31 August 2023 to 11 March 2025 across sites",
        where = paste0(sites$site, " (", compose_count(sites$encounters), ")", collapse = ", ")
      )
    ) |>
    studydesignflow::flow_apply(
      "Model analysis rules", model$label[6L], from = model$label[5L], unit = model$unit[6L],
      kind = "data", note = paste("Omit first-hour sepsis without a complete blood count.",
                                  "Omit first-hour version 2 scores without a blood count.",
                                  "Omit scores recorded after sepsis onset.", sep = "\n")
    ) |>
    studydesignflow::flow_outcome(
      "Prospective evaluation", model$label[7L], from = model$label[c(3L, 6L)],
      join = TRUE, unit = model$unit[7L], kind = "data",
      note = "Evaluate both versions on later encounters at each site"
    )

  check_secondary_flow(survey_flow, survey)
  check_secondary_flow(model_flow, model)
  nodes <- studydesignflow::flow_nodes(model_flow)
  stopifnot(identical(nodes$events[nodes$label == model$label[5L]], compose_count(7401L)))
  list(survey = survey_flow, model = model_flow)
}

# The comparison diagrams for selecta keep the quantities within one counting unit.
# The survey complement is arithmetic relative to the published frame and realised sample.
# The model panel describes Table 1 before analysis restrictions.
secondary_selecta <- function(inputs, output) {
  survey <- inputs$survey
  sites <- inputs$model_sites
  area_counts <- c(survey$n[2L], survey$n[1L] - survey$n[2L])
  survey_flow <- selecta::enroll(n = survey$n[1L], label = "2006 census enumeration areas") |>
    selecta::endpoint("Frame by survey inclusion (PPS sampling)",
                      groups = c("Census areas in survey", "Other frame areas (derived)"),
                      n = area_counts)
  breakdown <- Map(function(sepsis, no_sepsis) {
    c("Met Sepsis-3" = sepsis, "Did not meet Sepsis-3" = no_sepsis)
  }, sites$sepsis, sites$no_sepsis)
  model_flow <- selecta::enroll(n = inputs$model$n[5L], label = "Table 1 encounters") |>
    selecta::stratify(labels = sites$short_name,
                      n = sites$encounters, label = "Health system") |>
    selecta::endpoint("Encounter composition", breakdown = breakdown)

  survey_nodes <- summary(survey_flow)
  model_nodes <- summary(model_flow)
  model_dot <- selecta::flowchart(model_flow, engine = "dot")
  printed_counts <- paste0("n = ", format(unlist(breakdown), big.mark = ",", trim = TRUE), ")")
  stopifnot(identical(survey_nodes$n[survey_nodes$role == "endpoint"], area_counts),
            all(model_nodes$n[model_nodes$role == "endpoint"] == sites$encounters),
            all(vapply(printed_counts, grepl, logical(1), x = model_dot, fixed = TRUE)))

  figures <- file.path(output, c("survey-selecta-areas.png", "model-selecta-cohort.png"))
  selecta::flowsave(survey_flow, figures[1L], dpi = 140, quiet = TRUE)
  selecta::flowsave(model_flow, figures[2L], dpi = 140, quiet = TRUE)
  figures
}

# Track the published site aggregates. `status()` sums their encounter columns,
# so dtrackr's row count identifies the four sites and is never used as an encounter count.
secondary_dtrackr <- function(sites, output) {
  summaries <- c("{n} encounters", "{events} with sepsis", "{others} without sepsis")
  tracked <- sites |>
    dtrackr::track(.messages = "Table 1 aggregates for {.total} sites") |>
    dtrackr::status(n = sum(encounters), events = sum(sepsis), others = sum(no_sepsis),
                    .messages = summaries) |>
    dplyr::group_by(short_name, .messages = "{.strata}") |>
    dtrackr::status(n = sum(encounters), events = sum(sepsis), others = sum(no_sepsis),
                    .messages = summaries)

  dot <- dtrackr::p_get_as_dot(tracked)
  expected <- c(paste(c(sum(sites$encounters), sites$encounters), "encounters"),
                paste(c(sum(sites$sepsis), sites$sepsis), "with sepsis"),
                paste(c(sum(sites$no_sepsis), sites$no_sepsis), "without sepsis"))
  stopifnot(all(vapply(expected, grepl, logical(1), x = dot, fixed = TRUE)))
  figure <- file.path(output, "model-dtrackr-cohort.png")
  dtrackr::flowchart(tracked, filename = figure, fontname = "Arial")
  figure
}

draw_secondary_cases <- function(output) {
  dir.create(output, recursive = TRUE, showWarnings = FALSE)
  inputs <- secondary_case_inputs()
  flows <- secondary_studydesignflow(inputs)
  figures <- file.path(output, paste0(names(flows), "-studydesignflow.png"))
  descriptions <- file.path(output, paste0(names(flows), "-description.txt"))
  for (i in seq_along(flows)) {
    studydesignflow::flow_save(ggplot2::autoplot(flows[[i]]), figures[i], dpi = 140)
    writeLines(studydesignflow::flow_long_description(flows[[i]], "text"), descriptions[i])
  }
  input_files <- file.path(output, paste0(names(inputs), "-inputs.csv"))
  for (i in seq_along(inputs)) {
    utils::write.csv(inputs[[i]], input_files[i], row.names = FALSE, na = "")
  }
  comparisons <- c(secondary_selecta(inputs, output), secondary_dtrackr(inputs$model_sites, output))
  stopifnot(all(file.info(c(figures, descriptions, input_files, comparisons))$size > 0))
  invisible(flows)
}
