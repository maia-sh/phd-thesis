tabulate_iv_practices <- function(iv_trials, iv_trials_link) {
  # IV ~ results reporting ~ 1y ---------------------------------------------

  tbl_iv_report_12 <-
    iv_trials |>
    filter(has_followup_1y_pub, has_followup_1y_sumres) |>
    select(
      "Reporting, Any" = has_results_1y,
      "Reporting, Registry" = has_summary_results_1y,
      "Reporting, Article" = has_publication_1y
    ) |>
    tbl_summary_practice("report_1y", "Total, <12 months")


  # IV ~ results reporting ~ 2y ---------------------------------------------

  tbl_iv_report_24 <-
    iv_trials |>
    select(
      "Reporting, Any" = has_results_2y,
      "Reporting, Registry" = has_summary_results_2y,
      "Reporting, Article" = has_publication_2y
    ) |>
    tbl_summary_practice("report_2y", "Total, <24 months")


  # IV ~ results reporting ~ 5y ---------------------------------------------

  # Note: could separate 5yr registry which adds 699 trials
  tbl_iv_report_5 <-
    iv_trials |>
    filter(has_followup_5y_pub, has_followup_5y_sumres) |>
    select(
      "Reporting, Any" = has_results_5y,
      "Reporting, Registry" = has_summary_results_5y,
      "Reporting, Article" = has_publication_5y
    ) |>
    tbl_summary_practice("report_5y", "Total, <5 years")

  # IV ~ results reporting ~ ever -------------------------------------------

  tbl_iv_report_ever <-
    iv_trials |>
    select(
      "Reporting, Any" = has_results,
      "Reporting, Registry" = has_summary_results,
      "Reporting, Article" = has_publication
    ) |>
    tbl_summary_practice("report_ever", "Total, Ever")

  # IV ~ results reporting ~ 24 by registry ---------------------------------

  tbl_iv_report_24_registry <-
    iv_trials |>
    select(
      "Reporting, Any" = has_results_2y,
      "Reporting, Registry" = has_summary_results_2y,
      "Reporting, Article" = has_publication_2y,
      registry
    ) |>
    tbl_summary_practice_strata("registry", "report_registry", "By registry, <24 months")

  # IV ~ results reporting ~ 24 by completion year --------------------------
  # NOTE: slow

  tbl_iv_report_24_completion_year <-
    iv_trials |>
    mutate(completion_year = as.factor(completion_year)) |>
    select(
      "Reporting, Any" = has_results_2y,
      "Reporting, Registry" = has_summary_results_2y,
      "Reporting, Article" = has_publication_2y,
      completion_year
    ) |>
    tbl_summary_practice_strata("completion_year", "report_completion_year", "By completion year, <24 months")

  # IV ~ results reporting ~ 24 by umc --------------------------------------
  # NOTE: slow

  tbl_iv_report_24_umc <-

    iv_trials |>

    # Trials affiliated with multiple UMCs in multiple rows
    mutate(umc = strsplit(as.character(lead_cities), " ")) |>
    tidyr::unnest(umc) |>
    mutate(umc = stringr::str_replace(umc, "_", " ")) |>

    select(
      "Reporting, Any" = has_results_2y,
      "Reporting, Registry" = has_summary_results_2y,
      "Reporting, Article" = has_publication_2y,
      umc
    ) |>
    tbl_summary_practice_strata("umc", "report_umc", "By UMC, <24 months")


  # IV ~ results reporting ~ COMBINE ----------------------------------------

  tbl_iv_report <-
    tbl_stack(list(
      tbl_iv_report_24,
      tbl_iv_report_24_registry,
      tbl_iv_report_24_completion_year,
      tbl_iv_report_24_umc,
      tbl_iv_report_12,
      tbl_iv_report_5,
      tbl_iv_report_ever
    )) |>
    bold_labels() |>
    modify_spanning_header(all_stat_cols() ~ "**Results Reporting**")

  # IV ~ link ---------------------------------------------------------------

  tbl_iv_link_main <-
    iv_trials_link |>
    select(
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_iv_trn_ft,
      "TRN in Abstract" = has_iv_trn_abstract,
      "TRN in PubMed Metadata" = has_iv_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
    ) |>
    tbl_summary_practice("link", "Total")


  # IV ~ link by registry ---------------------------------------------------

  tbl_iv_link_registry <-
    iv_trials_link |>
    select(
      registry,
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_iv_trn_ft,
      "TRN in Abstract" = has_iv_trn_abstract,
      "TRN in PubMed Metadata" = has_iv_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
    ) |>
    tbl_summary_practice_strata("registry", "link_registry", "By registry")


  # IV ~ link by completion year --------------------------------------------
  # NOTE: slow

  tbl_iv_link_completion_year <-
    iv_trials_link |>
    mutate(completion_year = as.factor(completion_year)) |>
    select(
      completion_year,
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_iv_trn_ft,
      "TRN in Abstract" = has_iv_trn_abstract,
      "TRN in PubMed Metadata" = has_iv_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
    ) |>
    tbl_summary_practice_strata("completion_year", "link_completion_year", "By completion year")


  # IV ~ link by umc --------------------------------------------------------
  # NOTE: slow

  tbl_iv_link_umc <-
    iv_trials_link |>

    # Trials affiliated with multiple UMCs in multiple rows
    mutate(umc = strsplit(as.character(lead_cities), " ")) |>
    tidyr::unnest(umc) |>
    mutate(umc = stringr::str_replace(umc, "_", " ")) |>

    select(
      umc,
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_iv_trn_ft,
      "TRN in Abstract" = has_iv_trn_abstract,
      "TRN in PubMed Metadata" = has_iv_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
    ) |>

    tbl_summary_practice_strata("umc", "link_umc", "By UMC")


  # IV ~ link ~ COMBINE -----------------------------------------------------

  tbl_iv_link <-
    tbl_stack(list(
      tbl_iv_link_main,
      tbl_iv_link_registry,
      tbl_iv_link_completion_year,
      tbl_iv_link_umc
    )) |>
    bold_labels() |>
    modify_spanning_header(all_stat_cols() ~ "**Linking**")

  # IV ~ results reporting + link ~ COMBINE ---------------------------------

  tbl_iv <-
    tbl_merge(

      # Modify tables to allow for merging
      list(
        tbl_iv_report |>

          modify_table_body(

            ~.x |>

              mutate(
                variable = if_else(variable == "report_2y", "main", stringr::str_remove(variable, "report_")),
                var_label = stringr::str_remove(var_label, ", <24 months"),
                label = stringr::str_remove(label, ", <24 months")
              )
          ),
        tbl_iv_link |>
          modify_table_body(

            ~.x |>

              mutate(
                variable = if_else(variable == "link", "main", stringr::str_remove(variable, "link_"))
              )
          )
      ),
      tab_spanner = c("**Results Reporting**", "**Linking**")
    ) |>

    modify_table_styling(
      columns = everything(),
      rows = variable %in% c("1y", "5y", "ever"),
      missing_symbol = "—"
    )
}
