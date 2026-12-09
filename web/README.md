# Study design builder

Watch the [captioned walkthrough](https://batestguy.github.io/studydesignflow/articles/walkthrough.html) or follow the
[written walkthrough](../notes/study-builder-demo.md) to build a trial
diagram from a blank form. The demo ends by saving the
[finished diagram](media/example-study-design.pdf).

From the repository root, run the local preview with R, Shiny, bslib, and
ggplot2 installed.

~~~sh
Rscript --vanilla web/prepare.R serve
~~~

Open http://127.0.0.1:8765. The local development preview uses an R process
on your computer. The published Shinylive version runs R in the browser.

## Build the browser-only version

Install Shinylive 0.5.0 or later, then run these commands from the
repository root. The initial export downloads the browser runtime and
the packages used by the builder.

~~~sh
Rscript --vanilla web/prepare.R export dev/m11/site
Rscript --vanilla -e "httpuv::runStaticServer('dev/m11/site', host='127.0.0.1', port=8766)"
~~~

Open http://127.0.0.1:8766. All diagram creation and PDF generation take
place within the browser. The app shows the same flow calls used by the
spreadsheet reader. The build copies the package's R source and the
bundled examples from this checkout. The walkthrough is part of the
combined documentation site.

## Publish on GitHub Pages

To build the documentation and the browser-only builder together, use the
combined-site command in the [documentation handoff](../notes/documentation-handoff.md).
The documentation is at the root and the builder is at `builder/`.

The [public builder](https://batestguy.github.io/studydesignflow/builder/)
deploys with the documentation through GitHub Actions. The first deployment
ran when `website-publication` was pushed. The workflow also runs on
qualifying changes to `main` once that branch contains the combined workflow.
Open the URL from the successful deployment, follow the builder link,
draw and download a diagram, then return to the documentation.

Use the [documentation checks](../notes/milestone-11-usability.md) to
verify the published builder and walkthroughs.
