# Build the local Milestone 10b workflow gallery from the repository root.
# The commonmark package renders the approved paper source notes.
# Rscript --vanilla notes/workflow-gallery.R dev/m10/workflows
# Rscript --vanilla notes/workflow-gallery.R docs/examples/workflows --site
options(keep.source = TRUE)
args <- commandArgs(TRUE)
if (!length(args) || length(args) > 2L || args[1L] == "--site" ||
    (length(args) == 2L && args[2L] != "--site")) {
  stop("Usage: Rscript notes/workflow-gallery.R OUTPUT_DIR [--site]", call. = FALSE)
}
output <- args[1L]
site_mode <- length(args) == 2L
dir.create(output, recursive = TRUE, showWarnings = FALSE)
suppressMessages(pkgload::load_all(quiet = TRUE, export_all = FALSE))
source("tests/testthat/helper-designs.R")

workflow <- function(id, title, summary = NULL, example = NULL,
                     source = "Invented example. All counts and dates are illustrative.",
                     doi = NULL) {
  list(id = id, title = title, summary = summary, example = example, source = source, doi = doi)
}

families <- list(
  "Lab" = list(
    workflow("reference-culture-design", "Reference culture design",
             "The original hand-drawn reference follows 100 cultures through experiments, batches, compositions, conditions and tasks.",
             function() {
      # The package example preserves the separate trial counts in the reference.
      flow_example("lab")
    }, source = "Original project reference, reproduced by the built-in laboratory example."),
    workflow("samples-to-assay", "Samples to assay with replicates",
             "Twenty water samples each produce three assay readings. Four readings fail the technical quality check.",
             function() {
      # Change the count unit from samples to readings at the assay step.
      flow_start("Water samples", n = 20, unit = "samples") |>
        flow_apply("Assay", "Three readings per sample", n = 60, unit = "readings",
                   kind = "physical") |>
        flow_exclude("Failed technical check", n = 4, kind = "data") |>
        flow_outcome("Analysis", "Readings retained", n = 56, kind = "data")
    }),
    workflow("omics-batches", "Omics batches",
             "The SEQC benchmark used the same four human reference RNA sample types at sites using HiSeq and SOLiD. The local and vendor libraries let the study examine variation from sample preparation and from sequencing sites.",
             function() {
      # Xu et al., Figure 1 and Methods: RNA-Seq sequencing sites.
      # The scope here is the A to D comparison on HiSeq and SOLiD.
      flow_start("Shared human reference RNA", n = 4, unit = "sample types",
                 note = "A and B are reference samples\nC and D are mixtures of A and B") |>
        flow_copy("Distribute reference types", c("Illumina HiSeq 2000", "Life Technologies SOLiD 5500"),
                  kind = "physical") |>
        flow_apply("Sequencing sites", c("HiSeq sites", "SOLiD sites"),
                   n = c(7, 4), unit = "sites", kind = "physical",
                   note = c("Three designated sites and four other sites",
                            "Three designated sites and one other site")) |>
        flow_apply("Libraries per sample type",
                   c("HiSeq library batches", "SOLiD library batches"),
                   unit = "libraries per site and sample type", kind = "physical",
                   note = c("Designated sites: four local + one vendor\nOther HiSeq sites: four local",
                            "Designated sites: four local + one vendor\nLiverpool: one local + one vendor")) |>
        flow_apply("Sequencing", "Sequence the library pool at each site",
                   kind = "physical") |>
        flow_outcome("Data collection", "Organise reads by platform, site, sample and replicate",
                     kind = "data")
    }, source = "Xu et al. (2014), Scientific Data. CC BY 4.0. Figure 1 and Methods.",
    doi = "10.1038/sdata.2014.20")
  ),
  "Animal and field" = list(
    workflow("animal-study-with-cages", "Animal study with cages",
             "Twelve cages are assigned to two bedding groups. Each cage holds four animals that are observed individually.",
             function() {
      # Assign bedding at the cage level, then count the observed animals.
      flow_start("Eligible cages", n = 12, unit = "cages") |>
        flow_assign("Bedding assigned to cages", c("Bedding A", "Bedding B"),
                    n = 6, method = "Random assignment of cages", kind = "physical") |>
        flow_apply("Animals housed", "Four animals per cage", n = 24,
                   unit = "animals", kind = "physical") |>
        flow_outcome("Observation", "Individual activity recorded", n = 24)
    }),
    workflow("nested-ecological-sampling", "Nested ecological sampling",
             "The published NEON small-mammal dataset covers 46 sites. The diagram follows trapping grids, repeated sampling nights, and standardisation by trapping effort.",
             function() {
      # Li et al., Table 2 and Small mammals: sampling design and data wrangling.
      flow_start("Sites in the published small-mammal data", n = 46, unit = "sites") |>
        flow_apply("Within each site", "Multiple trapping grids", unit = "grids",
                   kind = "physical", note = "Three pathogen grids per site") |>
        flow_apply("Grid types", "Pathogen grids and diversity grids",
                   note = "100 traps per grid") |>
        flow_apply("Repeated trapping bouts", "Three nights per pathogen grid\nOne night per diversity grid",
                   kind = "physical") |>
        flow_apply("Capture records", "Identify and tag animals before release",
                   kind = "physical") |>
        flow_outcome("Standardised data", "Unique individuals per 100 trap-nights\nfor each plot and month",
                     kind = "data")
    }, source = "Li et al. (2022), Ecosphere. CC BY. Table 2 and Small mammals.",
    doi = "10.1002/ecs2.4141"),
    workflow("split-plot-field-trial", "Split-plot field trial",
             "In each of four blocks, two irrigation settings are assigned to whole plots. Three crop varieties are assigned to subplots within each whole plot.",
             function() {
      # Irrigation and crop variety use different experimental units.
      flow_start("Field blocks", n = 4, unit = "blocks") |>
        flow_apply("Irrigation assignment", "Two settings per block\nOne per whole plot",
                   n = 8, unit = "whole plots", kind = "physical",
                   details = step_details(how = "Randomise irrigation within each block")) |>
        flow_apply("Variety assignment", "Three varieties per whole plot\nOne per subplot",
                   n = 24, unit = "subplots", kind = "physical",
                   details = step_details(how = "Randomise variety within each whole plot")) |>
        flow_outcome("Harvest", "Yield measured per subplot", n = 24)
    })
  ),
  "Trials" = list(
    workflow("parallel-trial", "Parallel trial",
             "TASMINH4 assigned 1,182 patients to three blood-pressure monitoring groups. The diagram follows assigned groups through the availability of the 12-month primary outcome.",
             function() {
      # McManus et al., Figure 1 and Results. Counts are by assigned group.
      # Six-month and 12-month availability are separate summaries of the
      # same assigned groups; a patient may have data at only one visit.
      flow_start("Assessed for eligibility", n = 2383, unit = "patients") |>
        flow_exclude("Screening exclusions", n = 1201,
                     reasons = c("Eligibility criteria not met" = 1196, "Consent withheld" = 5)) |>
        flow_assign("Randomised to three groups",
                    c("Self-monitoring", "Self-monitoring with\ntelemonitoring", "Usual care"),
                    n = c(395, 393, 394), method = "Random assignment with minimisation",
                    note = c("349 with 6-month systolic BP",
                             "338 with 6-month systolic BP",
                             "358 with 6-month systolic BP")) |>
        flow_outcome("Primary outcome at 12 months", "Clinic systolic BP available",
                     n = c(328, 327, 348), kind = "data")
    }, source = "McManus et al. (2018), The Lancet. CC BY 4.0. Figure 1, Methods and Results.",
    doi = "10.1016/S0140-6736(18)30309-X"),
    workflow("crossover-trial", "Crossover trial",
             "The UPDATE trial assigned 55 adults to opposite diet orders. The diagram shows each diet period, the washout, and the analysis population.",
             function() {
      # Dicken et al., Figure 1a for durations and 1b for participant counts.
      # The outcome counts can include participants who withdrew from a diet.
      flow_start("Screened for eligibility", n = 135, unit = "adults") |>
        flow_exclude("Ineligible at screening", n = 80, kind = "data") |>
        flow_assign("Randomised to sequence", c("Minimally processed first", "Ultraprocessed first"),
                    n = c(28, 27), method = "Random assignment") |>
        flow_apply("First 8-week diet", c("Minimally processed", "Ultraprocessed"),
                   kind = "physical",
                   note = c("Weight assessed in 23\nSix withdrew from diet", "Weight assessed in 27")) |>
        flow_apply("4-week washout", "Usual diet", n = c(23, 27), kind = "physical",
                   note = c("Two lost to follow-up during washout", "")) |>
        flow_apply("Second 8-week diet", c("Ultraprocessed", "Minimally processed"),
                   kind = "physical",
                   note = c("Weight assessed in 21", "Weight assessed in 25\nFour withdrew from diet")) |>
        flow_pool("Intention-to-treat analysis", "Adults contributing analysis data",
                  n = 50, unit = "adults", kind = "data",
                  note = "23 from the first sequence and 27 from the second\nIncludes four with data on only one diet")
    }, source = "Dicken et al. (2025), Nature Medicine. CC BY 4.0. Figure 1.",
    doi = "10.1038/s41591-025-03842-0"),
    workflow("stepped-wedge-trial", "Stepped-wedge trial",
             "The Feedback Intervention Trial randomly staggered the start of a hand-hygiene programme by hospital. A subset of wards actually implemented it.",
             function() {
      # Fuller et al., Methods: Randomisation, Figures 1 and 2, and Results.
      flow_start("Hospitals randomised to rollout dates", n = 16, unit = "hospitals",
                 note = "Five staggered starts, July 2007 to April 2008") |>
        flow_apply("Participating wards", "Acute wards and intensive therapy units",
                   n = 60, unit = "wards", note = "44 acute wards and 16 intensive therapy units") |>
        flow_copy("Primary outcome analyses",
                  c("Intention to treat", "Per protocol")) |>
        flow_apply("Analysis population",
                   c("All randomised wards", "Wards that implemented the programme"),
                   n = c(60, 33), unit = "wards",
                   note = c("Grouped by assigned start", "Actual start averaged five months later"),
                   kind = "data") |>
        flow_outcome("Outcome", "Observed hand-hygiene compliance")
    }, source = "Fuller et al. (2012), PLOS ONE. CC BY. Methods, Figures 1 and 2, Results.",
    doi = "10.1371/journal.pone.0041617")
  ),
  "Surveys" = list(
    workflow("cluster-household-survey", "Cluster household survey",
             "Nigeria's 2018 AIDS Indicator and Impact Survey selected census areas first and households within those areas second. The diagram shows the reported household sample and completed adult interviews.",
             function() {
      # Aliyu et al., Methods: Study design, Sampling and Study Population;
      # Findings and Results for the realised counts.
      flow_start("Census sampling frame", n = 662855, unit = "enumeration areas",
                 note = "2006 census") |>
        flow_select("Stage 1", "Census enumeration areas in the survey", n = 3848,
                    details = step_details(how = "Selection with probability proportional to size")) |>
        flow_apply("Stage 2", "Households within sampled areas", n = 97250,
                   unit = "households", kind = "physical",
                   details = step_details(how = "Update the household lists before selection")) |>
        flow_outcome("Adult interview", "Adults interviewed at home", n = 186405,
                     unit = "people", kind = "physical",
                     details = step_details(when = "July to December 2018",
                                            how = "Residents and overnight visitors aged 15 to 64"))
    }, source = "Aliyu et al. (2021), Annals of Global Health. CC BY 4.0. Methods, Findings and Results.",
    doi = "10.5334/aogh.3226"),
    workflow("panel-with-refreshment", "Panel with refreshment",
             "An original survey panel loses members between waves. Two hundred new respondents enter at wave 2.",
             function() {
      # Retain the refreshment sample as a separate source until wave 2.
      flow_start(c("Baseline sample", "Refreshment sample"), n = c(1000, 200),
                 unit = "participants") |>
        flow_exclude("No baseline interview", n = 100, from = "Baseline sample") |>
        flow_apply("Wave 1", "Interviewed", n = 900, from = "Baseline sample") |>
        flow_exclude("Lost before wave 2", n = 150, from = "Interviewed") |>
        flow_pool("Wave 2", "Interviewed at wave 2", n = 950) |>
        flow_exclude("Lost before wave 3", n = 120) |>
        flow_outcome("Wave 3", "Interviewed at wave 3", n = 830)
    }),
    workflow("mixed-web-and-phone", "Mixed web and phone survey with dispositions",
             "The contacts first receive a web invitation. Of those who do not respond online, 70 complete by phone and the other 130 have recorded final dispositions.",
             function() {
      # Phone follow-up is offered only to the 200 web nonrespondents.
      flow_start("Sampled contacts", n = 500, unit = "contacts") |>
        flow_split("Web response", c("Web complete", "No web response"),
                   n = c(300, 200), kind = "data") |>
        flow_split("Phone follow-up", c("Phone complete", "No phone interview"),
                   n = c(70, 130), from = "No web response") |>
        flow_exclude("Final non-interview dispositions", n = 130,
                     from = "No phone interview",
                     reasons = c("Refusal" = 40, "No contact" = 70, "Ineligible" = 20)) |>
        flow_pool("Complete interviews", "Completed in either mode", n = 370,
                  from = c("Web complete", "Phone complete"), kind = "data")
    })
  ),
  "Interviews and reviews" = list(
    workflow("interviews-and-focus-groups", "Interviews and focus groups",
             "Namey and colleagues compared focus groups and individual interviews across four modes in six rounds.",
             function() {
      # Namey et al., Sections 2.1 to 2.3, Table 2 and Results.
      # Each mode has one focus group and two interviews per round.
      rounds <- 6L
      modes <- 4L
      flow_start("Study participants", n = 171, unit = "people") |>
        flow_apply("Collection rounds", "Repeated collection rounds", n = rounds,
                   unit = "rounds") |>
        flow_apply("Modes within each round", "Participants placed into modes systematically",
                   note = "In person, video, live chat, or asynchronous discussion") |>
        flow_assign("Collection methods", c("Focus group", "Individual interview"),
                    method = "Weighted random assignment") |>
        flow_apply("Sessions", c("One group per mode and round", "Two interviews per mode and round"),
                   n = c(rounds * modes, 2L * rounds * modes), unit = "sessions") |>
        flow_outcome("Analysis", "Compare contributions across modes and methods",
                     kind = "data")
    }, source = "Namey et al., Quality & Quantity. CC BY 4.0. Sections 2.1 to 2.3, Table 2 and Results.",
    doi = "10.1007/s11135-021-01217-4"),
    workflow("sequential-mixed-methods", "Sequential mixed methods",
             "A Northern Ireland survey on palliative care informed a later qualitative phase. The researchers integrated both sets of findings.",
             function() {
      # McIlfatrick et al., Methods and Results: Description of sample.
      flow_start("People contacted for survey", n = 2161, unit = "people") |>
        flow_select("Quantitative phase", "Completed survey", n = 1201, unit = "people") |>
        flow_copy("Uses of the survey", c("Survey findings", "Invitation to take part")) |>
        flow_select("Qualitative follow-up", "Interviews or focus groups", n = 25, unit = "people",
                    from = "Invitation to take part",
                    note = "Opt-in and eligibility check.\nSurvey findings informed the questions") |>
        flow_pool("Integration", "Interpret both sets of findings",
                  from = c("Survey findings", "Interviews or focus groups"), kind = "data")
    }, source = "McIlfatrick et al. (2021), BMC Palliative Care. CC BY 4.0. Methods and Results.",
    doi = "10.1186/s12904-021-00730-5"),
    workflow("systematic-review", "Systematic review",
             "Mansfield and colleagues searched published and grey literature on sport, dance, and well-being. Additional records joined the database results at full-text review.",
             function() {
      # Mansfield et al., Figure 1 and Results: Search results.
      database_records <- 6587L
      screened <- 5597L
      extra_full_texts <- c(6L, 12L, 33L, 9L)
      flow_start(c("Database search", "Other full-text sources"),
                 n = c(database_records, sum(extra_full_texts)), unit = "records",
                 note = c("", "6 review references, 12 submissions to call for evidence,\n33 grey-literature records, 9 dissertations")) |>
        flow_exclude("Duplicate records", n = database_records - screened,
                     from = "Database search", kind = "data") |>
        flow_apply("Screening", "Database records screened", n = screened,
                   from = "Database search", kind = "data") |>
        flow_exclude("Excluded at screening", n = 5454, from = "Database records screened",
                     kind = "data") |>
        flow_pool("Eligibility", "Full texts assessed", n = 203, kind = "data",
                  from = c("Database records screened", "Other full-text sources"),
                  note = "143 from databases, 60 from other sources") |>
        flow_exclude("Excluded at full-text assessment", n = 192, kind = "data") |>
        flow_outcome("Qualitative synthesis", "Included studies and reports",
                     n = 11, unit = "reports", note = "Eight published and three grey-literature reports",
                     kind = "data")
    }, source = "Mansfield et al. (2018), BMJ Open. CC BY 4.0. Figure 1 and Search results.",
    doi = "10.1136/bmjopen-2017-020959")
  ),
  "Web" = list(
    workflow("scrape-to-labelled-set", "Scrape to labelled set",
             "Two fictional sites supply pages for a collection of labelled items. Cleaning removes duplicates and off-topic pages before labelling and splitting.",
             function() {
      # Start with pages already retrieved in this invented collection.
      flow_start(c("Fictional site A", "Fictional site B"), n = c(320, 180),
                 unit = "pages") |>
        flow_pool("Collection", "Retrieved pages", n = 500, kind = "data") |>
        flow_exclude("Cleaning", n = 100,
                     reasons = c("Duplicates" = 65, "Off topic" = 35), kind = "data") |>
        flow_apply("Labelling", "One label per remaining page", n = 400, kind = "data") |>
        flow_partition(labels = c("Training", "Validation", "Test"),
                       n = c(280, 60, 60), kind = "data")
    }),
    workflow("repeated-scraping", "Repeated scraping",
             "Two fictional sources are collected on different schedules. A maintenance gap interrupts the listings schedule before collection resumes.",
             function() {
      # Equal endpoints denote a collection event. Maintenance spans days.
      days <- as.Date("2025-03-01")
      runs <- data.frame(
        lane = rep(c("Daily listings", "Weekly index"), c(4, 2)),
        label = c("Run 1", "Run 2", "Site maintenance", "Collection resumes", "Run 1", "Run 2"),
        start = days + c(0, 1, 2, 6, 0, 7),
        end = days + c(0, 1, 6, 6, 0, 7),
        kind = c("event", "event", "gap", "event", "event", "event")
      )
      flow_timeline(runs, time_label = "Collection date",
                    breaks = days + c(0, 2, 4, 6, 7))
    }),
    workflow("api-collection-with-limits", "API collection with limits",
             "A fictional API permits 100 of 120 planned page requests in one collection window. Of the requests sent, 90 yield usable pages.",
             function() {
      # Defer overflow before submitting requests to respect the limit.
      flow_start("Page requests planned", n = 120, unit = "requests") |>
        flow_exclude("Deferred to a later window", n = 20,
                     reasons = c("Request allowance reached" = 20), kind = "data") |>
        flow_apply("Collection window", "Requests submitted", n = 100, kind = "data") |>
        flow_exclude("Unusable responses", n = 10,
                     reasons = c("Timeout" = 6, "Service error" = 4), kind = "data") |>
        flow_outcome("Import", "Usable pages", n = 90, unit = "pages", kind = "data")
    })
  ),
  "Sensors and records" = list(
    workflow("sensors-with-outages", "Sensors with outages",
             "Two sensors are scheduled to record every minute for 12 hours. A power outage leaves one sensor with three fewer hours of observations. Each interval includes its start and excludes its end.",
             function() {
      # The outage is an explicit timed gap on Sensor A's lane.
      origin <- as.POSIXct("2025-01-01 06:00:00", tz = "UTC")
      recordings <- data.frame(
        lane = c(rep("Sensor A", 3), "Sensor B"),
        label = c("Recording", "Power outage", "Recording resumes", "Recording"),
        start = origin + c(0, 3, 6, 0) * 3600,
        end = origin + c(3, 6, 12, 12) * 3600,
        kind = c("interval", "gap", "interval", "interval"),
        detail = paste(c("180 readings.", "180 scheduled readings missing.",
                         "360 readings.", "720 readings."),
                       "Includes the start and excludes the end.")
      )
      flow_timeline(recordings, breaks = origin + (0:4) * 3 * 3600)
    }),
    workflow("two-linked-registers", "Two linked registers",
             "Two invented registers each have at most one record per person. Eight hundred pairs match on a study identifier.",
             function() {
      # Give matched and unmatched counts separately for both inputs.
      flow_start(c("Service register", "Follow-up register"), n = c(5000, 900),
                 unit = "records") |>
        flow_link(n = 800, matched = c(800, 800), unmatched = c(4200, 100),
                  method = "Study identifier")
    }),
    workflow("cohort-from-health-records", "Cohort from health records",
             "The OpenSAFELY study defined an adult cohort from primary care records in England and linked it to testing, hospital, intensive care and death records. The diagram follows the published main cohort selection.",
             function() {
      # Mathur et al., Figure 1 for the counts and Methods for the linkage.
      flow_start("Registered at practices using TPP software", n = 23600617,
                 unit = "people", note = "England, 1 February 2020") |>
        flow_exclude("Less than a year of prior follow-up", n = 1850341, kind = "data") |>
        flow_apply("Registration history", "At least a year of prior follow-up",
                   n = 21750276, kind = "data") |>
        flow_exclude("Under 18 years of age", n = 4239879, kind = "data") |>
        flow_apply("Age eligibility", "Adults aged 18 or older",
                   n = 17510397, kind = "data") |>
        flow_exclude("Missing sex and deprivation information", n = 143741, kind = "data") |>
        flow_apply("Record completeness", "Meeting inclusion criteria",
                   n = 17366656, kind = "data") |>
        flow_exclude("Care home residents at baseline", n = 78124, kind = "data") |>
        flow_apply("Main study population", "Included adults", n = 17288532,
                   kind = "data", note = "People with unknown ethnicity were retained") |>
        flow_outcome("Linked outcomes", "Testing and test results, hospitalisation,\nintensive care admission and death",
                     kind = "data",
                     details = step_details(
                       when = "1 February to 3 August 2020 (wave 1) and 1 September to 31 December 2020 (wave 2)",
                       how = paste("Link primary care records to the Second Generation Surveillance System,",
                                   "Secondary Uses Service, Intensive Care National Audit & Research Centre,",
                                   "and Office for National Statistics. Analyse each outcome separately.",
                                   "The wave 1 hospital-admission cohort differs slightly.")))
    }, source = "Mathur et al. (2021), The Lancet. CC BY 4.0. Figure 1 and Methods.",
    doi = "10.1016/S0140-6736(21)00634-6")
  ),
  "Labelling, ML, testing" = list(
    workflow("double-labelling-with-adjudication", "Double labelling with adjudication loop",
             "Two reviewers label every record. A third reviewer adjudicates disagreements and revisits any decision that fails a check.",
             function() {
      # Both reviewers receive all 200 records. Compare by record ID.
      flow_start("Records to label", n = 200, unit = "records") |>
        flow_copy("Independent labelling", c("Reviewer 1", "Reviewer 2"), kind = "data") |>
        flow_pool("Comparison", "Labels compared", n = 200, kind = "data") |>
        flow_split("Agreement", c("Agreed labels", "Disagreements"), n = c(170, 30)) |>
        flow_apply("Adjudication", "Decision recorded", n = 30,
                   from = "Disagreements", kind = "data") |>
        flow_apply("Verification", "Decision checked", n = 30,
                   from = "Decision recorded", kind = "data") |>
        flow_loop("Decision checked", "Decision recorded",
                  until = "the adjudicated label passes verification") |>
        flow_pool("Final set", "One verified label per record", n = 200,
                  from = c("Agreed labels", "Decision checked"), kind = "data")
    }),
    workflow("external-prediction-validation", "Prediction model with external validation",
             "Four US health systems fine-tuned their own copies of Epic Sepsis Model version 2 on historical data, then assessed performance on later encounters. The reported prospective cohort and the rules for the model comparison are shown separately.",
             function() {
      # Wong et al., Methods, Abstract, and Table 1. The unit is encounters.
      # Table 1 counts sum to the abstract totals. The first-hour rule
      # applies to the model analysis, which has no reported overall count.
      flow_start(c("Historical adult inpatient data\nat each site",
                   "New adult encounters\nafter model implementation"),
                 kind = "data",
                 note = c("Version 2 base model developed by Epic",
                          "Four US health systems")) |>
        flow_apply("Site-specific model tuning", "Locally tuned version 2",
                   from = "Historical adult inpatient data\nat each site", kind = "data") |>
        flow_select("Prospective eligibility", "Adult emergency or inpatient encounters\nwith scores from both models",
                    from = "New adult encounters\nafter model implementation", kind = "data",
                    note = "Excluded if sepsis, discharge or death\npreceded the first score") |>
        flow_apply("Reported prospective cohort", "Encounters described in Table 1",
                   from = "Adult emergency or inpatient encounters\nwith scores from both models",
                   n = 227091, unit = "encounters", kind = "data",
                   note = "7,401 met Sepsis-3 criteria.\n219,690 did not meet those criteria.",
                   details = step_details(
                     when = "31 August 2023 to 11 March 2025 across the four sites",
                     where = paste("University of Michigan (32,642), Oregon Health & Science University (36,211),",
                                   "Emory Healthcare (54,420) and MetroHealth (103,818)"))) |>
        flow_apply("Model analysis rules", "Eligible encounters and scores",
                   from = "Encounters described in Table 1", kind = "data",
                   note = paste("Omit first-hour sepsis without a blood count.\n",
                                "Omit first-hour version 2 scores without a blood count.\n",
                                "Omit scores recorded after sepsis onset.", sep = "")) |>
        flow_pool("Prospective evaluation", "Compare version 2 and the original model",
                  from = c("Locally tuned version 2", "Eligible encounters and scores"),
                  unit = "comparisons", kind = "data",
                  note = paste("Evaluate both versions on the later encounters.\n",
                               "Compare results across sites without pooling patient records.", sep = ""))
    }, source = "Wong et al. (2026), JAMA Network Open. CC BY. Abstract, Methods and Table 1.",
    doi = "10.1001/jamanetworkopen.2026.0181"),
    workflow("language-model-evaluation", "Language-model evaluation",
             "Two models answer the same 40 prompts. Two raters independently assess all 80 responses, producing 160 ratings.",
             function() {
      # Generation and rating change the counted units in separate steps.
      flow_start("Evaluation prompts", n = 40, unit = "prompts") |>
        flow_copy("Shared prompt set", c("Model A", "Model B"), kind = "data") |>
        flow_apply("Generation", "One response per prompt and model", n = 40,
                   unit = "responses", kind = "data") |>
        flow_pool("Response set", "Responses from both models", n = 80, kind = "data") |>
        flow_copy("Independent assessment", c("Rater 1", "Rater 2"), kind = "data") |>
        flow_apply("Scoring", "One rating per response and rater", n = 80,
                   unit = "ratings", kind = "data") |>
        flow_pool("Rating set", "Ratings from both raters", n = 160, kind = "data")
    }),
    workflow("ab-test", "Website A/B test",
             "Four thousand eligible visitors are randomly shown an existing or revised page. The outcome is the number who complete a purchase in each group.",
             function() {
      # Assign each eligible visitor to one variant, then count conversions.
      flow_start("Site visitors", n = 4200, unit = "visitors") |>
        flow_exclude("Ineligible", n = 200,
                     reasons = c("Automated traffic" = 150, "Opted out" = 50)) |>
        flow_assign("Variant", c("Existing page", "Revised page"), n = 2000,
                    method = "Random assignment by visitor ID", kind = "data") |>
        flow_outcome("Purchase", "Made a purchase", n = c(160, 180), kind = "data")
    })
  )
)

cases <- unlist(families, recursive = FALSE, use.names = FALSE)
ids <- vapply(cases, `[[`, character(1), "id")
stopifnot(length(cases) == 25L, !anyDuplicated(ids),
          all(vapply(cases, function(case) is.function(case$example), logical(1))))

forms <- c(
  `reference-culture-design` = "Multistage branching flow",
  `samples-to-assay` = "Sequential flow with exclusion",
  `omics-batches` = "Parallel processing flow",
  `animal-study-with-cages` = "Cluster assignment flow",
  `nested-ecological-sampling` = "Nested sampling flow",
  `split-plot-field-trial` = "Nested assignment flow",
  `parallel-trial` = "Parallel assignment flow",
  `crossover-trial` = "Treatment sequence flow",
  `stepped-wedge-trial` = "Rollout and analysis flow",
  `cluster-household-survey` = "Two-stage sampling flow",
  `panel-with-refreshment` = "Repeated survey flow with pooling",
  `mixed-web-and-phone` = "Response and follow-up flow",
  `interviews-and-focus-groups` = "Assignment and collection flow",
  `sequential-mixed-methods` = "Sequential phases with pooling",
  `systematic-review` = "Two-source screening flow",
  `scrape-to-labelled-set` = "Pooling, cleaning and partition flow",
  `repeated-scraping` = "Timeline with collection events and a gap",
  `api-collection-with-limits` = "Sequential flow with exclusions",
  `sensors-with-outages` = "Timeline with recording intervals and an outage",
  `two-linked-registers` = "Record-linkage flow",
  `cohort-from-health-records` = "Sequential cohort selection flow",
  `double-labelling-with-adjudication` = "Flow with a return loop",
  `external-prediction-validation` = "Two-input model evaluation flow",
  `language-model-evaluation` = "Repeated assessment and pooling flow",
  `ab-test` = "Parallel assignment flow"
)

# These examples use the same steps and fields as the browser and CSV forms.
typed_routes <- c("samples-to-assay", "animal-study-with-cages",
                  "panel-with-refreshment", "language-model-evaluation",
                  "interviews-and-focus-groups")

paper_source <- "notes/milestone-10b-paper-shortlist-2026-12-01.md"
papers <- list(
  `omics-batches` = c("Omics batches", "https://pmc.ncbi.nlm.nih.gov/articles/PMC4322577/"),
  `nested-ecological-sampling` = c("Nested ecological sampling", "https://karinorman.org/assets/pdf/Li%20et%20al_2022_Standardized%20NEON%20organismal%20data%20for%20biodiversity%20research.pdf#page=1"),
  `parallel-trial` = c("Parallel trial", "https://research-information.bris.ac.uk/en/publications/efficacy-of-self-monitored-blood-pressure-with-or-without-telemon/"),
  `crossover-trial` = c("Crossover trial", "https://archive-ouverte.unige.ch/unige:186998"),
  `stepped-wedge-trial` = c("Stepped-wedge trial", "https://journals.plos.org/plosone/article?id=10.1371/journal.pone.0041617"),
  `cluster-household-survey` = c("Cluster household survey", "https://pmc.ncbi.nlm.nih.gov/articles/PMC8231456/"),
  `interviews-and-focus-groups` = c("Interviews and focus groups", "https://link.springer.com/article/10.1007/s11135-021-01217-4#rightslink"),
  `sequential-mixed-methods` = c("Sequential mixed methods", "https://pmc.ncbi.nlm.nih.gov/articles/PMC7971949/"),
  `systematic-review` = c("Systematic review", "https://eprints.lse.ac.uk/89711/1/Dolan_Sport-and-dance-interventions_Published.pdf"),
  `cohort-from-health-records` = c("Health-record cohort", "https://www.thelancet.com/article/S0140673621006346/pdf#page=1"),
  `external-prediction-validation` = c("External prediction-model evaluation", "https://jamanetwork.com/journals/jamanetworkopen/fullarticle/2845595")
)

published <- Filter(function(case) !is.null(case$doi), cases)
stopifnot(identical(names(forms), ids), all(typed_routes %in% ids),
          length(published) == 11L, identical(names(papers), vapply(published, `[[`, "", "id")))

# Keep the displayed facts tied to the approved count notes.
paper_notes <- readLines(paper_source, encoding = "UTF-8")
note_section <- function(start, end) {
  lines <- paper_notes[seq.int(match(start, paper_notes) + 1L,
                               match(end, paper_notes) - 1L)]
  rows <- lines[startsWith(lines, "| ")]
  lapply(strsplit(sub(" \\|$", "", substring(rows[-1L], 3L)), " | ", fixed = TRUE), trimws)
}
count_rows <- c(note_section("## Verified original papers", "## Approved substitutes"),
                note_section("### Count references for the five redraws", "## Original shortlist"))
count_notes <- setNames(vapply(count_rows, tail, "", n = 1L),
                        vapply(count_rows, `[[`, "", 1L))
stopifnot(length(count_rows) == 11L, !anyDuplicated(names(count_notes)),
          setequal(names(count_notes), vapply(papers, `[[`, "", 1L)))

check_timeline <- function(x, plot) {
  # Compare plotted dates and labels with the timeline data, as in milestone 9.
  data <- x$data
  built <- ggplot2::ggplot_build(plot)$data
  endpoints <- function(left, right) sort(paste(as.numeric(left), as.numeric(right)))
  for (i in 1:2) {
    take <- data$kind == c("interval", "gap")[i]
    stopifnot(identical(endpoints(built[[i]]$xmin, built[[i]]$xmax),
                        endpoints(data$start[take], data$end[take])))
  }
  stopifnot(identical(sort(as.numeric(built[[3L]]$x)),
                      sort(as.numeric(data$start[data$kind == "event"]))),
            identical(sort(built[[4L]]$label), sort(data$label)))
}

check_flow_diagram <- function(x) {
  problems <- flow_check(x)
  if (any(problems$level == "problem")) {
    stop(paste(problems$message[problems$level == "problem"], collapse = " | "),
         call. = FALSE)
  }
  layout <- flow_layout(x)
  if (!is.null(layout$loops) && nrow(layout$loops) > 0L) {
    loop_segments <- do.call(rbind, lapply(split(layout$loops, layout$loops$loop),
                                          studydesignflow:::loop_path_segments))
    layout$segments <- rbind(layout$segments,
                             transform(loop_segments, head = FALSE, kind = "loop"))
    rect <- names(all_boxes(layout))
    layout$side <- rbind(layout$side[rect], layout$loop_labels[rect])
  }
  stopifnot(!crossings(layout), !boxes_overlap(all_boxes(layout)))
}

escape <- function(x) {
  x <- gsub("&", "&amp;", x, fixed = TRUE)
  x <- gsub("<", "&lt;", x, fixed = TRUE)
  x <- gsub(">", "&gt;", x, fixed = TRUE)
  gsub('"', "&quot;", x, fixed = TRUE)
}

write_utf8 <- function(lines, path) {
  writeLines(enc2utf8(lines), file.path(output, path), useBytes = TRUE)
}

shortlist <- "paper-shortlist.html"
stopifnot(file.copy(paper_source, file.path(output, "paper-shortlist.md"),
                    overwrite = TRUE))

link <- function(url, label) {
  paste0('<a href="', escape(url), '">', escape(label), "</a>")
}

input_routes <- function(case) {
  if (case$id %in% typed_routes) "R, browser form or spreadsheet" else "R"
}

study_reference <- function(case) {
  pattern <- "^(.*)\\. (CC BY(?: 4\\.0)?)\\. (.*)$"
  parts <- regmatches(case$source, regexec(pattern, case$source, perl = TRUE))[[1L]]
  stopifnot(length(parts) == 4L)
  paper <- papers[[case$id]]
  list(
    citation = paste0(escape(parts[2L]), ". ",
                      link(paste0("https://doi.org/", case$doi), paste("DOI", case$doi))),
    licence = link(paper[2L], parts[3L]),
    locations = parts[4L],
    notes = commonmark::markdown_html(count_notes[[paper[1L]]])
  )
}

paper_references <- setNames(lapply(published, study_reference), names(papers))

case_source <- function(case) {
  if (is.null(case$doi)) return(paste0("<dt>Source</dt><dd>", escape(case$source), "</dd>"))
  study <- paper_references[[case$id]]
  c(paste0("<dt>Published study</dt><dd>", study$citation, "</dd>"),
    paste0("<dt>Licence</dt><dd>", study$licence, "</dd>"),
    paste0("<dt>Count sources</dt><dd>", escape(study$locations), "</dd>"))
}

render_case <- function(case) {
  heading <- paste0('<article id="', case$id, '"><h3>', escape(case$title), "</h3>")
  # Use the original commented source for downloads and run it in a clean environment.
  lines <- as.character(attr(case$example, "srcref"))
  doi_url <- if (!is.null(case$doi)) paste0("https://doi.org/", case$doi)
  citation <- if (!is.null(doi_url)) c(paste("#", case$source), paste("#", doi_url), "")
  example_lines <- sub("^      ", "", lines[-c(1L, length(lines))])
  png <- paste0(case$id, ".png")
  code <- paste0(case$id, ".R")
  description <- paste0(case$id, ".txt")
  script_lines <- c(
    "library(studydesignflow)", "", citation,
    "diagram <- {",
    ifelse(nzchar(example_lines), paste0("  ", example_lines), ""),
    "}", "",
    paste0('flow_save(autoplot(diagram), "', png, '", dpi = 140)')
  )
  x <- eval(parse(text = example_lines), envir = new.env(parent = globalenv()))
  stopifnot(identical(x, case$example()))
  plot <- autoplot(x)
  if (inherits(x, "studydesignflow_timeline")) {
    check_timeline(x, plot)
  } else {
    check_flow_diagram(x)
  }
  flow_save(plot, file.path(output, png), dpi = 140)
  write_utf8(script_lines, code)
  write_utf8(flow_long_description(x, "text"), description)
  stopifnot(all(file.info(file.path(output, c(png, code, description)))$size > 0))
  message(case$id, " passed")

  evidence <- if (!is.null(doi_url)) {
    paste0('<details><summary>Where the counts came from</summary>',
           paper_references[[case$id]]$notes, '</details>')
  }
  c(heading, paste0("<p>", escape(case$summary), "</p>"),
    '<dl class="facts">',
    paste0("<dt>Diagram form</dt><dd>", escape(forms[[case$id]]), "</dd>"),
    paste0("<dt>Input routes</dt><dd>", input_routes(case), "</dd>"),
    case_source(case), "</dl>",
    paste0('<figure><a href="', png, '" aria-label="Open full-size figure for ',
           escape(case$title), '"><img src="', png, '" alt="', escape(as.character(flow_describe(x))),
           '" loading="lazy"></a></figure>'),
    '<details><summary>Written description</summary>', flow_long_description(x, "html"),
    paste0('<p><a href="', description, '">Open plain-text description</a></p></details>'),
    '<h4>R code</h4>',
    '<div class="docs-code-panel">',
    paste0('<pre class="docs-code" tabindex="0"><code class="language-r">',
           paste(escape(script_lines), collapse = "\n"), '\n</code></pre>'),
    '</div>',
    paste0('<p><a href="', code, '" download>Download R script</a></p>'),
    evidence,
    "</article>")
}

family_ids <- c("lab", "animal-and-field", "trials", "surveys", "interviews-and-reviews",
                "web", "sensors-and-records", "labelling-ml-testing")
contents <- unlist(lapply(seq_along(families), function(i) {
  c(paste0('<li><a href="#', family_ids[i], '">', escape(names(families)[i]), "</a><ul>"),
    vapply(families[[i]], function(case) {
      form <- forms[[case$id]]
      if (case$id %in% typed_routes) form <- paste(form, "· Browser and spreadsheet")
      paste0("<li>", link(paste0("#", case$id), case$title),
             '<small class="case-form">', escape(form), "</small></li>")
    }, character(1)), "</ul></li>")
}), use.names = FALSE)
sections <- unlist(lapply(seq_along(families), function(i) {
  c(paste0('<section id="', family_ids[i], '"><h2>', escape(names(families)[i]), "</h2>"),
    unlist(lapply(families[[i]], render_case), use.names = FALSE), "</section>")
}), use.names = FALSE)

page <- function(title, body) c(
  "<!doctype html>",
  '<html lang="en"><head><meta charset="utf-8">',
  '<meta name="viewport" content="width=device-width, initial-scale=1">',
  paste0("<title>", escape(title), "</title>"),
  "<style>",
  "body{margin:0;background:#f6f8fa;color:#243342;font:1rem/1.6 system-ui,sans-serif}",
  "main{max-width:65rem;margin:auto;padding:2rem 1rem 4rem}h1,h2,h3{line-height:1.2}",
  "h1{margin-bottom:.5rem}section{margin-top:3rem}article,nav{background:white;border:1px solid #d1dce6}",
  "article,nav{padding:clamp(1rem,3vw,1.5rem);margin:1rem 0}h3,nav h2,article p:first-of-type{margin-top:0}",
  "nav ul{padding-left:1.25rem}nav>ul{columns:2}nav>ul>li{break-inside:avoid;margin-bottom:.65rem}",
  ".case-form{display:block;margin-bottom:.4rem}",
  "a{color:#164e71;text-underline-offset:.2em}figure{margin:1rem 0}",
  "img{display:block;max-width:100%;height:auto}details{margin-top:.75rem;border-top:1px solid #d1dce6}",
  "summary{cursor:pointer;padding:.5rem 0;font-weight:600}pre{overflow:auto;background:#eef3f6;padding:1rem}",
  ".facts{display:grid;grid-template-columns:auto 1fr;gap:.2rem .75rem}.facts dt{font-weight:600}.facts dd{margin:0}",
  "table{border-collapse:collapse;margin:1rem 0}th,td{padding:.6rem;border:1px solid #d1dce6;text-align:left;vertical-align:top}",
  "th,td,.facts dd{overflow-wrap:anywhere}",
  "@media(max-width:38rem){nav>ul{columns:1}}",
  "</style>",
  if (site_mode) c('<link rel="stylesheet" href="../../extra.css">',
                   '<script src="../../extra.js" defer></script>'),
  '</head><body class="docs-gallery"><main>',
  body, "</main></body></html>"
)

home_link <- if (site_mode) paste0("<p>", link("../../index.html", "Package documentation"), "</p>")
published_contents <- vapply(published, function(case) {
  paste0("<li>", link(paste0("#", case$id), case$title), "</li>")
}, "")

write_utf8(page("Study design workflow gallery", c(
  home_link, "<h1>Study design workflow gallery</h1>",
  "<p>Project contributors: Jerry Bannister, Yusuf Strong Mashat, and Esther Ben.</p>",
  paste0("<p>", length(cases), " workflows with figures, written descriptions, and runnable R code.</p>"),
  "<p>The scripts use typed counts or example data created in R. When the browser form or a spreadsheet can also represent the steps, the example lists those input routes.</p>",
  '<nav aria-labelledby="contents"><h2 id="contents">Contents</h2><ul>', contents, "</ul></nav>",
  '<nav aria-labelledby="published"><h2 id="published">Published studies</h2><ul>',
  published_contents, "</ul>",
  paste0("<p>", link(shortlist, "Published sources, licences and count references"), "</p></nav>"),
  sections
)), "index.html")

source_entries <- unlist(lapply(published, function(case) {
  c(paste0('<article id="', case$id, '"><h3>', link(paste0("index.html#", case$id), case$title),
           "</h3>"),
    '<dl class="facts">', case_source(case), "</dl>", paper_references[[case$id]]$notes,
    "</article>")
}), use.names = FALSE)
toc <- paste0("<ul>", paste(published_contents, collapse = "\n"), "</ul>")
write_utf8(page("Published sources for the workflow gallery", c(
  home_link, paste0("<p>", link("index.html", "Workflow gallery"), "</p>"),
  "<h1>Published sources for the workflow gallery</h1>",
  "<p>Each figure redraws the steps using the package and cites the publication for the reported facts.</p>",
  '<nav aria-labelledby="source-index"><h2 id="source-index">Contents</h2>', toc, "</nav>",
  "<section><h2>Sources and count references</h2>", source_entries, "</section>",
  '<details><summary>Paper selection notes and original shortlist</summary>',
  commonmark::markdown_html(paste(paper_notes[-1L], collapse = "\n"), extensions = "table"),
  "</details>"
)), shortlist)
message(length(cases), " diagrams built and checked.")
