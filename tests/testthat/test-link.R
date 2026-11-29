test_that("one-to-many links keep pairs and unmatched rows on each side", {
  left <- data.frame(id = c("B", "A", "C", NA))
  right <- data.frame(key = c("B", "D", "B", NA, "A"))
  linked <- link_rows(left, right, "id", "key")

  expect_identical(linked$pairs, data.frame(left = c(1L, 1L, 2L),
                                           right = c(1L, 3L, 5L)))
  expect_identical(linked$left_unmatched, c(3L, 4L))
  expect_identical(linked$right_unmatched, c(2L, 4L))

  reversed <- link_rows(right, left, "key", "id")
  expect_identical(reversed$pairs, data.frame(left = c(1L, 3L, 5L),
                                             right = c(1L, 1L, 2L)))
})

test_that("composite keys compare individual columns and skip incomplete rows", {
  left <- data.frame(a = c("p\rq", "p", "p"), b = c("r", "q\rr", NA))
  right <- data.frame(x = c("p", "p\rq", "p"), y = c("q\rr", "r", NA))
  linked <- link_rows(left, right, c("a", "b"), c("x", "y"))

  expect_identical(linked$pairs, data.frame(left = 1:2, right = 2:1))
  expect_identical(linked$left_unmatched, 3L)
  expect_identical(linked$right_unmatched, 3L)
})

test_that("empty inputs, no matches, and ambiguous keys are distinct cases", {
  left <- data.frame(id = c(1L, 1L))
  right <- data.frame(id = c(2L, 2L))
  empty <- data.frame(left = integer(), right = integer())

  expect_identical(link_rows(left, right, "id")$pairs, empty)
  linked <- link_rows(left[integer(), , drop = FALSE], right, "id")
  expect_identical(linked$pairs, empty)
  expect_identical(linked$left_unmatched, integer())
  expect_identical(linked$right_unmatched, 1:2)
  expect_error(link_rows(left, left, "id"), "many-to-many")
  expect_error(link_rows(left, right, "missing"), "left data frame")
})

test_that("linkage compares compatible keys consistently in both directions", {
  numeric <- data.frame(id = c(1, 1 + .Machine$double.eps))
  text <- data.frame(id = "1")
  expect_error(link_rows(numeric, text, "id"), "compatible types")
  expect_error(link_rows(text, numeric, "id"), "compatible types")

  ints <- data.frame(id = 1L)
  expect_identical(link_rows(ints, numeric, "id")$pairs,
                   data.frame(left = 1L, right = 1L))
  labels <- data.frame(id = factor("1", levels = c("2", "1")))
  expect_identical(link_rows(labels, text, "id")$pairs,
                   data.frame(left = 1L, right = 1L))

  missing_label <- data.frame(id = factor(c(NA, "1"), exclude = NULL))
  linked <- link_rows(missing_label, missing_label, "id")
  expect_identical(linked$pairs, data.frame(left = 2L, right = 2L))
  expect_identical(linked$left_unmatched, 1L)
  expect_identical(linked$right_unmatched, 1L)

  bytes <- "\xff"
  Encoding(bytes) <- "bytes"
  expect_error(link_rows(data.frame(id = bytes), text, "id"), "byte encoding")
})

test_that("time keys use their stored values and keep missing records unlinked", {
  left <- data.frame(id = as.Date(c(1, 1.5, NA), origin = "1970-01-01"))
  right <- data.frame(id = as.Date(c(1.5, NA), origin = "1970-01-01"))
  linked <- link_rows(left, right, "id")

  expect_identical(linked$pairs, data.frame(left = 2L, right = 1L))
  expect_identical(linked$left_unmatched, c(1L, 3L))
  expect_identical(linked$right_unmatched, 2L)
  expect_error(link_rows(data.frame(id = 1i), right, "id"), "key columns")
})

test_that("typed linkage draws both unmatched boxes and checks source totals", {
  d <- flow_start(c("Registry", "Visits"), n = c(3, 4)) |>
    flow_link(n = 3, matched = c(2, 3), unmatched = c(1, 1),
              method = "verified identifiers", errors = "1 false match in an audit")
  expect_identical(d$edges$kind, rep("link", 2))
  expect_identical(d$side$n, c("1", "1"))
  expect_match(flow_describe(d), "linked using verified identifiers")
  expect_match(flow_describe(d), "1 false match in an audit")
  expect_match(flow_describe(d), "Unmatched from Registry")
  expect_equal(nrow(flow_check(d)), 0)

  bad <- flow_start(c("Registry", "Visits"), n = c(3, 4)) |>
    flow_link(n = 2, matched = c(1, 3), unmatched = c(1, 1))
  expect_true(any(grepl("remain after exclusions", flow_check(bad)$message)))
  expect_true(any(grepl("incompatible", flow_check(bad)$message)))

  partial <- flow_start(c("Registry", "Visits"), n = c(3, 4)) |>
    flow_link(n = 2, matched = c("3", NA), unmatched = c("0", NA))
  expect_match(flow_check(partial)$message, "incompatible with 3 matched records")
})

test_that("key linkage keeps original pair and unmatched row provenance", {
  registry <- data.frame(id = c("A", "B", "C"), skip = c(TRUE, FALSE, FALSE))
  visits <- data.frame(person = c("A", "B", "B", "D"), skip = FALSE)
  d <- flow_start(c("Registry", "Visits"), data = list(registry, visits)) |>
    flow_exclude("Removed", from = "Registry", where = ~ skip) |>
    flow_link(from = c("Visits", "Registry"), by = "person", right_by = "id")
  expect_identical(flow_data(d, "Linked records", pairs = TRUE),
                   structure(data.frame(left = 2:3, right = c(2L, 2L)),
                             sources = c("visits", "registry")))
  expect_identical(flow_data(d, "Linked records")$registry$id, "B")
  expect_identical(flow_data(d, "Linked records")$visits$person, c("B", "B"))
  expect_identical(flow_data(d, "Unmatched from Visits", excluded = TRUE)$visits$person,
                   c("A", "D"))
  expect_identical(flow_data(d, "Unmatched from Registry", excluded = TRUE)$registry$id,
                   "C")
  expect_identical(d$nodes$n[d$nodes$id == d$leaves], "2")
  expect_equal(nrow(flow_check(d)), 0)
  expect_false("Linked records" %in% typed_counts(d)$label)
  expect_match(flow_check(flow_edit(d, box = "Linked records", n = 4))$message,
               "exact keys yield 2")
  next_step <- flow_apply(d, "Review", "Reviewed")
  expect_true(is.na(tail(next_step$nodes$n, 1)))
  expect_error(flow_split(d, "Review", by = "id"), "needs a joined data frame")

  layout <- flow_layout(d)
  expect_equal(sum(layout$segments$kind == "link" & layout$segments$head), 1)
  expect_equal(nrow(layout$side), 3)
  expect_equal(boxes_overlap(all_boxes(layout)), 0)
  expect_equal(crossings(layout), 0)
})

test_that("key linkage handles empty inputs and refuses mixed sources", {
  a <- data.frame(id = integer())
  b <- data.frame(id = 1L)
  d <- flow_start(c("A", "B"), data = list(a, b)) |> flow_link(by = "id")
  expect_identical(d$side$n, c("0", "1"))
  expect_equal(nrow(flow_data(d, "Linked records", pairs = TRUE)), 0)
  expect_equal(nrow(flow_data(d, "Linked records")$a), 0)
  expect_error(flow_link(d, by = "id"), "two distinct current end boxes")
  expect_error(flow_start(c("A", "B"), data = list(a, b), count = "id") |>
                 flow_link(by = "id"), "count records")
  expect_error(flow_start(c("A", "B"), data = list(a, b), count = "id") |>
                 flow_link(n = 0, matched = c(0, 0), unmatched = c(0, 1)),
               "count records")

  repeated <- flow_start(c("A", "A"), n = c(1, 2)) |>
    flow_link(n = 1, matched = c(1, 1), unmatched = c(0, 1))
  expect_identical(repeated$side$label, c("Unmatched from A (box 1)",
                                         "Unmatched from A (box 2)"))
})
