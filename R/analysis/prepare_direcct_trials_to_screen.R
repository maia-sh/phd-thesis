prepare_direcct_trials_to_screen <- function(direcct_trials_screening, direcct_completion_dates) {

  direcct_trials_screening |>

    # Add in completion date
    # Use relevant completion date (rcd, = primary cd if available, otherwise study) in registration updated most recently prior to cutoff (i.e., July 2021), except prefer euctr rcd (though no last_updated date)
    left_join(
      select(direcct_completion_dates, id,
             date_completion = date_completion_last_updated_prefer_euctr,
             status_complete = status_complete_last_updated_prefer_euctr),
      by = "id"
    ) |>

    # Determine whether cd passes
    mutate(is_cd_cutoff_3 = if_else(
      date_completion < DIRECCT_PHASE_3_CUTOFF,
      TRUE, FALSE#,missing = FALSE # NOTE: Exclude rcd=NA so could code as FALSE
    ))
}
