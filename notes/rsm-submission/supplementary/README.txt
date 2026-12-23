Supplementary material

rsm_examples.R       every number and figure in the article; run it from this folder
console-output.txt   its printed output and session information
crossmatch_log.csv   screening log, Elhadedy, Korkor and Halawa, CC BY 4.0, doi:10.5281/zenodo.24035894
light_log.csv        screening log, Pramono and Zakaria, CC BY 4.0, doi:10.5281/zenodo.24238717
                     (both reduced to record numbers and decisions, columns renamed)
FigS1.png            Figure S1. Participant flow of a published three-arm trial of remdesivir
                     (Spinner et al. 2020, doi:10.1001/jama.2020.16349), redrawn from its reported counts.
                     Text: 612 patients assessed; 16 excluded (13 ineligible, 3 withdrew consent);
                     596 randomised to 10-day remdesivir (197), 5-day remdesivir (199) or standard care (200);
                     4 and 8 did not start, so 193 and 191 started remdesivir.

tool-comparison/     the runs behind Table 1. Paths in these scripts are those of the package
                     repository; they are given for reading, with their output beside them.
  selecta.R, selecta2.R, selecta3.R   selecta 0.6.1
  schematex.mjs                       Schematex 1.1.9
  ours.R                              the same cases in studydesignflow 0.1.0
  manual_search.R                     search of the R packages' help pages
  Cases: a review with two sources (Mansfield et al. 2018, doi:10.1136/bmjopen-2017-020959),
  the same with a planted typing error, two published diagrams whose numbers do not fit,
  1,200 invented records screened by two reviewers, reports that become studies, and
  (selecta3.R) the 1,823 real records of crossmatch_log.csv.
