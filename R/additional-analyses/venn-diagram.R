library(dplyr)
library(eulerr)

color_article <- "#CBD5E8"
color_preprint <- "#FDCDAC"
color_registry <- "#B3E2CD"

# IntoValue
targets::tar_load("iv_trials")

iv_results_2y <-
  iv_trials |>
  filter(has_results_2y) |>
  select(id, has_publication_2y, has_summary_results_2y)

iv_publication_2y <-
  iv_results_2y |>
  filter(has_publication_2y) |>
  pull(id)

iv_summary_results_2y <-
  iv_results_2y |>
  filter(has_summary_results_2y) |>
  pull(id)

list(
  iv_publication_2y = iv_publication_2y,
  iv_summary_results_2y = iv_summary_results_2y
) |>
  eulerr::euler() |>
  plot(
    lty = 0,
    fill = c(color_article, color_registry),
    labels = ""
  )

# DIRECCT
targets::tar_load("direcct_trials")

direcct_results_aug_15_21 <-
  direcct_trials |>
  filter(has_results) |>
  select(id, has_publication, has_preprint, has_summary_results)

direcct_publication_aug_15_21 <-
  direcct_results_aug_15_21 |>
  filter(has_publication) |>
  pull(id)

direcct_preprint_aug_15_21 <-
  direcct_results_aug_15_21 |>
  filter(has_preprint) |>
  pull(id)

direcct_summary_results_aug_15_21 <-
  direcct_results_aug_15_21 |>
  filter(has_summary_results) |>
  pull(id)

list(
  direcct_publication_aug_15_21 = direcct_publication_aug_15_21,
  direcct_preprint_aug_15_21 = direcct_preprint_aug_15_21,
  direcct_summary_results_aug_15_21 = direcct_summary_results_aug_15_21
) |>
  eulerr::euler() |>
  plot(
    lty = 0,
    fill = c(color_article, color_preprint, color_registry),
    labels = ""
  )
