test_that("a long description preserves branches, exclusions and shared outcomes", {
  d <- flow_start("People", n = 12, unit = "people") |>
    flow_split("Sites", c("North", "South"), n = c(7, 5)) |>
    flow_exclude("Excluded", n = 2, reasons = c("Declined" = 2),
                 from = "North") |>
    flow_apply("Review", "Checked", n = 5, planned = 6,
               kind = "data", details = step_details(tool = "checklist")) |>
    flow_outcome("Outcome", "Completed", join = TRUE)
  d <- flow_loop(d, "Completed", "North", "the audit passes", rounds = 2)

  desc <- flow_long_description(d)
  expect_match(desc, "- Sites\n  - North\n    - 7 people\n    - Split from People at the start.",
               fixed = TRUE)
  expect_match(desc, "    - Reasons for exclusion\n      - Declined (2 people)",
               fixed = TRUE)
  expect_match(desc, "  - Done with checklist.", fixed = TRUE)
  expect_match(desc, "Checked under North", fixed = TRUE)
  expect_match(desc, "planned 6 people", fixed = TRUE)
  expect_match(desc, "    - Done to data (dashed edge).", fixed = TRUE)
  expect_match(desc, "Measured in each of Checked under North in Review and Checked under South in Review",
               fixed = TRUE)
  expect_match(desc, "repeat until the audit passes (2 rounds).", fixed = TRUE)
  expect_identical(ggplot2::get_alt_text(autoplot(d)), as.character(flow_describe(d)))
})

test_that("HTML and Markdown preserve the outline and escape label markup", {
  label <- "1. C&d <em>\u00e9</em> *batch*\n[\"note\"]"
  d <- flow_start(label)
  expect_match(flow_long_description(d), "1. C&d <em>\u00e9</em> *batch* [\"note\"]",
               fixed = TRUE)
  md <- flow_long_description(d, "markdown")
  expect_match(md, "  - 1\\. C\\&d \\<em\\>\u00e9\\</em\\> \\*batch\\* \\[\"note\"\\]",
               fixed = TRUE)
  html <- flow_long_description(d, "html")
  expect_match(html, "<ul>\n  <li>Start\n    <ul>\n      <li>", fixed = TRUE)
  expect_match(html, "C&amp;d &lt;em&gt;\u00e9&lt;/em&gt; *batch* [&quot;note&quot;]",
               fixed = TRUE)
  expect_error(flow_long_description(d, "pdf"), "arg")
})

test_that("a plain partition has a long description without group or time metadata", {
  d <- flow_start("Pages", n = 10) |>
    flow_partition(labels = c("Training", "Test"), n = c(8, 2))

  desc <- flow_long_description(d)
  expect_match(desc, "- Training", fixed = TRUE)
  expect_match(desc, "- Test", fixed = TRUE)
})

test_that("a grid long description includes every split and its blocks", {
  g <- flow_folds(k = 9)
  desc <- flow_long_description(g)
  expect_match(desc, "- split 8\n", fixed = TRUE)
  expect_match(desc, "- Test, fold 9", fixed = TRUE)
  expect_match(flow_long_description(g, "html"), "<li>split 9", fixed = TRUE)
  time <- flow_folds(type = "expanding", n = 6, initial = 3, assess = 2,
                     time_unit = "months")
  expect_match(flow_long_description(time), "Training, months 1 to 3",
               fixed = TRUE)
})

test_that("flow_save adds accessible text to an SVG without changing the plot", {
  skip_if_not_installed("svglite")
  d <- flow_start("Caf\u00e9 & parts < r2", n = 9)
  f <- tempfile(fileext = ".svg")
  expect_identical(flow_save(d, f), f)
  lines <- readLines(f, encoding = "UTF-8")
  root <- grep("^<svg ", lines, value = TRUE)
  id <- sub('.*aria-labelledby="([^"]+)-title".*', "\\1", root)
  expect_match(root, 'role="img"', fixed = TRUE)
  expect_match(root, paste0('aria-describedby="', id, '-desc"'), fixed = TRUE)
  expect_true(any(lines == paste0('<title id="', id, '-title">Study design diagram</title>')))
  expect_match(grep("^<desc ", lines, value = TRUE),
               "Caf\u00e9 &amp; parts &lt; r2 (n = 9).", fixed = TRUE)

  plot <- autoplot(d) + ggplot2::labs(title = 'A & "B"', alt = "A different description.")
  file <- basename(tempfile(fileext = ".out"))
  expect_identical(flow_save(plot, file, path = tempdir(), device = "svg"), file)
  out <- readLines(file.path(tempdir(), file), encoding = "UTF-8")
  expect_match(grep("^<title ", out, value = TRUE), "A &amp; &quot;B&quot;</title>",
               fixed = TRUE)
  expect_match(grep("^<desc ", out, value = TRUE), "A different description.</desc>",
               fixed = TRUE)
  expect_identical(ggplot2::get_alt_text(plot), "A different description.")

  renamed <- tempfile(fileext = ".svg")
  flow_save(d, renamed, device = "pdf")
  expect_identical(readChar(renamed, 4L, useBytes = TRUE), "%PDF")
})
