#' Show a loop that returns to an earlier step
#'
#' Adds a return arrow and stopping rule in the right margin of a flow
#' diagram. The arrow connects the boxes when there is a clear route.
#' Otherwise the margin arrow names both boxes. A loop records repetition
#' in the diagram and its description. Box counts and source rows are
#' recorded by the other flow verbs.
#'
#' @param .flow A `studydesignflow` object.
#' @param from,to One box id or unique box label each, as shown by
#'   [flow_nodes()]. `from` is the later box, and `to` must be upstream
#'   of it. The endpoints can be any ordinary boxes, including boxes that
#'   already have subsequent steps.
#' @param until Non-empty text giving the condition that ends the loop.
#' @param rounds Optional non-negative whole number of rounds. Omit it if
#'   the number is unavailable.
#' @return The updated `studydesignflow`, with one more loop annotation.
#' @export
#' @examples
#' flow_start("Records", n = 50) |>
#'   flow_apply("Label", "Labelled records") |>
#'   flow_apply("Review", "Checked labels") |>
#'   flow_loop(from = "Checked labels", to = "Labelled records",
#'             until = "all labels pass review", rounds = 3)
flow_loop <- function(.flow, from, to, until, rounds = NULL) {
  check_flow(.flow)
  check_string(until, "until")
  if (!nzchar(trimws(until))) stop("Give a stopping rule in `until`.", call. = FALSE)
  if (!is.null(rounds) && (!is.numeric(rounds) || length(rounds) != 1L ||
      !is.finite(rounds) || rounds < 0 || rounds != floor(rounds))) {
    stop("`rounds` must be one non-negative whole number.", call. = FALSE)
  }
  x <- .flow
  x$loops <- rbind(x$loops, data.frame(
    from = loop_box_id(x, from, "from"), to = loop_box_id(x, to, "to"),
    until = trimws(until), rounds = rounds %||% NA_real_,
    stringsAsFactors = FALSE
  ))
  validate_studydesignflow(x)
  x
}

loop_box_id <- function(x, box, arg) {
  if (length(box) != 1L || anyNA(box)) {
    stop("`", arg, "` must name one box id or label. See flow_nodes().", call. = FALSE)
  }
  hit <- if (is.numeric(box)) x$nodes$id[x$nodes$id == box] else
    if (is.character(box)) x$nodes$id[x$nodes$label == box]
  if (length(hit) != 1L) {
    stop("`", arg, "` must identify one ordinary box. Give its id from ",
         "flow_nodes() if the label is repeated.", call. = FALSE)
  }
  hit
}

check_loop_store <- function(x) {
  loops <- x$loops
  if (is.null(loops)) return(invisible())
  if (!is.data.frame(loops) ||
      !all(c("from", "to", "until", "rounds") %in% names(loops)) ||
      !all(c(loops$from, loops$to) %in% x$nodes$id) ||
      !is.character(loops$until) || anyNA(loops$until) ||
      any(!nzchar(trimws(loops$until))) || !is.numeric(loops$rounds) ||
      any(!is.na(loops$rounds) & (!is.finite(loops$rounds) | loops$rounds < 0 |
                                 loops$rounds != floor(loops$rounds)))) {
    stop("Invalid loop annotation. Use flow_loop() to add a return arrow.", call. = FALSE)
  }
  if (anyDuplicated(loops[c("from", "to")])) {
    stop("There is already a loop between these boxes.", call. = FALSE)
  }
  rows <- stats::setNames(match(x$nodes$stage, x$stages$id), x$nodes$id)
  from <- rows[as.character(loops$from)]
  to <- rows[as.character(loops$to)]
  upstream <- vapply(seq_len(nrow(loops)), function(i) {
    loops$to[i] %in% node_upstream(x, loops$from[i])
  }, logical(1))
  if (any(to >= from) || !all(upstream)) {
    stop("A loop must return to an earlier box upstream of `from`.", call. = FALSE)
  }
  invisible()
}

loop_rounds <- function(rounds) {
  if (is.na(rounds)) return(NULL)
  paste(format_n(rounds), if (rounds == 1) "round" else "rounds")
}

loop_box_names <- function(x, flat, positions = NULL) {
  labels <- unique_names(x, flat)
  repeated <- duplicated(labels) | duplicated(labels, fromLast = TRUE)
  nd <- x$nodes
  labels[repeated] <- paste0(labels[repeated], " (",
                             flat(x$stages$name[match(nd$stage[repeated], x$stages$id)]), ")")
  repeated <- duplicated(labels) | duplicated(labels, fromLast = TRUE)
  if (is.null(positions)) {
    labels[repeated] <- paste0(labels[repeated], " [box ", nd$id[repeated], "]")
  } else if (any(repeated)) {
    by_stage <- split(seq_len(nrow(nd)), nd$stage)
    left_to_right <- integer(nrow(nd))
    for (idx in by_stage) left_to_right[idx] <- rank(positions[idx], ties.method = "first")
    labels[repeated] <- paste0(labels[repeated], " [box ", left_to_right[repeated],
                              " from left]")
  }
  # A supplied label can itself look like one of the qualifiers above.
  # In that case give every label a distinct prefix tied to its box.
  if (anyDuplicated(labels)) {
    locator <- if (is.null(positions)) paste("Box", nd$id) else
      paste0("Stage ", match(nd$stage, x$stages$id), ", box ", left_to_right, " from left")
    labels[] <- paste0(locator, ": ", flat(nd$label))
  }
  labels
}

describe_loops <- function(x, flat) {
  if (is.null(x$loops)) return(character())
  labels <- loop_box_names(x, flat)
  vapply(seq_len(nrow(x$loops)), function(i) {
    loop <- x$loops[i, ]
    rounds <- loop_rounds(loop$rounds)
    rule <- flat(loop$until)
    if (!is.null(rounds)) {
      trimmed <- sub("\\.$", "", rule)
      if (nzchar(trimws(trimmed))) rule <- trimmed
    }
    ending <- if (!is.null(rounds)) paste0(" (", rounds, ").") else
      if (!grepl("[.!?]$", rule)) "."
    paste0("Loop from ", labels[[as.character(loop$from)]], " back to ",
           labels[[as.character(loop$to)]], ": repeat until ", rule, ending)
  }, "")
}

# An arm is clear only if neither a box nor a connector touches it. Checking
# the ordinate against slanted connectors also works in straight-arrow mode.
clear_loop_arm <- function(box, lane, obstacles, lines, eps = 1e-8) {
  lo <- box$xmax
  y <- box$y
  if (any(obstacles$xmax > lo + eps & obstacles$xmin <= lane + eps &
          obstacles$ymin <= y + eps & obstacles$ymax >= y - eps)) return(FALSE)
  near <- lines[pmin(lines$y, lines$yend) <= y + eps &
                pmax(lines$y, lines$yend) >= y - eps, , drop = FALSE]
  horizontal <- abs(near$yend - near$y) <= eps
  flat <- near[horizontal, , drop = FALSE]
  if (any(pmax(flat$x, flat$xend) >= lo - eps &
          pmin(flat$x, flat$xend) <= lane + eps)) return(FALSE)
  cross <- near[!horizontal, , drop = FALSE]
  at <- cross$x + (y - cross$y) * (cross$xend - cross$x) / (cross$yend - cross$y)
  !any(at >= lo - eps & at <= lane + eps)
}

loop_path_segments <- function(path) {
  start <- seq_len(nrow(path) - 1L)
  data.frame(x = path$x[start], y = path$y[start],
             xend = path$x[start + 1L], yend = path$y[start + 1L])
}

add_loop_layout <- function(x, lay, measure_family) {
  if (!nrow(x$loops)) return(lay)
  size <- lay$params$note_size
  cols <- c("xmin", "xmax", "ymin", "ymax")
  obstacles <- rbind(lay$boxes[cols], lay$side[cols])
  lines <- rbind(lay$segments[c("x", "y", "xend", "yend")],
                 do.call(rbind, lapply(split(lay$brackets, lay$brackets$group),
                                       loop_path_segments)))
  flat <- function(s) gsub("[[:space:]]*\n[[:space:]]*", " ", s)
  labels <- loop_box_names(x, flat, lay$boxes$x)
  xmax <- lay$extent[["xmax"]]
  ymin <- lay$extent[["ymin"]]
  ymax <- lay$extent[["ymax"]]
  paths <- annotations <- vector("list", nrow(x$loops))
  for (i in seq_len(nrow(x$loops))) {
    loop <- x$loops[i, ]
    from <- lay$boxes[match(loop$from, lay$boxes$id), ]
    to <- lay$boxes[match(loop$to, lay$boxes$id), ]
    lane <- xmax + 0.16
    attached <- clear_loop_arm(from, lane, obstacles, lines) &&
      clear_loop_arm(to, lane, obstacles, lines)
    path <- if (attached) {
      data.frame(x = c(from$xmax, lane, lane, to$xmax),
                 y = c(from$y, from$y, to$y, to$y))
    } else {
      data.frame(x = rep(lane, 2L), y = c(from$y, to$y))
    }
    path$loop <- i
    paths[[i]] <- path
    lines <- rbind(lines, loop_path_segments(path))

    text <- c(if (!attached) c(paste("From", labels[[as.character(loop$from)]]),
                               paste("Return to", labels[[as.character(loop$to)]])),
              paste("Repeat until", flat(loop$until)), loop_rounds(loop$rounds))
    wrapped <- unlist(lapply(text, strwrap, width = 31), use.names = FALSE)
    width <- with_measure_device(max(text_width(wrapped, size, measure_family, "plain")))
    h <- 1.4453 * length(wrapped) * size / 72
    anchor_x <- lane + 0.12
    anchor_y <- mean(c(from$y, to$y))
    annotations[[i]] <- data.frame(loop = i, attached = attached,
      x = anchor_x, y = anchor_y, text = paste(wrapped, collapse = "\n"),
      xmin = anchor_x, xmax = anchor_x + width,
      ymin = anchor_y - h / 2, ymax = anchor_y + h / 2)
    obstacles <- rbind(obstacles, annotations[[i]][cols])
    xmax <- anchor_x + width + 0.1
    ymin <- min(ymin, anchor_y - h / 2 - 0.1)
    ymax <- max(ymax, anchor_y + h / 2 + 0.1)
  }
  lay$loops <- do.call(rbind, paths)
  lay$loop_labels <- do.call(rbind, annotations)
  lay$extent[c("xmax", "ymin", "ymax")] <- c(xmax, ymin, ymax)
  lay$size <- c(width = xmax - lay$extent[["xmin"]], height = ymax - ymin)
  lay
}
