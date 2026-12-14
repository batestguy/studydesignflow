<section class="study-hero" aria-labelledby="study-title">
<div class="study-hero-copy">
<p class="study-byline">An R package by <a href="https://github.com/batestguy">Jerry Bannister</a> with contributions from Esther Ben and Yusuf Strong Mashat</p>
<h1 id="study-title">Draw the path<br class="study-title-break"> through a study.</h1>
<p class="study-intro">Show where participants, samples, and records go. Use counts you already know or calculate them from your data.</p>
<div class="study-actions">
<a class="study-primary" href="articles/studydesignflow.html">Draw your first diagram <span aria-hidden="true">&rarr;</span></a>
<a href="#watch-walkthrough">Watch the walkthrough</a>
</div>
</div>
<figure class="study-figure">
<figcaption>Worked example <span>100-person trial</span></figcaption>
<img src="articles/studydesignflow_files/figure-html/trial-design-1.png" alt="100 participants split evenly into Treatment and Control. Three are lost from Treatment. Analysis includes 47 in Treatment and 50 in Control." width="614" height="384">
</figure>
</section>

## Run the trial in R {#trial-in-r}

Start with 100 participants, assign 50 to each group, and record the three
losses on Treatment. The order of the final counts matches the order of
the assigned groups.

~~~r
library(studydesignflow)

design <- flow_start("Participants", n = "100", stage = "Recruitment",
                     unit = "participants") |>
  flow_assign("Allocation", c("Treatment", "Control"), n = c("50", "50")) |>
  flow_exclude("Lost to follow-up", n = "3", from = "Treatment") |>
  flow_outcome("Analysis", "Analysed", n = c("47", "50"))

plot(design)
~~~

<p class="study-follow">Follow the <a href="articles/studydesignflow.html#r">full R lesson</a> for setup and export, or draw the same trial <a href="articles/studydesignflow.html#browser">in the browser</a> or <a href="articles/studydesignflow.html#spreadsheet">from a spreadsheet</a>.</p>

<section class="study-watch" aria-labelledby="watch-walkthrough">
<div class="study-watch-copy">
<p class="study-watch-time">3 min 53 sec</p>
<h2 id="watch-walkthrough">Watch the walkthrough</h2>
<p>Draw the trial, edit a two-source review, and see five complete R examples with their diagrams.</p>
<p><a id="study-watch-transcript" href="articles/walkthrough.html">Read the written walkthrough</a></p>
</div>
<div id="study-watch-player" class="study-watch-player"></div>
</section>

<section class="study-watch" aria-labelledby="watch-paper">
<div class="study-watch-copy">
<p class="study-watch-time">About 2 minutes</p>
<h2 id="watch-paper">Scroll the paper</h2>
<p>A caption-free scroll through all nine pages of the submitted article, pausing on the title page, each of the three figures, Table 1 and the Declarations, to the walkthrough soundtrack.</p>
</div>
<div id="study-paper-player" class="study-watch-player"></div>
</section>

## Find a guide

<div class="study-index">
<div><a href="articles/browser-and-spreadsheet.html">Browser and spreadsheet</a><p>Edit a two-source review and fix a branch error.</p></div>
<div><a href="articles/count-plants.html">Count plants from data</a><p>Trace each box back to rows in a built-in R dataset.</p></div>
<div><a href="articles/build-flows.html">Connect branches</a><p>Draw exclusions, repeats and pooled groups.</p></div>
<div><a href="articles/audit-counts.html">Trace, link and check counts</a><p>Reconcile planned and actual counts and link records by key.</p></div>
<div><a href="articles/time-and-evaluation.html">Show timing and evaluation</a><p>Draw study phases, fold grids and forecast gaps.</p></div>
<div><a href="articles/share-diagrams.html">Style, describe and export</a><p>Prepare figures, descriptions and methods for sharing.</p></div>
</div>

## Find a design like yours

<div class="study-index study-collections">
<div><a href="examples/textbook/index.html">Textbook study designs</a><p>30 worked examples with named datasets, diagrams and R scripts.</p></div>
<div><a href="examples/workflows/index.html">Study workflow gallery</a><p>25 worked cases, including 11 published studies with count sources.</p></div>
<div><a href="reference/index.html">Function reference</a><p>Look up arguments and examples by task.</p></div>
</div>
