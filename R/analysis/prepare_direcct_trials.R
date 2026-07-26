prepare_direcct_trials <- function(direcct_trials_screened, direcct_results_full) {

  # Create table of booleans for results in main analysis (i.e., by 6-week cutoff)
  direcct_results_booleans <-
    direcct_results_full |>

    # Limit to results published before/on cutoff
    filter(date_publication <= DIRECCT_RESULTS_CUTOFF) |>

    # Tidy pub types
    mutate(
      pub_type = stringr::str_remove(pub_type, "full_results_") %>%
        stringr::str_replace(., "journal_article", "publication")
    ) |>

    # Get row per trial with any/each result type
    distinct(id, pub_type) |>
    mutate(value = TRUE) |>
    tidyr::pivot_wider(
      id_cols = id,
      names_from = pub_type,
      names_glue = "has_{pub_type}",
      values_from = value,
      values_fill = FALSE
    ) |>

    # Results with any results have result
    mutate(has_results = TRUE, .after = "id")

  # Get earliest full result publication date
  # Note: Includes publications *after* cutoff (which should be excluded for km)
  direcct_results_earliest_pd <-
    direcct_results_full |>
    group_by(id) |>
    summarise(date_publication_earliest = min(date_publication))

  direcct_trials_screened$data |>

    # Add results flags
    left_join(direcct_results_booleans, by = "id") |>
    mutate(across(c(colnames(direcct_results_booleans), -id), ~ tidyr::replace_na(., FALSE))) |>

    # Add flag for IntoValue registries (i.e., ClinicalTrials.gov, DRKS)
    mutate(is_iv_registry = if_else(stringr::str_detect(trn_all,  "(DRKS|NCT)"), TRUE, FALSE)) |>

    # Join in earliest results publication date
    left_join(direcct_results_earliest_pd, by = "id") |>

    # Check that trials have results if and only if published before/on censoring
    pointblank::col_vals_in_set(
      has_results,
      set = TRUE,
      preconditions = ~ . %>% filter(date_publication_earliest <= DIRECCT_RESULTS_CUTOFF)
    ) |>
    pointblank::col_vals_in_set(
      has_results,
      set = FALSE,
      preconditions = ~ . %>% filter(date_publication_earliest > DIRECCT_RESULTS_CUTOFF | is.na(date_publication_earliest))
    ) |>

    # Calculate days to result or censoring
    # 1) if results published before completion --> 0 days
    # 2) if results published before/on censoring --> days completion to publication
    # 3) if results published after censoring --> days completion to censoring
    mutate(days_cd_to_result_censored = case_when(
      date_publication_earliest < date_completion ~ 0,
      date_publication_earliest <= DIRECCT_RESULTS_CUTOFF ~
        duration_days(date_completion, date_publication_earliest),
      date_publication_earliest > DIRECCT_RESULTS_CUTOFF | is.na(date_publication_earliest) ~
        duration_days(date_completion, DIRECCT_RESULTS_CUTOFF)
    ))
}
