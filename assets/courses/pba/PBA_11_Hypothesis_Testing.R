# PBA 11. Hypothesis Testing (Fall 2026)
# Run selected lines in order in RStudio. "Slide" is the number at the bottom right of each slide; "PDF p." in parentheses is the page in a PDF viewer.
# Packages used today: tidyverse (readr, dplyr, ggplot2) and infer.
# If infer is not installed yet, run this line once: install.packages("infer")
# The data (tea, social) are read from the web. gss comes with infer.
#
# With a set.seed() line before a random draw, the draw is the same every time, so your output is the same as on the slides.
# Run the lines in order. If you run a random draw again without its set.seed() line, you get a different sample.
#
# The slides have five parts. The code is in parts 1 to 3. RStudio lists them in the outline of the script.
# The commands on slides 37, 38, and 42 take the longest: each makes 1,000 copies of the 229,444 rows.
# Slides 8 to 12, 18, 19, 23, 24, 28, 31, and 32 are text. Slides 4 and 29 show pictures, not data.

library(tidyverse)


# Part 1. The Lady Tasting Tea ------------------------------------------------------------------

# Slide 5 (PDF p. 8): Lady Tasting Tea Data
tea <- read_csv("https://bit.ly/3RfqcGz"); tea
tea |>
    summarize(sum(truth == guess))

# Slide 6 (PDF p. 9): Thought Experiment
set.seed(4033)   # the same random draws every time, as on the slides
one_guess <- tea |>
    mutate(random_guess = sample(guess)); one_guess
one_guess |>
    summarize(sum(truth == random_guess))

# Slide 7 (PDF p. 10): Another Guess
another_guess <- tea |>
    mutate(random_guess = sample(guess)); another_guess
another_guess |>
    summarize(sum(truth == random_guess))


# Part 2. Hypothesis Tests Using infer ----------------------------------------------------------

# Slide 13 (PDF p. 17): Statistical Thought Experiment
set.seed(25)
null_dist <- tibble(
    # n: number of simulated polls (like reps in infer functions); size: sample size
    trump_share = rbinom(n = 1000, size = 1363, prob = 0.475) / 1363
  )
ggplot(null_dist, aes(x = trump_share)) +
    geom_histogram(binwidth = 0.01) +
    geom_vline(xintercept = 0.44, color = "indianred1", linewidth = 1.25) +
    geom_vline(xintercept = 0.475, linewidth = 1.25)

# Slide 15 (PDF p. 19): P-Value
mean(null_dist$trump_share <= 0.44) + mean(null_dist$trump_share >= 0.51)

# Slide 16 (PDF p. 20): Two-Sided P-Value
ggplot(null_dist, aes(x = trump_share)) +
    geom_histogram(binwidth = 0.01) +
    geom_vline(xintercept = 0.44, color = "indianred1", linewidth = 1.25) +
    geom_vline(xintercept = 0.51, color = "indianred1", linewidth = 1.25) +
    geom_vline(xintercept = 0.475, linewidth = 1.25)

# Slide 17 (PDF p. 21): One-Sided Tests
mean(null_dist$trump_share <= 0.44)

# Slide 21 (PDF p. 25): GSS Data from infer
library(infer) # if you haven't done so already!
gss # Subset of data from the General Social Survey (GSS).
    # year: survey year (1973 to 2018); hompop: number of persons in the household
    # finrela: family income compared with the average (self-rated); weight: survey weight
    # hours: hours worked in the week before the survey

# Slide 22 (PDF p. 26): What is the Average Hours Worked?
gss |>
    summarize(mean(hours))
observed_mean <- gss |>
    specify(response = hours) |>
    calculate(stat = "mean"); observed_mean

# Slide 25 (PDF p. 29): Specify the Hypotheses
gss |>
    specify(response = hours) |>
    hypothesize(null = "point", mu = 40)

# Slide 26 (PDF p. 30): Generate the Null/Reference Distribution
set.seed(1)
null_dist <- gss |>
    specify(response = hours) |>
    hypothesize(null = "point", mu = 40) |>
    generate(reps = 1000, type = "bootstrap") |>
    calculate(stat = "mean"); null_dist

# Slide 27 (PDF p. 31): Visualize the P-Value
null_dist |> visualize() + 
    shade_p_value(observed_mean, direction = "two-sided")
null_dist |> get_p_value(obs_stat = observed_mean, direction = "two-sided") |> pull()


# Part 3. Two-Sample Permutation Tests with infer -----------------------------------------------

# Slide 30 (PDF p. 35): Social Pressure Data
library(infer)
social <- read_csv("https://bit.ly/4ampWhU"); social

# Slide 33 (PDF p. 38): Permuting the Labels
social <- social |>
    filter(messages %in% c("Neighbors", "Control"))
set.seed(1)
social |>
    mutate(messages_permute = sample(messages)) |>
    select(primary2006, messages, messages_permute)

# Slide 34 (PDF p. 39): Calculating the Difference in Proportion
social <- social |>
    mutate(turnout = if_else(primary2006 == 1, "Voted", "Didn't Vote"))
est_ate <- social |>
    specify(turnout ~ messages, success = "Voted") |>
    calculate(stat = "diff in props", order = c("Neighbors", "Control")); est_ate

# Slide 35 (PDF p. 40): Specify the Relationship of Interest
social |>
    specify(turnout ~ messages, success = "Voted")

# Slide 36 (PDF p. 41): Set Up the Hypotheses
social |>
    specify(turnout ~ messages, success = "Voted") |>
    hypothesize(null = "independence")

# Slide 37 (PDF p. 42): Generate the Permutations
set.seed(1)
social |>
    specify(turnout ~ messages, success = "Voted") |>
    hypothesize(null = "independence") |>
    generate(reps = 1000, type = "permute")

# Slide 38 (PDF p. 43): Calculating the Diff in Props in Each Sample
set.seed(1)
null_dist <- social |>
    specify(turnout ~ messages, success = "Voted") |>
    hypothesize(null = "independence") |>
    generate(reps = 1000, type = "permute") |>
    calculate(stat = "diff in props", order = c("Neighbors", "Control")); null_dist

# Slide 39 (PDF p. 44): Visualize the Null/Reference Distribution
null_dist |>
    visualize()

# Slide 40 (PDF p. 45): Calculating P-Values
ate_pval <- null_dist |>
    get_p_value(obs_stat = est_ate, direction = "both"); ate_pval

# Slide 41 (PDF p. 46): Visualize P-Values
null_dist |>
    visualize() +
    shade_p_value(obs_stat = est_ate, direction = "both")

# Slide 42 (PDF p. 47): Hypothesis Tests and Confidence Intervals
set.seed(1)
social |>
    specify(turnout ~ messages, success = "Voted") |>
    generate(reps = 1000, type = "bootstrap") |>
    calculate(stat = "diff in props",
              order = c("Neighbors", "Control"))  |>
    get_ci(level = 0.95)
