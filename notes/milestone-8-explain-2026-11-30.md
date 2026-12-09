# Milestone 8 documentation and review

## Check a flow before sharing it

`flow_check()` checks the numbers by default. Add `required =` to look for
a count unit, a tool, or a date or time frame. Pass stage names in `stages =`
to check those fields where they are relevant. A value recorded on the
step applies to its boxes. A box can also supply its own value.

## Provide a long description

Use `flow_long_description(x, "text")` for plain text, `"markdown"` for
a document, and `"html"` for a nested list on a web page. The list follows
the stages in drawing order, with counts, connections, and details under
the relevant box. Fold grids list each split and its blocks. Place a
short alternative on the image and make the structured description
available next to it. Saved SVGs also embed a title and a plain-text
description. [W3C guidance for complex images](https://www.w3.org/WAI/tutorials/images/complex/)

## Export a draft from the flow

| Call | Result |
|---|---|
| `flow_export(x, "csv", file = "steps.csv")` | One row per main or exclusion box, with source IDs, counts, units and recorded details. |
| `flow_export(x, "methods", file = "methods.txt")` | Editable plain text in stage order, including count origins. |
| `flow_export(x, "croissant", collection_stages = "Interview")` | A fragment with the recorded collection description, ready to merge into existing dataset metadata. |

The table and text distinguish typed counts, data-backed counts, and
missing counts. Old saved flows can have matching counts whose origin is
unknown. New flows record whether a data-backed apply, pool, or outcome
count was supplied, even when the supplied value matches the data.

The Croissant fragment uses `rai:dataCollection`, a text field found in
both the RAI specification and the library's metadata reference. Dates
and tools entered as free text remain part of the description.
[RAI specification](https://docs.mlcommons.org/croissant/docs/croissant-rai-spec.html) · [Metadata reference](https://docs.mlcommons.org/croissant/docs/mlcroissant/Metadata.html)

## Archived screen-reader review plan

The user removed this manual review from the acceptance criteria on
2026-12-02. The steps below document the original proposal.

Generate the review page from the package root.

```powershell
Rscript --vanilla notes/explain-review.R dev/m8/review
```

Open `dev/m8/review/index.html` in a browser. Use a screen reader to reach
each diagram's description and answer the question above it. The three
cases cover enrolment targets and follow-up, groups used in multiple
analyses, and a return arrow with a stopping rule. The automatic checks
verified the SVG titles and descriptions, their linked IDs, and the HTML
list structure.
