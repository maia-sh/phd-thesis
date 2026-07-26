filter_direcct_results_full <- function(direcct_results_all, direcct_trials_screened) {

  direcct_results_all |>

    # Limit to full results
    filter(stringr::str_detect(pub_type, "full|summary")) |>

    # Limit to results of included trials
    semi_join(direcct_trials_screened$data, by = "id") |>

    # Verify no missing publication dates
    assertr::assert(assertr::not_na, date_publication)
}
