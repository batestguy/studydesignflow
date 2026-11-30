# Pooling: several boxes merge into one --------------------------------------

#' Pool several boxes into one
#'
#' Merges boxes into a single new box, drawn with converging lines: a line
#' down from each source to a shared horizontal line, then one arrow into the
#' pooled box. Use it to join starting streams (for example the two columns
#' of a PRISMA 2020 flow diagram), or to pool the cells of a factorial design
#' for an analysis per level of one factor.
#'
#' By default all current end boxes (or all boxes in `from`) merge into one
#' box. With `over`, they are grouped by the box they sit under in an earlier
#' stage, one pool per group, as in [flow_apply()]. With `groups`, each
#' element of the list gives the boxes of one pool.
#'
#' Every pool needs at least two sources. A box listed in several `groups`
#' contributes to each of those pools. Pools with shared sources use
#' matching references in their source and destination boxes to show
#' membership. Separate pools use converging lines. In a flow with data,
#' the same row can appear in several pools and is counted once if those
#' pools are later pooled together.
#'
#' @inheritParams flow_apply
#' @param label Text for the pooled box(es): one value, or one per pool.
#' @param n,note Optional count and note: one value, or one per pool. In a
#'   flow with data (see [flow_start()]), a missing `n` is computed from the
#'   rows of the pooled boxes, also across data frames of different streams;
#'   a typed `n` always wins.
#' @param groups Optional list of vectors of box ids or labels, one vector
#'   per pool, e.g. `list(c("A", "B"), c("C", "D"))`. Labels match current
#'   end boxes. Cannot be combined with `over` or `from`.
#' @param over Optional name of an earlier stage: one pool per box of that
#'   stage, holding the current boxes under it.
#' @return The updated `studydesignflow`.
#' @export
#' @examples
#' flow_start(c("Records from databases", "Records from other sources"),
#'            n = c(1200, 80)) |>
#'   flow_pool("Screening", "Records screened", n = 1280)
#'
#' # one pool per level of the first factor of a 2 x 2 design
#' flow_start("Participants", n = 200) |>
#'   flow_split("Drug", c("Drug", "No drug"), n = 100) |>
#'   flow_split("Diet", c("Diet A", "Diet B"), n = 50) |>
#'   flow_pool("Pooled", "Pooled over diet", n = 100, over = "Drug")
#'
#' # B contributes to both analyses
#' flow_start(c("A", "B", "C"), n = c(30, 30, 40)) |>
#'   flow_pool("Analysis", c("A with B", "B with C"), n = c(60, 70),
#'             groups = list(c("A", "B"), c("B", "C")))
flow_pool <- function(.flow, stage, label, n = NULL, note = NULL,
                      groups = NULL, over = NULL, from = NULL,
                      row_label = NULL, events = NULL, unit = NULL,
                      count = NULL, details = NULL, kind = NULL,
                      planned = NULL) {
  check_flow(.flow)
  check_string(stage, "stage")
  check_details_arg(details)
  check_kind_arg(kind)
  if (!is.null(groups)) {
    if (!is.null(over) || !is.null(from)) {
      stop("Give `groups`, or `over`/`from`, not both.", call. = FALSE)
    }
    if (!is.list(groups) || length(groups) == 0) {
      stop("`groups` must be a list with one vector of box ids or labels ",
           "per pool.", call. = FALSE)
    }
    groups <- lapply(groups, function(g) resolve_targets(.flow, g))
  } else {
    targets <- resolve_targets(.flow, from)
    groups <- if (is.null(over)) list(targets) else
      group_over(.flow, targets, over)
  }
  small <- which(lengths(groups) < 2)
  if (length(small) > 0) {
    stop("Every pool needs at least two boxes; pool ", small[1],
         " has only \"", .flow$nodes$label[.flow$nodes$id == groups[[small[1]]]],
         "\".", call. = FALSE)
  }
  x <- attach_per_group(.flow, stage, label, n, note, over, NULL, "pool",
                        "all", pick_row_label(row_label, stage),
                        groups = groups, join = "pool", events = events,
                        unit = unit, count = count, planned = planned)
  add_kind(add_details(x, details), kind)
}

# The edges of pools that share at least one source in their own stage.
shared_pool_edges <- function(x) {
  pool <- x$edges[x$edges$kind == "pool", , drop = FALSE]
  pool$stage <- x$nodes$stage[match(pool$to, x$nodes$id)]
  if (!nrow(pool)) return(pool)
  key <- paste(pool$stage, pool$from)
  reused <- duplicated(key) | duplicated(key, fromLast = TRUE)
  pool[pool$to %in% pool$to[reused], , drop = FALSE]
}

# Label corresponding endpoints where a single drawn bus would be ambiguous.
pool_reference_notes <- function(nd, shared) {
  destinations <- unique(shared$to)
  refs <- stats::setNames(paste0("[P", seq_along(destinations), "]"), destinations)
  for (i in which(nd$id %in% c(shared$from, destinations))) {
    id <- nd$id[i]
    sent <- unname(refs[as.character(shared$to[shared$from == id])])
    notes <- c(if (id %in% destinations) paste("Pool", refs[[as.character(id)]]),
               if (length(sent)) strwrap(paste("Feeds", and_list(sent)), width = 42),
               if (!is.na(nd$note[i])) nd$note[i])
    nd$note[i] <- paste(notes, collapse = "\n")
  }
  nd
}

# A later pool can receive records that travelled through different pools
# fed by the same source. The counts alone do not establish how many overlap.
may_share_pooled_units <- function(x, src, shared) {
  if (!nrow(shared) || length(src) < 2L) return(FALSE)
  paths <- lapply(src, function(id) intersect(c(id, node_upstream(x, id)), shared$to))
  if (sum(lengths(paths) > 0L) < 2L) return(FALSE)
  pools <- split(shared$to, paste(shared$stage, shared$from))
  any(vapply(pools[lengths(pools) > 1L], function(ids) {
    via <- lapply(paths, function(path) intersect(ids, path))
    via <- via[lengths(via) > 0L]
    length(via) > 1L && length(unique(unlist(via, use.names = FALSE))) > 1L
  }, logical(1)))
}
