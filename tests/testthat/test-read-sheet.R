test_that("trial and review sheets produce the expected flows", {
  example <- function(name) {
    flow_read_sheet(system.file("examples", name, package = "studydesignflow"))
  }
  trial <- flow_start("Assessed for eligibility", 120, stage = "Recruitment",
                      unit = "participants") |>
    flow_exclude("Ineligible", 20, note = "Did not meet eligibility criteria") |>
    flow_assign("Allocation", c("Treatment", "Control"), c(50, 50),
                method = "random allocation", kind = "physical") |>
    flow_exclude("Lost to follow-up", 3, from = "Treatment") |>
    flow_exclude("Lost to follow-up", 5, from = "Control") |>
    flow_outcome("Analysis", "Analysed", c(47, 45), kind = "data")
  expect_identical(example("study-trial.csv"), trial)

  review <- example("study-review.csv")
  expect_identical(review$nodes$n, c("130", "70", "100", "70", "170", "30"))
  expect_identical(review$side$n, c("30", "140"))
  expect_equal(sum(review$edges$kind == "pool"), 2)
  expect_identical(tail(review$nodes$label, 1), "Included studies")
})

test_that("CSV preserves quoted notes, UTF-8, and typed counts", {
  sheet <- tempfile(fileext = ".csv")
  writeLines(enc2utf8(c(
    "\uFEFFstep,stage,labels,n,note",
    'start,Start,Caf\u00e9,"001,200","First line, with ""quotes"".',
    'Second line: # comment text."',
    "",
    "split,Assignment,Group A | Group B,NA | 006,"
  )), sheet, useBytes = TRUE)
  x <- flow_read_sheet(sheet)
  expect_identical(x$nodes$label, c("Caf\u00e9", "Group A", "Group B"))
  expect_identical(x$nodes$n, c("001,200", "NA", "006"))
  expect_identical(x$nodes$note[1], 'First line, with "quotes".\nSecond line: # comment text.')
})

test_that("the builder's generated code reconstructs the exact flow", {
  table <- data.frame(step = c("start", "split"),
                      stage = c("", "Allocation"),
                      labels = c('Study "A"', "Treatment | Control"),
                      n = c("0010", "4 | 6"),
                      note = c('A note with "quotes"\nand a new line.', ""))
  result <- sheet_steps(table, seq_len(nrow(table)), keep_code = TRUE)
  env <- new.env()
  eval(parse(text = result$code[2:3]), envir = env)
  expect_identical(env$design, result$flow)
})

test_that("errors identify the row that needs correction", {
  sheet <- tempfile(fileext = ".csv")
  read_lines <- function(...) {
    writeLines(c(...), sheet)
    flow_read_sheet(sheet)
  }
  expect_error(read_lines("step,labels", "start,Box", "", ",", "start,Again"),
               "Row 5: Use start")
  expect_error(read_lines("step,stage,labels,from", "start,,Box,", "",
                          "select,Sampling,New,Box | Missing"),
               "Row 4: No current end box named .*Missing")
  expect_error(read_lines("step,labels,from", "start,Box,Other"),
               "Row 2: Leave these cells blank")
  expect_error(read_lines("step,labels", "start,Box", "split,Only,Extra"),
               "Row 3: Expected 2")
  expect_error(read_lines("step,labels", 'start,"Box', 'still open'),
               "Row 2: Close the quoted cell")
  expect_error(read_lines("step,labels,labels", "start,Box,Other"),
               "Row 1: Use each column header")
  expect_error(read_lines("step,labels"),
               "Row 2: Add a start step")
  expect_error(read_lines("step,labels", "split,Box"),
               "Row 2: The first step must be start")
  expect_error(read_lines("step,labels,n", "start,Box | ,3"),
               "Row 2: Fill each value")
  expect_error(read_lines("step,stage,labels", "start,,Box",
                          "split,,A | B"),
               "Row 3: Fill in stage")
  expect_error(read_lines("step,stage,labels,note", "start,,Box,",
                          'select,Sample,Group,"first line', 'second line"',
                          "anything,,Label,"),
               "Row 5: Choose a step")
})
