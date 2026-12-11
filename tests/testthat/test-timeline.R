test_that("timelines preserve interval, gap, and event coordinates", {
  d <- data.frame(lane = "Sensor", label = c("Recording", "Outage", "Resumed"),
                  start = c(-5, 2, 5), end = c(2, 5, 5),
                  kind = c("interval", "gap", "event"))
  p <- autoplot(flow_timeline(d, breaks = c(-5, 0, 2, 5)))
  layers <- ggplot2::ggplot_build(p)$data
  expect_equal(layers[[1]]$xmin, -5)
  expect_equal(layers[[1]]$xmax, 2)
  expect_equal(layers[[2]]$xmin, 2)
  expect_equal(layers[[2]]$xmax, 5)
  expect_equal(layers[[3]]$x, 5)
  expect_equal(layers[[4]]$label, d$label)
  expect_equal(p$scales$get_scales("x")$breaks, c(-5, 0, 2, 5))
})

test_that("calendar and clock times preserve their original spacing", {
  first_day <- as.Date("2025-03-01")
  d <- data.frame(lane = "Visits", label = c("Visit", "Follow-up"),
                  start = first_day + c(0, 9), end = first_day + c(0, 12))
  layers <- ggplot2::ggplot_build(autoplot(flow_timeline(d)))$data
  expect_equal(layers[[1]]$xmin - layers[[3]]$x, 9)
  expect_equal(layers[[1]]$xmax - layers[[1]]$xmin, 3)

  clock <- as.POSIXct("2025-03-01 01:00:00", tz = "America/New_York")
  d$start <- clock + c(0, 90)
  d$end <- clock + c(0, 180)
  x <- flow_timeline(d)
  layers <- ggplot2::ggplot_build(autoplot(x))$data
  expect_equal(layers[[1]]$xmin - layers[[3]]$x, 90)
  expect_match(flow_long_description(x), "2025-03-01 06:00:00 UTC", fixed = TRUE)
})

test_that("abutting phases share a row and overlaps use a subrow", {
  d <- data.frame(lane = "Sequence", label = c("A", "B", "C"),
                  start = c(0, 5, 6), end = c(5, 10, 8))
  layers <- ggplot2::ggplot_build(autoplot(flow_timeline(d)))$data
  expect_equal(layers[[4]]$y[1], layers[[4]]$y[2])
  expect_false(layers[[4]]$y[2] == layers[[4]]$y[3])
})

test_that("timeline text and SVG carry accessible labels", {
  d <- data.frame(lane = "Sensors", label = "Power < 5 V", start = 1, end = 4,
                  kind = "gap", detail = "Restart at hour 4")
  x <- flow_timeline(d, title = "Recording", time_label = "Hours since start")
  expect_match(flow_describe(x), "Hours since start", fixed = TRUE)
  expect_match(flow_long_description(x, "html"), "Power &lt; 5 V (gap) from 1 to 4",
               fixed = TRUE)
  expect_match(flow_long_description(x), "Restart at hour 4", fixed = TRUE)
  # capabilities("cairo") can be TRUE while grDevices::svg() still cannot
  # open (on macOS without XQuartz), so try the device itself.
  skip_if_not(svg_device_works(), "the SVG device cannot open on this machine")
  output <- tempfile(fileext = ".svg")
  flow_save(x, output, device = grDevices::svg)
  header <- readLines(output, n = 4L)
  expect_match(header[3L], "Recording", fixed = TRUE)
  expect_match(header[4L], "Hours since start", fixed = TRUE)
})

test_that("timeline input rejects incompatible and invalid times", {
  d <- data.frame(lane = "A", label = "Visit", start = 1, end = 1)
  expect_error(flow_timeline(transform(d, end = as.Date("2025-01-01"))), "same type")
  expect_error(flow_timeline(transform(d, end = 0)), "on or after")
  expect_error(flow_timeline(transform(d, kind = "gap")), "positive-length gap")
  expect_error(flow_timeline(d, breaks = Inf), "finite")
  expect_error(flow_timeline(transform(d, label = " ")), "nonempty")
})
