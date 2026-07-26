tabulate_direcct_practices <- function(direcct_trials, direcct_links, direcct_registrations, direcct_characteristics) {

  # DIRECCT ~ results reporting ---------------------------------------------

  tbl_direcct_report_main <-
    direcct_trials |>
    select(
      "Reporting, Any" = has_results,
      "Reporting, Registry" = has_summary_results,
      "Reporting, Article" = has_publication,
      "Reporting, Preprint" = has_preprint
    ) |>
    tbl_summary_practice("report", "Total")


  # DIRECCT ~ results reporting ~ by registry -------------------------------

  tbl_direcct_report_registry <-

    # Prepare trials by registry
    # NOTE: Cross-registered trials in multiple rows
    direcct_registrations |>
    distinct(id, registry) |>
    left_join(direcct_trials, y = _, , by = "id") |>

    # No duplicate registrations for single trial in single registry
    assertr::assert_rows(assertr::col_concat, assertr::is_uniq, id, registry) |>

    select(
      "Reporting, Any" = has_results,
      "Reporting, Registry" = has_summary_results,
      "Reporting, Article" = has_publication,
      "Reporting, Preprint" = has_preprint,
      registry
    ) |>
    tbl_summary_practice_strata("registry", "report_registry", "By registry")

  # DIRECCT ~ results reporting ~ by country --------------------------------

  tbl_direcct_report_country <-

    # Prepare trials by country
    # NOTE: Trials in multiple countries in multiple rows
    direcct_trials |>
    left_join(select(direcct_characteristics, id, countries), by = "id") |>
    mutate(country = strsplit(countries, ", ")) |>
    tidyr::unnest(country) |>

    # No duplicate registrations for single trial in single country
    assertr::assert_rows(assertr::col_concat, assertr::is_uniq, id, country) |>

    # Remove rows with non-country info
    # Note: Visually inspected
    filter(!country %in% c("the former Yugoslav Republic of", "Republic of")) |>

    # Recode "No Country Given" to NA
    mutate(country = na_if(country, "No Country Given")) |>

    select(
      "Reporting, Any" = has_results,
      "Reporting, Registry" = has_summary_results,
      "Reporting, Article" = has_publication,
      "Reporting, Preprint" = has_preprint,
      country
    ) |>

    tbl_summary_practice_strata("country", "report_country", "By country") |>

    modify_table_body(

      ~.x |>

        # Change NA to missing
        mutate(row_type = if_else(label == "NA", "missing", row_type)) |>
        mutate(label = if_else(row_type == "missing", "No country given", label))
    )


  # DIRECCT ~ results reporting ~ COMBINE -----------------------------------

  tbl_direcct_report <-
    tbl_stack(list(
      tbl_direcct_report_main,
      tbl_direcct_report_registry,
      tbl_direcct_report_country
    )) |>
    bold_labels() |>
    modify_spanning_header(all_stat_cols() ~ "**Results Reporting**")


  # DIRECCT ~ link ----------------------------------------------------------

  tbl_direcct_link_main <-
    direcct_links |>
    select(
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_trn_ft,
      "TRN in Abstract" = has_trn_abstract,
      "TRN in PubMed Metadata" = has_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
    ) |>
    tbl_summary_practice("link", "Total")

  # DIRECCT ~ link ~ by registry --------------------------------------------

  tbl_direcct_link_registry <-
    direcct_links |>
    select(
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_trn_ft,
      "TRN in Abstract" = has_trn_abstract,
      "TRN in PubMed Metadata" = has_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
      registry
    ) |>
    tbl_summary_practice_strata("registry", "link_registry", "By registry")


  # DIRECCT ~ link ~ by country ---------------------------------------------

  tbl_direcct_link_country <-

    # Prepare trials by country
    # NOTE: Trials in multiple countries in multiple rows
    direcct_links |>
    left_join(select(direcct_characteristics, id, countries), by = "id") |>
    mutate(country = strsplit(countries, ", ")) |>
    tidyr::unnest(country) |>

    # No duplicate registrations for single trial in single country
    assertr::assert_rows(assertr::col_concat, assertr::is_uniq, id, country) |>

    # Remove rows with non-country info
    # Note: Visually inspected
    filter(!country %in% c("the former Yugoslav Republic of", "Republic of")) |>

    # Recode "No Country Given" to NA
    mutate(country = na_if(country, "No Country Given")) |>

    select(
      "Link, Any" = has_link_any,
      "TRN in Full-Text" = has_trn_ft,
      "TRN in Abstract" = has_trn_abstract,
      "TRN in PubMed Metadata" = has_trn_secondary_id,
      "Publication in Registration" = has_reg_pub_link,
      country
    ) |>

    tbl_summary_practice_strata("country", "link_country", "By country") |>

    modify_table_body(

      ~.x |>

        # Change NA to missing
        mutate(row_type = if_else(label == "NA", "missing", row_type)) |>
        mutate(label = if_else(row_type == "missing", "No country given", label))
    )


  # DIRECCT ~ link ~ COMBINE ------------------------------------------------

  tbl_direcct_link <-
    tbl_stack(list(
      tbl_direcct_link_main,
      tbl_direcct_link_registry,
      tbl_direcct_link_country
    )) |>
    bold_labels() |>
    modify_spanning_header(all_stat_cols() ~ "**Results Reporting**")


  # DIRECCT ~ results reporting + link ~ COMBINE ----------------------------

  tbl_direcct <-
    tbl_merge(

      # Modify tables to allow for merging
      list(
        tbl_direcct_report |>

          modify_table_body(

            ~.x |>

              mutate(
                variable = if_else(variable == "report", "main", stringr::str_remove(variable, "report_")),
                label = stringr::str_remove(label, ", <24 months")
              )
          ),
        tbl_direcct_link |>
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
      rows = row_type == "level",
      missing_symbol = "—"
    )
}
