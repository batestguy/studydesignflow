#' Create a study timeline on a scaled time axis
#'
#' Each row names an interval or event on one study lane. Use separate rows
#' for interruptions (`kind = "gap"`), which keep their full width on the
#' axis. Lane order follows the first occurrence in the input. Within a lane,
#' overlapping items or labels are drawn on separate subrows.
#'
#' @param data A data frame with character columns `lane` and `label` and
#'   time columns `start` and `end`. Times must both be numeric offsets,
#'   both `Date`, or both `POSIXct`. Date-times are displayed in UTC.
#'   Equal endpoints mark a point event. Optional `kind` distinguishes
#'   `"gap"` from an ordinary `"interval"` or `"event"`. Optional character
#'   `detail` adds context, such as an interval endpoint or censoring rule,
#'   to the long description.
#' @param title Optional diagram title.
#' @param time_label Axis label. For numeric offsets, give the unit and
#'   reference event, for example `"Days since enrolment"`.
#' @param breaks Optional vector of axis tick positions of the same time type.
#' @return A study timeline for [autoplot()], [flow_save()],
#'   [flow_describe()] and [flow_long_description()].
#' @export
#' @examples
#' phases <- data.frame(
#'   lane = "Sequence A", label = c("Treatment A", "Washout", "Treatment B"),
#'   start = c(0, 14, 21), end = c(14, 21, 42),
#'   kind = c("interval", "gap", "interval")
#' )
#' plot(flow_timeline(phases, time_label = "Days since enrolment"))
flow_timeline <- function(data, title = NULL, time_label = NULL, breaks = NULL) {
  required <- c("lane", "label", "start", "end")
  if (!is.data.frame(data) || !nrow(data) || !all(required %in% names(data))) {
    stop("`data` must have rows and columns lane, label, start, and end.", call. = FALSE)
  }
  if (anyDuplicated(names(data))) stop("`data` must have unique column names.", call. = FALSE)
  text_vector <- function(x) is.character(x) && is.null(dim(x))
  nonblank <- function(x) text_vector(x) && !anyNA(x) && all(nzchar(trimws(x)))
  if (!nonblank(data$lane) || !nonblank(data$label)) {
    stop("Lane and label must contain nonempty text.", call. = FALSE)
  }
  type <- timeline_time_type(data$start)
  if (type == "invalid" || type != timeline_time_type(data$end) ||
      any(!is.finite(as.numeric(data$start))) || any(!is.finite(as.numeric(data$end)))) {
    stop("Start and end must be finite times of the same type.", call. = FALSE)
  }
  if (any(data$end < data$start)) {
    stop("End must be on or after start.", call. = FALSE)
  }
  kind <- ifelse(data$start == data$end, "event", "interval")
  if ("kind" %in% names(data)) {
    supplied <- data$kind
    if (!text_vector(supplied) || anyNA(supplied) ||
        any(supplied != kind & !(supplied == "gap" & kind == "interval"))) {
      stop("Kind must match the endpoints: event, interval, or a positive-length gap.",
           call. = FALSE)
    }
    kind <- supplied
  }
  detail <- if ("detail" %in% names(data)) data$detail else rep(NA_character_, nrow(data))
  if (!text_vector(detail)) stop("Detail must contain text.", call. = FALSE)
  if (!is.null(breaks) && (timeline_time_type(breaks) != type ||
                          any(!is.finite(as.numeric(breaks))))) {
    stop("Breaks must be finite and have the same time type as start and end.", call. = FALSE)
  }
  if (!is.null(title) && (length(title) != 1L || !nonblank(title))) {
    stop("Title must be one nonempty string.", call. = FALSE)
  }
  if (!is.null(time_label) && (length(time_label) != 1L || !nonblank(time_label))) {
    stop("Time label must be one nonempty string.", call. = FALSE)
  }
  data <- as.data.frame(data[required])
  data$kind <- kind
  data$detail <- detail
  lanes <- unique(data$lane)
  data <- data[order(match(data$lane, lanes), data$start), , drop = FALSE]
  time_label <- time_label %||% switch(type, offset = "Time since reference event",
                                       date = "Date", datetime = "Date and time (UTC)")
  structure(list(data = data, lanes = lanes, type = type, title = title,
                 time_label = time_label, breaks = breaks),
            class = "studydesignflow_timeline")
}

timeline_time_type <- function(x) {
  if (!is.null(dim(x))) return("invalid")
  if (inherits(x, "Date")) return("date")
  if (inherits(x, "POSIXct")) return("datetime")
  if (is.numeric(x) && !is.object(x)) return("offset")
  "invalid"
}

timeline_rows <- function(x) {
  data <- x$data
  data$midpoint <- data$start + (as.numeric(data$end) - as.numeric(data$start)) / 2
  span <- diff(range(as.numeric(c(data$start, data$end))))
  start <- as.numeric(data$start)
  end <- as.numeric(data$end)
  lines <- strwrap(description_line(data$label), width = 33, simplify = FALSE)
  data$plot_label <- vapply(lines, paste, character(1), collapse = "\n")
  label_width <- vapply(lines, function(z) max(nchar(z, type = "width")), integer(1))
  label_width <- label_width * span / 125
  label_left <- as.numeric(data$midpoint) - label_width / 2
  label_right <- as.numeric(data$midpoint) + label_width / 2
  lane_axis <- numeric(length(x$lanes))
  cursor <- 0
  data$row <- numeric(nrow(data))
  for (i in seq_along(x$lanes)) {
    items <- which(data$lane == x$lanes[i])
    last <- integer()
    for (j in items) {
      clear_time <- end[last] <= start[j] &
        (end[last] < start[j] | (data$kind[last] != "event" & data$kind[j] != "event"))
      clear_label <- label_right[last] + span / 90 < label_left[j]
      available <- which(clear_time & clear_label)
      row <- if (length(available)) available[1L] else length(last) + 1L
      last[row] <- j
      data$row[j] <- -(cursor + row - 1)
    }
    lane_axis[i] <- -(cursor + (length(last) - 1) / 2)
    cursor <- cursor + length(last) + 0.35
  }
  list(data = data, axis = lane_axis, rows = cursor, label_lines = max(lengths(lines)))
}

#' @export
autoplot.studydesignflow_timeline <- function(object, ...) {
  layout <- timeline_rows(object)
  d <- layout$data
  scale_x <- switch(object$type, offset = ggplot2::scale_x_continuous,
                    date = ggplot2::scale_x_date, datetime = ggplot2::scale_x_datetime)
  axis_args <- list(name = object$time_label, expand = ggplot2::expansion(mult = 0.18))
  if (object$type == "date") axis_args$date_labels <- "%Y-%m-%d"
  if (object$type == "datetime") axis_args$timezone <- "UTC"
  if (!is.null(object$breaks)) axis_args$breaks <- object$breaks
  p <- ggplot2::ggplot() +
    ggplot2::geom_rect(
      data = d[d$kind == "interval", , drop = FALSE],
      ggplot2::aes(xmin = .data$start, xmax = .data$end,
                   ymin = .data$row - 0.16, ymax = .data$row + 0.16),
      fill = "#326078", colour = "white", linewidth = 0.25
    ) +
    ggplot2::geom_rect(
      data = d[d$kind == "gap", , drop = FALSE],
      ggplot2::aes(xmin = .data$start, xmax = .data$end,
                   ymin = .data$row - 0.16, ymax = .data$row + 0.16),
      fill = "white", colour = "#454545", linetype = "dashed"
    ) +
    ggplot2::geom_point(
      data = d[d$kind == "event", , drop = FALSE],
      ggplot2::aes(x = .data$start, y = .data$row), shape = 18, size = 3
    ) +
    ggplot2::geom_text(data = d,
                      ggplot2::aes(x = .data$midpoint, y = .data$row + 0.23,
                                   label = .data$plot_label), vjust = 0, size = 3.2) +
    do.call(scale_x, axis_args) +
    ggplot2::scale_y_continuous(NULL, breaks = layout$axis, labels = object$lanes,
                                expand = ggplot2::expansion(add = c(0.38, 0.65))) +
    ggplot2::labs(title = object$title, alt = unclass(flow_describe(object))) +
    ggplot2::theme_minimal(base_size = 11) +
    ggplot2::theme(panel.grid.minor = ggplot2::element_blank(),
                   panel.grid.major.y = ggplot2::element_blank(),
                   axis.ticks.x = ggplot2::element_line(colour = "grey45"),
                   axis.text.y = ggplot2::element_text(colour = "grey15"))
  row_height <- 0.49 + (layout$label_lines - 1) * 0.15
  attr(p, "studydesignflow_size") <- c(width = 10, height = max(2.6, 1.4 + layout$rows * row_height))
  p
}

#' @export
plot.studydesignflow_timeline <- function(x, ...) {
  print(autoplot.studydesignflow_timeline(x, ...))
}

timeline_entries <- function(x) {
  d <- x$data
  time <- function(value) {
    switch(x$type, offset = format(value, trim = TRUE, digits = 16),
           date = format(value, "%Y-%m-%d"),
           datetime = paste0(sub("\\.?0+$", "", format(value, "%Y-%m-%d %H:%M:%OS6",
                                                       tz = "UTC")), " UTC"))
  }
  start <- time(d$start)
  end <- time(d$end)
  paste0(description_line(d$label), ifelse(d$kind == "gap", " (gap)", ""),
         ifelse(d$kind == "event", paste0(" at ", start),
                paste0(" from ", start, " to ", end)),
         ifelse(is.na(d$detail) | !nzchar(trimws(d$detail)), "",
                paste0(". ", description_line(d$detail))))
}

timeline_description_tree <- function(x) {
  entries <- timeline_entries(x)
  c(description_items(c(x$title, paste0("Time axis: ", x$time_label))),
    lapply(x$lanes, function(lane) {
      description_item(description_line(lane), description_items(entries[x$data$lane == lane]))
    }))
}
