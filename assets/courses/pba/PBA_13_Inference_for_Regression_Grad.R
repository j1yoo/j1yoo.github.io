# PBA 14. Inference for Linear Regression (Fall 2026)
# Run selected lines in order in RStudio. "Slide" is the number at the bottom right of each slide; "PDF p." in parentheses is the page in a PDF viewer.
# Packages used today: tidyverse (readr, dplyr, tidyr, ggplot2), infer, broom, and modelsummary. Slide 22 also uses knitr, and the picture on slide 15 uses gridExtra.
# If one of them is not installed yet, run this line once: install.packages(c("infer", "broom", "modelsummary", "knitr", "gridExtra"))
# The data (ajr) are read from the web. So are the two small made-up data sets for the picture on slide 17.
#
# With set.seed(1) before a random draw, the draw is the same every time, so your output is the same as on the slides.
# Run the lines in order. If you run a random draw again without its set.seed(1) line, you get a different sample.
#
# The slides have three parts. The code is in parts 1 and 2. RStudio lists them in the outline of the script.
# Slides 6, 9, 10, 16, 21, 23, 30, and 33 and the first page of slide 7 are text. Slides 4, 18, 24, 31, 32, and 34 show pictures, not data.

library(tidyverse)

# Part 1. Inference for Linear Regression -------------------------------------------------------

# Slide 5 (PDF p. 8): The AJR Data
ajr <- read_csv("https://bit.ly/3RUJDWK"); ajr

# Slide 7, second page (PDF p. 11): Least Squares: The Lowest Point of the SSR Bowl
# For these two pictures we measure property rights from their mean, 7.21: avexpr_c is 0 for a country with average property rights.
# The slope is the same as with avexpr (slide 8). The intercept becomes the height of the line at that average: 8.459, the mean of logpgp95.
# With avexpr itself the bowl is very long and narrow: avexpr is far from 0, so a steeper line needs a much lower intercept.
ajr_c <- ajr |>
  drop_na(logpgp95, avexpr) |>                 # the 111 countries with both values
  mutate(avexpr_c = avexpr - mean(avexpr))
fit_c <- lm(logpgp95 ~ avexpr_c, data = ajr_c)
b0_hat <- coef(fit_c)[1]   # 8.459
b1_hat <- coef(fit_c)[2]   # 0.532

# ssr() is our own function: the sum of squared residuals of the line with intercept b0 and slope b1.
ssr <- function(b0, b1) {
  sum((ajr_c$logpgp95 - b0 - b1 * ajr_c$avexpr_c)^2)
}
ssr(b0_hat, b1_hat)   # 56.18: the SSR at the lm() estimates
ssr(8.2, 0.6)         # 65.09: another pair is another line, and its SSR is larger

# SSR for 61 x 61 pairs around the estimates (the for loop of PBA 6).
b1_values <- seq(b1_hat - 0.25, b1_hat + 0.25, length.out = 61)
b0_values <- seq(b0_hat - 0.55, b0_hat + 0.55, length.out = 61)
bowl <- tibble(beta1 = rep(b1_values, times = 61),      # 1. output: one row per pair
               beta0 = rep(b0_values, each = 61), ssr = NA)
for (i in 1:nrow(bowl)) {                               # 2. sequence
  bowl$ssr[i] <- ssr(bowl$beta0[i], bowl$beta1[i])      # 3. body
}

# Left picture: persp() (base R) draws the SSRs as a surface. It takes them as a matrix: one row per slope, one column per intercept.
height <- matrix(bowl$ssr, nrow = 61)
view <- persp(x = b1_values, y = b0_values, z = height,
              theta = 32, phi = 26,                       # the direction we look from
              col = "thistle", border = NA, shade = 0.15, # one color, with a little shadow
              xlab = "beta1 (slope)", ylab = "beta0 (intercept)", zlab = "SSR")
# trans3d() returns the place of a point in that picture. Dot: the lm() estimates.
points(trans3d(b1_hat, b0_hat, ssr(b0_hat, b1_hat), view), pch = 21, bg = "indianred1", cex = 1.2)

# Right picture: the same bowl from above. geom_contour() draws lines along which SSR is the same: here 57, 60, 65, and 72.
ggplot(bowl, aes(x = beta1, y = beta0)) +
  geom_contour(aes(z = ssr), breaks = c(57, 60, 65, 72), color = "grey40") +
  annotate("point", x = b1_hat, y = b0_hat, shape = 21, fill = "indianred1", size = 3) +
  annotate("text", x = b1_hat, y = b0_hat + 0.07, label = "least squares", hjust = -0.1) +
  labs(x = "beta1: slope", y = "beta0: intercept") +
  lims(x = range(b1_values), y = range(b0_values))   # the same ranges of slopes and intercepts as the bowl

# Slide 8 (PDF p. 12): Least Squares in R
coef(lm(logpgp95 ~ avexpr, data = ajr))   # the intercept and the slope with the smallest sum of squared residuals

# The line with this intercept and slope, drawn on the data.
ajr |>
  ggplot(aes(x = avexpr, y = logpgp95)) +
  geom_point(size = 1.5) +
  geom_smooth(method = "lm", se = F, color = "indianred3", linewidth = 1.5) +
  labs(x = "Strength of property rights", y = "Log GDP pc, 1995")
# R prints two warnings here ("Removed 52 rows ..."): 52 of the 163 countries have no value for one of the two variables.

# Slide 11 (PDF p. 15): Simulation in R
library(infer)
ajr_pop <- ajr |>
  drop_na(avexpr, logpgp95)   # the 111 countries with both values: our "population"

set.seed(1)
ajr_samples <- ajr_pop |>
  rep_slice_sample(n = 30, replace = TRUE, reps = 1000) |>   # 1,000 samples of n = 30
  group_by(replicate) |>
  summarize(b0 = coef(lm(logpgp95 ~ avexpr))[1],   # intercept of this sample's line
            b1 = coef(lm(logpgp95 ~ avexpr))[2])   # slope of this sample's line
ajr_samples

# Slide 12 (PDF p. 16): Population Regression
# Gray points: the 111 countries. Red line: the regression line fitted to all of them.
lm_pop <- lm(logpgp95 ~ avexpr, data = ajr_pop)

plot_pop <- ajr_pop |>
  ggplot(aes(x = avexpr, y = logpgp95)) +
  geom_point(size = 2, color = "gray") +
  labs(x = "Strength of property rights", y = "Log GDP pc, 1995") +
  geom_abline(intercept = coef(lm_pop)[1], slope = coef(lm_pop)[2], color = "red3", linewidth = 2) +
  theme_bw()
plot_pop

# Slide 13 (PDF p. 17 to 21): Randomly Sampling from AJR
# One picture for each of the first five samples. Black points: the 30 countries in the sample. Blue line: the line fitted to them.
set.seed(1)   # the same seed as on slide 11, so these are the same 1,000 samples, now kept with their rows
ajr_draws <- ajr_pop |>
  rep_slice_sample(n = 30, replace = TRUE, reps = 1000)

for (i in 1:5) {
  sample_i <- ajr_draws |>
    filter(replicate == i)

  plot_i <- plot_pop +
    geom_point(data = sample_i, size = 2) +
    geom_abline(intercept = ajr_samples$b0[i], slope = ajr_samples$b1[i], color = "steelblue1", linewidth = 2)

  print(plot_i)   # inside a for loop, a plot is drawn only with print()
}

# Slide 14 (PDF p. 22): Randomly Sampling from AJR
# The lines of the first 100 samples, with the population line on top.
plot_all <- plot_pop

for (i in 1:100) {
  plot_all <- plot_all +
    geom_abline(intercept = ajr_samples$b0[i], slope = ajr_samples$b1[i], color = "steelblue2", alpha = .5)
}

plot_all +
  geom_abline(intercept = coef(lm_pop)[1], slope = coef(lm_pop)[2], color = "red3", linewidth = 1.5)

# Slide 15 (PDF p. 23): Sampling Distributions of OLS
# The 1,000 intercepts (left) and the 1,000 slopes (right). Red lines: the intercept and the slope of the population line.
samp_dist_b0 <- ajr_samples |>
  ggplot(aes(x = b0)) +
  geom_histogram(binwidth = 0.2, color = "white", fill = "gray") +
  geom_vline(xintercept = coef(lm_pop)[1], color = "red3", linewidth = 2) +
  labs(x = expression(hat(beta)[0]), y = "Frequency",
       title = "Sampling distribution of intercepts")

samp_dist_b1 <- ajr_samples |>
  ggplot(aes(x = b1)) +
  geom_histogram(binwidth = 0.025, color = "white", fill = "gray") +
  geom_vline(xintercept = coef(lm_pop)[2], color = "red3", linewidth = 2) +
  labs(x = expression(hat(beta)[1]), y = "Frequency",
       title = "Sampling distribution of slopes")

gridExtra::grid.arrange(samp_dist_b0, samp_dist_b1, nrow = 1)   # the two plots side by side

# The SD of the 1,000 intercepts and the SD of the 1,000 slopes.
ajr_samples |> summarize(sd_b0 = sd(b0), sd_b1 = sd(b1))

# Slide 17 (PDF p. 25): Standard Errors of OLS
# Two made-up data sets of 100 points each. Left: the spread around the line grows with X. Right: the spread is the same for all values of X.
heterosk <- read_csv("https://j1yoo.github.io/assets/courses/pba/PBA_13_heteroskedastic.csv")
homosk <- read_csv("https://j1yoo.github.io/assets/courses/pba/PBA_13_homoskedastic.csv")

het_plot <- heterosk |>
  ggplot(aes(x = X, y = Y)) +
  geom_point(size = 2.5) +
  geom_smooth(method = "lm", color = "red", se = F) +
  labs(title = "Heteroskedastic") +
  lims(y = c(-5, 8)) + theme_bw()

hom_plot <- homosk |>
  ggplot(aes(x = X, y = Y)) +
  geom_point(size = 2.5) +
  geom_smooth(method = "lm", color = "red", se = F) +
  labs(title = "Homoskedastic") +
  lims(y = c(-5, 8)) + theme_bw()

gridExtra::grid.arrange(het_plot, hom_plot, nrow = 1)

# Slide 19 (PDF p. 27): Regression Output w/ summary()
ajr.reg <- lm(logpgp95 ~ avexpr, data = ajr)
summary(ajr.reg)

# Slide 20 (PDF p. 28): Using broom with Regression
library(broom)
tidy(ajr.reg, conf.int = TRUE)   # conf.low and conf.high: the 95% confidence interval for each coefficient

# Slide 22 (PDF p. 30): Using knitr::kable() to Produce Tables
ajr.mult.reg <- lm(logpgp95 ~ avexpr + lat_abst + asia + africa, data = ajr)
tidy(ajr.mult.reg) |>
  knitr::kable(digits = 3)

# Part 2. Presenting OLS Regressions ------------------------------------------------------------

# Slide 25 (PDF p. 34): modelsummary() to Produce Tables
# don't forget to install and load the package!
modelsummary::modelsummary(models = list(ajr.reg, ajr.mult.reg))

# Slide 26 (PDF p. 35): Cleaning Up the Goodness of Fit Statistics
modelsummary::modelsummary(
  models = list(ajr.reg, ajr.mult.reg),
  gof_map = c("nobs", "r.squared", "adj.r.squared")
)

# Slide 27 (PDF p. 36): Tidy Up the Variable Names
var_labels <- c(
  "avexpr" = "Protection Against Expropriation",
  "lat_abst" = "Abs. Value of Latitude",
  "asia" = "Asian country",
  "africa" = "African country"
); var_labels

# Slide 28 (PDF p. 37): Produce Nicely Formatted Regression Table
modelsummary::modelsummary(
  models = list(ajr.reg, ajr.mult.reg),
  coef_map = var_labels,
  gof_map = c("nobs", "r.squared", "adj.r.squared"),
  notes = "Note: See appendix for other model statistics."
)

# Slide 29 (PDF p. 38): Add Stars If You Want, Then Save the Table
# This call prints nothing: it writes the table to the file final_modelsummary_tab.tex in your working directory (getwd() shows the folder).
modelsummary::modelsummary(
  models = list(ajr.reg, ajr.mult.reg),
  coef_map = var_labels,
  gof_map = c("nobs", "r.squared", "adj.r.squared"),
  notes = "Note: See appendix for other model statistics.",
  stars = T,
  output = "final_modelsummary_tab.tex") # or .docx
