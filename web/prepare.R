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
    all(file.copy(file.path("inst/examples", c("study-trial.csv", "study-review.csv")),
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

run_builder <- function(args) {
  mode <- if (length(args)) args[[1L]] else "serve"
  if (!mode %in% c("serve", "export")) stop("Use serve or export.", call. = FALSE)
  app <- stage_builder(tempfile("study-builder-"))
  on.exit(unlink(app, recursive = TRUE))

  if (mode == "serve") {
    port <- if (length(args) >= 2L) as.integer(args[[2L]]) else 8765L
    shiny::runApp(app, host = "127.0.0.1", port = port, launch.browser = FALSE)
  } else {
    if (length(args) != 2L) stop("Supply the static site output directory.", call. = FALSE)
    shinylive::export(app, args[[2L]], assets_version = "0.10.12")
    expand_webr_images(args[[2L]])
    stopifnot(file.copy("web/media", args[[2L]], recursive = TRUE, overwrite = TRUE))
    file.create(file.path(args[[2L]], ".nojekyll"))
  }
}

run_builder(commandArgs(trailingOnly = TRUE))
