# Study design builder

Watch the [captioned demo](media/study-builder-demo.mp4) or follow the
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
bundled examples from this checkout. The demo video is served at
`/media/study-builder-demo.mp4` below the site's base URL.

## Publish on GitHub Pages

In repository Settings → Pages, select GitHub Actions as the source.
With the builder workflow on the default branch, run **Study design
builder** in Actions. Open the URL from the successful deployment and
try drawing and saving a diagram before sharing it with testers.

Use the [documentation checks](../notes/milestone-11-usability.md) to
verify the published builder and walkthroughs.
