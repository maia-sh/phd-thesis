prepare_direcct_characteristics <- function(direcct_ictrp, direcct_trials, direcct_registrations, direcct_completion_dates) {

  # Prepare DIRECCT cross-registrations -------------------------------------

  direcct_cross_registrations <-
    direcct_registrations |>

    # Get all trns for included trials
    semi_join(direcct_trials, by = "id") |>

    # Limit to distinct registries per trial
    # Note: some trials, e.g. tri00985, have >1 registration but in single registry, so count for registry and not cross-registration
    distinct(id, registry) |>
    arrange(registry) |>

    # Create boolean for cross-registrations
    group_by(id) |>
    summarize(crossreg = if_else(n() > 1, TRUE, FALSE))


  # Prepare DIRECCT completion status ---------------------------------------
  # Encode as complete, terminated, other
  # Note: completion status categories determined by MSH and ND consensus

  direcct_completion_status <-
    direcct_completion_dates |>
    select(
      id,
      trial_status = trial_status_last_updated_prefer_euctr,
      status_complete = status_complete_last_updated_prefer_euctr
    ) |>
    mutate(completion_status = case_when(
      stringr::str_detect(trial_status, "Terminated|Prematurely Ended|Stopped early") ~ "Terminated",
      status_complete ~ "Completed",
      !status_complete | is.na(status_complete) ~ "Other"
    ))


  # Prepare DIRECCT ICTRP ---------------------------------------------------
  # Get ictrp data for priority trns
  direcct_ictrp |>

    semi_join(direcct_trials, by = c("trn" = "trn_ictrp_priority")) |>
    left_join(select(direcct_trials, id, trn_ictrp_priority, has_results), by = c("trn" = "trn_ictrp_priority")) |>
    relocate(id, .before = 1) |>

    # Some EUCTR trials (n = 3) duplicated in ictrp, so select earliest registered (since EUCTR no last updated date)
    group_by(trn) |>
    arrange(date_registration, .by_group = TRUE) |>
    slice_head(n = 1) |>
    ungroup() |>

    mutate(

      # Tidy phases
      phase = if_else(phase == "Phase 1-2", "Phase 1/Phase 2", phase) |>
        na_if("Not Applicable") |>
        stringr::str_remove_all("Phase "),

      # Tidy enrollment
      target_enrollment = na_if(target_enrollment, "Not Available"),
      target_enrollment = as.numeric(target_enrollment),

      # Add results flag
      has_results = case_match(has_results, TRUE ~ "With Results", FALSE ~ "Without Results"),

      # Add multinational flag
      multinational = if_else(stringr::str_detect(countries, ","), TRUE, FALSE),

      # Make prospective flag
      is_prospective = !retrospective_registration,
    ) |>

    rename(enrollment = target_enrollment) |>

    # Add registries
    left_join(direcct_cross_registrations, by = "id") |>

    # Confirm randomization available
    assertr::assert(assertr::not_na, c(study_design, is_randomized)) |>

    # Add completion_status
    left_join(select(direcct_completion_status, id, completion_status), by = "id")

}
