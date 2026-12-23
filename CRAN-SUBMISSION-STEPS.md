# CRAN submission steps for studydesignflow 0.1.0

Written 2026-12-11, after the CRAN fixes in commit 3f0b478. GitHub's
R CMD check passes on all five platforms (Windows, macOS, and Ubuntu
devel, release and oldrel-1). This file is kept out of the package by
`.Rbuildignore`.

Work through the steps in order, on your own computer, in R 4.5.2.

## 1. Get the latest code

```sh
cd path/to/studydesignflow
git checkout main
git pull
```

Check that `git log --oneline -1` shows the commit that added this file.

## 2. Build the tarball

```sh
R CMD build .
```

This writes `studydesignflow_0.1.0.tar.gz`. It must be built with
ggplot2 3.5.0 or newer, because the vignettes use it.

## 3. Check it the way CRAN does

```sh
R CMD check --as-cran studydesignflow_0.1.0.tar.gz
```

Expected: 0 errors, 0 warnings, and a NOTE that says "New submission".
A NOTE about being "unable to verify current time" comes from your
network and can be ignored. Anything else, stop and look at it first.

## 4. win-builder (Windows, R-devel and R-release)

Either run, in R from the package folder:

```r
devtools::check_win_devel()
devtools::check_win_release()
```

or upload the tarball twice by hand at
<https://win-builder.r-project.org/upload.aspx> (the R-devel form and the
R-release form).

The results come by email to the maintainer address,
batesthommie@gmail.com, usually within an hour. Check spam too.

## 5. Mac builder (macOS, R-release)

Upload the tarball at <https://mac.r-project.org/macbuilder/submit.html>,
or run `devtools::check_mac_release()`. The result is shown on a web
page whose link appears after the upload.

## 6. Fill in cran-comments.md

Replace the two `TODO` lines under "Test environments" with what the
builders reported (for example "win-builder: R-devel and R-release,
0 errors | 0 warnings | 1 note"). If any builder gave a NOTE other than
"New submission", add a line under "R CMD check results" saying what it
is and why it is fine. Then:

```sh
git add cran-comments.md
git commit -m "cran-comments: builder results"
git push
```

`cran-comments.md` is not in the package, so the tarball does not need
rebuilding.

## 7. Submit to CRAN

Use the same tarball from step 2. Either run `devtools::submit_cran()`
(it shows the comments and asks you to confirm), or use the web form at
<https://cran.r-project.org/submit.html>:

1. Fill in your name and the maintainer email, batesthommie@gmail.com.
2. Upload `studydesignflow_0.1.0.tar.gz`.
3. Paste the contents of `cran-comments.md` into the optional comment box.
   It already tells CRAN that the four unconfirmed uploads of December 2026
   (pkg_id 366050, 366053, 366267 and 366504) can be discarded.
4. On the next page, check the details, agree to the CRAN policies and
   submit.

## 8. Confirm the email

CRAN sends a confirmation link to batesthommie@gmail.com. Click it; the
package only goes to CRAN's reviewers after that. The two earlier
uploads stopped here, so look in spam and wait a while before
resubmitting.

## 9. After submission

CRAN usually answers within a few days. If they ask for changes, fix
them, raise nothing in the version number unless they ask, and resubmit
with a short note in `cran-comments.md` saying what changed. Once
accepted, record it in `ROADMAP.md` (milestone 13 and the progress log).
