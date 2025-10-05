
suppressPackageStartupMessages({ library(tidyverse); library(yaml); library(gt) })
cfg <- yaml::read_yaml("config/config.yml"); load("outputs/01_cleaned.RData")
by_var <- cfg$options$table1_by
num_covs <- c(cfg$covariates); num_covs <- num_covs[num_covs %in% names(dat)]
tab <- dat |>
  dplyr::group_by(.data[[by_var]]) |>
  dplyr::summarise(n = dplyr::n(),
                   across(all_of(num_covs), ~mean(.x, na.rm=TRUE), .names = "mean_{.col}"),
                   across(all_of(num_covs), ~sd(.x, na.rm=TRUE),   .names = "sd_{.col}"))
readr::write_csv(tab, "outputs/tables/02_table1.csv"); message("Wrote: outputs/tables/02_table1.csv")
