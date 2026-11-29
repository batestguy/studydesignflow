test_that("a loop leaves the flow, counts, and data rows intact", {
  records <- data.frame(id = 1:6)
  base <- flow_start("Records", data = records) |>
    flow_apply("Label", "Labelled") |>
    flow_apply("Review", "Checked")
  d <- flow_loop(base, "Checked", "Labelled", "all records pass", rounds = 3)

  expect_identical(d[names(base)], base[names(base)])
  expect_identical(flow_nodes(d), flow_nodes(base))
  expect_identical(flow_data(d, "Checked"), records)
  expect_identical(flow_check(d), flow_check(base))
  expect_identical(flow_apply(d, "Finish", "Done")$nodes$n, rep("6", 4L))

  desc <- flow_describe(d)
  expect_match(desc, "Loop from Checked back to Labelled: repeat until all records pass (3 rounds).",
               fixed = TRUE)
  expect_equal(lengths(regmatches(desc, gregexpr("Loop from", desc, fixed = TRUE))), 1L)
  expect_identical(ggplot2::get_alt_text(autoplot(d)), as.character(desc))
})

test_that("loops resolve a single box and travel upstream", {
  d <- flow_start(c("A", "B")) |>
    flow_apply("Review", "Checked")
  expect_error(flow_loop(d, "Checked", "A", "done"), "give its id", ignore.case = TRUE)
  expect_error(flow_loop(d, 3L, 2L, "done"), "earlier box upstream")
  expect_error(flow_loop(d, "A", 3L, "done"), "earlier box upstream")
  expect_error(flow_loop(d, 3L, 3L, "done"), "earlier box upstream")
  expect_error(flow_loop(d, 3L, 1L, " "), "stopping rule")
  expect_error(flow_loop(d, 3L, 1L, "done", 1.5), "non-negative whole number")
  one <- flow_loop(d, 3L, 1L, "done", 0)
  expect_match(flow_describe(one), "0 rounds")
  expect_match(flow_describe(flow_loop(d, 3L, 1L, "!")), "repeat until !", fixed = TRUE)
  expect_error(flow_loop(one, 3L, 1L, "done"), "already a loop")
})

test_that("an attached arrow enters the earlier box without changing main geometry", {
  plain <- flow_start("Records") |>
    flow_apply("Label", "Labelled") |>
    flow_apply("Review", "Checked")
  d <- flow_loop(plain, "Checked", "Labelled", "all labels pass", rounds = 1)
  original <- flow_layout(plain)
  lay <- flow_layout(d)
  for (part in c("boxes", "side", "segments", "brackets", "row_labels")) {
    expect_identical(lay[[part]], original[[part]])
  }
  path <- lay$loops
  expect_true(lay$loop_labels$attached)
  expect_equal(nrow(path), 4L)
  expect_equal(path$x[c(1L, 4L)], lay$boxes$xmax[c(3L, 2L)])
  expect_equal(path$y[c(1L, 4L)], lay$boxes$y[c(3L, 2L)])
  expect_true(path$y[3L] > path$y[2L])
  expect_match(lay$loop_labels$text, "1 round")
})

test_that("a return arm detects straight and collinear connector crossings", {
  port <- data.frame(xmax = 1, y = 0)
  no_boxes <- data.frame(xmin = numeric(), xmax = numeric(),
                         ymin = numeric(), ymax = numeric())
  diagonal <- data.frame(x = 0, y = 1, xend = 4, yend = -1)
  expect_true(clear_loop_arm(port, 1.5, no_boxes, diagonal))
  expect_false(clear_loop_arm(port, 3, no_boxes, diagonal))
  horizontal <- data.frame(x = 2, y = 0, xend = 4, yend = 0)
  expect_false(clear_loop_arm(port, 3, no_boxes, horizontal))
})

test_that("route names stay distinct even if a label resembles a position qualifier", {
  d <- flow_start(c("Same", "Same", "Same (Start) [box 2 from left]"))
  labels <- loop_box_names(d, identity, positions = 1:3)
  expect_equal(anyDuplicated(labels), 0L)
  expect_match(labels[["2"]], "Stage 1, box 2 from left: Same", fixed = TRUE)
})

test_that("blocked and overlapping loop routes have separate named margin arrows", {
  d <- flow_start("Records", kind = "data", details = step_details(who = "Reviewers")) |>
    flow_split("Arm", c("A", "B")) |>
    flow_exclude("Out", from = "B") |>
    flow_apply("Review A", "Checked A", from = "A") |>
    flow_apply("Review B", "Checked B", from = "B") |>
    flow_loop("Checked A", "A", "the quality requirements are met", rounds = 3) |>
    flow_loop("Checked B", "B", "every requested change has been verified")
  for (style in c("elbow", "straight")) {
    lay <- flow_layout(d, connector = style)
    expect_false(lay$loop_labels$attached[1L])
    expect_match(lay$loop_labels$text[1L], "From Checked A\nReturn to A")
    expect_true(lay$loop_labels$xmin[2L] > lay$loop_labels$xmax[1L])
    expect_true(all(lay$loop_labels$xmax < lay$extent[["xmax"]]))
    expect_true(all(lay$loop_labels$ymin > lay$extent[["ymin"]]))
    expect_true(all(lay$loop_labels$ymax < lay$extent[["ymax"]]))
    loop_segments <- do.call(rbind, lapply(split(lay$loops, lay$loops$loop), loop_path_segments))
    lay$segments <- rbind(lay$segments, transform(loop_segments, head = FALSE, kind = "loop"))
    expect_equal(crossings(lay), 0)
    rect <- names(all_boxes(lay))
    expect_equal(boxes_overlap(rbind(all_boxes(lay), lay$loop_labels[rect])), 0)
    lay$side <- rbind(lay$side[rect], lay$loop_labels[rect])
    expect_equal(crossings(lay), 0)
  }
})
