# Handoff — CRAN submission 2026-12-14

## What was submitted

- Package: `studydesignflow` 0.1.0
- File: `studydesignflow_0.1.0.tar.gz`, 253,727 bytes (248K), MD5 `689f76f55faa688600727e1b3a1cd22e`
- CRAN pkg_id: **366504** (from the Step 2 URL
  `index.php?strErr=99&edit=1&pkg_id=366504`, then Step 3
  `index.php?strErr=0&submit=1` on 2026-12-14)
- Step 3 page text: "The maintainer of this package has been sent
  an email to confirm the submission. After their confirmation the
  package will be passed to CRAN for review." and "the submission
  is not completed until it is confirmed by the maintainer (via
  the link in the e-mail)."
- Maintainer: Jerry Bannister <jzbannister@atbu.edu.ng> — unchanged.
- Authors in the submitted DESCRIPTION: Jerry Bannister [aut, cre],
  Esther Ben [ctb] <benesther@atbu.edu.ng>, Yusuf Strong Mashat
  [ctb] <bwehlak61@gmail.com>.
- Prior unconfirmed attempts 366050 / 366053 / 366267: the Step 1
  comment asked CRAN to cancel/ignore them if still pending.

## Check result for this tarball

- `R CMD check --as-cran --no-manual` (R 4.5.2, Windows):
  **0 errors, 0 warnings, 2 NOTEs** — "New submission" and
  "unable to verify current time". Tests, examples and vignette
  rebuild all OK.
- Full check with the PDF manual fails on this machine only:
  TinyTeX is missing the `pcrr8t` font (Rdlatex.log:
  "Font T1/pcr/m/n/10=pcrr8t at 10.0pt not loadable"). This is a
  local TeX problem, not a package error. CRAN's check farm
  builds the manual itself.
- Comment sent to CRAN states the `--no-manual` result honestly.

## What the maintainer must do next

1. Open the confirmation mail to `jzbannister@atbu.edu.ng` for
   pkg_id 366504. Search: `cran`, `cransubmit`, `366504`,
   `wu.ac.at`, `r-project.org`. Check Inbox and Spam.
2. Click the confirmation link in that mail. Only then does the
   package enter the CRAN queue for review. Until that click it
   is correctly absent from https://CRAN.R-project.org/incoming/
   — do not report it as "on CRAN".
3. If no mail arrives within 1 working day: write to
   `cran-sysadmin@r-project.org` and `statmath-it@wu.ac.at`,
   reference pkg_id 366504 and the 2026-12-12 mails. Do **not**
   submit a fifth time — each unconfirmed attempt piles up.
4. Only after CRAN accepts the package: resubmit the JSS
   manuscript (#7098). The editor decision of 2026-12-11 requires
   CRAN submission first; tell the editor CRAN accepted it and
   reference #7098.

## Drive C temp files

- Deleted stale R temp folders in `/tmp` (= C: Temp), including
  the 2.4G `Rtmpm2XGwF` left by a timed-out build, plus six
  smaller `Rtmp*` folders (39M, 23M, 22M, 8M, 6M, 5M).
- `/tmp` went from 3.2G to 248M. C: free space went from 66G to
  69G (72% used).
- Left alone: live tool caches (`claude` 166M, `opencode` 11M,
  node compile cache) — deleting those while tools run can break
  the running session. After the final build+check there were no
  `Rtmp*` folders at all (R removes them on clean exit).
