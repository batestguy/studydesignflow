library(shiny)
library(bslib)
library(ggplot2)

for (file in list.files("engine", pattern = "[.]R$", full.names = TRUE)) {
  source(file, local = TRUE, encoding = "UTF-8")
}

steps <- c("Starting group" = "start", "Split into groups" = "split",
           "Assign to groups" = "assign", "Select clusters" = "cluster",
           "Select a group" = "select", "Exclude cases" = "exclude",
           "Apply a procedure" = "apply", "Record an outcome" = "outcome",
           "Copy into branches" = "copy", "Pool groups" = "pool",
           "Partition data" = "partition")
fields <- c(step = "Step type", stage = "Stage name", labels = "Box labels",
            n = "Counts", from = "Continue from", unit = "Count units",
            events = "Outcome event counts", planned = "Planned counts",
            note = "Box note", method = "Method", kind = "What was worked on",
            display = "Show groups", summary = "Summary label",
            over = "Group by earlier stage", join = "Use one shared outcome box")
choices <- list(step = steps,
                kind = c("Choose if relevant" = "", "Physical items" = "physical",
                         "Data" = "data"),
                display = c("Default" = "", "All groups" = "all", "Summary" = "summary"),
                join = c("Default" = "", "Yes" = "yes", "No" = "no"))
placeholders <- c(stage = "e.g. Recruitment", labels = "e.g. Participants",
                  n = "e.g. 120", from = "Exact labels of earlier boxes",
                  unit = "e.g. participants")
field_groups <- lapply(setNames(unname(steps), unname(steps)), function(step) {
  params <- names(formals(get(paste0("flow_", step), mode = "function")))
  c("step", intersect(names(fields), c(params, if ("label" %in% params) "labels")))
})

example_data <- function(name) {
  file <- file.path("examples", paste0("study-", name, ".csv"))
  data <- utils::read.csv(file, colClasses = "character", na.strings = NULL)
  jsonlite::toJSON(data, dataframe = "rows", auto_unbox = TRUE)
}

editor_field <- function(key) {
  options <- choices[[key]]
  control <- if (length(options)) {
    tags$select(`data-field` = key, lapply(seq_along(options), function(i) {
      tags$option(value = options[[i]], names(options)[i])
    }))
  } else {
    tags$input(type = "text", `data-field` = key,
               placeholder = if (key %in% names(placeholders)) placeholders[[key]])
  }
  tags$div(class = "field", `data-group` = key, tags$label(fields[[key]]), control)
}

primary <- c("step", "stage", "labels", "n", "from", "unit")
ui <- page_fluid(
  title = "Study design builder", lang = "en",
  theme = bs_theme(version = 5, bg = "#f7f4ed", fg = "#202c28",
                   primary = "#1b5746"),
  tags$head(
    tags$link(rel = "stylesheet", href = "builder.css"),
    tags$script(src = "builder.js", defer = NA)
  ),
  tags$a(class = "skip-link", href = "#study-steps", "Skip to study steps"),
  tags$header(class = "page-header",
    tags$div(class = "page-width",
      tags$h1("Study design builder"),
      tags$p("Turn the steps of a study into a diagram."))),
  tags$main(class = "page-width workspace",
    tags$section(`aria-labelledby` = "study-steps",
      tags$div(class = "section-heading",
        tags$h2(id = "study-steps", tabindex = "-1", "Study steps"),
        tags$p("Start with the people, records, or materials you began with."),
        tags$div(class = "example-actions",
          tags$button(type = "button", class = "quiet example",
                      `data-values` = example_data("trial"), "Try a trial"),
          tags$button(type = "button", class = "quiet example",
                      `data-values` = example_data("review"), "Try a review"),
          tags$button(type = "button", class = "quiet example",
                      `data-values` = example_data("survey"), "Try a survey"),
          tags$button(type = "button", class = "quiet example",
                      `data-values` = example_data("partition"), "Try a split"))),
      tags$form(id = "builder-form",
        tags$p(class = "field-guide", id = "field-guide",
          "Use | between multiple box labels or counts, like Treatment | Control."),
        tags$div(id = "rows"),
        tags$div(class = "form-actions",
          tags$button(type = "button", id = "add-step", class = "quiet", "Add step"),
          tags$button(type = "submit", id = "build", disabled = NA,
                      class = "primary", "Draw diagram"))),
      tags$p(id = "editor-status", class = "visually-hidden",
             role = "status", `aria-atomic` = "true")),
    tags$section(class = "preview", `aria-labelledby` = "diagram-heading",
      tags$div(class = "section-heading",
        tags$h2(id = "diagram-heading", "Diagram"),
        tags$p(id = "connection", role = "status", "Starting the diagram builder…")),
      uiOutput("build_message"),
      uiOutput("result_panel"))
  ),
  tags$template(id = "step-template",
    tags$section(class = "step-row",
      tags$div(class = "row-heading",
        tags$h3(tabindex = "-1"),
        tags$button(type = "button", class = "quiet remove", "Remove")),
      tags$div(class = "field-grid", lapply(primary, editor_field)),
      tags$details(class = "step-options",
        tags$summary("More step options"),
        tags$div(class = "field-grid", lapply(setdiff(names(fields), primary), editor_field)))
    )
  ),
  tags$div(id = "step-fields", hidden = NA,
           `data-values` = jsonlite::toJSON(field_groups))
)

build_study <- function(rows) {
  table <- as.data.frame(lapply(names(fields), function(key) {
    vapply(rows, function(row) {
      value <- row[[key]]
      if (is.character(value) && length(value) == 1L) value else ""
    }, character(1))
  }), stringsAsFactors = FALSE)
  names(table) <- names(fields)
  sheet_steps(table, seq_len(nrow(table)), keep_code = TRUE)
}

image_data <- function(plot, format, mime) {
  path <- tempfile(fileext = paste0(".", format))
  on.exit(unlink(path))
  flow_save(plot, path, device = format, dpi = 128)
  data <- readBin(path, "raw", n = file.size(path))
  paste0("data:", mime, ";base64,", jsonlite::base64_enc(data))
}

server <- function(input, output, session) {
  result <- reactive({
    req(input$build_rows)
    tryCatch({
      rows <- jsonlite::fromJSON(input$build_rows, simplifyVector = FALSE)
      built <- build_study(rows)
      list(value = built, plot = autoplot.studydesignflow(built$flow))
    }, error = function(e) list(error = conditionMessage(e)))
  })

  output$build_message <- renderUI({
    if (is.null(input$build_rows)) {
      return(tags$p(class = "empty", "Your diagram will appear here after you draw it."))
    }
    if (!is.null(result()$error)) {
      msg <- sub("^Row ([0-9]+):", "Step \\1:", result()$error)
      return(tags$p(class = "build-error", role = "alert", msg))
    }
    tags$p(class = "visually-hidden", role = "status", "Diagram drawn.")
  })

  output$result_panel <- renderUI({
    req(is.null(result()$error))
    flow <- result()$value$flow
    tags$div(class = "result",
      tags$p(id = "outdated", class = "stale", hidden = NA,
             "The steps changed. Draw again to update this diagram."),
      uiOutput("diagram", class = "diagram-image"),
      uiOutput("export_actions", class = "export-actions"),
      tags$details(class = "result-details",
        tags$summary("Read the diagram"),
        HTML(flow_long_description(flow, "html"))),
      tags$details(class = "result-details",
        tags$summary("View R code"),
        tags$pre(tags$code(paste(result()$value$code, collapse = "\n")))))
  })

  output$diagram <- renderUI({
    req(is.null(result()$error))
    tags$img(src = image_data(result()$plot, "png", "image/png"),
             alt = flow_describe(result()$value$flow))
  })

  output$export_actions <- renderUI({
    req(is.null(result()$error))
    tryCatch(
      tags$a(id = "save_pdf", class = "btn quiet",
             href = image_data(result()$plot, "pdf", "application/pdf"),
             download = "study-design.pdf", "Download PDF"),
      error = function(e) tags$p("The PDF could not be prepared.")
    )
  })
}

shinyApp(ui, server)
