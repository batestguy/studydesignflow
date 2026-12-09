# Run from the package root. Stage the same R sources for local and browser use.
stage_builder <- function(destination) {
  if (file.exists(destination)) {
    stop("Choose a new app staging directory.", call. = FALSE)
  }
  dir.create(destination, recursive = TRUE)
  dir.create(file.path(destination, "engine"))
  dir.create(file.path(destination, "examples"))
  stopifnot(
    all(file.copy(c("web/app.R", "web/www", "LICENSE.md"), destination, recursive = TRUE)),
    all(file.copy(list.files("R", pattern = "[.]R$", full.names = TRUE),
                  file.path(destination, "engine"))),
    all(file.copy(file.path("inst/examples", c("study-trial.csv", "study-review.csv",
                                                "study-survey.csv", "study-partition.csv")),
                  file.path(destination, "examples")))
  )
  normalizePath(destination, winslash = "/")
}

expand_webr_images <- function(site) {
  # WebR 0.6.0 can fail while mounting the compressed filesystem images in
  # Chromium. The same mount supports uncompressed images via the metadata.
  runtime <- file.path(site, "shinylive", "webr")
  images <- list.files(runtime, pattern = "[.]js[.]metadata$",
                       recursive = TRUE, full.names = TRUE)
  for (file in images) {
    metadata <- jsonlite::read_json(file)
    if (!isTRUE(metadata$gzip)) next
    image <- sub("[.]js[.]metadata$", ".data", file)
    compressed <- paste0(image, ".gz")
    bytes <- readBin(compressed, "raw", n = file.size(compressed))
    writeBin(memDecompress(bytes, type = "gzip"), image)
    metadata$gzip <- FALSE
    jsonlite::write_json(metadata, file, auto_unbox = TRUE)
  }
}

add_documentation_link <- function(site) {
  file <- file.path(site, "index.html")
  page <- readLines(file, warn = FALSE, encoding = "UTF-8")
  body <- which(trimws(page) == "<body>")
  stopifnot(length(body) == 1L)
  page <- sub("<title>Shiny App</title>", "<title>Study design builder</title>",
              page, fixed = TRUE)
  page <- sub("height: 100vh; width: 100vw", "height: calc(100vh - 44px); width: 100%",
              page, fixed = TRUE)
  navigation <- paste0(
    '<nav aria-label="Documentation" style="box-sizing:border-box;height:44px;',
    'padding:10px 16px;background:#eef3ef;color:#1b5746;font:16px/24px system-ui,sans-serif">',
    '<a href="../" style="color:inherit;text-decoration:underline">Package documentation</a></nav>'
  )
  writeLines(enc2utf8(append(page, navigation, after = body)), file, useBytes = TRUE)
}

run_builder <- function(args) {
  mode <- if (length(args)) args[[1L]] else "serve"
  if (!mode %in% c("serve", "export")) stop("Use serve or export.", call. = FALSE)
  app <- stage_builder(tempfile("study-builder-"))
  on.exit(unlink(app, recursive = TRUE))

  if (mode == "serve") {
    port <- if (length(args) >= 2L) as.integer(args[[2L]]) else 8765L
    shiny::runApp(app, host = "127.0.0.1", port = port, launch.browser = FALSE)
  } else {
    combined <- length(args) == 3L && identical(args[3L], "--with-documentation")
    if (length(args) != 2L && !combined) {
      stop("Supply the static site output directory and optionally --with-documentation.",
           call. = FALSE)
    }
    shinylive::export(app, args[[2L]], assets_version = "0.10.12")
    expand_webr_images(args[[2L]])
    if (combined) {
      add_documentation_link(args[[2L]])
    } else {
      stopifnot(file.copy("web/media", args[[2L]], recursive = TRUE, overwrite = TRUE))
    }
    file.create(file.path(args[[2L]], ".nojekyll"))
  }
}

run_builder(commandArgs(trailingOnly = TRUE))
