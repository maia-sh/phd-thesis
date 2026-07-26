tabulate_direcct_screening <- function(direcct_trials_to_screen, direcct_trials_screened, direcct_trials, direcct_links_to_screen, direcct_ictrp) {


  # Trials ------------------------------------------------------------------

  direcct_trials_screened$counts |>
    mutate(value = tidyr::replace_na(value, FALSE)) |>
    group_by(name, value) |>
    summarize(n = sum(n), .groups = "drop") |>

    # Organize by screening order
    left_join(
      tibble(name = direcct_trials_screening_criteria) |> mutate(step = row_number()),
      by = "name"
    ) |>
    arrange(step, desc(value)) |>
    select(-step) |>

    # Rename "in_ictrp" to clarify as unique trials and change FALSE to reflect duplicates
    mutate(
      name = if_else(name == "in_ictrp", "unique_trial", name),
      n = if_else(name == "unique_trial" & value == FALSE, nrow(direcct_ictrp) - nrow(filter(direcct_trials_to_screen, in_ictrp)), n)
    ) |>

    # Add base ictrp
    add_row(name = "ictrp", value = TRUE, n = nrow(direcct_ictrp), .before = 0)|>


    # Links -------------------------------------------------------------------

    # 1) Full results article
    add_row(
      name = "has_full_article",
      value = TRUE,
      n = filter(direcct_trials, has_publication) |> nrow()
    ) %>%

    add_row(
      name = "has_full_article",
      value = FALSE,
      n =
        filter(., name == "is_cd_cutoff_3", value)$n - filter(., name == "has_full_article", value)$n
    ) |>

    # 2) In pubmed
    add_row(
      name = "has_pubmed",
      value = TRUE,
      n = n_distinct_filter(direcct_links_to_screen, is_direcct_included_result)
    )  %>%

    add_row(
      name = "has_pubmed",
      value = FALSE,
      n =
        filter(., name == "has_full_article", value)$n - filter(., name == "has_pubmed", value)$n
    ) |>

    # 3) Full-text pdf available
    add_row(
      name = "has_ft",
      value = TRUE,
      n = n_distinct_filter(direcct_links_to_screen, is_direcct_included_result, has_ft)
    )  %>%
    add_row(
      name = "has_ft",
      value = FALSE,
      n =
        filter(., name == "has_pubmed", value)$n - filter(., name == "has_ft", value)$n
    ) |>

    # 4) ClinicalTrials.gov or DRKS registration (to match IntoValue)
    # Non-trial criteria: earliest publication (if >1 full result with pmid associated with trial)
    # Non-trial criteria: best linked trn (if >1 trn associated with trial)
    add_row(
      name = "is_iv_registry",
      value = TRUE,
      n = n_distinct_filter(direcct_links_to_screen, is_direcct_included_result, has_ft, is_earliest_pub, is_iv_registry)
    )  %>%
    add_row(
      name = "is_iv_registry",
      value = FALSE,
      n =
        filter(., name == "has_ft", value)$n - filter(., name == "is_iv_registry", value)$n
    )
}
