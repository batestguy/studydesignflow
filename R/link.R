#' Document a link between two sources
#'
#' Draws unmatched records beside each of two end boxes and joins the two
#' sources into one box that counts linked pairs. The linked box also shows
#' how many different records matched on each side. One record can occur in
#' several pairs. Report known linkage errors separately in `errors`.
#'
#' With `by`, records still available in each source are compared by exact
#' key values. Incomplete keys remain unmatched. A key may repeat on one
#' side, and a key repeated on both sides must be resolved first. Supply
#' counts directly to document linkage carried out by another method.
#'
#' @param .flow A flow from [flow_start()].
#' @param stage Unique name for the linkage stage.
#' @param label Label of the linked-pair box.
#' @param from Two current end boxes, as ids or labels, in left/right input
#'   order. If omitted, the flow must have exactly two end boxes.
#'   Source counts must represent records, with one record per row in a
#'   flow with data.
#' @param by,right_by Character vectors of matching key columns, in the same
#'   order. `right_by` defaults to the same names as `by`.
#' @param n Number of linked pairs in a reported linkage.
#' @param planned Optional planned number of linked pairs (see [flow_split()]).
#' @param matched,unmatched For a reported linkage, two counts each, in the
#'   order of `from`. Use `NA_character_` for an unavailable count.
#' @param method Optional text describing how records were linked, or adding
#'   context to the exact-key method when `by` is supplied.
#' @param errors Optional text reporting linkage error estimates and how they
#'   were obtained.
#' @return A `studydesignflow` object. For key-based linkage, [flow_data()]
#'   retrieves the original matched and unmatched rows. Use `pairs = TRUE`
#'   on the linked box to retrieve the original row numbers in each pair.
#'   To run data-backed steps on the paired records, start a new flow from
#'   the joined data frame.
#' @export
#' @examples
#' registry <- data.frame(id = c("A", "B", "C"))
#' visits <- data.frame(person = c("A", "A", "B", "D"))
#' d <- flow_start(c("Registry", "Visits"), data = list(registry, visits)) |>
#'   flow_link(by = "id", right_by = "person")
#' flow_data(d, "Linked records", pairs = TRUE)
flow_link <- function(.flow, stage = "Linkage", label = "Linked records",
                      from = NULL, by = NULL, right_by = by, n = NULL,
                      matched = NULL, unmatched = NULL, method = NULL,
                      errors = NULL, planned = NULL) {
  check_flow(.flow)
  check_string(stage, "stage")
  check_string(label, "label")
  if (is.null(from)) {
    targets <- .flow$leaves
  } else {
    targets <- lapply(from, function(box) resolve_targets(.flow, box))
    if (any(lengths(targets) != 1L)) {
      stop("Each input must identify one box. Use box ids for repeated labels.",
           call. = FALSE)
    }
    targets <- unlist(targets)
  }
  if (length(targets) != 2L || anyDuplicated(targets) ||
      !all(targets %in% .flow$leaves)) {
    stop("Linkage needs two distinct current end boxes.", call. = FALSE)
  }
  if (has_data(.flow) && any(!is.na(box_count_cols(.flow)[as.character(targets)]))) {
    stop("Linkage needs source boxes that count records (rows).", call. = FALSE)
  }
  labels <- unname(unique_names(.flow, identity)[as.character(targets)])
  if (anyDuplicated(labels)) labels <- paste0(labels, " (box ", targets, ")")
  if (!is.null(method)) check_string(method, "method")
  if (!is.null(errors)) check_string(errors, "errors")
  computed <- NULL
  if (is.null(by)) {
    if (!is.null(right_by)) stop("Give `by` with `right_by`.", call. = FALSE)
    n <- link_counts(n, 1L, "n")
    matched <- link_counts(matched, 2L, "matched")
    unmatched <- link_counts(unmatched, 2L, "unmatched")
  } else {
    if (!is.null(n) || !is.null(matched) || !is.null(unmatched)) {
      stop("With `by`, linkage counts are computed from the data.", call. = FALSE)
    }
    computed <- link_from_data(.flow, targets, by, right_by)
    n <- nrow(computed$pairs)
    matched <- lengths(computed$matched)
    unmatched <- lengths(computed$unmatched)
    method <- if (is.null(method)) "exact key matching" else
      paste0("exact key matching: ", method)
  }
  matched <- format_n(matched)
  matched_text <- ifelse(is.na(matched), "matched count unavailable",
                         paste(matched, "matched"))
  note <- paste(c(paste0(labels, ": ", matched_text),
                  if (!is.null(errors)) paste0("Reported linkage error: ", errors)),
                collapse = "\n")
  x <- flow_exclude(.flow, label = paste("Unmatched from", labels),
                    n = unmatched, from = targets)
  if (!is.null(computed)) {
    side_ids <- utils::tail(x$side$id, 2L)
    x$data$rows$side[as.character(side_ids)] <- computed$unmatched
    x$data$rows$left[as.character(targets)] <- computed$matched
  }
  x <- attach_per_group(x, stage, label, n, note, NULL, NULL, "link", "all",
                        method = method %||% NA_character_, groups = list(targets),
                        join = "link", unit = "linked pairs",
                        planned = planned)
  id <- as.character(utils::tail(x$nodes$id, 1L))
  x$links[[id]] <- list(matched = matched, pairs = computed$pairs,
                        source = computed$source)
  if (!is.null(computed)) {
    # Keep the participating source rows for inspection. Automatic downstream
    # counts must not treat their union as rows of the joined data.
    x$data$rows$box[[id]] <- sort(unlist(computed$matched, use.names = FALSE))
  }
  x
}

link_counts <- function(value, size, arg) {
  if (length(value) != size || (!is.numeric(value) && !is.character(value)) ||
      (is.numeric(value) && any(!is.na(value) &
         (!is.finite(value) | value < 0 | value != floor(value))))) {
    stop("Give ", size, if (size == 1L) " count" else " counts",
         " in `", arg, "` as non-negative whole numbers or text.", call. = FALSE)
  }
  unname(value)
}

link_from_data <- function(x, targets, by, right_by) {
  need_data(x, "by")
  rows <- rows_of_targets(x, targets, "Linkage")
  roots <- x$nodes$id[x$nodes$stage == x$stages$id[1L]]
  source <- lapply(targets, function(id) which(roots %in% c(id, node_upstream(x, id))))
  if (any(lengths(source) != 1L) || anyDuplicated(unlist(source))) {
    stop("Key-based linkage needs two boxes from different source data frames.",
         call. = FALSE)
  }
  source <- unlist(source)
  local <- Map(function(r, k) r - x$data$offsets[k], rows, source)
  inputs <- Map(function(r, k) x$data$sources[[k]][r, , drop = FALSE], local, source)
  linked <- link_rows(inputs[[1L]], inputs[[2L]], by, right_by)
  list(pairs = data.frame(left = local[[1L]][linked$pairs$left],
                          right = local[[2L]][linked$pairs$right]),
       source = source,
       matched = Map(function(r, p) r[sort(unique(p))], rows, linked$pairs),
       unmatched = list(rows[[1L]][linked$left_unmatched],
                        rows[[2L]][linked$right_unmatched]))
}

# Match complete exact keys and retain row positions from both inputs. A
# source record can appear in several pairs, so the pair count can be larger
# than the number of matched records in that source.
link_rows <- function(left, right, left_by, right_by = left_by) {
  left_keys <- link_key_columns(left, left_by, "left")
  right_keys <- link_key_columns(right, right_by, "right")
  if (length(left_keys) != length(right_keys)) {
    stop("The left and right keys must have the same number of columns.",
         call. = FALSE)
  }

  complete_rows <- function(keys) which(!Reduce(`|`, lapply(keys, is.na)))
  left_rows <- complete_rows(left_keys)
  right_rows <- complete_rows(right_keys)
  # Match each column against the left values before combining columns.
  # Integer codes make the separator unambiguous, even in arbitrary text keys.
  codes <- lapply(seq_along(left_keys), function(i) {
    a <- left_keys[[i]]
    b <- right_keys[[i]]
    same_time_class <- identical(class(a), class(b)) &&
      inherits(a, c("Date", "POSIXct"))
    if (same_time_class || (is.numeric(a) && is.numeric(b) &&
                            !is.object(a) && !is.object(b))) {
      a <- as.double(a)
      b <- as.double(b)
    }
    if (!identical(class(a), class(b)) || !identical(typeof(a), typeof(b))) {
      stop("Key column ", i, " must have compatible types on both sides.",
           call. = FALSE)
    }
    a <- a[left_rows]
    list(left = match(a, a), right = match(b[right_rows], a, nomatch = 0L))
  })
  tuple <- function(side) {
    do.call(paste, c(lapply(codes, `[[`, side), sep = ":", recycle0 = TRUE))
  }
  left_id <- tuple("left")
  right_id <- tuple("right")

  if (any(left_id[duplicated(left_id)] %in% right_id[duplicated(right_id)])) {
    stop("A key matches multiple records on both sides. Resolve the ",
         "many-to-many match before documenting it.", call. = FALSE)
  }
  pairs <- merge(data.frame(key = left_id, left = left_rows),
                 data.frame(key = right_id, right = right_rows),
                 by = "key", sort = FALSE)
  pairs <- pairs[order(pairs$left, pairs$right), c("left", "right")]
  rownames(pairs) <- NULL
  list(pairs = pairs,
       left_unmatched = setdiff(seq_len(nrow(left)), pairs$left),
       right_unmatched = setdiff(seq_len(nrow(right)), pairs$right))
}

link_key_columns <- function(data, by, side) {
  if (!is.data.frame(data) || !is.character(by) || !length(by) ||
      anyNA(by) || any(!nzchar(by)) || anyDuplicated(by) ||
      !all(by %in% names(data)) || anyDuplicated(names(data)[names(data) %in% by])) {
    stop("Give distinct, existing key columns for the ", side, " data frame.",
         call. = FALSE)
  }
  keys <- lapply(by, function(column) data[[column]])
  supported <- vapply(keys, function(x) {
    is.null(dim(x)) && (is.factor(x) || inherits(x, c("Date", "POSIXct")) ||
      (!is.object(x) && typeof(x) %in% c("character", "logical", "integer", "double")))
  }, logical(1))
  if (!all(supported)) {
    stop("The ", side, " key columns must be character, logical, numeric, ",
         "factor, Date, or POSIXct vectors.", call. = FALSE)
  }
  lapply(keys, function(x) {
    if (is.factor(x)) x <- as.character(x)
    if (is.character(x) && any(Encoding(x) == "bytes")) {
      stop("Convert the ", side, " text keys from byte encoding before linking.",
           call. = FALSE)
    }
    x
  })
}
