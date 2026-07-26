tabulate_direcct_characteristics <- function(direcct_trials, direcct_characteristics, direcct_arms) {

  # Tabulate DIRECCT intervention types -------------------------------------

  tbl_direcct_intervention_types <-

    # Get arms of included trials
    direcct_arms |>
    semi_join(direcct_trials, by = "id") |>

    # Limit to experimental
    filter(type == "experimental") |>

    # Get distinct intervention categories
    distinct(id, intervention_type = category) |>

    # Tidy intervention categories to coalesce with IntoValue
    # Per https://clinicaltrials.gov/policy/protocol-definitions#arms-groups-interventions
    # Plus traditional medicine
    mutate(intervention_type = case_match(
      intervention_type,
      c("biologics", "vaccine_covid", "vaccine_non_covid") ~ "biological",
      "multiple" ~ "combination_product",
      "nutritional_supplement" ~ "dietary_supplement",
      .default = intervention_type
    )) |>

    # Figure out and arrange categories by descending frequency
    # This sorting is for gtsummary
    mutate(n_type = n(), .by = "intervention_type") |>
    arrange(desc(n_type)) |>
    select(-n_type) |>

    # Widen to column per category (row per trial)
    mutate(value = TRUE) |>
    tidyr::pivot_wider(names_from = intervention_type, values_from = value, values_fill = FALSE) %>%
    assertr::verify(nrow(.) == nrow(direcct_trials)) |>

    # Add results flag
    left_join(select(direcct_trials, id, has_results), by = "id") |>
    mutate(
      has_results = case_match(has_results, TRUE ~ "With Results", FALSE ~ "Without Results")
    ) |>

    select(-id) |>

    gtsummary::tbl_summary(
      by = has_results,
      sort = all_categorical() ~ "frequency"
    ) |>
    add_overall()|>
    bold_labels() |>

    modify_table_body(
      ~.x |>

        # Change labels to sentence case
        dplyr::mutate(label = snakecase::to_sentence_case(label)) |>

        # Change categories to levels
        dplyr::mutate(variable = "intervention_type", var_label = "Intervention type", row_type = "level") |>

        # Add category label
        dplyr::add_row(variable = "intervention_type", var_type = "dichotomous", var_label = "Intervention type", row_type = "label", label = "Intervention type", .before = 1)
    )


  # Tabulate DIRECCT characteristics ----------------------------------------

  tbl_direcct_trial_characteristics <-
    direcct_characteristics |>
    select(has_results, is_prospective, is_randomized, enrollment, status = completion_status, phase) |>

    gtsummary::tbl_summary(
      by = has_results,

      label = list(
        is_prospective ~ "Prospective registration",
        is_randomized ~ "Randomized",
        enrollment ~ "Target enrollment",
        status ~ "Trial status",
        phase ~ "Phase"
      ),
    ) |>

    add_overall() |>
    bold_labels()

  tbl_stack(list(tbl_direcct_trial_characteristics, tbl_direcct_intervention_types)) |>
    modify_spanning_header(all_stat_cols() ~ "**DIRECCT**")


}
