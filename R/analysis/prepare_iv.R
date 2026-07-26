prepare_iv <- function(iv_raw) {

  iv_raw |>

  mutate(

    # Create flag for dupes in IV1 for exclusion
    is_not_iv1_dupe = if_else(!(is_dupe & iv_version == 1), TRUE, FALSE),

    # Trials with a journal article have a publication (disregard dissertations and abstracts)
    has_publication = if_else(publication_type == "journal publication", TRUE, FALSE, missing = FALSE),

    has_pmid = if_else(!is.na(pmid), TRUE, FALSE)
  ) |>

  # WARNING: Filter out non-German UMC lead, since not considered in dissertation
  filter(has_german_umc_lead) |>

  # Add/replace some variables
  select(-results_followup, -has_followup_2y, -has_followup_5y) |>

  mutate(

    # Manually correct two IV1 trials completed in 2016, per updated registry data (change search dates to IV2)
    results_search_start_date = if_else(iv_version == 1 & completion_year == "2016", as.Date("2020-07-01"), results_search_start_date),
    results_search_end_date = if_else(iv_version == 1 & completion_year == "2016", as.Date("2020-09-01"), results_search_end_date),

    # Remove publication data for non-articles (i.e., dissertations and abstracts)
    publication_date = if_else(!has_publication, as.Date(NA), publication_date),
    doi = if_else(!has_publication, NA_character_, doi),
    pmid = if_else(!has_publication, NA_real_, pmid),
    url = if_else(!has_publication, NA_character_, url),

    # Get earliest result publication date
    date_publication_earliest = pmin(summary_results_date, publication_date, na.rm = TRUE),

    # Recalculate days to publication
    days_cd_to_publication = duration_days(completion_date, publication_date),
    days_pcd_to_publication = duration_days(primary_completion_date, publication_date),
    days_reg_to_publication = duration_days(registration_date, publication_date),

    # Recalculate days to summary results
    days_cd_to_summary = duration_days(completion_date, summary_results_date),
    days_pcd_to_summary = duration_days(completion_date, summary_results_date),

    registry_download_date = case_when(
      registry == "ClinicalTrials.gov" ~ IV_REGISTRY_QUERY,
      registry == "DRKS" ~ IV_REGISTRY_QUERY
    ),

    # Using START of search period for reporting as publication
    # NOTE: Differs from original IV; aligns with DIRECCT
    results_followup_pub = duration_days(completion_date, results_search_start_date),
    # Using registry download date for reporting as summary results
    results_followup_sumres = duration_days(completion_date, registry_download_date),

    has_followup_1y_pub = results_followup_pub >= 365,
    has_followup_2y_pub = results_followup_pub >= 365*2,
    has_followup_5y_pub = results_followup_pub >= 365*5,
    has_followup_1y_sumres = results_followup_sumres >= 365,
    has_followup_2y_sumres = results_followup_sumres >= 365*2,
    has_followup_5y_sumres = results_followup_sumres >= 365*5,

    # Create booleans for results timeliness
    # NA for trials without summary results/publication
    # Note: corrected to <=
    is_summary_results_1y = days_cd_to_summary <= 365,
    is_summary_results_2y = days_cd_to_summary <= 365*2,
    is_summary_results_5y = days_cd_to_summary <= 365*5,

    is_publication_1y = days_cd_to_publication <= 365,
    is_publication_2y = days_cd_to_publication <= 365*2,
    is_publication_5y = days_cd_to_publication <= 365*5,

    is_results_1y = is_summary_results_1y | is_publication_1y,
    is_results_2y = is_summary_results_2y | is_publication_2y,
    is_results_5y = is_summary_results_5y | is_publication_5y,

    # Create booleans for whether results at different timepoints
    # NOTE: T/F only, no NA, so trials without results or even follow-up F
    has_summary_results_1y = tidyr::replace_na(is_summary_results_1y, FALSE),
    has_summary_results_2y = tidyr::replace_na(is_summary_results_2y, FALSE),
    has_summary_results_5y = tidyr::replace_na(is_summary_results_5y, FALSE),

    has_publication_1y = tidyr::replace_na(is_publication_1y, FALSE),
    has_publication_2y = tidyr::replace_na(is_publication_2y, FALSE),
    has_publication_5y = tidyr::replace_na(is_publication_5y, FALSE),

    has_results_1y = tidyr::replace_na(is_results_1y, FALSE),
    has_results_2y = tidyr::replace_na(is_results_2y, FALSE),
    has_results_5y = tidyr::replace_na(is_results_5y, FALSE),

    # Create boolean for whether any result ever
    has_results = has_publication | has_summary_results,

    # Calculate days to result or censoring (start of search)
    # NOTE: In original IV, censoring at end of search; in DIRECCT, censoring at start of search
    # 1) if results published before completion --> 0 days
    #   NOTE: In original IV, used day 1; in DIRECCT, used day 0
    # 2) if results published before/on censoring --> days completion to publication
    # 3) if results published after censoring --> days completion to censoring
    days_cd_to_result_censored = case_when(
      date_publication_earliest < completion_date ~ 0,
      date_publication_earliest <= results_search_start_date ~
        duration_days(completion_date, date_publication_earliest),
      date_publication_earliest > results_search_start_date | is.na(date_publication_earliest) ~
        duration_days(completion_date, results_search_start_date)
    ),

    # Get days to earliest result (publication or registry summary result)
    # days_cd_to_result = pmin(days_cd_to_summary, days_cd_to_publication, na.rm = TRUE),

    # Create boolean for results prior to cd
    # is_result_pre_cd = if_else(days_cd_to_result < 0, TRUE, FALSE),

    # Recode results prior to cd to day 0
    # NOTE: In original IV, used day 1; in DIRECCT, used day 0
    # days_cd_to_result = if_else(days_cd_to_result < 0, 0, days_cd_to_result),

    # For trials with no results, calculate days cd to cutoff (end of search)
    # NOTE: In original IV, used day end of search; in DIRECCT, used start of search
    # days_cd_to_result = if_else(is.na(days_cd_to_result), duration_days(completion_date, results_search_end_date), days_cd_to_result),

    # Create boolean for any link
    has_link_any = if_any(c("has_iv_trn_abstract", "has_iv_trn_secondary_id", "has_iv_trn_ft", "has_reg_pub_link")), .before = "has_iv_trn_abstract"

  ) |>

  # If no publication, should have no publication ids, date, time to pub
  pointblank::col_vals_null(
    vars(url, doi, pmid, publication_date, days_cd_to_publication, days_pcd_to_publication, days_reg_to_publication),
    preconditions = ~ . %>% filter(!has_publication)
  )

}
