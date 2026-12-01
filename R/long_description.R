#' Write a structured long description of a study design
#'
#' Use the long description alongside the short alternative text from
#' [flow_describe()]. A flow diagram is described in stage order, with
#' boxes, their sources and any notes or exclusion reasons nested under
#' the appropriate stage. A fold grid lists every split and its blocks.
#' A study timeline lists named events, intervals, and gaps by lane.
#'
#' The HTML result is a fragment with nested lists. Place it next to the
#' figure, for example in its caption or in a section linked from the
#' figure. See the [W3C complex images tutorial](https://www.w3.org/WAI/tutorials/images/complex/).
#'
#' @param x A `studydesignflow` object, a fold grid from [flow_folds()], or a
#'   study timeline from [flow_timeline()].
#' @param format One of `"text"`, `"markdown"` or `"html"`.
#' @return A single character string. Use `cat()` to display its line breaks.
#' @export
#' @examples
#' d <- flow_start("Cultures", n = 100) |>
#'   flow_split("Experiment ID", c("Ex. 1", "Ex. 2"), n = 50)
#' cat(flow_long_description(d))
flow_long_description <- function(x, format = c("text", "markdown", "html")) {
  format <- match.arg(format)
  tree <- if (inherits(x, "studydesignflow_grid")) {
    grid_description_tree(x)
  } else if (inherits(x, "studydesignflow_timeline")) {
    timeline_description_tree(x)
  } else {
    validate_studydesignflow(x)
    flow_description_tree(x)
  }
  paste(description_list(tree, format), collapse = "\n")
}

description_item <- function(text, children = list()) {
  list(text = text, children = children)
}

description_items <- function(text) lapply(text, description_item)

description_line <- function(s) {
  trimws(gsub("[[:space:]]*[\r\n]+[[:space:]]*", " ", s))
}

flow_description_tree <- function(x) {
  st <- x$stages
  nd <- x$nodes
  ed <- x$edges
  sd <- x$side %||% empty_side()
  rs <- x$reasons %||% empty_reasons()
  units <- box_units(x)
  s_units <- side_units(x, units)
  plans <- box_plans(x$planned, nd$id)
  s_plans <- box_plans(x$side_planned, sd$id)
  kinds <- box_kinds(x)
  s_kinds <- side_kinds(x)
  nice <- unique_names(x, description_line)
  names_in_stage <- paste(nd$stage, nice)
  same <- duplicated(names_in_stage) | duplicated(names_in_stage, fromLast = TRUE)
  nice[same] <- paste0(nice[same], " (box ", nd$id[same], ")")
  stage_label <- ifelse(nzchar(st$row_label), st$row_label, st$name)
  if (!nzchar(st$row_label[1L])) stage_label[1L] <- "Start"
  stage_label <- description_line(stage_label)
  name <- function(id) unname(nice[as.character(id)])
  source_names <- function(ids) {
    row <- match(nd$stage[match(ids, nd$id)], st$id)
    paste0(name(ids), ifelse(row == 1L & !nzchar(st$row_label[1L]),
                             " at the start", paste0(" in ", stage_label[row])))
  }
  box_count <- function(n, planned, unit) {
    c(if (!is.na(planned)) planned_words(description_line(planned), unit),
      if (!is.na(n)) count_words(n, unit))
  }
  details <- function(scope, key) {
    d <- x$details[[scope]][[key]]
    if (!is.null(d)) paste0(details_words(d), ".")
  }
  kind <- function(k) {
    if (!is.na(k)) {
      if (k == "data") "Done to data (dashed edge)." else "Done to physical things."
    }
  }
  box <- function(i) {
    id <- nd$id[i]
    key <- as.character(id)
    s <- match(nd$stage[i], st$id)
    ix <- ed$to == id
    src <- ed$from[ix]
    relation <- if (length(src)) {
      what <- switch(st$type[s],
        select = "Selected from", cluster = "Selected from",
        split = "Split from", assign = "Assigned from", copy = "Includes all remaining units from",
        partition = "Partitioned from", pool = "Combined from",
        link = "Links records from",
        outcome = if (any(ed$kind[ix] == "measure")) "Measured in each of" else "Measured after",
        if (any(ed$kind[ix] == "bracket")) "Applied across" else "After")
      paste0(what, " ", and_list(source_names(src)), ".")
    }
    events <- x$events[key]
    children <- c(
      box_count(nd$n[i], plans[i], units[[key]]),
      if (length(events) && !is.na(events)) paste0("Events = ", events),
      relation,
      if (st$type[s] == "pool" && counted_once(x, id, src, s)) {
        "Each unit is counted once across the copied boxes."
      },
      if (any(ed$kind[ix] == "measure") && measured_copies(x, src)) {
        "These boxes contain copies of the same units, measured more than once."
      },
      if (!is.na(nd$note[i])) flat_note(nd$note[i]),
      kind(kinds[[key]]), details("boxes", key))
    description_item(name(id), description_items(children))
  }
  exclusion <- function(i) {
    id <- sd$id[i]
    key <- as.character(id)
    u <- s_units[[key]]
    r <- rs[rs$side == id, ]
    children <- description_items(c(
      box_count(sd$n[i], s_plans[i], u),
      paste0("Excluded after ", source_names(sd$parent[i]), "."),
      if (!is.na(sd$note[i])) flat_note(sd$note[i]),
      kind(s_kinds[[key]]), details("side", key)))
    if (nrow(r)) {
      why <- ifelse(is.na(r$n), r$label,
                    paste0(r$label, " (", count_words(r$n, u), ")"))
      children <- c(children, list(description_item("Reasons for exclusion",
                                                    description_items(why))))
    }
    description_item(description_line(sd$label[i]), children)
  }
  stages <- lapply(seq_len(nrow(st)), function(s) {
    sid <- st$id[s]
    key <- as.character(sid)
    partition <- describe_partition(x$partition[[key]])
    children <- description_items(c(
      if (!is.na(st$method[s])) paste("Method:", description_line(st$method[s])),
      if (nzchar(partition)) sub("^; ", "", partition),
      if (st$display[s] == "summary") "Summary boxes represent boxes not drawn one by one.",
      details("steps", key)))
    description_item(stage_label[s], c(
      children,
      lapply(which(nd$stage == sid), box),
      lapply(which(sd$stage == sid), exclusion)))
  })
  loops <- describe_loops(x, description_line)
  c(stages,
    if (length(loops)) list(description_item("Repeated steps", description_items(loops))),
    if (has_data(x)) description_items(describe_data(x)))
}

grid_description_tree <- function(x) {
  bl <- x$blocks
  rt <- x$settings$role_text
  position_label <- switch(x$axis,
    time = if (is.null(x$times)) x$settings$time_unit %||% "periods" else
      x$settings$time,
    rows = "row",
    "position"
  )
  positions <- if (is.null(x$times)) seq_len(x$n_pos) else format_time(x$times)
  one <- function(s) {
    b <- bl[bl$split == s, ]
    b <- b[order(b$start), ]
    span <- if (x$axis == "folds") {
      paste("fold", x$fold_names[b$start])
    } else {
      first <- positions[b$start]
      last <- positions[b$end]
      paste(position_label,
            ifelse(first == last, first, paste(first, "to", last)))
    }
    blocks <- paste0(rt[b$role], ", ", span,
                     ifelse(is.na(b$label), "", paste0(", ", b$label)),
                     ifelse(is.na(b$n), "", paste0(" (n = ", b$n, ")")))
    description_item(split_name(x, s), description_items(blocks))
  }
  list(description_item("Splits in drawing order", lapply(x$splits$id, one)))
}

description_list <- function(items, format, depth = 0L) {
  if (!length(items)) return(character())
  html <- format == "html"
  indent <- strrep(" ", depth * if (html) 4L else 2L)
  lines <- lapply(items, function(item) {
    value <- description_line(item$text)
    child <- description_list(item$children, format, depth + 1L)
    if (html) {
      start <- paste0(indent, "  <li>", description_xml(value))
      if (!length(child)) return(paste0(start, "</li>"))
      c(start, child, paste0(indent, "  </li>"))
    } else {
      if (format == "markdown") {
        value <- gsub("([][\\\\`*_{}<>#|&~$!+-])", "\\\\\\1", value, perl = TRUE)
        value <- sub("^([0-9]+)([.)])", "\\1\\\\\\2", value, perl = TRUE)
      }
      c(paste0(indent, "- ", value), child)
    }
  })
  lines <- unlist(lines, use.names = FALSE)
  if (html) c(paste0(indent, "<ul>"), lines, paste0(indent, "</ul>")) else lines
}

# Escape untrusted text for both HTML and XML character data or attributes.
description_xml <- function(s) {
  s <- enc2utf8(s)
  s <- gsub("(*UTF)[\\x{1}-\\x{8}\\x{B}\\x{C}\\x{E}-\\x{1F}\\x{FFFE}\\x{FFFF}]", "",
            s, perl = TRUE)
  for (pair in list(c("&", "&amp;"), c("<", "&lt;"), c(">", "&gt;"),
                    c('"', "&quot;"), c("'", "&#39;"))) {
    s <- gsub(pair[1], pair[2], s, fixed = TRUE)
  }
  s
}
