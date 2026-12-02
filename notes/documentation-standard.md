# Documentation standard

A reader should be able to find the right page, complete a task, and
recognise the correct result. Use this standard when writing or reviewing
studydesignflow documentation. The [documentation plan](documentation-plan.md)
defines the pages and examples.

## Write for the question a reader has

| Reader's question | Page and content |
|---|---|
| How do I make my first diagram? | A tutorial with known inputs and one complete path. Show the finished diagram early, then show what to look for at key steps. |
| How do I solve a problem in my study? | A task guide named for the job, such as *Exclude cases from one branch*. Give the prerequisite, the action, the result and a useful recovery step. |
| What does this function accept? | Function reference with inputs, defaults, output, limitations and a small example. Link to a longer case. |
| Why does the diagram work this way? | An explanation of the design concept, such as the difference between a count of cages and a count of animals, with a case that illustrates it. |

Use descriptive headings and link text. Spell out unfamiliar terms where
they first matter. Keep details that would interrupt a first lesson in a
linked guide. [Diátaxis on documentation types](https://diataxis.fr/start-here/) ·
[Diátaxis on visible tutorial results](https://diataxis.fr/tutorials/) ·
[Google's guide to procedures](https://developers.google.com/style/procedures)

## Make examples reproducible and accessible

- Give setup, a small input and complete code with an expected result.
  Use consistent names for the same example across pages. Explain
  choices such as why `from = "Treatment"` is needed.
- Generate a diagram from the code shown where possible. Reuse the same
  checked inputs for the browser, CSV and R versions of a shared case.
  Label a simplified version and describe which feature differs.
- State what each number counts. For a paper case, give the citation,
  licence and location of each number in the source, and mark any
  uncertainty. Describe the branches, counts and unit changes in words.
- Give diagrams short alt text and an adjacent long description. For
  point-and-click demos, list the exact controls, values and outcomes in
  a written alternative. Provide playback controls and caption any
  speech or meaningful audio.

[Google's sample code guidance](https://developers.google.com/tech-writing/two/sample-code) ·
[R Packages on vignettes](https://r-pkgs.org/vignettes.html) ·
[W3C complex image guidance](https://www.w3.org/WAI/tutorials/images/complex/) ·
[W3C media guidance](https://www.w3.org/WAI/media/av/planning/)

## Keep the guide and software in step

1. Run the example in a fresh R session using the stated dependencies.
   Check the result a reader sees, including key counts and branch
   connections. For the trial, run `Rscript --vanilla notes/check-documentation.R`
   from the repository root during development.
2. Build the documentation site and open the affected pages. Check
   links, downloads and rendered figures. For public demos, also follow
   the steps in the published builder and check mobile and keyboard
   access to the controls and text alternatives.
3. Update the guide, sample input and generated output alongside changes
   to an example, an interface label, a function or a default. Check
   whether a linked video still matches and update it if needed.

DORA's work on internal documentation identifies clarity, findability
and reliability as qualities to measure. Here we check those qualities
with task titles and links, executable examples and visible results
that readers can compare with their own. [DORA documentation quality](https://dora.dev/capabilities/documentation-quality/)
