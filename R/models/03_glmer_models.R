
suppressPackageStartupMessages({ library(tidyverse); library(yaml); library(lme4); library(broom.mixed); source("R/functions/helpers.R") })
cfg <- yaml::read_yaml("config/config.yml"); load("outputs/01_cleaned.RData")
id_var <- "patient_id"; day <- "day_group"; covars <- intersect(cfg$covariates, names(dat))
fit_glmer <- function(outcome) {
  stopifnot(outcome %in% names(dat))
  fml <- as.formula(paste0(outcome," ~ ",day," + ", paste(covars, collapse=" + "), " + (1|",id_var,")"))
  glmer(fml, data = dat, family = binomial(), control = glmerControl(optimizer="bobyqa"))
}
outs <- c(live_birth="live_birth", clinical_pregnancy="clinical_pregnancy", implantation="implantation", miscarriage="miscarriage")
outs <- outs[outs %in% names(dat)]
results <- list()
for (nm in names(outs)) {
  fit <- fit_glmer(outs[[nm]])
  tidy_df <- broom.mixed::tidy(fit, conf.int=TRUE, effects="fixed") |>
    dplyr::mutate(OR = exp(estimate), OR_low=exp(conf.low), OR_high=exp(conf.high)) |>
    dplyr::select(term, OR, OR_low, OR_high, p.value)
  results[[nm]] <- tidy_df
  readr::write_csv(tidy_df, file=file.path("outputs/tables", paste0("03_glmer_", nm, ".csv")))
}
save(results, file="outputs/03_glmer_results.RData"); message("Saved: outputs/03_glmer_results.RData and per-outcome CSVs")
