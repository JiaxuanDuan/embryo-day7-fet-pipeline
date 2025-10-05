
suppressPackageStartupMessages({ library(tidyverse); library(readr) })
csvs <- list.files("outputs/tables", pattern="^03_glmer_.*\\.csv$", full.names=TRUE)
if (length(csvs)) {
  all <- purrr::map_dfr(csvs, ~readr::read_csv(.x, show_col_types=FALSE), .id="source_file")
  readr::write_csv(all, "outputs/tables/04_all_glmer_results.csv"); message("Wrote: outputs/tables/04_all_glmer_results.csv")
} else { message("No GLMM CSVs found; did you run 03_glmer_models.R?") }
