#' Read a study design from a spreadsheet saved as CSV
#'
#' Open the blank template (returned by
#' `system.file("examples", "study-template.csv", package = "studydesignflow")`)
#' in a spreadsheet editor. Put one study step on each row and save as a
#' comma-separated UTF-8 CSV. Keep the header on row 1. The first step is
#' `start`. Completely blank rows are skipped.
#'
#' The required columns are `step` and `labels`. The supported steps are
#' `start`, `split`, `assign`, `cluster`, `select`, `exclude`, `apply`,
#' `outcome`, `copy`, `pool` and `partition`. The `stage` column names
#' the diagram row and must be filled where the corresponding flow function
#' requires it. See [flow_split()], [flow_assign()], [flow_exclude()] and
#' [flow_pool()] for examples of how steps affect the diagram.
#'
#' Separate multiple labels, counts (`n`), source labels (`from`), units
#' (`unit`), outcome event counts (`events`), or planned counts (`planned`)
#' in one cell with a vertical bar (`|`). For example, enter `Treatment |
#' Control` under `labels` and `50 | 50` under `n`. With multiple sources,
#' box values follow the diagram's source order. Leave `from` blank to
#' continue all current end boxes, or give the exact labels of the current
#' end boxes to continue. All current end boxes with a given label are used.
#'
#' Optional columns may be omitted. `note` adds text to a box, `method`
#' describes how a step was done, `kind` takes `physical` or `data`, and
#' `display` takes `all` or `summary` where supported. `summary` overrides
#' the summary label. `over` groups by an earlier stage for [flow_apply()]
#' and [flow_pool()]. For [flow_outcome()], `join` takes `yes` or `no`
#' to choose whether branches share a box. Leave other optional cells blank
#' when they do not apply to the step. Counts are read as text. To keep
#' leading zeros or other special formatting, set the spreadsheet cells to
#' text before typing or importing the counts.
#'
#' @param file Path to the local UTF-8 CSV file.
#' @return A `studydesignflow` object for [plot()], [flow_save()] or
#'   [flow_long_description()]. Errors in steps report the spreadsheet row.
#' @export
#' @examples
#' file <- system.file("examples", "study-trial.csv", package = "studydesignflow")
#' design <- flow_read_sheet(file)
#' flow_describe(design)
flow_read_sheet <- function(file) {
  check_string(file, "file")
  if (!file.exists(file) || dir.exists(file)) {
    stop("Choose an existing CSV file.", call. = FALSE)
  }
  lines <- readLines(file, encoding = "UTF-8", warn = FALSE)
  if (!length(lines)) sheet_row_error(1L, "Add the column headers.")
  lines[1L] <- sub("^\uFEFF", "", lines[1L])
  if (any(!validUTF8(lines))) {
    sheet_row_error(which(!validUTF8(lines))[1L], "Save the file as UTF-8 CSV.")
  }

  input <- textConnection(lines, encoding = "UTF-8")
  on.exit(close(input))
  widths <- utils::count.fields(input, sep = ",", quote = '"',
                                blank.lines.skip = FALSE, comment.char = "")
  ends <- which(!is.na(widths))
  starts <- c(1L, utils::head(ends, -1L) + 1L)
  if (length(widths) != length(lines) || is.na(utils::tail(widths, 1L))) {
    sheet_row_error(utils::tail(starts, 1L), "Close the quoted cell.")
  }
  if (widths[1L] == 0L) sheet_row_error(1L, "Add the column headers.")
  wrong_width <- widths[ends] != 0L & widths[ends] != widths[1L]
  if (any(wrong_width)) {
    sheet_row_error(starts[which(wrong_width)[1L]],
                    paste("Expected", widths[1L], "comma-separated cells."))
  }

  table <- utils::read.table(text = lines, sep = ",", quote = '"',
                             comment.char = "", header = FALSE, fill = FALSE,
                             colClasses = "character", na.strings = NULL,
                             encoding = "UTF-8")
  column_names <- tolower(trimws(unlist(table[1L, ], use.names = FALSE)))
  names(table) <- column_names
  sheet_steps(table[-1L, , drop = FALSE], starts[widths[ends] != 0L][-1L])
}

sheet_row_error <- function(row, message) {
  stop("Row ", row, ": ", message, call. = FALSE)
}

sheet_steps <- function(table, rows, keep_code = FALSE) {
  verbs <- list(start = flow_start, split = flow_split, assign = flow_assign,
                cluster = flow_cluster, select = flow_select,
                exclude = flow_exclude, apply = flow_apply,
                outcome = flow_outcome, copy = flow_copy, pool = flow_pool,
                partition = flow_partition)
  list_columns <- c("labels", "n", "from", "unit", "events", "planned")
  columns <- c("step", "stage", list_columns, "note", "method", "kind",
               "display", "summary", "over", "join")
  if (anyDuplicated(names(table))) {
    sheet_row_error(1L, "Use each column header only once.")
  }
  unknown <- setdiff(names(table), columns)
  if (length(unknown)) {
    sheet_row_error(1L, paste("Unknown column:", paste(unknown, collapse = ", ")))
  }
  if (!all(c("step", "labels") %in% names(table))) {
    sheet_row_error(1L, "Include the step and labels columns.")
  }

  flow <- NULL
  code <- "library(studydesignflow)"
  for (i in seq_len(nrow(table))) {
    cells <- lapply(table, `[[`, i)
    cells <- cells[!vapply(cells, function(cell) trimws(cell) == "", logical(1))]
    if (!length(cells)) next
    step <- tolower(trimws(cells$step %||% ""))
    verb <- verbs[[step]]
    if (is.null(verb)) {
      choices <- paste(names(verbs), collapse = ", ")
      sheet_row_error(rows[i], paste("Choose a step:", choices))
    }
    if (is.null(flow) != (step == "start")) {
      message <- if (is.null(flow)) "The first step must be start." else
        "Use start only on the first step."
      sheet_row_error(rows[i], message)
    }
    if (is.null(cells$labels)) sheet_row_error(rows[i], "Fill in labels.")
    flow <- tryCatch(
      {
        args <- sheet_step_args(flow, verb, cells, list_columns)
        if (keep_code) {
          call_args <- args
          if (!is.null(flow)) call_args$.flow <- quote(design)
          call <- as.call(c(list(as.name(paste0("flow_", step))), call_args))
          code <- c(code, paste0("design <- ", paste(deparse(call), collapse = "\n")))
        }
        do.call(verb, args)
      },
      error = function(e) sheet_row_error(rows[i], conditionMessage(e))
    )
  }
  if (is.null(flow)) sheet_row_error(2L, "Add a start step.")
  if (keep_code) list(flow = flow, code = c(code, "plot(design)")) else flow
}

sheet_step_args <- function(flow, verb, cells, list_columns) {
  cells$step <- NULL
  for (column in intersect(list_columns, names(cells))) {
    value <- cells[[column]]
    parts <- trimws(strsplit(value, "|", fixed = TRUE)[[1L]])
    if (endsWith(value, "|") || any(parts == "")) {
      stop("Fill each value separated by | in ", column, ".", call. = FALSE)
    }
    if (length(parts) > 1L || column %in% c("labels", "from")) {
      cells[[column]] <- parts
    }
  }
  params <- formals(verb)
  if (is.null(cells$stage) && identical(params[["stage"]], quote(expr = ))) {
    stop("Fill in stage.", call. = FALSE)
  }
  args <- names(params)
  if ("label" %in% args) names(cells)[names(cells) == "labels"] <- "label"
  unsupported <- setdiff(names(cells), args)
  if (length(unsupported)) {
    stop("Leave these cells blank for this step: ",
         paste(unsupported, collapse = ", "), ".", call. = FALSE)
  }
  if (!is.null(cells$from)) {
    leaf_labels <- flow$nodes$label[match(flow$leaves, flow$nodes$id)]
    missing <- setdiff(cells$from, leaf_labels)
    if (length(missing)) {
      stop("No current end box named ", paste(shQuote(missing), collapse = ", "),
           ".", call. = FALSE)
    }
  }
  if (!is.null(cells$join)) {
    join <- tolower(trimws(cells$join))
    if (!join %in% c("yes", "no")) {
      stop("Enter yes or no in join.", call. = FALSE)
    }
    cells$join <- join == "yes"
  }
  if (".flow" %in% args) cells <- c(list(.flow = flow), cells)
  cells
}
