# Targets belong to individual boxes and do not follow the flow's edges.
format_planned <- function(planned) {
  if (is.logical(planned) && all(is.na(planned))) {
    planned <- as.character(planned)
  }
  if (!is.null(planned) && !is.numeric(planned) && !is.character(planned)) {
    stop("`planned` must be numbers or text.", call. = FALSE)
  }
  format_n(planned)
}

set_planned <- function(x, ids, planned, side = FALSE) {
  vals <- recycle_values(format_planned(planned), length(ids), "planned")
  put_planned(x, ids, vals, side)
}

put_planned <- function(x, ids, vals, side = FALSE) {
  store <- if (side) "side_planned" else "planned"
  plans <- x[[store]] %||% character()
  plans[as.character(ids)] <- vals
  plans <- plans[!is.na(plans)]
  x[[store]] <- if (length(plans)) plans
  x
}

box_plans <- function(plans, ids) {
  unname((plans %||% character())[as.character(ids)])
}

planned_words <- function(planned, unit) {
  paste0("planned ", planned, if (!is.na(unit)) paste0(" ", unit))
}

# Insert a target before the default count. Keep custom formats intact, and
# add a separate line for a plan-only box or a format without a count line.
show_planned <- function(text, label, n, planned, unit, format) {
  if (is.na(planned)) return(text)
  prefix <- switch(format,
    "{label}\n(n = {n})" = paste0(label, "\n("),
    "{label} (n = {n})" = paste0(label, " (")
  )
  if (!is.na(n) && !is.null(prefix) && startsWith(text, prefix)) {
    return(paste0(prefix, planned_words(planned, NA_character_), "; ",
                  substring(text, nchar(prefix) + 1L)))
  }
  paste0(text, "\n(", planned_words(planned, unit), ")")
}
