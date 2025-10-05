
suppressPackageStartupMessages({ library(tidyverse); library(broom.mixed) })
safe_factor <- function(x, lvls = NULL, ref = NULL) {
  x <- as.factor(x); if (!is.null(lvls)) x <- factor(x, levels = lvls)
  if (!is.null(ref) && ref %in% levels(x)) x <- relevel(x, ref = ref); x
}
fmt_or_ci <- function(fit, term_match, digits = 2) {
  broom.mixed::tidy(fit, conf.int = TRUE, effects = "fixed") |>
    dplyr::filter(term == term_match) |>
    dplyr::transmute(term, OR = exp(estimate),
                     CI = sprintf("[%.2f, %.2f]", exp(conf.low), exp(conf.high)),
                     p = p.value) |>
    dplyr::mutate(OR = sprintf(paste0("%.", digits, "f"), OR))
}
write_table <- function(df, path) { readr::write_csv(df, path); message("Wrote: ", path) }
