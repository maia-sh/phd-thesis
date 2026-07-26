targets::tar_source(here::here("R", "setup"))
targets::tar_source(here::here("R", "analysis"))

tar_plan(

  # Read in same version of intovalue data used in reg-pub-link paper: https://github.com/maia-sh/reg-pub-link/blob/master/docs/manuscript/manuscript.Rmd#L144-L166
  # Also available in release at https://github.com/maia-sh/intovalue-data/releases/tag/v0.0
  tar_file_read(
    iv_raw,
    download_file(
      "https://github.com/maia-sh/intovalue-data/blob/b7909d4059e1435695e6e0be56d4da468b1f5a96/data/processed/trials.csv?raw=true",
      "intovalue.csv"),
    read_csv(!!.x)
  ),

  iv_trials_to_screen = prepare_iv(iv_raw),

  iv_trials_screened = count_filter(iv_trials_to_screen, iv_trials_screening_criteria),

  iv_trials = iv_trials_screened$data,

  iv_trials_link_screened = count_filter(iv_trials, iv_trials_link_screening_criteria),

  iv_trials_link = iv_trials_link_screened$data,

  iv_screening_counts =
    tabulate_iv_screeing(iv_trials_to_screen, iv_trials_screened, iv_trials_link_screened),

  iv_flowchart = visualize_iv_screening(iv_screening_counts),

  iv_flowchart_png = export_flowchart(iv_flowchart, "iv", dir_fig),

  iv_upset = visualize_link_upset(iv_trials_link),

  iv_upset_png = export_figure(iv_upset, "iv", "links", dir_fig),

  iv_surv_fit = survival::survfit(survival::Surv(days_cd_to_result_censored, has_results) ~ 1, data = iv_trials),

  iv_km_plot = visualize_iv_km(iv_trials),

  iv_km_png = export_figure(iv_km_plot, "iv", "km", dir_fig),

  tar_file_read(
    direcct_trials_screening,
    download_file(
      "https://zenodo.org/records/8181415/files/screening-trials.csv?download=1",
      "direcct-trials-screening.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_registrations,
    download_file(
      "https://zenodo.org/records/8181415/files/registrations.csv?download=1",
      "direcct-registrations.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_arms,
    download_file(
      "https://zenodo.org/records/8181415/files/arms.csv?download=1",
      "direcct-arms.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_completion_dates,
    download_file(
      "https://zenodo.org/records/8181415/files/completion-dates.csv?download=1",
      "direcct-completion-dates.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_results_all,
    download_file(
      "https://zenodo.org/records/8181415/files/results.csv?download=1",
      "direcct-results-all.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_ictrp,
    download_file(
      "https://zenodo.org/records/8181415/files/2021-07-01_ictrp.csv?download=1",
      "2021-07-01_ictrp.csv"),
    read_csv(!!.x)
  ),

  tar_file_read(
    direcct_links_all,
    download_file(
      "https://raw.githubusercontent.com/maia-sh/direcct-reg-pub-link/main/data/processed/direcct-links-all.csv",
      "direcct-links-all.csv"),
    read_csv(!!.x)
  ),

  direcct_trials_to_screen = prepare_direcct_trials_to_screen(direcct_trials_screening, direcct_completion_dates),

  direcct_trials_screened = count_filter(direcct_trials_to_screen, direcct_trials_screening_criteria),

  direcct_results_full = filter_direcct_results_full(direcct_results_all, direcct_trials_screened),

  # Note: One full result (for tri02297) published on results cutoff date (included)
  direcct_results = filter(direcct_results_full, date_publication <= DIRECCT_RESULTS_CUTOFF),

  direcct_trials = prepare_direcct_trials(direcct_trials_screened, direcct_results_full),

  direcct_links_to_screen = prepare_direcct_links_to_screen(direcct_links_all, direcct_trials),

  # Note: not `direcct_trial_links` because does not contain detailed trial info
  direcct_links = filter(direcct_links_to_screen, if_all(all_of(direcct_trials_link_screening_criteria))),

  direcct_screening_counts = tabulate_direcct_screening(direcct_trials_to_screen, direcct_trials_screened, direcct_trials, direcct_links_to_screen, direcct_ictrp),

  direcct_flowchart = visualize_direcct_screening(direcct_screening_counts),

  direcct_flowchart_png = export_flowchart(direcct_flowchart, "direcct", dir_fig),

  direcct_upset = visualize_link_upset(direcct_links),

  direcct_upset_png = export_figure(direcct_upset, "direcct", "links", dir_fig),

  direcct_surv_fit = survival::survfit(survival::Surv(days_cd_to_result_censored, has_results) ~ 1, data = direcct_trials),

  direcct_km_plot = visualize_direcct_km(direcct_trials),

  direcct_km_png = export_figure(direcct_km_plot, "direcct", "km", dir_fig),

  direcct_characteristics = prepare_direcct_characteristics(direcct_ictrp, direcct_trials, direcct_registrations, direcct_completion_dates),

  tbl_iv_characteristics = tabulate_iv_characteristics(iv_trials),

  tbl_direcct_characteristics = tabulate_direcct_characteristics(direcct_trials, direcct_characteristics, direcct_arms),

  tbl_characteristics = tabulate_characteristics(tbl_iv_characteristics, tbl_direcct_characteristics),

  tbl_practices = tabulate_practices(iv_trials, direcct_trials, iv_trials_link, direcct_links),

  tbl_iv_practices = tabulate_iv_practices(iv_trials, iv_trials_link),

  tbl_direcct_practices = tabulate_direcct_practices(direcct_trials, direcct_links, direcct_registrations, direcct_characteristics),

  tbl_methods = tabulate_methods(),

  tar_quarto(output_quarto, quiet = FALSE)

)
