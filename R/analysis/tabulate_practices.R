tabulate_practices <- function(iv_trials, direcct_trials, iv_trials_link, direcct_links){

  # Reporting ---------------------------------------------------------------

  tbl_report <-
    bind_rows(

      # IntoValue reporting
      iv_trials |>
        select(Any = has_results_2y,
               Registry = has_summary_results_2y,
               Article = has_publication_2y) |>
        mutate(dataset = factor("IntoValue", levels = c("IntoValue", "DIRECCT")), .before = 1),

      # DIRECCT reporting
      direcct_trials |>
        select(
          Any = has_results,
          Registry = has_summary_results,
          Article = has_publication,
          Preprint = has_preprint,
        ) |>
        mutate(dataset = factor("DIRECCT", levels = c("IntoValue", "DIRECCT")), .before = 1)
    ) |>
    gtsummary::tbl_summary(
      by = dataset,
      missing = "no"
    ) |>
    modify_header(
      label = "**Reporting**",
      all_stat_cols() ~ "**{level}**\n*N = {n}*"
    ) |>
    modify_footnote(all_stat_cols() ~ NA) |>

    # Change empty cell (i.e., IntoValue preprint) to NA and em-dash
    modify_table_body(
      ~.x |>
        mutate(across(where(is.character), ~na_if(., "0 (NA%)")))
    )

  # Linking -----------------------------------------------------------------

  tbl_link <-
    bind_rows(

      # IntoValue linking
      iv_trials_link |>
        select(
          "Publication in Registration" = has_reg_pub_link,
          "TRN in Abstract" = has_iv_trn_abstract,
          "TRN in Full-Text" = has_iv_trn_ft,
          "TRN in PubMed Metadata" = has_iv_trn_secondary_id
        ) |>
        mutate(
          dataset = factor("IntoValue", levels = c("IntoValue", "DIRECCT")),
          Any = if_any(-dataset),
          .before = 1
        ),

      # DIRECCT linking
      direcct_links |>
        select(
          # Any = has_link_any,
          "Publication in Registration" = has_reg_pub_link,
          "TRN in Abstract" = has_trn_abstract,
          "TRN in Full-Text" = has_trn_ft,
          "TRN in PubMed Metadata" = has_trn_secondary_id
        ) |>
        mutate(
          Any = if_any(everything()),
          dataset = factor("DIRECCT", levels = c("IntoValue", "DIRECCT")),
          .before = 1
        )
    ) |>
    gtsummary::tbl_summary(
      by = dataset,
      missing = "no"
    ) |>
    modify_header(
      label = "**Linking**",
      all_stat_cols() ~ "**{level}**\n*N = {n}*"
    ) |>
    modify_footnote(all_stat_cols() ~ NA)

  # Reporting + Linking -----------------------------------------------------

  # Function to format numbers for practice group header rows
  glue_n <- function(n){
    glue::glue(
      "N = {n_formatted}",
      n_formatted = format(n, big.mark = ",")
    )
  }

  tbl_stack(list(tbl_report, tbl_link), quiet = TRUE) |>
    modify_header(label ~ "", all_stat_cols() ~ "**{level}**") |>
    bold_labels() |>
    modify_table_body(
      ~.x |>

        # Change sub-practices to levels
        dplyr::mutate(row_type = "level") |>

        # Add practices as labels
        dplyr::add_row(
          tbl_id1 = c(1, 2),
          variable = c("Reporting", "Linking"),
          var_type = "dichotomous",
          var_label = c("Reporting", "Linking"),
          row_type = "label",
          label = c("Reporting", "Linking"),

          # Add N (denominator) to practices
          stat_1 = c(
            glue_n(nrow(iv_trials)),
            glue_n(nrow(iv_trials_link))
          ),
          stat_2 = c(
            glue_n(nrow(direcct_trials)),
            glue_n(nrow(direcct_links))
          )
        ) |>

        arrange(tbl_id1, row_type)
    ) |>

    # Represent missing data with em-dash
    modify_table_styling(
      columns = everything(),
      rows = row_type == "level",
      missing_symbol = "—"
    ) |>

    # Italicize N (denominator) for practices
    modify_table_styling(
      columns = c(stat_1, stat_2),
      rows = row_type == "label",
      text_format = "italic"
    )

}
