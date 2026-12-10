# Run from the repository root with pkgload and the packages named in the
# selected catalog entries. The dataset packages are only for this gallery.
# Rscript --vanilla notes/textbook-examples.R docs/examples/textbook
# To reproduce the standalone review page, add the audit CSV as a second argument:
# Rscript --vanilla notes/textbook-examples.R dev/m10/examples dev/m10/audit/audit.csv
args <- commandArgs(TRUE)
if (!length(args) || length(args) > 2L) {
  stop("Usage: Rscript --vanilla notes/textbook-examples.R <output directory> [audit.csv]",
       call. = FALSE)
}
output <- args[1L]
include_audit <- length(args) == 2L

read_evidence <- function(file) utils::read.csv(file, encoding = "UTF-8")
catalog <- read_evidence("notes/textbook-designs.csv")
keys <- read_evidence("notes/textbook-keys.csv")
loader <- readLines("notes/textbook-designs.R", encoding = "UTF-8")
loader <- loader[seq.int(match("get_data <- function(s) {", loader), grep("^help_page <-", loader) - 1L)]
eval(parse(text = loader))

escape <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub('"', "&quot;", x, fixed = TRUE)
}
write_utf8 <- function(x, file) writeLines(enc2utf8(x), file, useBytes = TRUE)
section_link <- function(id, label) paste0('<a href="#', id, '">', escape(label), "</a>")
read_examples <- function(path) {
  code <- readLines(path, encoding = "UTF-8")
  expressions <- parse(text = code, keep.source = TRUE, encoding = "UTF-8")
  positions <- attr(expressions, "srcref")
  lapply(seq_along(expressions), function(i) {
    expr <- expressions[[i]]
    pos <- positions[[i]]
    stopifnot(identical(expr[[1L]], quote(example_case)), length(expr) == 4L,
              identical(expr[[4L]][[1L]], quote(`{`)))
    list(id = expr[[2L]], summary = expr[[3L]], code = expr[[4L]],
         lines = sub("^  ", "", code[seq.int(pos[1L] + 1L, pos[3L] - 1L)]))
  })
}
examples <- c(read_examples("notes/textbook-examples-AE.R"), read_examples("notes/textbook-examples-FJ.R"))
ids <- vapply(examples, `[[`, character(1), "id")
stopifnot(length(ids) == 30L, !anyDuplicated(ids), all(ids %in% catalog$id[catalog$tier == "core"]),
          all(ids %in% keys$id), setequal(substr(ids, 1L, 1L), LETTERS[1:10]))

designs <- catalog[match(ids, catalog$id), ]
data_packages <- unique(sub("::.*", "", designs$data))
if (dir.exists("dev/complib")) {
  .libPaths(c(.libPaths(), normalizePath("dev/complib")))
}
available <- vapply(c("pkgload", data_packages), function(package) {
  length(find.package(package, quiet = TRUE)) > 0L
}, logical(1))
if (!all(available)) {
  stop("Install these documentation build packages: ",
       paste(names(available)[!available], collapse = ", "), call. = FALSE)
}
suppressMessages(pkgload::load_all(quiet = TRUE, export_all = FALSE))
source("tests/testthat/helper-designs.R")

if (include_audit) {
  audit <- read_evidence(args[2L])
  stopifnot(nrow(audit) == 117L, identical(audit$id, catalog$id))
}
dir.create(file.path(output, "figures"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(output, "code"), recursive = TRUE, showWarnings = FALSE)
if (include_audit) {
  stopifnot(file.copy(args[2L], file.path(output, "textbook-audit.csv"), overwrite = TRUE))
}

evaluate_example <- function(example) {
  local <- new.env(parent = globalenv())
  id <- example$id
  design <- catalog[match(id, catalog$id), ]
  key <- keys[match(id, keys$id), ]
  x <- eval(example$code, local)
  if (inherits(x, "studydesignflow")) {
    problems <- flow_check(x)
    if (any(problems$level == "problem")) {
      stop(id, ": ", paste(problems$message[problems$level == "problem"], collapse = " | "))
    }
    layout <- flow_layout(x)
    if (crossings(layout) || boxes_overlap(all_boxes(layout))) {
      stop(id, ": boxes overlap or connectors cross a box.")
    }
  }
  plot <- autoplot(x)
  png <- paste0("figures/", id, ".png")
  script <- paste0("code/", id, ".R")
  flow_save(plot, file.path(output, png), dpi = 135)
  summary <- as.character(flow_describe(x))
  description <- flow_long_description(x, "html")
  stopifnot(file.exists(file.path(output, png)), nzchar(summary), nzchar(description))
  dataset_package <- sub("::.*", "", design$data)
  script_lines <- c(
    paste0("# ", design$design),
    paste0("# Requires studydesignflow and the ", dataset_package, " package."),
    paste0("# Run this script to save ", id, ".png to the working directory."),
    "library(studydesignflow)", "", loader, "",
    "diagram <- {",
    ifelse(nzchar(example$lines), paste0("  ", example$lines), ""),
    "}", "",
    paste0('flow_save(autoplot(diagram), "', id, '.png", dpi = 135)')
  )
  write_utf8(script_lines, file.path(output, script))
  cat(id, design$data, "rendered\n")
  c(paste0('<article id="', id, '"><h3>', escape(design$design), '</h3>'),
    paste0("<p>", escape(example$summary), "</p>"),
    '<dl class="facts">',
    paste0("<div><dt>Data</dt><dd><code>", escape(design$data), "</code></dd></div>"),
    paste0("<div><dt>Measurement unit</dt><dd>", escape(key$measured), "</dd></div>"),
    if (!is.na(key$open) && nzchar(key$open)) {
      paste0("<div><dt>Source limits</dt><dd>", escape(key$open), "</dd></div>")
    },
    '</dl>',
    paste0('<figure><a href="', png, '" aria-label="Open full-size figure for ', escape(design$design),
           '"><img src="', png, '" alt="', escape(summary), '" loading="lazy"></a></figure>'),
    '<details><summary>Written description</summary>', description, '</details>',
    '<h4>R code</h4>',
    '<div class="docs-code-panel">',
    paste0('<pre class="docs-code" tabindex="0"><code class="language-r">',
           paste(escape(script_lines), collapse = "\n"), '\n</code></pre>'),
    '</div>',
    paste0('<p><a href="', script, '" download>Download the R script for ', id, '</a></p>'),
    '</article>')
}
sections <- lapply(examples, evaluate_example)
families <- unique(designs$family)
family_id <- function(family) paste0("family-", tolower(substr(family, 1L, 1L)))
family_name <- function(family) substring(family, 4L)
topics <- unlist(lapply(families, function(family) {
  group <- designs$family == family
  c(paste0('<section id="', family_id(family), '"><h2>', escape(family_name(family)), '</h2>'),
    unlist(sections[group], use.names = FALSE), '</section>')
}), use.names = FALSE)

unsupported <- c(
  D05 = "A Latin square requires a row-by-column layout. A flow can state its balance rule in a note.",
  D07 = "A Graeco-Latin square requires a grid showing two allocations within rows and columns.",
  D10 = "Incomplete lattice balance requires the placement and pairings of the treatments across blocks.",
  D11 = "The full row-and-column pair balance of a lattice needs a field layout.",
  E04 = "Strip totals and the crossing rule can be stated. Locating the individual strips or crossings requires a field layout.",
  E05 = "A flow can show strips, crossings and subplots by count. The placement of individual subplots requires a field layout."
)
unsupported_rows <- vapply(names(unsupported), function(id) {
  label <- catalog$design[match(id, catalog$id)]
  paste0("<tr><th scope=\"row\">", escape(label), " (", id, ")</th><td>",
         escape(unsupported[[id]]), "</td></tr>")
}, character(1))

css <- c(
  'body{margin:0;background:#fbfcfd;color:#172934;font:1.03rem/1.6 system-ui,sans-serif}',
  'main{box-sizing:border-box;max-width:70rem;margin:auto;padding:2.5rem clamp(1rem,4vw,3.5rem) 5rem}',
  'h1,h2,h3{line-height:1.2;color:#163f54}h1{font-size:clamp(2rem,5vw,3.3rem);margin:0 0 .7rem}',
  'h2{font-size:1.65rem;border-bottom:2px solid #cedbe2;padding-bottom:.55rem;margin:3rem 0 1.2rem}h3{margin:.5rem 0}',
  'a{color:#075f7e;text-underline-offset:.15em}a:focus-visible,summary:focus-visible{outline:3px solid #20667b;outline-offset:3px}',
  'nav{border-block:1px solid #cedbe2;margin:1.8rem 0;padding:1rem 0}nav ul{padding-left:1.4rem;margin:.4rem 0}',
  'nav>ul{columns:2}nav>ul>li{break-inside:avoid;margin-bottom:.65rem}',
  'article{margin:1.1rem 0;padding:clamp(.8rem,3vw,1.5rem);background:white;border:1px solid #cedbe2;border-radius:.4rem}',
  '.facts{display:flex;gap:.75rem 1.5rem;flex-wrap:wrap;font-size:.93rem}.facts div{flex:1 1 12rem}.facts dd{margin:0}.facts dt{font-weight:650}',
  'pre{overflow:auto;background:#eef4f6;padding:.9rem;border-radius:.25rem;line-height:1.5}code{font-size:.9em;overflow-wrap:anywhere}',
  'figure{margin:1rem 0}img{display:block;max-width:100%;height:auto;margin:0 auto}summary{cursor:pointer;font-weight:600;color:#18495e}',
  'table{border-collapse:collapse;width:100%}th,td{padding:.55rem .6rem;text-align:left;border-bottom:1px solid #cedbe2;vertical-align:top}',
  '@media(max-width:40rem){nav>ul{columns:1}main{padding-top:1.4rem}}'
)
nav_items <- unlist(lapply(families, function(family) {
  group <- designs$family == family
  links <- mapply(section_link, designs$id[group], designs$design[group])
  c(paste0("<li>", section_link(family_id(family), family_name(family)), "<ul>"),
    paste0("<li>", links, "</li>"), "</ul></li>")
}), use.names = FALSE)
limits_title <- if (include_audit) "Diagram limits and audit" else "Diagram limits"
html <- c('<!doctype html>', '<html lang="en"><head><meta charset="utf-8">',
          '<meta name="viewport" content="width=device-width, initial-scale=1">',
          '<title>Textbook study designs | studydesignflow</title><style>', css, '</style>',
          if (!include_audit) c('<link rel="stylesheet" href="../../extra.css">',
                                '<script src="../../extra.js" defer></script>'),
          '</head><body class="docs-gallery"><main>',
          if (!include_audit) '<p><a href="../../index.html">studydesignflow documentation</a></p>',
          '<h1>Textbook study designs</h1>',
          '<p>Project contributors: Jerry Bannister, Yusuf Strong Mashat, and Esther Ben.</p>',
          '<p>R examples for showing how observations were sampled, assigned, grouped or measured.</p>',
          '<p>Install <code>studydesignflow</code> and the example&rsquo;s dataset package. Run the code shown below each figure to save its PNG.</p>',
          '<nav aria-label="Contents"><strong>Contents</strong><ul>', nav_items,
          paste0('<li>', section_link("limits", limits_title), '</li>'), '</ul></nav>',
          topics,
          paste0('<section id="limits"><h2>', limits_title, '</h2>'),
          if (include_audit) c(
            '<p>The accompanying audit gives the historical picture and description grades, current rendering results, and source limits for all 117 designs. Its historical grades come from reviews against the dataset help pages.</p>',
            '<p><a href="textbook-audit.csv">Download the full textbook audit (CSV)</a></p>'
          ),
          '<table><thead><tr><th scope="col">Design</th><th scope="col">What the current figure can show</th></tr></thead><tbody>',
          unsupported_rows, '</tbody></table></section>', '</main></body></html>')
write_utf8(html, file.path(output, "index.html"))
cat(length(examples), "examples in", length(families), "topic sections\n")
