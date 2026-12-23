# studydesignflow (development version)

* `flow_check()` now gives a note when a review has more studies than the
  reports they come from, or a number of reports that differs from the
  records left. Units must be named "records", "reports" and "studies".

# studydesignflow 0.1.0

First tagged release.

## Build a flow

* `flow_start()`, `flow_split()`, `flow_assign()`, `flow_cluster()`,
  `flow_select()`, `flow_exclude()`, `flow_apply()`, `flow_outcome()`,
  `flow_copy()`, `flow_pool()`, `flow_link()`, `flow_loop()` and
  `flow_partition()` each add one documented step.
* Counts are typed and drawn as given, or computed from a data frame, with
  `flow_data()` returning the rows behind any box.
* `flow_check()` reports numbers that do not add up and missing units,
  dates or tools. It never edits or blocks a diagram.
* `step_details()` records who, tool, when, where and how for a step.

## Show time and evaluation

* `flow_timeline()` draws calendar time or time since entry.
* `flow_folds()` draws cross-validation folds, including blocked, expanding
  and rolling windows for time-ordered data.

## Read, describe and share

* `flow_read_sheet()` reads one row per step from a UTF-8 CSV.
* `flow_describe()` returns plain-language alt text;
  `flow_long_description()` returns a nested HTML, Markdown or text list.
* `flow_export()` writes a step table, methods text and Croissant fields.
* `autoplot()`, `plot()`, `theme_studydesignflow()` and `flow_save()` draw
  and save the figure.

## No-code routes

* A spreadsheet template and reader ship with the package in
  `system.file("examples", package = "studydesignflow")`.
* A browser builder published with the documentation draws the same designs
  with the same flow calls and keeps data on the visitor's computer.
