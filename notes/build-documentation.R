# Run from the repository root. See notes/documentation-handoff.md for tools.
link_reference <- function(destination, topics, exports) {
  stopifnot(!anyDuplicated(topics$fun), setequal(topics$fun, exports))
  topics <- rbind(topics, data.frame(
    fun = NA_character_,
    reference = c("autoplot.studydesignflow", "autoplot.studydesignflow_grid"),
    article = c("share-diagrams", "time-and-evaluation"),
    section = c("style", "folds"),
    title = c("Fit and style the diagram", "Read a fold grid")
  ))

  for (i in seq_len(nrow(topics))) {
    topic <- topics[i, ]
    guide <- paste0(topic$article, ".html")
    guide_html <- xml2::read_html(file.path(destination, "articles", guide))
    stopifnot(topic$section %in% xml2::xml_attr(xml2::xml_find_all(guide_html, "//*[@id]"), "id"))

    path <- file.path(destination, "reference", paste0(topic$reference, ".html"))
    page <- xml2::read_html(path)
    main <- xml2::xml_find_first(page, "//main")
    stopifnot(!inherits(main, "xml_missing"))
    xml2::xml_remove(xml2::xml_find_all(main, "./p[@class='worked-guide']"))
    link_block <- xml2::xml_add_child(main, "p", class = "worked-guide")
    xml2::xml_add_child(link_block, "strong", "Worked guide ")
    xml2::xml_add_child(link_block, "a", topic$title,
                        href = paste0("../articles/", guide, "#", topic$section))
    xml2::write_html(page, path)
  }
}

add_home_walkthrough <- function(destination) {
  path <- file.path(destination, "index.html")
  page <- xml2::read_html(path)
  player <- xml2::xml_find_first(page, "//*[@id='study-watch-player']")
  transcript <- xml2::xml_find_first(page, "//*[@id='study-watch-transcript']")
  stopifnot(!inherits(player, "xml_missing"), !inherits(transcript, "xml_missing"))
  xml2::xml_set_attr(transcript, "href", "articles/walkthrough.html#transcript")
  xml2::xml_set_text(transcript, "Read the transcript and chapter list")
  xml2::xml_remove(xml2::xml_children(player))
  video <- xml2::xml_add_child(
    player, "video",
    controls = "controls", preload = "none", width = "800", height = "450",
    poster = "media/studydesignflow-walkthrough-poster.png",
    src = "media/studydesignflow-walkthrough.mp4",
    `aria-label` = "Captioned studydesignflow walkthrough"
  )
  xml2::xml_add_child(
    video, "track", kind = "captions", srclang = "en", label = "English",
    src = "media/studydesignflow-walkthrough.vtt"
  )
  xml2::xml_add_child(
    video, "a", "Download the walkthrough", href = "media/studydesignflow-walkthrough.mp4"
  )
  paper_player <- xml2::xml_find_first(page, "//*[@id='study-paper-player']")
  if (!inherits(paper_player, "xml_missing")) {
    xml2::xml_remove(xml2::xml_children(paper_player))
    paper_video <- xml2::xml_add_child(
      paper_player, "video",
      controls = "controls", preload = "none", width = "800", height = "450",
      poster = "media/studydesignflow-paper-scroll-poster.png",
      src = "media/studydesignflow-paper-scroll.mp4",
      `aria-label` = "Caption-free scroll through the submitted paper (about 2 minutes)"
    )
    xml2::xml_add_child(
      paper_video, "a", "Download the paper film",
      href = "media/studydesignflow-paper-scroll.mp4"
    )
  }
  xml2::write_html(page, path)
}

build_documentation <- function(args = commandArgs(TRUE)) {
  project <- getwd()
  with_builder <- "--with-builder" %in% args
  output <- setdiff(args, "--with-builder")
  if (length(output) > 1L || any(startsWith(output, "--"))) {
    stop("Usage: Rscript --vanilla notes/build-documentation.R [--with-builder] [output-directory]",
         call. = FALSE)
  }
  destination <- as.character(fs::path_abs(if (length(output)) output else "docs"))
  rscript <- file.path(R.home("bin"), "Rscript")
  galleries <- list(
    c("notes/textbook-examples.R", file.path(destination, "examples", "textbook")),
    c("notes/workflow-gallery.R", file.path(destination, "examples", "workflows"), "--site")
  )
  # Build galleries after pkgdown has initialised docs as a site directory.
  # pkgdown renders root Markdown files as pages. Stage the reader-facing
  # sources so contributor instructions and local notes stay out of the site.
  source <- tempfile("studydesignflow-docs-")
  dir.create(source)
  on.exit({
    setwd(project)
    unlink(source, recursive = TRUE)
  })
  inputs <- c("DESCRIPTION", "NAMESPACE", "LICENSE", "LICENSE.md",
              "_pkgdown.yml", "pkgdown", "R", "man", "inst", "vignettes")
  stopifnot(all(file.copy(inputs, source, recursive = TRUE)))

  walkthrough <- file.path("web/media", paste0("studydesignflow-walkthrough.", c("mp4", "md", "vtt")))
  poster <- file.path("web/media", "studydesignflow-walkthrough-poster.png")
  walkthrough <- c(walkthrough, poster)
  has_walkthrough <- all(file.exists(walkthrough)) && all(file.size(walkthrough) > 0)
  paper_film <- file.path("web/media", c("studydesignflow-paper-scroll.mp4",
                                           "studydesignflow-paper-scroll-poster.png"))
  has_paper_film <- all(file.exists(paper_film)) && all(file.size(paper_film) > 0)
  if (has_walkthrough) {
    stopifnot(file.copy(walkthrough[2L], file.path(source, "vignettes", "articles")))
  }
  withr::local_envvar(c(
    STUDYDESIGNFLOW_WITH_BUILDER = if (with_builder) "true" else "false",
    STUDYDESIGNFLOW_HAS_WALKTHROUGH = if (has_walkthrough) "true" else "false"
  ))
  site <- list(destination = destination)
  if (with_builder) {
    site$navbar <- list(structure = list(left = c("intro", "builder", "articles",
                                                 "examples", "reference")))
  }
  setwd(source)
  pkgdown::build_site(source, override = site, preview = FALSE)
  setwd(project)

  for (gallery in galleries) {
    status <- system2(rscript, c("--vanilla", shQuote(gallery)))
    if (status != 0L) stop("Gallery build failed: ", gallery[[1L]], call. = FALSE)
  }

  media <- c("web/media/example-study-design.pdf",
             file.path("inst/examples", c("study-builder-demo.csv", "study-review.csv",
                                          "study-survey.csv", "study-partition.csv",
                                          "study-template.csv")))
  if (has_walkthrough) media <- c(media, walkthrough[c(1L, 3L, 4L)])
  if (has_paper_film) media <- c(media, paper_film)
  media_dir <- file.path(destination, "media")
  dir.create(media_dir, recursive = TRUE, showWarnings = FALSE)
  stopifnot(all(file.copy(file.path(project, media), media_dir, overwrite = TRUE)))
  if (has_walkthrough) add_home_walkthrough(destination)

  topics <- utils::read.csv("notes/documentation-topics.csv", encoding = "UTF-8")
  exports <- grep("^export\\(", readLines("NAMESPACE"), value = TRUE)
  link_reference(destination, topics, sub("^export\\((.*)\\)$", "\\1", exports))
  source("notes/reference-diagrams.R", local = TRUE)
  add_reference_diagrams(destination)

  if (with_builder) {
    builder <- c("web/prepare.R", "export", file.path(destination, "builder"),
                 "--with-documentation")
    status <- system2(rscript, c("--vanilla", shQuote(builder)))
    if (status != 0L) stop("Browser builder export failed.", call. = FALSE)
    stopifnot(file.create(file.path(destination, ".nojekyll")))
  }
}

build_documentation()
