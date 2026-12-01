# Milestone 10a current textbook regrade

The review covers all 117 designs in the current audit. It directly grades 79 current pictures and 79 current short descriptions against the textbook answer keys. The other 38 have byte-identical paired artifacts with two archived true grades and carry those grades forward.

These grades refer to the [current audit](../dev/m10/audit/audit.csv). Its PNGs and short texts are identified by design ID under `dev/m10/audit/figures/` and `dev/m10/audit/short/`. The [30-example gallery](../dev/m10/examples/index.html), approved by the user on 2026-12-01, uses some separately written versions. An audit grade applies to the artifact specified here.

## Results

| Evidence | Figures | Short descriptions |
| --- | ---: | ---: |
| V — verified against the key | 54 | 59 |
| L — a design detail is absent or ambiguous | 25 | 20 |
| M — suggests an unsupported design claim | 0 | 0 |
| T — archived true grade transferred by exact paired match | 38 | 38 |
| Total | 117 | 117 |

Among the directly reviewed cases, 52 received V for both forms. The audit now shows how F04 changes units from lots to boxes, preparations, and tests. F11 gives the observed school-program counts and flags the conflicting assignment accounts. H08 shows random treatment assignment and leaves its scope by clinic open. The table reflects a fresh read of these three corrected figures and short texts.

This was a key-aware review of the rendered PNGs and generated short texts, including reduced views of the widest figures. The drawing code and historical reviews helped trace particular cases. The keys draw on dataset help and checks against the data. The grades use that evidence and concern the meaning of the diagrams and text. The audit records count and layout checks independently. [Core keys](textbook-keys.csv), [extended keys A–F](textbook-ext-keys-AF.csv), [extended keys G–K](textbook-ext-keys-GK.csv), [current drawing and audit code](textbook-current-audit.R), [core source](textbook-core.R), [extended source A–F](textbook-ext-AF.R), [extended source G–K](textbook-ext-GK.R).

## Direct review of the 79 current pairs

| Design | Picture | Short text | Evidence and limits |
| --- | --- | --- | --- |
| A01 | V | V | Figure shows simple random sampling of six children. Short text connects the IQ measurement and benchmark 98 to those children. |
| A02 | V | V | Both show the two observed groups of 13 and 9 and the 24-hour energy expenditure outcome. Neither assigns women to weight groups. User approved the picture. |
| A03 | V | V | Both show random allocation to groups of 55 and 52, with 38 and 17 respectively improving at six months. The comparator is labelled Control. Its precise treatment is open in the key. |
| A04 | V | V | Same 11 women explicitly feed both occasions. Both outcomes count 11 intake measurements per occasion. |
| A05 | V | V | Both distinguish 10 boys from 10 feet per material. The paired labels make one foot per material within each boy clear. Laterality assignment is unspecified. |
| A06 | L | L | Both show 15 pairs in four pots and one plant of each fertilisation type per pair. Both give a range of 3–5 pairs per pot. The assignment of the exact 3, 3, 5, 4 counts to individual pots is absent. |
| B01 | V | V | Both show three plant treatments with ten plants each and dried weight. No randomisation is asserted. |
| B02 | V | V | The figure and text show random assignment of 24 children across four study times (six per time) and words recalled. |
| B03 | V | L | The picture follows 30 people through baseline, randomisation and follow-up, and labels the instrument twice. The short text says "those in Baseline score" at assignment, obscuring the unit even though nearby counts say people. |
| B06 | V | V | Both show 72 experimental units across six sprays and insect counts, without inventing the unit's identity or the randomisation method. |
| C01 | V | V | Both show six 5-person cells, the 15/15 biofeedback and 10/10/10 drug margins and one blood-pressure measurement per person. The figure uses coded pool membership. |
| C02 | V | V | Both show salary once per employee in the four crossed cells (8, 3, 4, 7) and distinct sex and degree margins. |
| C03 | V | L | Picture shows random therapy allocation, then MMPI score, then dashed post-hoc severity cells. Short text preserves that order and counts but says the score is split, leaving the classification of people implicit. |
| C05 | V | V | All six supplement-by-dose combinations have ten guinea pigs and one odontoblast-length measurement per animal. Randomisation remains open. |
| C06 | V | V | The explicitly crossed label and all 16 unequal cells establish the same mother genotypes across all litter genotypes. Litter weight is measured per litter. Allocation method is open. |
| C07 | V | V | The same two levels of each successive factor are visible or described in every branch. The 16 terminal cells have one run each. |
| C09 | L | L | Both show 8 original runs plus 8 sign-reversed runs and arsenic removed. Neither spells out the 2^(7−3) combined design or identifies which factor settings constitute the first fraction. |
| C10 | L | L | Both give the one-third fraction, 81 observed plots and nine blocks of nine. They omit the defining contrast and block confounding recovered from the data and recorded in the key. |
| C11 | V | V | Both show eight corners plus three centres in block 1 and six axial points plus three centres in block 2. The axial distance is rounded to 1.68. |
| C12 | V | V | Both describe 12 edge midpoints with two nonzero coordinates, three centre runs and no corners. |
| C13 | V | V | Both show 13 blends whose components sum to one, including the pure-component vertices, midpoints and centroid. Each component spans 0 to 1, as in the key. |
| D01 | V | V | Both show four six-plot blocks and each of six seed rates assigned once per block at random, with yield measured per plot. |
| D02 | V | V | Both depict the same nine people using all four stool types and one effort measurement per person and stool. |
| D03 | V | V | Both give four nine-plot blocks, one fertiliser per plot and four hills per plot. The short text now quantifies 36 hills per branch. |
| D05 | L | V | The picture explicitly labels the 5×5 dimensions and once-per-row and once-per-column balance, but has no coordinate layout. The short description states the design rule and plot outcome. |
| D06 | L | V | The picture states the 8×8 Latin-square rule and outcome without drawing the 64 cell positions. The short description conveys the rule, solution counts and cell outcome. |
| D07 | L | V | The picture's prose states both balance rules and four 3×3 blocks. No diagram element encodes their row, column and treatment intersections. The short description states both rules. |
| D08 | V | V | Both show 12 panellists, two different recipes each, six tastings per recipe and two panellists per recipe pair. |
| D11 | L | V | The picture states the five 4×4 replicates and pair balance in prose, without showing the row and column layouts. The short description specifies that each pair shares a row and a column once. |
| D13 | L | V | Both identify two 5×7 replicates, one missing plot per replicate and a yield outcome. Only a coordinate map would locate the gaps or show the genotype layout, which the picture omits. |
| D14 | V | V | Both describe six blocks, three checks in every block and 50 new lines once each. They distinguish 18 check plots from 50 new-line plots. |
| D15 | L | L | Both provide the two specific halves and the four plots per block. The N×P×K confounding is inferable from the two listed halves. Neither names it. |
| E01 | V | V | Both distinguish whole-plot variety and subplot nitrogen and show six blocks, three whole plots per block and four subplots per whole plot. |
| E02 | V | V | Both show three recipes on 45 batches, six portions per batch and baking temperature on portions. Day blocking remains unresolved in the key. |
| E03 | V | V | The directly viewed image shows the three plot scales and factor order. Short text confirms five nitrogen, three management and three variety levels with three replicates per terminal cell. The 32.77-inch figure requires zooming. |
| E04 | L | V | The picture shows 18 horizontal and nine vertical strips becoming 54 crossings and states the within-replicate crossing rule. It leaves strip intersections as prose. The short description conveys the rule and outcome. |
| E05 | L | L | Both show 18 genotype strips and nine nitrogen strips, 54 crossings and 108 subplots. "Within each replicate" and "Within each crossing" sit alongside aggregate counts, which can be mistaken for per-unit counts. Neither spells out horizontal vs vertical strips, and the picture cannot locate crossings or subplots. |
| E06 | V | V | Both follow three blocks through 24 whole plots, 96 timed subplots and 192 hill measurements. Hills are explicitly subsamples. Counts follow the dataset, which differs from its help page. |
| E07 | L | L | Both show the inferred whole-plot fertiliser, subplot variety groups, and 15 varieties per subplot. The plot-position basis is disclosed. Half-row and column placement is absent. |
| E08 | V | V | Both describe eight groups inferred from row order, shared A/B/C within group and all four D/E settings therein. No unsupported hard-to-change-factor claim. |
| E09 | V | V | Both show two blocks, eight A/B-treated batches and all four C/D combinations on the four sub-units per batch. |
| F01 | V | V | Both show two sampling levels (ten deliveries, three casks per delivery) and two paste-strength analyses per cask sample. |
| F02 | V | V | Both show two rats per treatment, three preparations per rat and two readings per preparation, with glycogen measured. |
| F03 | V | V | Both show four lots from each source, three wafers per lot and three sites per wafer, with oxide thickness measured by site. |
| F04 | V | V | Both show 30 lots contributing 60 boxes. Each lot's first box contributes two preparations and three tests. Its second box contributes one preparation and one test. Counts name the units at each stage. |
| F05 | L | L | Both show both snail origins on each boulder, two cages per origin and five snails per cage. They identify artificial data but omit that the source calls all four factors random. |
| F06 | L | L | The picture and short text show all 10 parts for each of three operators and two readings per pair. Neither identifies parts and operators as random factors. The measured quantity is unspecified in the key. |
| F10 | V | V | Both distinguish random selection of three trainees per gender, random allocation of four clients per trainee, and severity ratings. Target and actual counts are separate. |
| F11 | V | V | Both show four randomly selected schools and five students per program per school. They flag the conflicting accounts of how students or schools were assigned to programs. |
| G01 | V | V | Both identify the same 12 children at ages 30, 36, 42 and 48 months. The age-normed score and instrument at 30 months are stated. |
| G02 | V | V | All 10 people are explicitly carried through both noise conditions and all three angles. Each of the six conditions has ten reaction-time measurements. |
| G03 | V | V | Both distinguish two observed age groups of ten and all three angles for each group member, counting person-angle means. |
| G04 | L | L | Treatment, crossed gender cells and reused participants across three sessions are shown. The hour range appears in a repeated terminal label. Neither medium explicitly states the five measurements within every session and 15 per person. |
| G05 | V | V | Both show AB and BA sequences (8 and 9 people) and state that responses are measured in each period. The audit draws a shared outcome box. The gallery uses a separate per-period rendering. |
| G06 | V | V | Both show ABB and BAA, 18 people per sequence, with period 3 repeating period 2 and responses measured each period. |
| G07 | L | L | Both show the six three-period sequences and two participants per sequence, so predecessor balance can be reconstructed. The terminal outcome says only sprint time and leaves measurement in every period implicit. |
| G08 | V | V | Both show randomisation to two squares and then orders, with one subject per order and outcome at all three times. They avoid resolving the help page's conflicting animal count. |
| G09 | L | L | Both show 20 and 25 people, both item types per task, and the same 600-item pool. Neither shows the partially observed person–item incidence or accounts for 13,222 observed and 278 missing trials. |
| G10 | L | L | Both state the 6×48 trial blocks and the 4×3 cue-by-flanker design, but use untyped n = 10 under trial/outcome labels and omit that this is a simulation. |
| H01 | V | V | Both show 90 public and 70 Catholic schools, with pupils nested in those schools and mathematics measured by pupil. Sampling methods are left open. |
| H02 | V | V | Both show 107 schools, 312 randomly selected classrooms and 1,190 pupils nested in the classrooms. Methods of selecting schools and pupils remain open. |
| H03 | V | V | Both distinguish 30 randomly assigned dams, 27 observed litters and 322 pups measured for birth weight. The reason three dams are absent is unknown. |
| H04 | V | V | Both reflect the data-backed unit: condition is assigned at classroom level, with three rooms and 15 or 14 children per condition. The key documents a conflicting help-page sentence. |
| H05 | L | L | Both show random allocation and three measurements in both arms. The time-zero row appears after the treatment/control arm split, and neither medium says it is a pretreatment baseline. |
| H06 | V | V | Both show the same 16 boys and 11 girls at four ages and identify the X-ray distance, location and interval. |
| H08 | V | V | Both show 111 patients randomly assigned across two arms, the observed counts by clinic and arm, clinic-specific IDs, and measurements at baseline and four visits. Both leave the scope of randomisation by clinic open. |
| H13 | V | V | The separate primary and secondary inputs meet at pupils. Both identify 303 observed pairs and up to six secondary destinations from a primary. No pupil is treated as nested solely inside one school type. |
| H15 | L | L | Both distinguish 3,022 workers from 3,604 worker–firm memberships in 141 firms and say time weights earnings. They omit that the data are simulated and do not encode per-worker firm weights. |
| H17 | L | L | Both show 11,598 pupils, grade at entry, class type at entry and aggregate school/class-type movement. They omit 26,796 pupil-years and the 1–4 years per pupil. The specific randomisation claim remains unresolved in the key. |
| H19 | L | L | Both show both arms in all 13 trials, aggregate participant totals and tuberculosis cases by arm. The terminal numbers are aggregate. Neither explicitly identifies the paired trial-arm event and denominator counts as the records. |
| I02 | V | V | Both show 200 cases and 775 controls sampled separately and the recorded exposure variables. Sampling of controls remains open. |
| I03 | V | V | Both show 83 matched sets: 82 with two controls and one with one control. They distinguish set counts from counts of women and record the same exposure. |
| I06 | L | L | Random allocation of 69 and 68 patients and the 128 deaths and nine censored cases are shown. Neither explicitly identifies elapsed time to death or censoring as the measured quantity. |
| I08 | V | V | Both show the correct before/after month ranges (169 and 23 months) and the monthly outcome, treating the law as an interruption and leaving January on the before side. |
| I09 | L | L | Both show all eight state-by-earnings-by-period cells and distinct claims before and after. Neither identifies the benefit change as specific to high earners or marks the comparison roles. |
| J01 | V | V | Both show simple random sampling of 300 from 3,078 counties, with target and observed count identified, and acreage measured. |
| J02 | V | V | Both show the three school populations and 100, 50 and 50 sampled randomly within their types, with performance measured at school level. |
| J06 | V | V | Both show 184 clutches, feeding status at clutch level and two measured eggs per clutch. They leave the feeding and subsampling mechanisms open. |
| K03 | L | V | The picture states the 14×31 layout and all check columns as prose. It lacks the actual spatial layout. The short description correctly gives columns 1, 4, 7, …, 31, 154 checks and 280 single new lines, following the dataset's interval. The key records a conflicting interval in the help page. |

## Design features without a native figure

These designs can use counts and explanatory labels in a study flow. Their full geometry or membership needs a separate figure or table.

| Cases | Unsupported feature |
| --- | --- |
| D05, D06, D07, D11, D13, K03 | A plot, cell or treatment at a physical row–column coordinate. The flow labels state sizes, balance, gaps or check-column placement. They cannot place individual cells, show treatment intersections or mark the two missing plots in D13. |
| E04, E05, E07 | A field plan showing strip directions, intersections, subplots, or the physical row and column spans of the allocation. A split and a pool can summarize the hierarchy and describe the crossing rule. |
| D08, D09, D10, D12, G09, H13 | A native incidence map linking each pair of units across two axes. Incomplete-block, item–person and school–school membership can be summarized or enumerated as individual labelled branches or groups. A matrix is needed to show all occupied and empty combinations compactly. |
| H15 | Weighted multiple membership as a figure relation. The flow can give counts by number of firms. A membership table or weighted graph is needed for each worker's firm IDs and time shares. |
| C08, C09, C10, C11, C12, C13, K01 | Native factorial alias or defining-contrast displays, response-surface coordinates, simplex coordinates or a parent-by-parent diallel matrix. Notes can state the design's generators and dimensions. Showing the actual settings or cross positions requires the corresponding design table or plot. |

[`flow_folds()`](../man/flow_folds.Rd) draws evaluation splits and [`flow_timeline()`](../man/flow_timeline.Rd) draws dated intervals and events. The study flow schema supports branching and combining named groups. [public package exports](../NAMESPACE). The [extended review](textbook-ext-results-2026-11-26.md) also records designs whose archived true grades relied on words inside boxes. D10's exact archived grade and its missing incidence map are one example.

Other limitations in the direct-review table concern what a specific drawing or text conveys. A labelled baseline would resolve the H05 timing ambiguity, totals and explicit units would clarify G10 and H17, and a labelled elapsed-time measure would clarify I06. The I06 audit grade applies to the audit picture and text.

## Exact carry-forward of 38 archived pairs

For each row, the current PNG and short-text file had the same SHA-256 digests as their respective files in `dev/m10/audit/archive-replay/`. The picture and description codes resolve to two true grades for the same archived version. The replay uses revisions `0f30876` for core and `32fb97e` for extended cases. [core historical grades](textbook-grades.csv), [extended historical grades](textbook-ext-grades.csv), [replay instructions](milestone-10a-textbook-review-2026-12-01.md).

Exact reproduction preserves the earlier rubric's scope. The H09 reference, for example, drew visits as a chain even though the number with observations could increase after a missed visit. That known interpretation gap remains possible in the matching version. [extended review](textbook-ext-results-2026-11-26.md).

| Design | Archived version | Picture code, T | Short-text code, T |
| --- | --- | --- | --- |
| A07 | p | P13 | U13 |
| A08 | p | P22 | U22 |
| A09 | p | P11 | U11 |
| A10 | p | P12 | U12 |
| B04 | p | P37 | U37 |
| B05 | p | X38 | T38 |
| B07 | p | P15 | U15 |
| C04 | c | X40 | T40 |
| C08 | c | P34 | U34 |
| D04 | p | P28 | U28 |
| D09 | c | P20 | U20 |
| D10 | c | P33 | U33 |
| D12 | c | P06 | U06 |
| E10 | p | P35 | U35 |
| F07 | p | P32 | U32 |
| F08 | p | P03 | U03 |
| F09 | p | P18 | U18 |
| G11 | c | R18 | V18 |
| G12 | p | R17 | V17 |
| H07 | p | X34 | T34 |
| H09 | p | R12 | V12 |
| H10 | c | R10 | V10 |
| H11 | p | R25 | V25 |
| H12 | p | R29 | V29 |
| H14 | c | R26 | V26 |
| H16 | c | R28 | V28 |
| H18 | p | R32 | V32 |
| H20 | p | R27 | V27 |
| I01 | p | X39 | T39 |
| I04 | p | R24 | V24 |
| I05 | p | R02 | V02 |
| I07 | c | R03 | V03 |
| I10 | c | R05 | V05 |
| J03 | p | X24 | T24 |
| J04 | p | X13 | T13 |
| J05 | p | R08 | V08 |
| K01 | p | R19 | V19 |
| K02 | p | R23 | V23 |

## Verification

The review lists 79 unique directly graded IDs and 38 unique carry-forward IDs, with no overlap. Together those sets match the 117 audit rows and the combined key files. Independent SHA-256 comparison of the current and replay artifacts agrees with all 234 identity flags in the audit. The 38 transferred grade pairs also agree with the version, grade and code in the source archival grade files.
