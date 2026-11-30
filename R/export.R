#' Export a flow's steps, methods prose, or Croissant RAI metadata
#'
#' @param x A `studydesignflow` object.
#' @param format `"csv"` for a step table, `"methods"` for editable plain
#'   text, or `"croissant"` for a metadata fragment.
#' @param file Optional output path for CSV or methods text. Files use UTF-8.
#' @param collection_stages Stage names to include in the Croissant fragment.
#'   The default uses the starting stage. Use the names of later stages to
#'   include their documented collection steps.
#' @return For `"csv"`, a data frame with one row per box, including exclusion
#'   boxes, in stage order. `box_type` distinguishes main and exclusion IDs.
#'   `source_ids` and `source_edge_types` are parallel comma-separated values.
#'   Source and parent IDs refer to main boxes. `step_*` and `box_*` columns
#'   retain the details entered for the stage and for the individual box.
#'   Counts are display text. Their origin is `"typed"`, `"computed"` from
#'   data, `"missing"`, or `"unknown"` if an older flow did not record whether
#'   a count matching the data was supplied by the caller. Counts derived
#'   from typed numbers outside data mode have origin `"typed"`.
#'   For `"methods"`, a single plain-text string. Both formats return the same
#'   object invisibly when writing a file.
#'   For `"croissant"`, a named list containing `rai:dataCollection` if the
#'   selected steps have details. Merge the fragment into dataset metadata
#'   with the Croissant RAI namespace in its JSON-LD context.
#' @seealso [flow_describe()], [step_details()]
#' @export
#' @examples
#' d <- flow_start("Households", n = 100, unit = "households",
#'                 details = step_details(tool = "tablet questionnaire"))
#' flow_export(d)
#' flow_export(d, "methods")
#' flow_export(d, "croissant")
flow_export <- function(x, format = c("csv", "methods", "croissant"),
                        file = NULL, collection_stages = NULL) {
  validate_studydesignflow(x)
  format <- match.arg(format)
  if (!is.null(file)) check_string(file, "file")
  if (format == "croissant") {
    if (!is.null(file)) {
      stop("`file` is available for CSV and methods exports.", call. = FALSE)
    }
    return(export_croissant(x, collection_stages))
  }
  if (!is.null(collection_stages)) {
    stop("`collection_stages` is for Croissant exports.", call. = FALSE)
  }

  out <- export_step_table(x)
  if (format == "methods") out <- export_methods(x, out)
  if (is.null(file)) return(out)
  if (format == "csv") {
    utils::write.csv(out, file, row.names = FALSE, fileEncoding = "UTF-8")
  } else {
    con <- base::file(file, "wb")
    on.exit(close(con))
    writeLines(enc2utf8(out), con, useBytes = TRUE)
  }
  invisible(out)
}

export_step_table <- function(x) {
  st <- x$stages
  nd <- x$nodes
  sd <- x$side %||% empty_side()
  main <- seq_len(nrow(nd))
  side <- seq_len(nrow(sd))
  ids <- c(nd$id, sd$id)
  stage <- match(c(nd$stage, sd$stage), st$id)
  units <- box_units(x)
  planned <- c(box_plans(x$planned, nd$id), box_plans(x$side_planned, sd$id))
  ed <- split(x$edges, x$edges$to)
  collapse <- function(values) {
    if (length(values)) paste(values, collapse = ",") else NA_character_
  }
  source <- lapply(as.character(nd$id), function(id) ed[[id]])
  rs <- x$reasons %||% empty_reasons()
  reasons <- lapply(sd$id, function(id) rs[rs$side == id, , drop = FALSE])
  counts <- c(nd$n, sd$n)
  events <- box_plans(x$events, nd$id)
  events_typed <- c(x$events_typed, edited_ids(x, "events"))
  event_origin <- ifelse(is.na(events), "missing",
                         ifelse(is.null(x$data$events) | nd$id %in% events_typed,
                                "typed", "computed"))
  out <- data.frame(
    stage_id = st$id[stage],
    stage = st$name[stage],
    stage_type = st$type[stage],
    method = st$method[stage],
    display = st$display[stage],
    box_type = c(rep("main", length(main)), rep("exclusion", length(side))),
    id = ids,
    label = c(nd$label, sd$label),
    parent_id = c(rep(NA_integer_, length(main)), sd$parent),
    source_ids = c(vapply(source, function(e) collapse(e$from), ""),
                   as.character(sd$parent)),
    source_edge_types = c(vapply(source, function(e) collapse(e$kind), ""),
                          rep("exclusion", length(side))),
    n = counts,
    n_origin = export_n_origin(x, nd, sd),
    planned = planned,
    planned_origin = ifelse(is.na(planned), "missing", "typed"),
    unit = unname(c(units, side_units(x, units))),
    events = c(events, rep(NA_character_, length(side))),
    events_origin = c(event_origin, rep(NA_character_, length(side))),
    kind = unname(c(box_kinds(x), side_kinds(x))),
    note = c(nd$note, sd$note),
    reasons = c(rep(NA_character_, length(main)), vapply(side, function(i) {
      export_reasons(reasons[[i]], sd$id[i] %in% x$data$computed_reasons)
    }, "")),
    stringsAsFactors = FALSE
  )
  step_details <- lapply(as.character(out$stage_id), function(id) {
    x$details$steps[[id]]
  })
  box_details <- c(lapply(as.character(nd$id), function(id) x$details$boxes[[id]]),
                   lapply(as.character(sd$id), function(id) x$details$side[[id]]))
  for (field in detail_fields) {
    value <- function(d) d[[field]] %||% NA_character_
    out[[paste0("step_", field)]] <- vapply(step_details, value, "")
    out[[paste0("box_", field)]] <- vapply(box_details, value, "")
  }
  out <- out[order(stage), , drop = FALSE]
  rownames(out) <- NULL
  out
}

# Only these verbs can retain source rows while accepting an explicit count.
# Their legacy rows can establish a mismatch but cannot resolve equality.
export_n_origin <- function(x, nd, sd) {
  types <- x$stages$type[match(nd$stage, x$stages$id)]
  cols <- box_count_cols(x)
  edited_main <- edited_ids(x, "nodes")
  main_origin <- vapply(seq_len(nrow(nd)), function(i) {
    id <- nd$id[i]
    key <- as.character(id)
    n <- nd$n[i]
    if (is.na(n)) return("missing")
    if (id %in% edited_main) return("typed")
    recorded <- unname((x$data$n_origins %||% character())[key])
    if (!is.na(recorded)) return(recorded)
    if (!is.null(x$links[[key]]$pairs)) return("computed")
    rows <- box_rows(x, id)
    if (is.null(rows)) return("typed")
    if (!types[i] %in% c("apply", "pool", "outcome")) return("computed")
    if (!identical(n, format_n(count_rows(x, rows, cols[[key]])))) return("typed")
    "unknown"
  }, "")
  edited_side <- edited_ids(x, "side")
  side_origin <- vapply(seq_len(nrow(sd)), function(i) {
    if (is.na(sd$n[i])) return("missing")
    id <- sd$id[i]
    if (id %in% edited_side || is.null(x$data$rows$side[[as.character(id)]])) {
      return("typed")
    }
    "computed"
  }, "")
  c(main_origin, side_origin)
}

export_reasons <- function(reasons, computed) {
  if (!nrow(reasons)) return(NA_character_)
  n <- reasons$n
  origin <- if (computed) "computed" else "typed"
  count <- ifelse(is.na(n), "count missing", paste0("n = ", n, ", ", origin))
  and_list(paste0(reasons$label, " (", count, ")"))
}

export_detail_sentences <- function(d) {
  lead <- c(who = "The recorded personnel were", tool = "The recorded tool was",
            when = "The recorded timing was", where = "The recorded location was",
            how = "The recorded procedure was")
  vapply(intersect(detail_fields, names(d)), function(field) {
    value <- trimws(as.character(d[[field]]))
    paste0(lead[[field]], " \u201c", value, "\u201d.")
  }, "", USE.NAMES = FALSE)
}

export_methods <- function(x, table) {
  name <- function(s) paste0("\u201c", gsub("[[:space:]]+", " ", s), "\u201d")
  labels <- unique_names(x, identity)
  labels[] <- name(labels)
  repeated <- duplicated(labels) | duplicated(labels, fromLast = TRUE)
  labels[repeated] <- paste0(labels[repeated], " (box ", names(labels)[repeated], ")")
  types <- c(arrow = " followed ", bracket = " covered ", pool = " combined ",
             measure = " was measured across ", link = " linked ",
             exclusion = " recorded exclusions from ")
  single_source <- c(select = " was selected from ", cluster = " was sampled from ",
                     split = " was split from ", assign = " was assigned from ",
                     partition = " was partitioned from ", copy = " was copied from ",
                     outcome = " was measured after ")
  provenance <- c(typed = "typed", computed = "computed from data",
                  unknown = "origin unknown")
  has_events <- !is.null(x$events)
  ed <- split(x$edges, x$edges$to)
  steps <- lapply(x$stages$id, function(stage) {
    rows <- table[table$stage_id == stage, , drop = FALSE]
    boxes <- vapply(seq_len(nrow(rows)), function(i) {
      row <- rows[i, ]
      key <- as.character(row$id)
      part <- if (row$box_type == "exclusion") "side" else "boxes"
      heading <- if (part == "side") name(row$label) else labels[[key]]
      inputs <- if (part == "side") {
        paste0(types[["exclusion"]], labels[[as.character(row$parent_id)]])
      } else if (!is.null(ed[[key]])) {
        edges <- ed[[key]]
        phrase <- if (length(unique(edges$kind)) == 1) {
          kind <- edges$kind[1L]
          if (kind == "arrow" && row$stage_type %in% names(single_source)) {
            single_source[[row$stage_type]]
          } else {
            types[[kind]]
          }
        } else {
          " drew from "
        }
        paste0(phrase, and_list(labels[as.character(edges$from)]))
      } else {
        " was a starting group"
      }
      counts <- if (row$n_origin == "missing") "The actual count was missing." else {
        paste0("The actual count was ", row$n,
               if (!is.na(row$unit)) paste0(" ", row$unit),
               " (", provenance[[row$n_origin]], ").")
      }
      planned <- if (!is.na(row$planned)) {
        paste0("The typed target was ", row$planned,
               if (!is.na(row$unit)) paste0(" ", row$unit), ".")
      }
      events <- if (!is.na(row$events)) {
        paste0("The event count was ", row$events, " (",
               provenance[[row$events_origin]], ").")
      } else if (part == "boxes" && has_events) {
        "The event count was missing."
      }
      paste(c(paste0(heading, inputs, "."), counts, planned, events,
              if (!is.na(row$reasons)) paste0("Recorded reasons were ", row$reasons, "."),
              if (!is.na(row$note)) paste0("A note recorded ", name(row$note), "."),
              export_detail_sentences(x$details[[part]][[key]])), collapse = " ")
    }, "")
    method <- rows$method[1L]
    paste(c(paste0("The ", name(rows$stage[1L]), " stage",
                   if (!is.na(method)) paste0(" used ", name(method)), "."),
            export_detail_sentences(x$details$steps[[as.character(stage)]]),
            boxes), collapse = " ")
  })
  paste(c(unlist(steps, use.names = FALSE), describe_loops(x, identity)),
        collapse = "\n\n")
}

export_croissant <- function(x, stages) {
  if (is.null(stages)) stages <- x$stages$name[1L]
  if (!is.character(stages) || anyNA(stages) ||
      !all(stages %in% x$stages$name)) {
    stop("`collection_stages` must contain existing stage names.", call. = FALSE)
  }
  # The RAI specification and mlcroissant both define this as a single text
  # value. Free-form detail values are included as written.
  d <- x$details
  parts <- lapply(which(x$stages$name %in% stages), function(i) {
    sid <- x$stages$id[i]
    boxes <- function(tab, part) {
      rows <- which(tab$stage == sid)
      lapply(rows, function(j) {
        detail <- export_detail_sentences(d[[part]][[as.character(tab$id[j])]])
        if (length(detail)) c(paste0("For ", tab$label[j], "."), detail)
      })
    }
    content <- c(export_detail_sentences(d$steps[[as.character(sid)]]),
                 unlist(boxes(x$nodes, "boxes"), use.names = FALSE),
                 unlist(boxes(x$side %||% empty_side(), "side"), use.names = FALSE))
    if (length(content)) paste(c(paste0(x$stages$name[i], "."), content), collapse = " ")
  })
  parts <- unlist(parts, use.names = FALSE)
  if (length(parts)) return(list("rai:dataCollection" = paste(parts, collapse = "\n\n")))
  stats::setNames(list(), character())
}
