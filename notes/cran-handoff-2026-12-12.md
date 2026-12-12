# Handoff — CRAN submission and JSS resubmission

Date: 2026-12-12. For the next session. Read this file first.

## Goal

Get `studydesignflow` 0.1.0 accepted by CRAN. JSS needs CRAN submission
before it will consider the manuscript.

## Current state

- Maintainer email: `jzbannister@atbu.edu.ng`. Keep this address.
  Do not change to Gmail. CRAN policy allows this address if CRAN can
  reach it. The address works from Gmail. Spam checks found no CRAN mail.
- Tarball: `studydesignflow_0.1.0.tar.gz`, 250,532 bytes,
  MD5 `ec3cbb29cd7d704c02facb5e222a404c`. Code did not change after
  2026-12-10 15:04. Reuse this tarball. Do not rebuild it.
- Check: `R CMD check --as-cran --no-manual`, Status: 2 NOTEs.
  Notes: New submission. Unable to verify current time.
- JSS editor decision, 2026-12-11: resubmit the manuscript only after
  CRAN submission. JSS submission ID: `#7098`. Do not resubmit to JSS
  yet.

## CRAN attempts

| pkg_id | Date | State |
|---|---|---|
| 366050 | 2026-12-10 | No confirmation mail. Never entered CRAN queue. Ask CRAN to cancel. |
| 366053 | 2026-12-10 | No confirmation mail. Never entered CRAN queue. Ask CRAN to cancel. |
| 366267 | 2026-12-12 | Step 3. Page says maintainer got a mail. No mail arrived yet. |

Check these queues: `https://CRAN.R-project.org/incoming/`,
`.../incoming/newbies/`, `.../incoming/pending/`. The package is in none
of them as of 2026-12-12.

## Mail sent 2026-12-12

1. To `cran-sysadmin@r-project.org` at 10:34 AM.
   Subject: CRAN confirmation email not received - studydesignflow
   pkg_id 366050, 366053, 366267. Full text in `dev/cran-sysadmin-mail.txt`
   (local only, `dev/` is gitignored; copy below).
2. Automatic reply at 10:35 AM from Günter Stohl
   (`Guenter.Stohl@wu.ac.at`): out of office. For urgent matters contact
   `statmath-it@wu.ac.at`.
3. To `statmath-it@wu.ac.at` at about 10:43 AM.
   Subject: CRAN confirmation email not received - studydesignflow
   pkg_id 366267. Both mails are in the Sent folder of
   `jzbannister@atbu.edu.ng`.

Search the mail next time: `cran`, `cransubmit`, `wu.ac.at`,
`r-project.org`, `366267`. Check Inbox, Spam, and Sent.

## Next steps

1. Search mail for a CRAN reply or a resent confirmation for `366267`.
2. Check CRAN incoming queues for `studydesignflow`.
3. If a confirmation mail arrives: click the link, then verify the
   package appears in CRAN incoming. Wait for CRAN review.
4. If no reply in 2 working days: write again to
   `cran-sysadmin@r-project.org` and `statmath-it@wu.ac.at`. Reference
   the 2026-12-12 mails. Do not submit to CRAN a fourth time.
5. Only after CRAN accepts the package: resubmit the manuscript to JSS.
   Tell the JSS editor that CRAN accepted it. Reference `#7098` and the
   editor decision of 2026-12-11.

## Rules for the next session

- Do not submit to CRAN again.
- Do not resubmit to JSS until CRAN accepts the package.
- Do not change the maintainer email.
- Do not rebuild the tarball unless code changes.

## Mail text sent to cran-sysadmin@r-project.org

Dear CRAN sysadmin team,

I write about non-receipt of confirmation emails for package studydesignflow 0.1.0.

Maintainer: Jerry Bannister <jzbannister@atbu.edu.ng>
Department of Statistics, Abubakar Tafawa Balewa University, Bauchi, Nigeria.

Submissions made via https://xmpalantir.wu.ac.at/cransubmit/ :
- pkg_id 366050 on 2026-12-10 - confirmation email never received
- pkg_id 366053 on 2026-12-10 - confirmation email never received
- pkg_id 366267 on 2026-12-12 - confirmation email not yet received after 2 days of waiting since the last submission

The web form states the maintainer was sent an email to confirm, but no such email arrived in Inbox or Spam at jzbannister@atbu.edu.ng. The package does not appear in https://CRAN.R-project.org/incoming/ . I checked the Spam folder and searched for 366050, 366053, 366267, cran and cransubmit - no matches.

This mail is sent from the maintainer address itself, from the same account. Please resend the confirmation for pkg_id 366267, or advise if the address is being filtered. Please cancel/ignore the two older unconfirmed attempts 366050 and 366053.

Tarball: R CMD check --as-cran --no-manual, R 4.5.2 Windows: 0 errors, 0 warnings, 2 NOTEs (New submission; unable to verify current time).

I have read and agree to CRAN policies. The package accompanies a JSS submission (#7098); the JSS editor (11 Dec 2026) requires CRAN submission first.

Thank you.

Jerry Bannister
jzbannister@atbu.edu.ng
