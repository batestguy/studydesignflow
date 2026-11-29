test_that("one source can feed multiple pools without losing either output", {
  a <- data.frame(id = 1L)
  b <- data.frame(id = 2:3)
  c <- data.frame(id = 4L)
  d <- flow_start(c("A", "B", "C"), data = list(a, b, c)) |>
    flow_pool("Analysis", c("A with B", "B with C", "A with C"),
              groups = list(c("A", "B"), c("B", "C"), c("A", "C")))

  expect_identical(d$leaves, c(4L, 6L, 5L))
  expect_identical(d$nodes$n[4:6], c("3", "3", "2"))
  expect_identical(flow_data(d, "A with B")$b$id, 2:3)
  expect_identical(flow_data(d, "B with C")$b$id, 2:3)
  expect_identical(flow_data(d, "A with C")$b$id, integer())
  expect_equal(nrow(flow_check(d)), 0L)
  expect_match(flow_describe(d), "B contributes to each of A with B and B with C")

  reunited <- flow_pool(d, "Reunited", "All records")
  expect_identical(tail(reunited$nodes$n, 1L), "4")
  expect_identical(flow_data(reunited, "All records")$b$id, 2:3)
})

test_that("typed counts allow overlap when two shared pools are combined", {
  d <- flow_start(c("A", "B", "C"), n = 10) |>
    flow_pool("Analysis", c("First", "Second"), n = 20,
              groups = list(c("A", "B"), c("B", "C")))
  expect_equal(nrow(flow_check(flow_pool(d, "Together", "All", n = 30))), 0L)
  expect_match(flow_check(flow_pool(d, "Together", "All", n = 19))$message,
               "less than the largest source count of 20")
  expect_match(flow_check(flow_pool(d, "Together", "All", n = 35))$message,
               "upper bound of 30 distinct units")

  d <- flow_start(c("A", "B"), n = 10) |>
    flow_pool("Analysis", c("First", "Second"), n = 20,
              groups = list(c("A", "B"), c("A", "B")))
  expect_match(flow_check(flow_pool(d, "Together", "All", n = 40))$message,
               "upper bound of 20 distinct units")

  d <- flow_start(c("A", "B", "C", "D"), n = 10) |>
    flow_pool("Analysis", c("First", "Second"), n = 20,
              groups = list(c("A", "B"), c("B", "C"))) |>
    flow_copy("Copy", c("D1", "D2"), from = "D")
  expect_match(flow_check(flow_pool(d, "Together", "All", n = 41))$message,
               "upper bound of 40 distinct units")
})

test_that("shared records can meet again after several stages", {
  d <- flow_start(c("A", "B", "C"), n = 10) |>
    flow_pool("Analysis", c("First", "Second"), n = 20,
              groups = list(c("A", "B"), c("B", "C"))) |>
    flow_split("Stratum", c("X", "Y"), n = 10) |>
    flow_pool("By stratum", c("Pooled X", "Pooled Y"), n = 17,
              groups = list(c(6L, 8L), c(7L, 9L))) |>
    flow_pool("Together", "All", n = 30)
  expect_equal(nrow(flow_check(d)), 0L)
})

test_that("a separate pool keeps its lines beside shared pools", {
  d <- flow_start(LETTERS[1:5], n = 20) |>
    flow_apply("Visit", "B revisited", from = "B", n = 20) |>
    flow_exclude("Excluded", from = "B revisited", n = 5) |>
    flow_pool("Analysis", c("First", "Second", "Separate"),
              groups = list(c("A", "B revisited"), c("B revisited", "C"), c("D", "E")))
  for (connector in c("elbow", "straight")) {
    lay <- flow_layout(d, connector = connector)
    expect_equal(crossings(lay), 0)
    expect_equal(boxes_overlap(all_boxes(lay)), 0)
    expect_equal(sum(lay$segments$kind == "pool" & lay$segments$head), 1L)
    expect_true(is.na(lay$boxes$note[lay$boxes$label == "Separate"]))
    expect_identical(lay$boxes$note[lay$boxes$label == "B revisited"],
                     "Feeds [P1] and [P2]")
  }
})

test_that("shared pools leave space for boxes and long connectors", {
  memberships <- list(
    list(c(1L, 2L), c(2L, 3L)),
    list(c(1L, 3L), c(2L, 4L), c(1L, 4L)),
    list(c(1L, 3L), c(1L, 3L)),
    list(c(1L, 2L, 4L), c(2L, 3L), c(1L, 3L, 4L))
  )
  for (groups in memberships) {
    for (exclude in c(FALSE, TRUE)) {
      d <- flow_start(c("A", "Long source B", "C", "Another source D"), n = 20)
      if (exclude) d <- flow_exclude(d, "Excluded", n = 5, from = 2L)
      d <- flow_pool(d, "Shared analysis", paste("Pool", seq_along(groups)),
                     groups = groups)
      outputs <- tail(d$nodes$id, length(groups))
      expect_setequal(intersect(d$leaves, outputs), outputs)
      d <- flow_apply(d, "Review", "Results")
      for (connector in c("elbow", "straight")) {
        lay <- flow_layout(d, connector = connector)
        expect_equal(crossings(lay), 0)
        expect_equal(boxes_overlap(all_boxes(lay)), 0)
        expect_false(any(lay$segments$kind == "pool"))
        refs <- paste0("[P", seq_along(groups), "]")
        notes <- stats::setNames(lay$boxes$note, lay$boxes$id)
        expect_identical(unname(notes[as.character(outputs)]), paste("Pool", refs))
        for (source in unique(unlist(groups))) {
          expected <- vapply(groups, function(g) source %in% g, logical(1))
          present <- vapply(refs, function(ref) grepl(ref, notes[[as.character(source)]],
                                                     fixed = TRUE), logical(1),
                            USE.NAMES = FALSE)
          expect_identical(present, expected)
        }
      }
    }
  }
})
