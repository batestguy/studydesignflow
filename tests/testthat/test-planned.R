test_that("targets sit alongside actual counts without changing their source", {
  people <- data.frame(arm = c("A", "A", "B"), event = c(TRUE, FALSE, TRUE))
  start <- flow_start("Enrolled", data = people, events = ~ event)
  actual <- flow_assign(start, "Allocation", by = "arm",
                        labels = c("A", "B", "C"))
  d <- flow_edit(start, "Enrolled", planned = 4) |>
    flow_assign("Allocation", by = "arm", labels = c("A", "B", "C"),
                planned = c(2, 2, 1))

  expect_identical(flow_nodes(d)$planned, c("4", "2", "2", "1"))
  expect_identical(flow_nodes(d)$n, c("3", "2", "1", "0"))
  expect_identical(flow_nodes(d)$n_edited, rep(FALSE, 4))
  expect_identical(flow_data(d, "B"), flow_data(actual, "B"))
  expect_identical(flow_check(d), flow_check(actual))
  expect_equal(flow_layout(d)$boxes$text[1], "Enrolled\n(planned 4; n = 3; events = 2)")
  expect_match(flow_layout(d)$boxes$text[4], "(planned 1; n = 0", fixed = TRUE)
  expect_match(flow_describe(d), "Enrolled (planned 4; n = 3; events = 2)",
               fixed = TRUE)
  expect_match(flow_describe(d), "Actual counts were computed from the data frame",
               fixed = TRUE)
  expect_identical(ggplot2::get_alt_text(autoplot(d)),
                   as.character(flow_describe(d)))
})

test_that("plans work alone and in exclusion headings, with units and formats", {
  start <- flow_start("Screened", planned = 100, unit = "people")
  d <- flow_exclude(start, "Ineligible", n = 4, reasons = c("Age" = 4),
                    planned = 5)
  lay <- flow_layout(d)
  expect_equal(lay$boxes$text, "Screened\n(planned 100 people)")
  expect_equal(lay$side$text, "Ineligible (planned 5; 4 people)\n- Age (4 people)")
  expect_match(flow_describe(d), "Ineligible (planned 5 people; 4 people)",
               fixed = TRUE)
  special <- flow_layout(d, side_format = "{label}: {n} {unit}")
  expect_equal(special$side$text,
               "Ineligible: 4 people\n(planned 5 people)\n- Age (4 people)")
  d <- flow_edit(d, 1, planned = NA, excluded = TRUE)
  expect_identical(d$planned, start$planned)
  expect_null(d$side_planned)
  expect_identical(flow_edit(start, 1, planned = NA), flow_start("Screened", unit = "people"))

  events <- flow_start("Screened", n = 9, events = 3, planned = 10)
  custom <- flow_layout(events, count_format = "{label}: {events}/{n}")
  expect_equal(custom$boxes$text, "Screened: 3/9\n(planned 10)")
})

test_that("split and summary targets describe the boxes actually drawn", {
  d <- flow_start(c("Site A", "Site B"), n = 20) |>
    flow_split("Allocation", list(c("A", "B"), "C"),
               planned = list(c(10, NA), 15))
  expect_identical(flow_nodes(d)$planned, c(NA, NA, "10", NA, "15"))
  counts <- data.frame(site = c("North", "North", "South"))
  summary <- flow_start("Sites", data = counts) |>
    flow_cluster("Sample", by = "site", planned = 4)
  expect_equal(tail(flow_layout(summary)$boxes$text, 1),
               "2 clusters selected\n(planned 4; n = 3)")
  expect_error(flow_split(d, "Wrong length", c("Left", "Right"),
                          planned = 1:5), "`planned` has 5")
})

test_that("branch plans are never collapsed into an aggregate outcome plan", {
  people <- data.frame(arm = c("A", "B"))
  d <- flow_start("Enrolled", data = people) |>
    flow_split("Allocation", by = "arm")
  arms <- flow_outcome(d, "Outcome", "Measured", planned = c(2, 2))
  expect_identical(flow_nodes(arms)$planned[arms$leaves], c("2", "2"))
  expect_identical(arms$nodes$n[arms$leaves], c("1", "1"))
  shared <- flow_outcome(d, "Outcome", "Measured", planned = 4, join = TRUE)
  expect_equal(tail(flow_layout(shared)$boxes$text, 1),
               "Measured\n(planned 4; n = 2)")
  expect_error(flow_outcome(d, "Outcome", "Measured", planned = c(2, 3),
                            join = TRUE), "one planned count")
})
