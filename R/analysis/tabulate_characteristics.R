tabulate_characteristics <- function(tbl_iv_characteristics, tbl_direcct_characteristics) {

  # Save desired characteristics order
  variable_order <-
    tbl_iv_characteristics$table_body |>
    distinct(variable) |>
    mutate(order = row_number())

  tbl_trials_characteristics <-
    tbl_merge(
      list(tbl_iv_characteristics, tbl_direcct_characteristics),
      c("**IntoValue**", "**DIRECCT**")
    ) |>
    modify_table_body(
      ~.x |>

        # Move missing to bottom of each variable
        group_by(var_label) |>
        arrange(
          row_type == "missing",
          .by_group = TRUE
        ) |>
        ungroup() |>

        # Reorder variables (order changed when sorting missing)
        left_join(variable_order, by = "variable") |>
        arrange(order) |>
        select(-order) |>

        # Reorder some levels hard coded (phase & intervention type)
        slice(1:16, 18, 17, 19:n()) |>
        slice(1:22, 27, 23, 24, 32, 25, 26, 30, 28, 29, 31, 33)
    ) |>

    # Add em-dash for empty cells
    modify_table_styling(
      columns = everything(),
      rows = row_type != "label",
      missing_symbol = "—"
    )

}
