# Re-render and check all 117 archived textbook designs on the current package.
# Rscript --vanilla notes/textbook-current-audit.R dev/m10/audit
args <- commandArgs(TRUE)
stopifnot(length(args) %in% 1:2)
out <- args[1L]
dir.create(file.path(out, "figures"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out, "descriptions"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(out, "short"), recursive = TRUE, showWarnings = FALSE)
source("tests/testthat/helper-designs.R")

read_evidence <- function(file) utils::read.csv(file.path("notes", file), encoding = "UTF-8")
catalog <- read_evidence("textbook-designs.csv")
keys <- do.call(rbind, lapply(c("textbook-keys.csv", "textbook-ext-keys-AF.csv",
                               "textbook-ext-keys-GK.csv"), read_evidence))
core <- read_evidence("textbook-grades.csv")
core$code_picture <- core$code
core$code_description <- ifelse(is.na(core$description), NA_character_,
                                sub("^X", "T", core$code))
other <- read_evidence("textbook-ext-grades.csv")
other <- merge(other[other$kind == "picture", c("id", "version", "grade", "why", "code")],
               other[other$kind == "description", c("id", "version", "grade", "why", "code")],
               by = c("id", "version"), all.x = TRUE, suffixes = c("_picture", "_description"))
names(other)[names(other) == "grade_picture"] <- "picture"
names(other)[names(other) == "grade_description"] <- "description"
grades <- rbind(core[names(other)], other)
stopifnot(nrow(catalog) == 117L, !anyDuplicated(catalog$id), !anyDuplicated(keys$id),
          setequal(catalog$id, keys$id), setequal(catalog$id, grades$id),
          !anyDuplicated(grades[c("id", "version")]))

load_definitions <- function(file, end, package_dir = ".") {
  source <- readLines(file.path("notes", file), encoding = "UTF-8")
  start <- match("D <- list()", source)
  last <- grep(end, source)
  setup <- source[grepl("^\\.libPaths|^suppressMessages|^src <-|^eval", source)]
  setup <- sub("pkgload::load_all(quiet", "pkgload::load_all(package_dir, quiet", setup, fixed = TRUE)
  env <- new.env()
  stopifnot(!is.na(start), length(last) == 1L, last > start)
  eval(parse(text = c(setup, source[seq.int(start, last - 1L)])), env)
  env
}
core_objects <- load_definitions("textbook-core.R", "^# Codes ")
early <- load_definitions("textbook-ext-AF.R", "^# Checks ")
later <- load_definitions("textbook-ext-GK.R", "^# Number check")
objects <- c(core_objects$D, early$D, later$D)
stopifnot(setequal(names(objects), catalog$id), !anyDuplicated(names(objects)))

regrade <- readLines("notes/textbook-core-regrade.R", encoding = "UTF-8")
start <- match("revised <- list()", regrade)
end <- grep("^archive <-", regrade)
stopifnot(!is.na(start), length(end) == 1L)
eval(parse(text = regrade[seq.int(start, end - 1L)]), core_objects)
revised <- core_objects$revised

# The archived strip-split schematic compared strips with replicates at a split.
# Create the strip counts in a measurement stage before separating the orientations.
strips <- early$get_data("agridat::gomez.stripsplitplot")
strip_counts <- c(nrow(unique(strips[c("rep", "gen")])),
                  nrow(unique(strips[c("rep", "nitro")])))
crossing_count <- nrow(unique(strips[c("rep", "gen", "nitro")]))
planting <- table(strips$planting)
strip_split <- flow_start("Replicates", n = length(unique(strips$rep)), unit = "replicates") |>
  flow_apply("Within each replicate", "Strips", n = sum(strip_counts), unit = "strips") |>
  flow_split("Orientation", c("Genotype strips", "Nitrogen strips"), n = strip_counts) |>
  flow_pool("Each genotype by each nitrogen strip within a replicate", "Crossings",
            n = crossing_count, unit = "crossings") |>
  flow_apply("Within each crossing", "Subplots", n = sum(planting), unit = "subplots") |>
  flow_split("Planting method", c("Broadcast", "Transplanted"), n = as.integer(planting)) |>
  flow_outcome("Measured", "Subplot yield")

polymer <- early$po
polymer_boxes <- table(unique(polymer[c("lot", "box")])$box)
polymer_preps <- table(unique(polymer[c("lot", "box", "prep")])$box)
polymer_tests <- table(polymer$box)
polymer_flow <- flow_start("Lots", n = early$po_lots, unit = "lots") |>
  flow_apply("Boxes sampled", "Two boxes per lot", n = sum(polymer_boxes), unit = "boxes") |>
  flow_split("Box within each lot", c("First box", "Second box"), n = as.integer(polymer_boxes)) |>
  flow_apply("Preparations", c("Two per first box", "One per second box"),
             n = as.integer(polymer_preps), unit = "preparations") |>
  flow_apply("Strength tests", c("Two tests on one preparation\nOne test on the other",
                                  "One test per preparation"),
             n = as.integer(polymer_tests), unit = "tests") |>
  flow_outcome("Measured", "Polymer strength")

school_program <- table(early$f11$B, early$f11$A)
stopifnot(all(school_program == early$f11_cell))
program_flow <- flow_start("Public high schools") |>
  flow_select("Schools selected", "Public high schools", n = nrow(school_program),
              unit = "schools", method = "random") |>
  flow_apply("Volunteers", "Ten juniors per school", n = sum(school_program), unit = "students") |>
  flow_split("Program recorded", c("Computer-based", "Paper and pencil"),
             n = as.integer(colSums(school_program)),
             note = "Five students per program in every school.\nThe source gives conflicting assignment accounts.") |>
  flow_outcome("Measured", "ACT score")

clinic_counts <- later$pc[, c("A", "P")]
clinic_flow <- flow_start("Patients", n = sum(clinic_counts), unit = "patients") |>
  flow_assign("Treatment", c("Active", "Placebo"), n = as.integer(colSums(clinic_counts)),
              method = "random", note = "Randomisation scope by clinic unreported") |>
  flow_split("Clinic recorded", c("Clinic 1", "Clinic 2"),
             n = lapply(seq_len(ncol(clinic_counts)), function(i) as.integer(clinic_counts[, i])),
             note = "Patient numbers restart in each clinic") |>
  flow_outcome("Measured", "Breathing status at baseline\nand at each of four visits")

audit_revisions <- list(E05 = strip_split, F04 = polymer_flow, F11 = program_flow, H08 = clinic_flow)
audit_evidence <- c(
  E05 = "Revised schematic; field placement still requires a grid",
  F04 = "Units named for boxes, preparations and tests within each lot",
  F11 = "Observed school-program cells; assignment accounts conflict",
  H08 = "Treatment randomisation shown without assuming assignment within clinic"
)

audit_one <- function(id) {
  rows <- grades[grades$id == id, ]
  # Prefer evidence from the same version, then the best observed picture.
  rank <- function(grade) match(grade, c("T", "I", "M"), nomatch = 4L)
  row <- rows[order(!(rows$picture %in% "T" & rows$description %in% "T"),
                    rank(rows$picture), rank(rows$description))[1L], ]
  version <- row$version
  use_revision <- id %in% names(revised)
  use_audit_revision <- id %in% names(audit_revisions)
  x <- if (use_audit_revision) audit_revisions[[id]] else if (use_revision) revised[[id]] else objects[[id]][[version]]
  method_only <- identical(row$why_picture, "method") && row$description %in% "T"
  limitations <- c(row$why_picture, row$why_description)
  limitations <- unique(limitations[!is.na(limitations) & nzchar(limitations)])
  entry <- data.frame(id = id, current_version = if (use_audit_revision) "Current audit revision"
                        else if (use_revision) "Milestone 7 revision" else version,
                      archived_version = version, archived_picture_code = row$code_picture,
                      archived_description_code = row$code_description, picture_grade = row$picture,
                      description_grade = row$description,
                      archived_limitations = paste(limitations, collapse = " | "),
                      current_evidence = if (use_audit_revision) unname(audit_evidence[id])
                        else if (use_revision) "Focused milestone 7 review"
                        else if (method_only) "Method changed since blind review"
                        else if (row$picture %in% "T" && row$description %in% "T") "Paired historical true grades"
                        else "Historical grades with a limitation",
                      width_inches = NA_real_, height_inches = NA_real_, count_problems = NA_integer_,
                      box_overlap = NA, connector_through_box = NA,
                      current_count_detail = "", rendered = FALSE, render_error = "")
  tryCatch({
    if (is.null(x)) stop("The archived definition contains no drawable version.")
    plot <- autoplot(x)
    size <- attr(plot, "studydesignflow_size")
    problems <- flow_check(x)
    layout <- flow_layout(x)
    if (method_only && !use_audit_revision && !use_revision && !any(!is.na(layout$row_labels$method))) {
      entry$current_evidence <- "Method still absent from row labels"
    }
    entry$width_inches <- round(size[["width"]], 2L)
    entry$height_inches <- round(size[["height"]], 2L)
    entry$count_problems <- sum(problems$level == "problem")
    entry$box_overlap <- boxes_overlap(all_boxes(layout))
    entry$connector_through_box <- crossings(layout)
    entry$current_count_detail <- paste(problems$message[problems$level == "problem"], collapse = " | ")
    flow_save(plot, file.path(out, "figures", paste0(id, ".png")), dpi = 105)
    description <- flow_long_description(x)
    stopifnot(is.character(description), nzchar(description))
    writeLines(enc2utf8(description), file.path(out, "descriptions", paste0(id, ".txt")), useBytes = TRUE)
    writeLines(enc2utf8(as.character(flow_describe(x))),
               file.path(out, "short", paste0(id, ".txt")), useBytes = TRUE)
    entry$rendered <- TRUE
    entry
  }, error = function(e) {
    entry$render_error <- conditionMessage(e)
    entry
  })
}
results <- do.call(rbind, lapply(catalog$id, audit_one))

if (length(args) == 2L) {
  # Replay the matching historical version when the two source trees are available.
  # PNG identity is a conservative check. A changed image retains its prior grade.
  baseline <- normalizePath(args[2L], mustWork = TRUE)
  reference_dir <- file.path(out, "archive-replay")
  dir.create(reference_dir, recursive = TRUE, showWarnings = FALSE)
  replay <- function(group, definitions) {
    pkgload::unload("studydesignflow")
    package_dir <- file.path(baseline, group)
    versions <- do.call(c, lapply(definitions, function(definition) {
      load_definitions(definition[1L], definition[2L], package_dir)$D
    }))
    indices <- which(results$id %in% names(versions))
    for (i in indices) {
      id <- results$id[i]
      x <- versions[[id]][[results$archived_version[i]]]
      old_image <- file.path(reference_dir, paste0(id, ".png"))
      old_text <- file.path(reference_dir, paste0(id, ".txt"))
      flow_save(x, old_image, dpi = 105)
      writeLines(enc2utf8(as.character(flow_describe(x))), old_text, useBytes = TRUE)
    }
  }
  replay("core", list(c("textbook-core.R", "^# Codes ")))
  replay("extended", list(c("textbook-ext-AF.R", "^# Checks "),
                          c("textbook-ext-GK.R", "^# Number check")))
  id <- results$id
  same_file <- function(left, right) {
    unname(tools::md5sum(left)) == unname(tools::md5sum(right))
  }
  png <- paste0(id, ".png")
  txt <- paste0(id, ".txt")
  results$picture_matches_archive <- same_file(file.path(reference_dir, png), file.path(out, "figures", png))
  results$description_matches_archive <- same_file(file.path(reference_dir, txt), file.path(out, "short", txt))
  transferred <- results$picture_matches_archive & results$description_matches_archive &
    results$picture_grade %in% "T" & results$description_grade %in% "T"
  results$current_evidence[which(transferred)] <- "Current picture and short description match paired true archive"
  cat(sum(transferred, na.rm = TRUE), "current versions reproduce their paired true archive.\n")
}
source_rows <- keys[match(results$id, keys$id), c("source", "assigned", "measured", "nested", "crossed", "repeats", "open", "agrees")]
catalog_rows <- catalog[match(results$id, catalog$id), c("family", "tier", "design", "data", "facts")]
results <- cbind(results["id"], catalog_rows, source_rows, results[-1L])
utils::write.csv(results, file.path(out, "audit.csv"), row.names = FALSE, fileEncoding = "UTF-8")
print(table(results$current_evidence, results$rendered))
cat(sum(results$rendered), "of", nrow(results), "designs rendered with current descriptions.\n")
problems <- results[!results$rendered | results$count_problems > 0L |
                      results$box_overlap | results$connector_through_box,
                    c("id", "count_problems", "box_overlap", "connector_through_box",
                      "current_count_detail", "render_error")]
if (nrow(problems)) print(problems, row.names = FALSE)
