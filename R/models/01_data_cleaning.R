
suppressPackageStartupMessages({ library(tidyverse); library(readr); library(yaml); library(janitor); source("R/functions/helpers.R") })
cfg <- yaml::read_yaml("config/config.yml")
stopifnot(file.exists(cfg$paths$data_csv))
raw <- readr::read_csv(cfg$paths$data_csv, show_col_types = FALSE)
names(raw) <- janitor::make_clean_names(names(raw))
id    <- janitor::make_clean_names(cfg$id_vars$patient_id)
day   <- janitor::make_clean_names(cfg$exposure$day_group)
out_live <- janitor::make_clean_names(cfg$outcomes$live_birth)
out_cp   <- janitor::make_clean_names(cfg$outcomes$clinical_pregnancy)
out_impl <- janitor::make_clean_names(cfg$outcomes$implantation)
out_mc   <- janitor::make_clean_names(cfg$outcomes$miscarriage)
covars <- vapply(cfg$covariates, janitor::make_clean_names, character(1))
dat <- raw |>
  dplyr::rename(patient_id = !!id, day_group = !!day,
                live_birth = !!out_live, clinical_pregnancy = !!out_cp,
                implantation = !!out_impl, miscarriage = !!out_mc) |>
  dplyr::mutate(day_group = safe_factor(day_group, ref = cfg$options$reference_day))
keep_cols <- unique(c("patient_id","day_group","live_birth","clinical_pregnancy","implantation","miscarriage", covars))
dat <- dat[, intersect(keep_cols, names(dat))]
dir.create("outputs", showWarnings = FALSE)
save(dat, file = "outputs/01_cleaned.RData"); message("Saved cleaned data: outputs/01_cleaned.RData")
