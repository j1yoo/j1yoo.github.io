# PBA 12. Models of Uncertainty (Fall 2026)
# Run selected lines in order in RStudio. "Slide" is the number at the bottom right of each slide; "PDF p." in parentheses is the page in a PDF viewer.
# Packages used today: tidyverse (readr, dplyr, ggplot2) and infer. The pictures on slides 8 and 9 also use gridExtra.
# If infer or gridExtra is not installed yet, run this line once: install.packages(c("infer", "gridExtra"))
# The data (anes, social) are read from the web. midwest comes with ggplot2, and gss comes with infer.
#
# With set.seed(1) before a random draw, the draw is the same every time, so your output is the same as on the slides.
# Run the lines in order. If you run a random draw again without its set.seed(1) line, you get a different sample.
#
# The slides have five parts. The code is in parts 1, 2, 4, and 5. RStudio lists them in the outline of the script.
# The last picture on slide 10 and the code on slide 48 take the longest: each makes 1,000 copies of the 229,444 rows.
# Slides 5, 6, 15, 19 to 21, 25 to 28, 30 to 34, 37, 39 to 42, 47, and 49 are text. Slides 4, 12 to 14, 22, 29, and 38 show pictures, not data.

library(tidyverse)

# Part 1. Central Limit Theorem Redux -----------------------------------------------------------

# Slide 7 (PDF p. 10): Midwest Data Redux
library(ggplot2)
midwest

# Slide 8 (PDF p. 11): Population Dists. in Midwest Counties
# Left: percent of elders/seniors in poverty. Right: percent of children in poverty.
population_dist_1 <- midwest |>
    ggplot(aes(x = percelderlypoverty)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = 1) +
    lims(x = c(0,100), y = c(0,.15))   # lims(): the limits of the x and y axes, the same in both plots

population_dist_2 <- midwest |>
    ggplot(aes(x = percchildbelowpovert)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = 1) +
    lims(x = c(0,100), y = c(0,.15))

gridExtra::grid.arrange(population_dist_1, population_dist_2, nrow = 1)   # the two plots side by side
# R prints a warning for each plot here and on slide 9 ("Removed 2 rows ..."): lims() drops the two empty bars at the ends of the x axis.

# Slide 9 (PDF p. 12): Sampling Dists. from Midwest Counties
# 1,000 samples of 100 counties each, and the sample mean in every sample.
library(infer) # install the package if you haven't done so yet.
set.seed(1)   # the same random draws every time
sample_dist_1 <- midwest |>
    rep_slice_sample(reps = 1000, n = 100) |>
    group_by(replicate) |>
    summarize(percelderlypoverty = mean(percelderlypoverty)) |>
    ggplot(aes(x = percelderlypoverty)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = .1) +
    lims(x = c(10,18.5), y = c(0,2))

set.seed(1)
sample_dist_2 <- midwest |>
    rep_slice_sample(reps = 1000, n = 100) |>
    group_by(replicate) |>
    summarize(percchildbelowpovert = mean(percchildbelowpovert)) |>
    ggplot(aes(x = percchildbelowpovert)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = 0.1) +
    lims(x = c(10,18.5), y = c(0,2))

gridExtra::grid.arrange(sample_dist_1, sample_dist_2, nrow = 1)

# Slide 10 (PDF p. 13): Similarity in the Bootstrap/Null Distributions
# Top left: bootstrap distribution of the mean thermometer score for scientists (ANES data), with infer
anes <- read_csv("https://bit.ly/3TbUZXo")
set.seed(1)
boot_dist_infer <- anes |>
    specify(response = sci_therm) |>
    generate(reps = 1000, type = "bootstrap") |>
    calculate(stat = "mean")
visualize(boot_dist_infer)

# Top right: the same bootstrap distribution, with rep_slice_sample()
set.seed(1)
bootstrap_dist <- anes |>
    rep_slice_sample(prop = 1, reps = 1000, replace = TRUE) |>
    group_by(replicate) |>
    summarize(sci_therm_mean = mean(sci_therm))
bootstrap_dist |>
    ggplot(aes(x = sci_therm_mean)) +
    geom_histogram(binwidth = 0.1, color = "white")

# Bottom left: null distribution of the mean hours worked (GSS data), under the null of 40 hours
observed_mean <- gss |>
    specify(response = hours) |>
    calculate(stat = "mean")
set.seed(1)
null_dist <- gss |>
    specify(response = hours) |>
    hypothesize(null = "point", mu = 40) |>
    generate(reps = 1000, type = "bootstrap") |>
    calculate(stat = "mean")
null_dist |> visualize() +
    shade_p_value(observed_mean, direction = "two-sided")

# Bottom right: null distribution of the ATE in the social pressure experiment, under the null of no effect
social <- read_csv("https://bit.ly/4ampWhU")
social <- social |>
    filter(messages %in% c("Neighbors", "Control"))
social <- social |>
    mutate(turnout = if_else(primary2006 == 1, "Voted", "Didn't Vote"))
est_ate <- social |>
    specify(turnout ~ messages, success = "Voted") |>
    calculate(stat = "diff in props", order = c("Neighbors", "Control"))
set.seed(1)
null_dist <- social |>
    specify(turnout ~ messages, success = "Voted") |>
    hypothesize(null = "independence") |>
    generate(reps = 1000, type = "permute") |>
    calculate(stat = "diff in props", order = c("Neighbors", "Control"))
null_dist |>
    visualize() +
    shade_p_value(obs_stat = est_ate, direction = "both")

# Slide 11 (PDF p. 14): Conditions for the CLT
# 10,000 samples of 50 counties each: the sample means of percollege
set.seed(1)
midwest |>
    rep_slice_sample(n = 50, reps = 10000) |>
    group_by(replicate) |>
    summarize(`Average Percent College` = mean(percollege)) |>
    ggplot(mapping = aes(x = `Average Percent College`)) +
    geom_histogram(aes(y = after_stat(density)), binwidth = 0.2, color = "white") +
    coord_cartesian(xlim = c(14, 23), ylim = c(0, 0.7)) +
    # red curve: a normal curve with this mean and sd
    stat_function(fun = dnorm, args = c(mean = mean(midwest$percollege),
                                        sd = sd(midwest$percollege)/sqrt(50)),
                  color = "indianred1", linewidth = 1.5, xlim = c(14,23))

# Slide 16 (PDF p. 19): Normal Probability Calculations
pnorm(q = -1, mean = 0, sd = 1)

# Slide 17 (PDF p. 20): Normal Probability Calculations Cont.
1 - pnorm(q = -1, mean = 0, sd = 1)

# Slide 18 (PDF p. 21): Normal Quantiles
qnorm(p = 0.95, mean = 0, sd = 1) |> round(digits = 2)


# Part 2. Using the Normal for Inference --------------------------------------------------------

# Slide 23 (PDF p. 30): Where Do 1.64, 1.96, and 2.58 Come From?
qnorm(p = 0.975, mean = 0, sd = 1) |> round(digits = 2)

# the cutoffs for 90%, 95%, and 99%
qnorm(p = c(0.95, 0.975, 0.995), mean = 0, sd = 1) |> round(digits = 2)

# check: the area between -1.96 and 1.96
pnorm(q = 1.96, mean = 0, sd = 1) - pnorm(q = -1.96, mean = 0, sd = 1)

# Slide 24 (PDF p. 31): A 95% CI for the Cybertruck Poll
y_bar <- 0.43; n <- 300
se <- sqrt(y_bar * (1 - y_bar) / n); se        # estimated standard error

c(y_bar - 1.96 * se, y_bar + 1.96 * se)        # 95% CI


# Part 4. Hypothesis Testing with the CLT -------------------------------------------------------

# Slide 35 (PDF p. 44): Computing P-Values
options(scipen=999) # force R not to print numbers using sci. notations

pnorm(q = -4.56, mean = 0, sd = 1) + # prob. being below -4.56
    (1 - pnorm(q = 4.56, mean = 0, sd = 1)) # prob. being above 4.56

# Slide 36 (PDF p. 45): the observed Z on the standard normal curve
ggplot() +
    stat_function(fun = dnorm, xlim = c(-5, 5)) +   # the standard normal curve
    geom_vline(xintercept = c(-4.56, 4.56), linetype = "dashed", color = "grey60", linewidth = 1) +
    scale_x_continuous(breaks = c(-4.56, -2, 0, 2, 4.56), labels = c("-4.56", "-2", "0", "2", "4.56")) +
    labs(x = "Z (observed: -4.56)", y = NULL) +
    theme_classic()


# Part 5. Two-Sample Tests ----------------------------------------------------------------------

# Slide 43 (PDF p. 53): Calculating P-Values
pnorm(q = -2.54) + (1 - pnorm(q = 2.54))

# lower.tail = FALSE: the area to the right of 2.54 (default: the area to the left)
2 * pnorm(2.54, lower.tail = FALSE) # another way to compute the two-sided p-value

# Slide 44 (PDF p. 54): the two-sided p-value as the two grey areas under the standard normal curve
ggplot() +
    stat_function(fun = dnorm, xlim = c(-4, 4)) +
    # geom = "area": fill the area under the curve between the two xlim values
    stat_function(fun = dnorm, xlim = c(-4, -2.54), geom = "area", fill = "grey50") +
    stat_function(fun = dnorm, xlim = c(2.54, 4), geom = "area", fill = "grey50") +
    geom_vline(xintercept = c(-2.54, 2.54), linetype = "dashed", color = "grey60", linewidth = 1) +
    annotate("text", x = c(-3.3, 3.3), y = 0.03, label = "0.0055") +   # the area in each tail
    scale_x_continuous(breaks = c(-4, -2.54, 0, 2.54, 4), labels = c("-4", "-2.54", "0", "2.54", "4")) +
    labs(x = "Z (observed: 2.54)", y = NULL) +
    theme_classic()

# Slide 45 (PDF p. 55): The Full Experiment in R: Confidence Interval
library(tidyverse)
social <- read_csv("https://bit.ly/4ampWhU") |>
    filter(messages %in% c("Neighbors", "Control"))
est <- social |>
    group_by(messages) |>
    summarize(turnout = mean(primary2006), n = n()) |>
    mutate(se = sqrt(turnout * (1 - turnout) / n)); est       # SE of each group
ate <- est$turnout[2] - est$turnout[1]; ate                 # Neighbors minus Control
se_diff <- sqrt(est$se[1]^2 + est$se[2]^2); se_diff         # SE of the difference
c(ate - 1.96 * se_diff, ate + 1.96 * se_diff)               # 95% CI

# Slide 46 (PDF p. 56): The Full Experiment in R: Hypothesis Test
z <- (ate - 0) / se_diff; z

options(scipen = 0)                    # back to R's default number format
2 * pnorm(z, lower.tail = FALSE)       # two-sided p-value

# Slide 48 (PDF p. 58): Example: A Ratio Has No Simple SE Formula
ratio <- est$turnout[2] / est$turnout[1]; ratio             # Neighbors divided by Control

library(infer)
set.seed(1)
social |>
    specify(primary2006 ~ messages) |>
    generate(reps = 1000, type = "bootstrap") |>
    calculate(stat = "ratio of means", order = c("Neighbors", "Control")) |>
    get_ci(level = 0.95)
