---
layout: course-eci
order: 2
title: "Programming for Business Analytics (Graduate)"
description: "A graduate course on empirical analysis with R: from data wrangling and visualization to causal reasoning, regression, and uncertainty quantification, culminating in a research-grade project that prepares students for Experiments and Causal Inference."
semester: "Fall 2026"
semester_dates: "Sep 7 – Dec 26, 2026"
first_offered: "Fall 2021"
course_number: "ISS5066"
series: "Skills"
accent: "#2698ba"
logo: /assets/courses/pba/pba_badge.png
favicon_base: /assets/courses/pba/pba_favicon
og_image: https://j1yoo.github.io/assets/courses/pba/pba_badge.png
permalink: /teaching/pba-grad/
day: "Thursday"
time: "14:20–17:20"
location: "TSMC Bldg. R421"
instructor_office: "TSMC Bldg. R828B"
instructor_email: "jaewon.yoo [at] iss.nthu.edu.tw"
communication: "Lecture slides and R scripts are posted on this page under <strong>Materials</strong> as the course progresses. In-class exercises, assignments, grades, and announcements are on <strong><a href=\"https://eeclass.nthu.edu.tw/\" target=\"_blank\" rel=\"noopener noreferrer\">eeclass</a></strong> (NTHU's learning platform; enrolled students are added automatically). For private matters, email the instructor."

updates_note: "This page is updated during the semester. Recently changed items are listed below."
updates_max_height: "460px"

updates:
  - text: "<strong>Nov 27, 2026:</strong> A <a href=\"/teaching/pba-milestones/\">guide to the project milestones and the final report</a> is posted, and it is also linked under <strong>Evaluation</strong>. It explains what Milestone 4 (first analysis, due Sun Dec 6) asks for and how it leads to the final report."
    date: 2026-11-27
  - text: "<strong>Oct 5, 2026:</strong> A <a href=\"/teaching/pba-data/\">guide to finding data</a> for your team project is posted, and it is also linked under <strong>Evaluation</strong>. It lists sources of real data by topic and what to check before Milestone 2 (data and proposal), due Sun Oct 25."
    date: 2026-10-05
  - text: "<strong>Oct 5, 2026:</strong> Readings for Week 5 (<strong>Causality II: DAGs and Covariate Selection</strong>) are in the Weekly Schedule: chapters 6 and 8 of Huntington-Klein's <em>The Effect</em>, free to read online. Chapter 7 of the same book goes with your Week 6 team meeting."
    date: 2026-10-05
  - text: "<strong>Oct 1, 2026:</strong> A step-by-step <a href=\"/teaching/pba-github/\">guide to setting up Git and GitHub</a> for your team project is posted, and it is also linked under <strong>Evaluation</strong>. Milestone 1, your team's GitHub repository, is due Sun Oct 11."
    date: 2026-10-01
  - text: "<strong>Oct 1, 2026:</strong> Week 4 slides and R script are posted under <strong>Materials</strong>. This week's data are in the course data package <code>pbadata</code> (version 0.2.0), which installs from this site rather than from CRAN. To install or update it, restart R (Session &gt; Restart R) and run <code>install.packages(\"pbadata\", type = \"source\", repos = \"https://j1yoo.github.io/assets/courses/pba\")</code>. Then <code>library(pbadata)</code> loads it, and <code>packageVersion(\"pbadata\")</code> should show 0.2.0. The datasets are <code>ai_tutoring</code>, <code>linepay</code>, and <code>news</code>; type a dataset name such as <code>ai_tutoring</code> to see the data."
    date: 2026-10-01
  - text: "<strong>Sep 14, 2026:</strong> The existing reading list has been clarified across the weekly schedule: <strong>Required reading</strong> identifies preparation for each class, and <strong>Further reading</strong> provides optional references. Direct links and section ranges make the free readings easier to find. An R Basics companion handout adds explanations and worked examples to the reference slides under <strong>Materials</strong>."
    date: 2026-09-14
  - text: "<strong>Sep 13, 2026:</strong> Lecture slides and R scripts are now posted on this page under <strong>Materials</strong>, starting with Week 2 (<strong>Data Visualization</strong>) and the R Basics reference slides that accompany the Week 1 readings. Week 3 is <strong>Data Wrangling</strong>, Week 4 <strong>Causality</strong>, and Week 5 <strong>Causality II: DAGs and covariate selection</strong>."
    date: 2026-09-13
  - text: "<strong>Sep 6, 2026:</strong> Fall 2026 page published. In Week 6 (Oct 15) there is no class meeting; instead, teams meet the instructor by appointment to discuss research questions."
    date: 2026-09-06
  - text: "<strong>No take-home quizzes this year.</strong> The 5% \"Quizzes &amp; In-Class Exercises\" component consists of six in-class exercises, submitted on eeclass the same day; your best five count (1% each)."
  - text: "<strong>Team presentations with Q&amp;A</strong> in the final week."
  - text: "<strong>ISS5066, Thursdays.</strong> Undergraduates should enroll in <a href=\"/teaching/pba/\">ISS4066 (Undergraduate)</a>."

syllabus: /assets/courses/pba/ISS5066_PBA_Graduate_Syllabus_Fall_26.pdf

features:
  - title: "Data Wrangling & Viz"
    icon: "fas fa-chart-bar"
    description: "Transforming messy data into tidy formats and communicating insights with ggplot2."
  - title: "Causality & Regression"
    icon: "fas fa-balance-scale"
    description: "Evaluating causal claims and using simple and multiple linear regression."
  - title: "Statistical Uncertainty"
    icon_svg: "gaussian"
    description: "Sampling distributions, the bootstrap, confidence intervals, and hypothesis tests."
  - title: "Professional Workflow"
    icon: "fab fa-github"
    description: "R, RStudio, Quarto, git, and GitHub, plus directing and verifying AI-assisted analysis."

materials:
  - title: "Week 1: Course Introduction and R Programming Basics"
    url: "/assets/courses/pba/PBA_01_Course_Intro_Grad.pdf"
  - title: "Week 1(b): R Basics (reference)"
    url: "/assets/courses/pba/PBA_00_R_Basics_Reference.pdf"
    handout_url: "/assets/courses/pba/PBA_00_R_Basics_Handout.pdf"
    script_url: "/assets/courses/pba/PBA_R_Basics_Companion.R"
  - title: "Week 2: Data Visualization"
    url: "/assets/courses/pba/PBA_02_Data_Visualization.pdf"
    script_url: "/assets/courses/pba/PBA_02_Data_Visualization.R"
  - title: "Week 3: Data Wrangling with dplyr"
    url: "/assets/courses/pba/PBA_03_Data_Wrangling_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_03_Data_Wrangling.R"
  - title: "Week 4: Causality"
    url: "/assets/courses/pba/PBA_04_Causality_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_04_Causality.R"
  - title: "Week 5: No class meeting"
  - title: "Week 6: Causality II: DAGs and Covariate Selection"
    url: "/assets/courses/pba/PBA_05_DAGs.pdf"
    script_url: "/assets/courses/pba/PBA_05_DAGs.R"
  - title: "Week 7: Relationships, Importing, and Tidying Data"
    url: "/assets/courses/pba/PBA_05_Relationships_Tidying_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_05_Relationships_Tidying.R"
  - title: "Week 8: Prediction and Iteration"
    url: "/assets/courses/pba/PBA_06_Prediction_Iteration_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_06_Prediction_Iteration_Grad.R"
  - title: "Week 9: Regression and Model Fit"
    url: "/assets/courses/pba/PBA_07_Regression_Model_Fit_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_07_Regression_Model_Fit_Grad.R"
  - title: "Week 10: More on Regression"
    url: "/assets/courses/pba/PBA_08_More_on_Regression_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_08_More_on_Regression_Grad.R"
  - title: "Week 11: No class"
  - title: "Week 12: Sampling and Sampling Distributions"
    url: "/assets/courses/pba/PBA_09_Sampling_and_Sampling_Distributions_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_09_Sampling_and_Sampling_Distributions_Grad.R"
  - title: "Week 13: The Bootstrap and Confidence Intervals"
    url: "/assets/courses/pba/PBA_10_The_Bootstrap_and_Confidence_Intervals_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_10_The_Bootstrap_and_Confidence_Intervals_Grad.R"
  - title: "Week 14: Hypothesis Testing"
    url: "/assets/courses/pba/PBA_11_Hypothesis_Testing_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_11_Hypothesis_Testing_Grad.R"
  - title: "Week 15: Models of Uncertainty"
    url: "/assets/courses/pba/PBA_12_Models_of_Uncertainty_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_12_Models_of_Uncertainty_Grad.R"
  - title: "Week 16: Inference for Regression and Team Presentations"
    url: "/assets/courses/pba/PBA_13_Inference_for_Regression_Grad.pdf"
    script_url: "/assets/courses/pba/PBA_13_Inference_for_Regression_Grad.R"

schedule_content: |
  ## Weekly Schedule (Graduate, Thursdays)

  *Assignments are due before class starts (14:20); Sunday deadlines are 23:59. Week 5 (Oct 8) has no class meeting; Causality II is in Week 6 (Oct 15). Teams meet the instructor by appointment, ideally by Wednesday, Oct 21. The schedule is tentative; eeclass announcements take precedence. Use the resource links under each week to open slides and handouts or download R scripts.*

  **Before every class:** complete that week's **Required reading** and work through the examples, including any R code. This preparation is expected in the syllabus and supports your participation in class discussions and exercises. **Further reading** is optional. All required readings are freely accessible online.

  ### Part I: Working with Data in R

  **Week 1 (Sep 10): Course Introduction and R Programming Basics**
  <a class="badge-slides" href="/assets/courses/pba/PBA_01_Course_Intro_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_00_R_Basics_Reference.pdf">R basics (reference)</a> <a class="badge-slides" href="/assets/courses/pba/PBA_00_R_Basics_Handout.pdf">R basics (handout)</a>
  - Why learn programming and business analytics; what business analysts do
  - Course aims, organization, and expectations
  - Working in R and RStudio: objects, functions, and packages
  - Reproducible reports with Quarto
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§1.1–1.4](https://moderndive.com/1-getting-started.html#r-rstudio) (R/RStudio, objects, functions, packages, and data frames). Install R and RStudio before class.
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> AAG §§4.3, 5, 6 (R basics); VT Ch. 1–2 (working with and communicating data).

  **R Basics reference materials:** The reference slides and companion handout under Materials cover operators, data types, data structures, and writing functions, with explanations and examples to consult throughout the semester.
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Self-introduction on the eeclass discussion board by Mon Sep 14</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Swirl tutorials 1–3 by Week 2</em>
  </div>

  **Week 2 (Sep 17): Data Visualization**
  <a class="badge-slides" href="/assets/courses/pba/PBA_02_Data_Visualization.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_02_Data_Visualization.R" download>R script</a>
  - Exploring college education and poverty in Midwest counties
  - Building plots layer by layer with ggplot2: geoms, labels, scales, and mapping versus setting aesthetics
  - Comparing distributions with histograms, density plots, boxplots, and facets
  - Plotting grouped data and trends over time with Gapminder
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§1.2–1.4](https://moderndive.com/1-getting-started.html#code) (review); [MD §§2.1–2.7](https://moderndive.com/2-viz.html#grammarofgraphics) (grammar of graphics, scatterplots, line graphs, histograms, facets, and boxplots).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> AAG §7.2 (ggplot2); AAG Ch. 3–5 (additional R background); VT Ch. 3–4 (tools and patterns over time).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>In-class exercise E1 (gapminder)</em><br>
  <span class="badge-due">Due:</span> Group formation survey, Sun Sep 20
  </div>

  **Week 3 (Sep 24): Data Wrangling with dplyr**
  <a class="badge-slides" href="/assets/courses/pba/PBA_03_Data_Wrangling_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_03_Data_Wrangling.R" download>R script</a>
  - Operating on rows, columns, and groups
  - Bar plots
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§3.1–3.6](https://moderndive.com/3-wrangling.html#piping), [MD §3.8](https://moderndive.com/3-wrangling.html#other-verbs) (pipes, filtering, summaries, groups, new variables, sorting, and selecting columns); [MD §2.8](https://moderndive.com/2-viz.html#geombar) (bar plots).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> AAG §§12.1–12.9 (dplyr); VT Ch. 7 (visual comparisons).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>In-class exercise E2 (local news)</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Assignment 1 released: you have two weeks (due Thu Oct 8, before class)</em>
  </div>

  ### Part II: Causality, Prediction, and Regression

  **Week 4 (Oct 1): Causality**
  <a class="badge-slides" href="/assets/courses/pba/PBA_04_Causality_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_04_Causality.R" download>R script</a>
  - What is a causal effect?
  - Randomized experiments; calculating effects
  - Observational studies
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [IMS §§2.2–2.3](https://openintro-ims1.netlify.app/data-design#experiments) (experiments and observational studies); [QSS §§2.3–2.5](https://assets.press.princeton.edu/chapters/s2-11025.pdf) (potential outcomes, randomized experiments, and observational designs, pp. 46–63 of the publisher's free Chapter 2 PDF, which are pages 15–32 of the file; read it for the concepts, since its R code is base R).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> QSS §2.1 (the résumé experiment that opens the same chapter).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>In-class exercise E3 (Line Pay adoption)</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em><a href="/teaching/pba-github/">GitHub setup guide</a> posted</em>
  </div>

  **Week 5 (Oct 8): No class meeting**
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Assignment 2 released</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em><a href="/teaching/pba-data/">Guide to finding data</a> posted</em><br>
  <span class="badge-due">Due:</span> Assignment 1, Thu Oct 8 (before class)<br>
  <span class="badge-due">Due:</span> Milestone 1: GitHub repository, Sun Oct 11
  </div>

  **Week 6 (Oct 15): Causality II: DAGs and Covariate Selection**
  <a class="badge-slides" href="/assets/courses/pba/PBA_05_DAGs.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_05_DAGs.R" download>R script</a>
  - Drawing and reading DAGs: forks, chains, and colliders
  - Confounding, selection, and the backdoor criterion
  - What to control for, and what not to, in your project
  - With the causal-inference concepts in hand, discuss your research question and data before the proposal is due
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> Huntington-Klein, *The Effect*, [Ch. 6](https://theeffectbook.net/ch-CausalDiagrams.html) (causal diagrams) and [Ch. 8](https://theeffectbook.net/ch-CausalPaths.html) (causal paths and closing back doors); then [Ch. 7](https://theeffectbook.net/ch-DrawingCausalDiagrams.html) (drawing causal diagrams), as your team draws its DAG before the meeting. All three chapters are free to read on the author's site.
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> [Cunningham, *Causal Inference: The Mixtape*, Ch. 3](https://mixtape-1ed.netlify.app/03-directed_acyclical_graphs) (the same ideas with economics examples; skip the regression code for now); [Cinelli, Forney, and Pearl (2022)](https://ftp.cs.ucla.edu/pub/stat_ser/r493.pdf) (the source of the good-control and bad-control table in the slides); [DAGitty tutorials](https://www.dagitty.net/learn/) (interactive practice with d-separation and covariate roles).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em><a href="https://calendar.app.google/AkutVLBQks1gnJ9a7" target="_blank" rel="noopener noreferrer">book a slot via Google Calendar</a>, ideally by Wed Oct 21; meetings at TSMC Bldg. R828B</em>
  </div>

  **Week 7 (Oct 22): Relationships, Importing, and Tidying Data**
  <a class="badge-slides" href="/assets/courses/pba/PBA_05_Relationships_Tidying_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_05_Relationships_Tidying.R" download>R script</a>
  - Z-scores and correlation
  - Writing reusable functions for standardization
  - Pivoting longer; joining datasets
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§4.1–4.2](https://moderndive.com/4-tidy.html#csv) (importing and tidy data); [MD §§3.7.1–3.7.3](https://moderndive.com/3-wrangling.html#matching-key-variable-names) (joins); [MD §5.1.1](https://moderndive.com/5-regression.html#model1EDA) (correlation); [IMS §13.2.2](https://openintro-ims1.netlify.app/foundations-mathematical#standardizing-with-z-scores) (Z-scores).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> AAG §§6.1, 15.2–15.3, 18.2; QSS §§3.5–3.6.
  <div class="schedule-deliverables">
  <span class="badge-due">Due:</span> Milestone 2: data and proposal, Sun Oct 25
  </div>

  **Week 8 (Oct 29): Prediction and Iteration**
  <a class="badge-slides" href="/assets/courses/pba/PBA_06_Prediction_Iteration_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_06_Prediction_Iteration_Grad.R" download>R script</a>
  - Predicting election outcomes
  - Loops and conditional statements; evaluating predictions; time-series plots
  - Review: difference-in-differences (minimum wage study)
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [R4DS §27.3](https://r4ds.hadley.nz/base-R.html#sec-subset-one) and [R4DS §27.5](https://r4ds.hadley.nz/base-R.html#for-loops) (selecting with `[[` and for loops); [R4DS §12.5.1](https://r4ds.hadley.nz/logicals.html#if_else) (`if_else()`); [R4DS §17.2](https://r4ds.hadley.nz/datetimes.html#sec-creating-datetimes) (creating dates); review [MD §2.4](https://moderndive.com/2-viz.html#linegraphs) (line graphs). Then work through the Week 8 slides and R script (election prediction and evaluating predictions).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> QSS §4.1; AAG Ch. 10 (loops); VT Ch. 4 (patterns over time).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>In-class exercise E4 (2020 election polls)</em>
  </div>

  **Week 9 (Nov 5): Regression and Model Fit**
  <a class="badge-slides" href="/assets/courses/pba/PBA_07_Regression_Model_Fit_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_07_Regression_Model_Fit_Grad.R" download>R script</a>
  - Predicting with averages: binned means and k-nearest neighbors (KNN)
  - Modeling with a line; linear regression in R
  - Model fit (R-squared); overfitting and the bias–variance trade-off
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §5.1](https://moderndive.com/5-regression.html#model1) and [MD §5.3.2](https://moderndive.com/5-regression.html#leastsquares) (linear regression, fitted values, residuals, and least squares); [IMS §7.2.5](https://openintro-ims1.netlify.app/model-slr#r-squared) (R-squared). Then work through the Week 9 slides and R script.
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> QSS §§4.2.1–4.2.4, 4.2.6; [IMS §§7.1–7.3](https://openintro-ims1.netlify.app/model-slr#fit-line-res-cor) for additional explanation and practice; [ISLR](https://www.statlearning.com/) (<em>An Introduction to Statistical Learning</em>, 2nd ed., free online) §2.2 (overfitting, bias and variance) and §3.5 (KNN regression).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Assignment 3 and Problem Set 1 (IMS Ch. 7) released</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Course withdrawal period Nov 2–20</em><br>
  <span class="badge-due">Due:</span> Assignment 2
  </div>

  **Week 10 (Nov 12): More on Regression**
  <a class="badge-slides" href="/assets/courses/pba/PBA_08_More_on_Regression_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_08_More_on_Regression_Grad.R" download>R script</a>
  - Multiple regression
  - Many predictors: ridge, lasso, and elastic net; choosing the penalty by cross-validation
  - Linear regression for experimental data
  - Categorical predictors
  - Interactions
  - Difference-in-differences as a regression; two-way fixed effects
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §5.2](https://moderndive.com/5-regression.html#model2) (categorical predictors); [MD §§6.1–6.2](https://moderndive.com/6-multiple-regression.html#model4) (multiple regression); [ISLR](https://www.statlearning.com/) (<em>An Introduction to Statistical Learning</em>, 2nd ed., free online) §§6.2.1–6.2.3 (ridge, lasso, and choosing the penalty) and §5.1.3 (k-fold cross-validation).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> QSS §§4.2.6–4.3.2; [MD §6.3](https://moderndive.com/6-multiple-regression.html#mult-reg-related-topics) (model comparison and related topics); ISLR §7.1 (powers of a predictor), §6.4.2 (too many predictors), §6.5.2 (glmnet lab), and §3.3.2 (interactions); [An Introduction to glmnet](https://glmnet.stanford.edu/articles/glmnet.html) (elastic net).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>In-class exercise E5 (NYC condominiums)</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Problem Set 2 (IMS Ch. 8) released</em><br>
  <span class="badge-due">Due:</span> Problem Set 1, Sun Nov 15<br>
  <span class="badge-due">Due:</span> Milestone 3: first visualization, Sun Nov 15
  </div>

  ### Part III: Statistical Uncertainty

  **Week 11 (Nov 19): No class**

  <div class="schedule-deliverables">
  <span class="badge-due">Due:</span> Assignment 3<br>
  <span class="badge-due">Due:</span> Problem Set 2, Sun Nov 22
  </div>

  **Week 12 (Nov 26): Sampling and Sampling Distributions**
  <a class="badge-slides" href="/assets/courses/pba/PBA_09_Sampling_and_Sampling_Distributions_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_09_Sampling_and_Sampling_Distributions_Grad.R" download>R script</a>
  - Sampling framework
  - Sampling distributions and standard errors; unbiasedness and the law of large numbers
  - Random variables; the normal distribution and the central limit theorem
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§7.1–7.3](https://moderndive.com/7-sampling.html#sampling-activity) and [MD §7.5](https://moderndive.com/7-sampling.html#sampling-conclusion-central-limit-theorem) (sampling, sampling distributions, and the central limit theorem).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> [IMS §§13.1–13.3](https://openintro-ims1.netlify.app/foundations-mathematical#CLTsection) (normal models and standard errors).

  **Week 13 (Dec 3): The Bootstrap and Confidence Intervals**
  <a class="badge-slides" href="/assets/courses/pba/PBA_10_The_Bootstrap_and_Confidence_Intervals_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_10_The_Bootstrap_and_Confidence_Intervals_Grad.R" download>R script</a>
  - Resampling; bootstrap CIs for means and ATEs
  - Computing and interpreting CIs
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§8.1–8.5](https://moderndive.com/8-confidence-intervals.html#resampling-tactile) (resampling and confidence intervals); [IMS §20.2](https://openintro-ims1.netlify.app/inference-two-means#bootstrap-confidence-interval-for-the-difference-in-means) (bootstrap intervals for a difference in means).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> AAG §21.4; [MD §8.6](https://moderndive.com/8-confidence-intervals.html#case-study-two-prop-ci) (a worked comparison of two groups).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Assignment 4 released</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Problem Set 3 (IMS Ch. 11–12) released</em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Team consultations Nov 30–Dec 4: <a href="https://calendar.app.google/AkutVLBQks1gnJ9a7" target="_blank" rel="noopener noreferrer">book a slot via Google Calendar</a></em><br>
  <i class="fas fa-clipboard-list deliv-icon"></i> <em><a href="/teaching/pba-milestones/">Guide to the milestones and the final report</a> posted</em><br>
  <span class="badge-due">Due:</span> Milestone 4: first analysis, Sun Dec 6
  </div>

  **Week 14 (Dec 10): Hypothesis Testing**
  <a class="badge-slides" href="/assets/courses/pba/PBA_11_Hypothesis_Testing_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_11_Hypothesis_Testing_Grad.R" download>R script</a>
  - Hypothesis tests with infer; two-sample and permutation tests
  - Issues with hypothesis testing; power
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§9.1–9.4](https://moderndive.com/9-hypothesis-testing.html#ht-activity) (randomization tests and interpretation); [IMS §20.1](https://openintro-ims1.netlify.app/inference-two-means#rand2mean) (two-means randomization test); [IMS §14.4](https://openintro-ims1.netlify.app/decerr#pow) (power).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> [MD §§9.5–9.6](https://moderndive.com/9-hypothesis-testing.html#ht-case-study) (worked example and issues with testing).
  <div class="schedule-deliverables">
  <i class="fas fa-clipboard-list deliv-icon"></i> <em>Assignment 5 released</em><br>
  <span class="badge-due">Due:</span> Problem Set 3, Sun Dec 13
  </div>

  **Week 15 (Dec 17): Models of Uncertainty**
  <a class="badge-slides" href="/assets/courses/pba/PBA_12_Models_of_Uncertainty_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_12_Models_of_Uncertainty_Grad.R" download>R script</a>
  - Normal approximation and standard errors for confidence intervals and hypothesis tests
  - Comparing groups: confidence intervals and two-sample tests for experiments
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [IMS §§13.1–13.3](https://openintro-ims1.netlify.app/foundations-mathematical#CLTsection) and [IMS §13.6](https://openintro-ims1.netlify.app/foundations-mathematical#casestent) (normal models, standard errors, and confidence intervals); [IMS §20.4](https://openintro-ims1.netlify.app/inference-two-means#mathematical-model-for-estimating-the-difference-in-means) (intervals for a difference in means).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> [IMS §§13.4–13.5](https://openintro-ims1.netlify.app/foundations-mathematical#caseopp) (additional examples).
  <div class="schedule-deliverables">
  <span class="badge-due">Due:</span> Assignment 4
  </div>

  ### Part IV: Presentations

  **Week 16 (Dec 24): Inference for Regression and Team Presentations**
  <a class="badge-slides" href="/assets/courses/pba/PBA_13_Inference_for_Regression_Grad.pdf">Slides</a> <a class="badge-slides" href="/assets/courses/pba/PBA_13_Inference_for_Regression_Grad.R" download>R script</a>
  - One class day for both, with one extra hour of class time: class runs 13:20–17:20, starting one hour earlier than usual
  - Lecture: uncertainty for regression coefficients; presenting OLS regressions
  - <span class="badge-read badge-read-required"><i class="fas fa-book-open" aria-hidden="true"></i>Required reading:</span> [MD §§10.1–10.3](https://moderndive.com/10-inference-for-regression.html#regression-refresher) (regression tables, uncertainty, and conditions for inference); [IMS §25.1](https://openintro-ims1.netlify.app/inf-model-mlr#inf-mult-reg-soft) (multiple-regression output).
  - <span class="badge-read badge-read-optional"><i class="fas fa-book-open" aria-hidden="true"></i>Further reading (optional):</span> QSS §7.3; [MD §10.4](https://moderndive.com/10-inference-for-regression.html#infer-regression) (simulation-based inference).
  - Presentations: each team presents for 15 minutes, followed by Q&A; exact slots depend on the number of teams
  - Peer evaluation
  - **Preparation:** Review the project instructions and evaluation rubric on eeclass, and prepare your presentation and responses to questions.
  <div class="schedule-deliverables">
  <span class="badge-due">Due:</span> Final report, Sun Dec 27<br>
  <span class="badge-due">Due:</span> Assignment 5, Sun Dec 27
  </div>


textbooks_content: |
  ## Reading Materials

  Completing the assigned reading before each class is part of your responsibility throughout the semester, as set out in the syllabus. The weekly schedule distinguishes **Required reading (before class)** from **Further reading (optional)**. Work through the required sections and their examples, running any accompanying R code, and arrive ready to participate in discussions and exercises. Bring questions from your preparation so we can work through them in class.

  We learn R through practical data-analysis questions. Class time will focus on working through code, interpreting results, and making changes to answer new questions. Programming foundations such as objects, operators, data structures, and functions will be explained and revisited as we use them in visualization, data wrangling, and later analyses. Questions about these foundations are welcome throughout the course.

  ### Required reading: freely accessible resources

  - **[MD]** Ismay, Chester and Albert Y. Kim. [Statistical Inference via Data Science: A ModernDive into R and the Tidyverse](https://moderndive.com/1-getting-started.html). The schedule links to the first-edition online text and specifies the sections to read.
  - **[IMS]** Çetinkaya-Rundel, Mine and Johanna Hardin. 2021. [Introduction to Modern Statistics, 1st ed.](https://openintro-ims1.netlify.app/). OpenIntro. Use this linked edition for the section numbers in the reading list.
  - **[R4DS]** Wickham, Hadley, Mine Çetinkaya-Rundel, and Garrett Grolemund. [R for Data Science, 2nd ed.](https://r4ds.hadley.nz/) Free online; the schedule links to the sections to read.
  - **Course materials:** lecture slides, R scripts, and handouts are linked under Materials. The [R Basics reference slides](/assets/courses/pba/PBA_00_R_Basics_Reference.pdf) and [companion handout](/assets/courses/pba/PBA_00_R_Basics_Handout.pdf) explain the programming foundations and remain available throughout the semester. Additional course notes named in the schedule will be posted before the relevant class.
  - **Other free chapters:** a few weeks assign chapters from other books that are free online. The schedule lists the sections to read.
    - **[ISLR]** James, Gareth, Daniela Witten, Trevor Hastie, and Robert Tibshirani. 2021. [An Introduction to Statistical Learning: with Applications in R, 2nd ed.](https://www.statlearning.com/) Springer. Assigned in Week 10 (ridge, lasso, and cross-validation).
    - Huntington-Klein, Nick. [The Effect: An Introduction to Research Design and Causality](https://theeffectbook.net/). Assigned in Week 6 (causal diagrams).
    - **[QSS]** Chapter 2 of Imai and Williams, *Quantitative Social Science* (listed under Further reading), is free on the publisher's site. Assigned in Week 4 (causality).

  ### Further reading: optional references

  These books provide additional explanations and examples. Purchasing them is not required.

  - **[QSS]** Imai, Kosuke and Nora Webb Williams. 2022. *Quantitative Social Science: An Introduction in tidyverse*. Princeton University Press.
  - **[AAG]** Lander, Jared P. 2017. *R for Everyone: Advanced Analytics and Graphics*, 2nd ed. Addison-Wesley Professional.
  - **[VT]** Yau, Nathan. 2011. *Visualize This: The FlowingData Guide to Design, Visualization, and Statistics*. Wiley.
  - Cunningham, Scott. [Causal Inference: The Mixtape](https://mixtape-1ed.netlify.app/). Yale University Press. The first edition is free online. Week 6 lists Chapter 3.

  ## Software

  - [R](https://cloud.r-project.org/) and [RStudio Desktop](https://posit.co/download/rstudio-desktop/). Visual Studio Code is fine as an editor.
  - Quarto (bundled with RStudio) for reproducible reports; git and GitHub for the final project.
  - AI tools (ChatGPT, Claude, Gemini, agentic coding assistants) are permitted and expected; see the AI use policy.

assignments_content: |
  ## Grading

  | Component | Weight |
  |:---|:---:|
  | Final project (report, presentation Q&A, milestones, peer evaluation) | 50% |
  | Assignments (5) | 15% |
  | Problem sets (3) | 10% |
  | In-class exercises (best 5 of 6) | 5% |
  | Attitude / participation | 10% |
  | Attendance | 10% |

  Within the final project: written report, presentation with Q&A, four milestones, and peer evaluation. A rubric is provided on eeclass.

  ## Final Project

  A team research project held to a research-grade standard: self-collected or non-trivial data, an explicit identification argument, and analysis carried to publishable-style depth. The deliverable is a portfolio-ready article or webpage with a linked GitHub repository containing all code. Team meetings by appointment (ideally by Wednesday, Oct 21) give feedback on your research question and data before the proposal is due.

  ### Sample Evaluation

  To give you a clear sense of expectations and grading criteria, here is a sample final report with the instructor's evaluation from last year's graduate section (names and student IDs removed). It is the kind of project this section asks for: a real identification strategy, not only a regression.

  - [Sample Final Report (PDF)](/assets/courses/pba/PBA_Sample_Final_Report_Grad.pdf){:target="_blank"}: "Policy Strictness and Heterogeneous Mobility Responses", a natural experiment comparing Denmark's mandatory lockdown with Sweden's voluntary approach using Google mobility data and a difference-in-differences design with date fixed effects and heterogeneity by employment and poverty
  - [Sample Instructor Evaluation (PDF)](/assets/courses/pba/PBA_Sample_Evaluation_Grad.pdf){:target="_blank"}: rubric scores by section, comments, and suggestions (90/100)

  ### Project Milestones

  | Milestone | Due |
  |:---|:---|
  | GitHub repository | Sun Oct 11 |
  | Data and proposal | Sun Oct 25 |
  | First visualization | Sun Nov 15 |
  | First analysis | Sun Dec 6 |
  | Final report | Sun Dec 27 |
  | Presentation and Q&A | Thu Dec 24 |

  ## Git and GitHub Setup

  Your team project lives in a public GitHub repository. Before Milestone 1 (due Sun Oct 11), each team member needs a GitHub account, Git on their laptop, and RStudio connected to GitHub. The [step-by-step guide](/teaching/pba-github/) takes about 30 minutes.

  ## Finding Data

  Milestone 2 (data and proposal) is due Sun Oct 25. The [guide to finding data](/teaching/pba-data/) lists sources of real data by topic, a checklist for judging a dataset, and what the proposal covers.

  ## Milestones and the Final Report

  Milestone 4 (first analysis) is due Sun Dec 6. The [guide to the milestones and the final report](/teaching/pba-milestones/) explains what each milestone asks for, how the first analysis leads to the final report, and what the final report contains.

  ## Assignments

  Five assignments, each a short Quarto report on a provided dataset applying the method just covered (data wrangling and visualization, causality, regression and prediction, the bootstrap, hypothesis testing). Late submissions lose 1 percentage point of the assignment's weight per day.

  ## Problem Sets

  Three problem sets drawn from *Introduction to Modern Statistics* (Ch. 7; Ch. 8; Ch. 11–12), submitted as a single PDF.

  ## In-Class Exercises

  Six short exercises done during class without generative AI and uploaded to eeclass the same day; your best five count (1% each). Each ends with a verification step: check what your code actually did before you trust the output.

policies_content: |
  ## Course Policies

  ### AI Use Policy
  Students are permitted to use AI tools, including large language models and agentic coding assistants (e.g., ChatGPT, Claude, Gemini), for assignments and the final project. You are fully responsible for everything you submit. The final project is designed so that a high-quality result requires genuine understanding; AI accelerates competent work but does not substitute for it. However, it is imperative that the final submission predominantly reflects the student's understanding and personal input. Students who use AI tools must adhere to the following guidelines:

  - **Thorough explanation:** provide a detailed explanation of how the AI tool was used in completing the work.
  - **Original AI responses:** submit the original responses generated by the AI tool alongside your submission.
  - **Critical evaluation and personal input:** critically evaluate the AI-generated content and clearly indicate the portions modified or expanded with your own insights and understanding.
  - **Proper attribution:** give proper attribution to AI-generated content, clearly indicating the sections that are AI-generated.

  Attempting to cheat the system by relying heavily on AI-generated content without substantial personal input is ultimately the student's loss, as it undermines the learning process.

  In line with NTHU's Implementation Guidelines on AI Ethics Statements and Learning Assessment (Sep 2026): if AI use is identified but not disclosed as required, the work may be re-evaluated or assigned no credit. In-class exercises are completed without generative AI. When the instructor uses AI to produce teaching materials or learning resources, this is indicated in the materials. By enrolling in this course, students are considered to have agreed to this statement.

  ### Academic Honesty
  All submitted work must be your own. A first violation results in a zero for that assignment; subsequent violations result in a failing grade. Cheating, plagiarism, self-plagiarism, and misrepresentation of authorship all count. Submissions may be checked with Turnitin.

  ### Attendance and Participation
  Attend every class with your laptop. Attendance is recorded from Week 2 and counts for 10%; each missed class costs about 1% of the final grade. Notify the instructor or a TA before class if you must miss it. Participation is assessed through in-class discussion and the eeclass discussion board.
---

## Course Overview

This course teaches you to turn messy business data into defensible answers with R. You will learn to wrangle and visualize data, evaluate claims about causality, fit and interpret linear regressions, and quantify how much you should trust an estimate through sampling distributions, the bootstrap, confidence intervals, and hypothesis tests. We practice these methods with real datasets and simulated examples, and the semester culminates in a team project published as a portfolio-ready article with a public GitHub repository.

Agentic AI now writes much of the code. The skill that matters has shifted from writing code to directing and verifying it: without the underlying building blocks, you cannot tell when an analysis is wrong, and you end up steered by the tool rather than steering it. The course therefore builds programming and visualization foundations first, then turns to statistical inference, and every in-class exercise ends with a verification step.

This is the graduate course (ISS5066, Thursdays). The emphasis goes beyond applying the methods to evaluating and producing rigorous empirical research: the final project must use self-collected or non-trivial data, address identification and threats to inference, and reach greater analytical depth. It also builds the foundation for Experiments and Causal Inference (ISS5096). Students may not receive credit for both ISS4066 and ISS5066.

## Preparation and Participation

Completing the assigned reading before class is part of your responsibility **every week**, as set out in the syllabus. Follow the **Required reading** listed for each week in the **Schedule** tab, work through the examples, and run any accompanying R code. Class discussions and exercises build on this preparation, so come ready to use the ideas and discuss questions that arise from the reading.

We will use class time to work through analysis code, interpret results, compare approaches, and adapt examples to new questions. We will explain and revisit R fundamentals, including objects, operators, data structures, and functions, as we use them in visualization, data wrangling, and later topics. Questions about these foundations are welcome throughout the course.

Required readings are freely accessible online. **Further reading** is optional and provides additional explanation and depth; purchasing those books is not required. The **R Basics companion handout** provides fuller explanations and worked examples to consult as needed throughout the semester.

## Learning Objectives

- **Data wrangling and visualization:** filter, summarize, group, join, and reshape data with the tidyverse, and build clear exploratory graphics with ggplot2.
- **Causality and regression:** distinguish randomized experiments from observational studies, and use simple and multiple linear regression to reach defensible conclusions.
- **Statistical uncertainty:** reason with sampling distributions, the bootstrap, confidence intervals, and hypothesis tests, including permutation tests and power.
- **Professional workflow:** R, RStudio, Quarto, git, and GitHub, plus the habit of checking what AI-assisted code actually did.

## Who Should Take This Course

No prerequisites. The course is designed for students from any background who want a working foundation in data analysis for business.

## Teaching Team

### Instructor

<div class="instructor-card">
  <img src="/assets/img/prof_jaewon_yoo.jpg" alt="Jaewon Yoo" class="photo-clickable" data-full="/assets/img/prof_jaewon_yoo.jpg">
  <div class="instructor-info">
    <p><strong><a href="https://j1yoo.github.io/" target="_blank" rel="noopener noreferrer">Jaewon Yoo</a></strong> · Assistant Professor</p>
    <p>Institute of Service Science, College of Technology Management<br>National Tsing Hua University</p>
    <ul class="info-list" style="margin-top: 0.5rem;">
      <li><i class="fas fa-door-open"></i> TSMC Bldg. R828B</li>
      <li><i class="fas fa-envelope"></i> jaewon.yoo [at] iss.nthu.edu.tw</li>
      <li><i class="fas fa-calendar-check"></i> Office hours by appointment: <a href="https://calendar.app.google/AkutVLBQks1gnJ9a7" target="_blank" rel="noopener noreferrer">book a slot via Google Calendar</a>.</li>
    </ul>
  </div>
</div>

### Teaching Assistant

<div class="ta-grid">
  <div class="ta-card">
    <span class="ta-photo">
      <img src="/assets/courses/pba/ta_mave_alexander.jpg" alt="Mave Kimara Alexander" class="photo-clickable" data-full="/assets/courses/pba/ta_mave_alexander.jpg">
    </span>
    <div class="ta-info">
      <p class="ta-name">Mave Kimara Alexander</p>
      <p class="ta-affiliation">M.S. Student, Taipei School of Economics and Political Science (TSE) &middot; NTHU IMBA alumna</p>
      <p class="ta-contact"><i class="fas fa-envelope"></i> mave [at] gapp.nthu.edu.tw</p>
    </div>
  </div>
</div>

## Course Platforms

| Purpose | Platform |
|:--------|:---------|
| Syllabus, weekly schedule, policies, lecture slides, R scripts | This website |
| Announcements, in-class exercise and assignment submissions, grades, discussion board | eeclass |
| Office hours and project consultations | [Google Calendar booking](https://calendar.app.google/AkutVLBQks1gnJ9a7) |
| Team project repository and code; see the [Git and GitHub setup guide](/teaching/pba-github/) | GitHub |
| Private matters | Email |
