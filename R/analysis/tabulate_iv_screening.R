tabulate_iv_screeing <- function(iv_clean,
                                 iv_trials_screened,
                                 iv_trials_link_screened) {

  # IntoValue 1 and 2
  iv_clean |>
    count(iv_version) |>
    mutate(iv_version = stringr::str_c("iv", iv_version)) |>
    rename(name = iv_version) |>
    mutate(value =  TRUE, .after = "name") |>

    bind_rows(iv_trials_screened$counts) |>
    bind_rows(iv_trials_link_screened$counts) |>

    add_row(
      name = "is_unique_pmid",
      value = c(TRUE, FALSE),
      n = c(n_distinct(iv_trials_link_screened$data$pmid),
            nrow(iv_trials_link_screened$data) - n_distinct(iv_trials_link_screened$data$pmid))
    )

}
