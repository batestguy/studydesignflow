test_that("the step table preserves count provenance and exclusion IDs", {
  records <- data.frame(id = c(1, 2, 2, 3), event = c(FALSE, TRUE, TRUE, FALSE))
  x <- flow_start("Records", data = records, count = "id", unit = "people",
                  events = ~ event) |>
    flow_exclude(reasons = list("Ineligible" = ~ id == 1),
                 details = step_details(who = "Eligibility team")) |>
    flow_apply("Review", "Reviewed", n = 2, planned = 3,
               details = list(step = step_details(tool = "Checklist"),
                              Reviewed = step_details(how = "Two reviewers"))) |>
    flow_apply("Validate", "Validated") |>
    flow_outcome("Follow-up", "Completed", planned = 2) |>
    flow_edit("Validated", n = "about 2") |>
    flow_edit("Completed", n = NA)

  tab <- flow_export(x)
  expect_identical(tab$box_type, c("main", "exclusion", rep("main", 3)))
  expect_identical(tab$id[1:2], c(1L, 1L))
  expect_identical(tab$parent_id[2], 1L)
  expect_identical(tab$source_ids, c(NA, "1", "1", "2", "3"))
  expect_identical(tab$n, c("3", "1", "2", "about 2", NA))
  expect_identical(tab$n_origin, c("computed", "computed", "typed", "typed", "missing"))
  expect_identical(tab$planned[c(3, 5)], c("3", "2"))
  expect_identical(tab$planned_origin[c(3, 5)], rep("typed", 2))
  expect_identical(tab$unit, rep("people", 5))
  expect_identical(tab$reasons[2], "Ineligible (n = 1, computed)")
  expect_identical(tab$step_who[2], "Eligibility team")
  expect_identical(tab$step_tool[3], "Checklist")
  expect_identical(tab$box_how[3], "Two reviewers")
  expect_identical(tab$events_origin[1:3], c("computed", NA, "computed"))

  legacy <- x
  legacy$data$n_origins <- NULL
  expect_identical(flow_export(legacy)$n_origin[3], "unknown")

  revised <- flow_edit(x, "Excluded", excluded = TRUE, n = 1)
  expect_identical(flow_export(revised)$n_origin[1:2], c("computed", "typed"))
})

test_that("linked pairs and zero unmatched records keep computed provenance", {
  left <- data.frame(id = c(1, 2))
  right <- data.frame(id = 2)
  x <- flow_start(c("Left", "Right"), data = list(left, right)) |>
    flow_link(by = "id")
  tab <- flow_export(x)
  expect_identical(tab$n, c("2", "1", "1", "0", "1"))
  expect_identical(tab$n_origin, rep("computed", 5))
  expect_identical(tab$source_edge_types[5], "link,link")
})

test_that("CSV and methods files keep planned counts, text, and relationships", {
  x <- flow_start(c("North", "South"), n = c("about 10", NA),
                  planned = c(NA, "12+"), unit = "records") |>
    flow_pool("Combined", "Combined records", n = "approx. 20",
              note = "Includes \"rural\", records", planned = 22)

  tab <- flow_export(x)
  expect_identical(tab$source_ids[3], "1,2")
  expect_identical(tab$source_edge_types[3], "pool,pool")
  csv <- tempfile(fileext = ".csv")
  expect_false(withVisible(flow_export(x, file = csv))$visible)
  saved <- utils::read.csv(csv, colClasses = "character", fileEncoding = "UTF-8")
  expect_identical(saved$n, tab$n)
  expect_identical(saved$note, tab$note)

  methods <- flow_export(x, "methods")
  expect_identical(class(methods), "character")
  expect_match(methods, "about 10 records (typed)", fixed = TRUE)
  expect_match(methods, "The actual count was missing.", fixed = TRUE)
  expect_match(methods, "The typed target was 12+ records.", fixed = TRUE)
  expect_match(methods, "combined", fixed = TRUE)
  expect_match(methods, "North", fixed = TRUE)
  expect_match(methods, "South", fixed = TRUE)
  txt <- tempfile(fileext = ".txt")
  expect_identical(flow_export(x, "methods", file = txt), methods)
  expect_identical(paste(readLines(txt, encoding = "UTF-8"), collapse = "\n"), methods)
})

test_that("Croissant uses recorded collection details and the verified RAI key", {
  x <- flow_start("Residents", data = data.frame(example_raw_value = "secret"),
                  details = step_details(who = "enumerators", when = "rainy season")) |>
    flow_apply("Interview", "Survey", details = step_details(tool = "tablet")) |>
    flow_apply("Analysis", "Fit", details = step_details(tool = "R"))

  rai <- flow_export(x, "croissant")
  expect_named(rai, "rai:dataCollection")
  expect_match(rai[[1]], "enumerators", fixed = TRUE)
  expect_match(rai[[1]], "rainy season", fixed = TRUE)
  expect_no_match(rai[[1]], "tablet|example_raw_value|secret|Analysis")
  expect_no_match(flow_export(x, "methods"), "example_raw_value|secret")

  rai <- flow_export(x, "croissant", collection_stages = "Interview")
  expect_match(rai[[1]], "tablet", fixed = TRUE)
  expect_no_match(rai[[1]], "enumerators|Analysis")
  expect_length(flow_export(flow_start("People"), "croissant"), 0)
  expect_error(flow_export(x, "croissant", collection_stages = "Unknown"),
               "existing stage names")
  expect_error(flow_export(x, "croissant", file = "metadata.json"), "CSV and methods")
})
