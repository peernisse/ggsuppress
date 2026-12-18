
<!-- README.md is generated from README.Rmd. Please edit that file -->

# ggsuppress <a href="https://peernisse.github.io/ggsuppress/"><img src="man/figures/logo.png" align="right" height="139" alt="ggsuppress website" /></a>

<!-- badges: start -->

[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![R-universe
version](https://peernisse.r-universe.dev/ggsuppress/badges/version)](https://peernisse.r-universe.dev/ggsuppress)
[![R-CMD-check](https://github.com/peernisse/ggsuppress/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/peernisse/ggsuppress/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/peernisse/ggsuppress/graph/badge.svg)](https://app.codecov.io/gh/peernisse/ggsuppress)
<!-- badges: end -->

The goal of `{ggsuppress}` is to provide a seamless way to apply
small-number suppression to public health data visualizations in
ggplot2. Values below a specified threshold (default \< 11) are
automatically plotted at a proxy value and given distinct symbology.

## Installation

You can install the development version of ggsuppress like so:

``` r
# Github
devtools::install_github("peernisse/ggsuppress")

# R-Universe
install.packages('ggsuppress', repos = c('https://peernisse.r-universe.dev', 'https://cloud.r-project.org'))
```

## Example Small Number Suppression

The geom\_\*\_suppressed() functions automatically plot values below a
threshold at a proxy value. This example uses defaults `threshold` of 11
and `proxy_value` of 0.

``` r
library(ggsuppress)
library(ggplot2)

# Using the built-in overdoses dataset
ggplot(overdoses, aes(x = month_date, y = count, color = county)) +
  geom_line_suppressed(linewidth = 1) +
  geom_point_suppressed(size = 3, stroke = 1.2) +
  scale_color_manual(values = c("Salt Lake" = "navy", "Utah" = "darkorange")) +
  scale_shape_suppress() +
  theme_minimal() +
  labs(title = "Monthly Overdoses by County", x = "Date", y = "Count")
```

<img src="man/figures/README-example_suppression-1.png" width="100%" />

## Example Left-Censored Data Plotting

The `threshold` and `proxy` aesthetics can be used to dynamically apply
substitution for laboratory “non-detect” results from a column in the
dataframe. In this example, column `Numeric_Results` has non-detect
results as `NA`. These are substituted based on values in `MDL`.

``` r
library(ggsuppress)
library(ggplot2)

# Using the built-in groundwater dataset
ggplot(groundwater, aes(x = Sample_Date, y = Numeric_Result, color = Parameter)) +
  geom_line_suppressed(aes(threshold = MDL, proxy = MDL/2), suppress_na = TRUE) +
  geom_point_suppressed(aes(threshold = MDL, proxy = MDL/2), suppress_na = TRUE, size = 3, fill = '#fff') +
  scale_shape_suppress(values = c(19, 21), labels = c('Detected', 'Non-detect (1/2MDL)')) +
  scale_color_manual(values = c('navy', 'skyblue', '#ed7000')) +
  theme_minimal() +
  labs(title = "Groundwater Results through Time", x = "Date", y = "Concentration (mg/L)")
```

<img src="man/figures/README-example_non_detect-1.png" width="100%" />

## Example Column Chart Small Number Suppression

Column charts with small-number suppression can be achieved with the
`geom_col_suppressed()` with the data status represented by the column
fill alpha value.

``` r

ggplot(overdoses, aes(x = month_date, y = count, fill = county)) +
  geom_col_suppressed(position = 'dodge', proxy_value = 1) +
  scale_alpha_suppress() +
  theme_minimal() +
  labs(title = "Monthly Overdoses by County", x = "Date", y = "Count")
```

<img src="man/figures/README-example_columns-1.png" width="100%" />

## See Also

[{edxtras}: Data validation tools](https://peernisse.github.io/edxtras/)
