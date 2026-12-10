# Reproduce the journal comparison

Use a folder with `code.R`, `comparison.R`, `studydesignflow-trial.R`,
`vtree-trial.R`, `survey-model.R`, `pycohortflow-trial.py`, and
`trial-counts.csv` from this directory. Start R and Python from that folder.
No account or private study data is required. The data sources and
reconstruction limits are in [the comparison record](comparison.md).

## Install

The reference run uses R 4.5.2 on Windows and Python 3.14. The figure fonts
and connector positions may vary across platforms. The `dtrackr` diagram uses
Arial, which must be available for the same text metrics. The script checks
key counts and graph relationships separately from the rendered images.

In R, install the exact public `studydesignflow` release and the comparison
packages. The tested comparison versions are `vtree` 5.7.0, `selecta` 0.6.1,
and `dtrackr` 0.5.0. If CRAN serves newer versions, use the corresponding
archives through `remotes::install_version()` to match the reference run.

```r
url <- paste0(
  "https://github.com/batestguy/studydesignflow/releases/download/",
  "v0.1.0/studydesignflow_0.1.0.tar.gz"
)
download.file(url, "studydesignflow_0.1.0.tar.gz", mode = "wb")
install.packages("ggplot2")
install.packages("studydesignflow_0.1.0.tar.gz", repos = NULL, type = "source")
install.packages(c("vtree", "selecta", "dtrackr", "knitr", "rmarkdown"))
```

Install the Python comparison into the interpreter available as `python`.

```text
python -m pip install pycohortflow==0.2.0
```

## Run and check

```text
Rscript --vanilla code.R
```

Run `knitr::spin("code.R")` in R to make `code.html`. That step also needs
Pandoc. Both routes write the eight PNGs plus input tables and accessible
descriptions to `figures/`, or to `JSS_OUTPUT_DIR` if set. The output ends
with the time and session details.

Compare the trial against the published allocation and start counts, and the
secondary figures against the shared key. The reviewer can also check that
the Python screening figure and the other specialist slices are described
within their tested scope. [Shared key and figure inventory](comparison.md)
