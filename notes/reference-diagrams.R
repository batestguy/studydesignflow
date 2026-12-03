# Companion diagrams are a website build step. The Rd examples remain the
# source of truth for both the code in pkgdown and the designs drawn here.
reference_examples <- function(rd, scratch) {
  input <- file.path(scratch, "example.R")
  tools::Rd2ex(rd, input, commentDontrun = TRUE)
  lines <- readLines(input, encoding = "UTF-8")
  code <- parse(text = lines, keep.source = TRUE)
  if (!length(code)) return(list())

  withr::local_dir(scratch)
  withr::local_options(list(device = function(...) grDevices::pdf(NULL, ...)))
  devices <- grDevices::dev.list()
  on.exit(for (device in setdiff(grDevices::dev.list(), devices)) grDevices::dev.off(device),
          add = TRUE)

  out <- list()
  candidates <- list()
  env <- new.env(parent = asNamespace("studydesignflow"))
  is_design <- function(x) {
    inherits(x, c("studydesignflow", "studydesignflow_grid", "studydesignflow_timeline"))
  }
  collect_input <- function(fun) {
    force(fun)
    function(x, ...) {
      if (is_design(x)) candidates[[length(candidates) + 1L]] <<- x
      fun(x, ...)
    }
  }
  # These functions consume a design and return text, coordinates, a table or
  # a file path. Show the input design at the point the example uses it.
  readers <- c("flow_check", "flow_data", "flow_describe", "flow_export",
               "flow_layout", "flow_long_description", "flow_nodes", "flow_save",
               "grid_layout")
  for (fun in readers) env[[fun]] <- collect_input(get(fun, envir = parent.env(env)))
  env$plot <- collect_input(graphics::plot)
  env$tempfile <- function(pattern = "file", tmpdir = scratch, fileext = "") {
    base::tempfile(pattern, tmpdir, fileext)
  }

  references <- attr(code, "srcref")
  previous <- 0L
  for (i in seq_along(code)) {
    candidates <- list()
    value <- NULL
    capture.output(value <- eval(code[[i]], envir = env))
    # Explicit plots, including assigned ggplots, take priority over their
    # inputs. Unassigned designs are endpoints, unlike interim assignments.
    expression <- code[[i]]
    assignment <- is.call(expression) && as.character(expression[[1L]])[1L] %in%
      c("<-", "=", "<<-")
    if (inherits(value, "ggplot")) {
      candidates <- list(value)
    } else if (!assignment && is_design(value)) {
      candidates <- c(candidates, list(value))
    }

    first <- references[[i]][1L]
    before <- if (first > previous + 1L) lines[seq.int(previous + 1L, first - 1L)]
    comments <- grep("^# ", before, value = TRUE)
    hint <- paste(sub("^# ", "", comments), collapse = " ")
    previous <- references[[i]][3L]
    if (is.call(expression) && identical(expression[[1L]], quote(flow_example)) &&
        length(expression) == 2L && is.character(expression[[2L]])) {
      hint <- paste("Built-in", expression[[2L]], "design")
    }
    for (object in candidates) {
      if (any(vapply(out, function(item) identical(object, item$object), logical(1)))) next
      out[[length(out) + 1L]] <- list(object = object, hint = hint)
    }
  }
  out
}

reference_caption <- function(topic, example) {
  object <- example$object
  if (nzchar(example$hint)) {
    hint <- example$hint
    hint <- paste0(toupper(substr(hint, 1L, 1L)), substring(hint, 2L))
    return(if (grepl("[.!?]$", hint)) hint else paste0(hint, "."))
  }
  if (topic == "flow_export") return("The household design used for the export examples.")
  if (topic == "flow_save") return("The culture diagram saved by this example.")
  if (inherits(object, "studydesignflow")) {
    starts <- object$nodes$label[object$nodes$stage == object$stages$id[1L]]
    stages <- paste(starts, collapse = " and ")
    if (nrow(object$stages) > 1L) {
      stages <- paste(stages, "through", tail(object$stages$name, 1L))
    }
    return(paste0(gsub("[[:space:]]+", " ", stages), "."))
  }
  if (inherits(object, "studydesignflow_grid")) {
    return(switch(object$type, kfold = paste0(nrow(object$splits), "-fold cross-validation."),
                  expanding = "Expanding-window evaluation.", rolling = "Rolling-window evaluation.",
                  blocked = "Blocked evaluation."))
  }
  if (inherits(object, "studydesignflow_timeline")) return("Treatment and washout timeline.")
  switch(topic, autoplot.studydesignflow = "Culture diagram returned by autoplot().",
         autoplot.studydesignflow_grid = "Fold grid returned by autoplot().",
         "Diagram returned by the example.")
}

add_reference_diagrams <- function(destination) {
  project <- getwd()
  destination <- normalizePath(destination, winslash = "/", mustWork = TRUE)
  suppressMessages(pkgload::load_all(project, quiet = TRUE, export_all = FALSE))

  reference <- file.path(destination, "reference")
  scratch <- tempfile("studydesignflow-reference-")
  stopifnot(dir.create(scratch))
  on.exit(unlink(scratch, recursive = TRUE))

  for (rd in list.files("man", pattern = "\\.Rd$", full.names = TRUE)) {
    topic <- tools::file_path_sans_ext(basename(rd))
    path <- file.path(reference, paste0(topic, ".html"))
    page <- xml2::read_html(path)
    section <- xml2::xml_find_first(page, "//main//*[@id='ref-examples']/..")
    if (inherits(section, "xml_missing")) next
    examples <- tryCatch(reference_examples(normalizePath(rd), scratch), error = function(e) {
      stop("Could not draw reference examples for ", topic, ": ", conditionMessage(e),
           call. = FALSE)
    })
    if (!length(examples)) next

    previous_figures <- xml2::xml_find_all(section, "./figure[@class='reference-diagram']")
    rendered <- xml2::xml_find_first(section, ".//img[@src='flow_timeline-1.png']")
    original_attrs <- if (!inherits(rendered, "xml_missing")) xml2::xml_attrs(rendered)
    xml2::xml_remove(previous_figures)
    for (i in seq_along(examples)) {
      example <- examples[[i]]
      plot <- if (inherits(example$object, "ggplot")) example$object else {
        ggplot2::autoplot(example$object)
      }
      alt <- as.character(ggplot2::get_alt_text(plot))
      caption <- reference_caption(topic, example)
      stopifnot(length(alt) == 1L, nzchar(alt))
      figure <- xml2::xml_add_child(section, "figure", class = "reference-diagram")
      if (!is.null(original_attrs) && length(examples) == 1L) {
        # pkgdown has already evaluated plot() and saved its output.
        image <- xml2::xml_add_child(figure, "img", src = original_attrs[["src"]],
                                     width = original_attrs[["width"]],
                                     height = original_attrs[["height"]])
        wrapper <- xml2::xml_parent(rendered)
        if (xml2::xml_name(wrapper) == "span") xml2::xml_remove(wrapper)
      } else {
        filename <- paste0(topic, "-example-", i, ".png")
        studydesignflow::flow_save(plot, file.path(reference, filename), dpi = 192,
                                  device = ragg::agg_png)
        size <- attr(plot, "studydesignflow_size")
        image <- xml2::xml_add_child(figure, "img", src = filename,
                                     width = as.character(ceiling(size[["width"]] * 96)),
                                     height = as.character(ceiling(size[["height"]] * 96)))
      }
      xml2::xml_set_attr(image, "alt", alt)
      xml2::xml_set_attr(image, "loading", "lazy")
      xml2::xml_add_child(figure, "figcaption", caption)
    }
    xml2::write_html(page, path)
  }
  invisible(destination)
}
