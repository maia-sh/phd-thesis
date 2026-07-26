prepare_direcct_links_to_screen <- function(direcct_links_all, direcct_trials) {

  direcct_links_all |>

    # `direcct_links_all` includes "full_results_journal_article" with pmid from ALL trials
    # Add boolean for included results (i.e., by cutoff)
    mutate(
      is_direcct_included_trial = if_else(id %in% direcct_trials$id, TRUE, FALSE),
      is_direcct_result_cutoff = if_else(date_publication <= DIRECCT_RESULTS_CUTOFF, TRUE, FALSE),
      is_direcct_included_result = if_else(is_direcct_included_trial & is_direcct_result_cutoff, TRUE, FALSE),

      is_iv_registry = if_else(registry %in% c("ClinicalTrials.gov", "DRKS"), TRUE, FALSE),

      # Create boolean for any link
      has_link_any = if_any(c("has_trn_abstract", "has_trn_secondary_id", "has_trn_ft", "has_reg_pub_link"))
    )
}
