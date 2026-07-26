tabulate_iv_characteristics <- function(iv_trials) {

  iv_trials |>

    # Tidy variables
    mutate(

      phase =
        stringr::str_replace_all(phase, c("IV" = "4", "III" = "3", "II" = "2", "I" = "1")) %>%
        stringr::str_replace(., "-", "/") %>%
        stringr::str_remove_all(., "[^1-4/]"),

      intervention_type = na_if(intervention_type, "Not given"),
      intervention_type = snakecase::to_sentence_case(intervention_type),

      recruitment_status = case_match(
        recruitment_status,
        c("Terminated", "Recruiting stopped after recruiting started") ~ "Terminated",
        c("Completed", "Recruiting complete, follow-up complete") ~ "Completed",
        .default = "Other"
      ),

      # Change results from boolean to text for display table
      has_results = if_else(has_results, "With Results", "Without Results")
    ) |>

    select(has_results, is_prospective, is_randomized, enrollment, status = recruitment_status, phase, intervention_type) |>

    gtsummary::tbl_summary(
      by = has_results,

      label = list(
        is_prospective ~ "Prospective registration",
        is_randomized ~ "Randomized",
        enrollment ~ "Target enrollment",
        status ~ "Trial status",
        phase ~ "Phase",
        intervention_type ~ "Intervention type"
      ),
      sort = list(
        intervention_type = "frequency"
      )
    ) |>

    add_overall() |>
    bold_labels() |>
    modify_spanning_header(all_stat_cols() ~ "**IntoValue**")

}
