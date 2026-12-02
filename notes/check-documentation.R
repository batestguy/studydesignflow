# Run from the repository root in a fresh R process.
pkgload::load_all(quiet = TRUE, export_all = FALSE)

guide <- readLines("notes/study-builder-demo.md", encoding = "UTF-8")
start <- which(guide == "```r")
stopifnot(length(start) == 1L)
end <- which(guide == "```" & seq_along(guide) > start)[1L]
code <- guide[seq.int(start + 1L, end - 1L)]
sheet <- flow_read_sheet("notes/study-builder-demo.csv")

setwd(tempdir())
lesson <- new.env()
eval(parse(text = code), envir = lesson)
grDevices::graphics.off()

stopifnot(
  identical(lesson$design, sheet),
  identical(sheet$nodes$n, c("100", "50", "50", "47", "50")),
  identical(sheet$side$n, "3"),
  identical(sheet$nodes$label[match(sheet$side$parent, sheet$nodes$id)], "Treatment"),
  file.size("study-design.pdf") > 0
)
cat("The trial R code and CSV match, with three losses on Treatment and a PDF.\n")
