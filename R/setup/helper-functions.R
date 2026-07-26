# Prepare relative path
# Credit: https://github.com/andrewheiss/silent-skywalk/blob/main/_targets.R#L36-L44
here_rel <- function(...) {fs::path_rel(here::here(...))}


# # Add font from system if available, or Google Fonts otherwise
# add_font <- function(font) {
#
#   font_file <-
#     sysfonts::font_files() |>
#     dplyr::filter(family == font, face == "Regular") |>
#     dplyr::slice_head(n=1) |>
#     dplyr::pull(file)
#
#   if (length(font_file) == 1) {
#     sysfonts::font_add(font, font_file)
#   } else {
#     cli::cli_inform("Downloading font `{font}`")
#     sysfonts::font_add_google(font, font)
#   }
# }

# Download file to `dir` within "data" directory, if not already downloaded
download_file <- function(file_url, file_name, dir = "raw") {

  dir_path <- fs::dir_create(here_rel("data", dir))
  file_path <- fs::path(dir_path, file_name)
  if (!fs::file_exists(file_path)) {download.file(file_url, file_path)}

  return(file_path)
}


# Helper function to calculate duration in days
duration_days <- function(start, end) {
  lubridate::as.duration(lubridate::interval(start, end))/ lubridate::ddays(1)
}

# Returns list of inclusion counts and filtered dataframe
count_filter <- function(data, vars) {

  counts <-
    dplyr::tibble(name = as.character(),
                  value = as.logical(),
                  n = as.integer()
    )

  for (var in vars) {
    counts <-
      data %>%
      dplyr::count(.data[[var]]) |>
      tidyr::pivot_longer(-n) %>%
      dplyr::add_row(counts, .)

    data <- dplyr::filter(data, .data[[var]])
  }

  list(data = data, counts = counts)

}

# Return unique ids in filtered dataframe
n_distinct_filter <- function(data, ...) {
  data |>
    dplyr::filter(...) |>
    dplyr::distinct(id) |>
    nrow()
}

# Report summary counts from screening
report_n <- function(counts, var, condition = TRUE) {
  n <-
    counts |>
    dplyr::filter(name == var & value == condition) |>
    dplyr::pull(n)

  # If empty, count is 0
  if (rlang::is_empty(n)){n <- 0}

  n
}

# Report proportion of filtered data
report_prop <- function(data,
                        fltr,
                        pattern = "{p}% ({n}/{N})",
                        digits = 2){

  N <- nrow(data)
  n <- data |> filter({{fltr}}) |> nrow()
  p <- n/N

  glue::glue(
    pattern,
    n = format(n, big.mark = ","),
    N = format(N, big.mark = ","),
    p = format(p * 100, digits = digits)
  )
}

# Format prop
# gtsummary pattern argument does not work for nested tables, so workaround
# Reformat from gtsummary default: "{p}% ({n}/{N})"
format_prop <- function(prop, pattern){
  prop |>
    stringr::str_remove_all(",") |>
    stringr::str_extract_all("[\\d\\.]+") |>
    purrr::list_c() |>
    rlang::set_names(c("p", "n", "N")) |>
    glue::glue_data(pattern)
}

# Report min/max (up to `rank`) from tblsummary
# Defaults for min/max percentages
report_extreme <- function(data, var, extreme,
                           rank = 1,
                           statistic = p, pattern = "{p}% ({label})") {

  # Prepare min/max functions
  f <- rlang::as_function(extreme)
  slice_f <- rlang::as_function(paste0("slice_", extreme))

  data$table_body |>
    select(label, {{var}}) |>
    tidyr::drop_na({{var}}) |>
    mutate(
      p = stringr::str_extract({{var}}, "^.+(?=%)"),
      n = stringr::str_extract({{var}}, "(?<=\\().+(?=/)"),
      N = stringr::str_extract({{var}}, "(?<=/).+(?=\\))")
    ) |>
    mutate(across(c(p, n, N), as.numeric)) |>
    slice_f(order_by = {{statistic}}, n = rank) |>
    summarise(p = f({{statistic}}), label = glue::glue_collapse(label, sep = ", ", last = " and ")) |>
    glue::glue_data(pattern)
}

# Describe unreported trials
# n_unreported <- function(data, var, unit = "day"){
#
#   data |>
#     filter(!has_results) |>
#     summarise(
#       trials = n(),
#       enrollment_missing = sum(is.na(enrollment)),
#       enrollment = sum(enrollment, na.rm = TRUE),
#       followup_min = min(days_cd_to_result_censored) %>% if_else(.env$unit == "year", floor(./365), .),
#       followup_max = max(days_cd_to_result_censored) %>% if_else(.env$unit == "year", floor(./365), .)
#     ) |>
#     pull({{var}})
#
# }

n_unreported_followup <- function(data, var, unit = "day"){

  data |>
    filter(!has_results) |>
    summarise(
      # trials = n(),
      # enrollment_missing = sum(is.na(enrollment)),
      # enrollment = sum(enrollment, na.rm = TRUE),
      followup_min = min(days_cd_to_result_censored) %>% if_else(.env$unit == "year", floor(./365), .),
      followup_max = max(days_cd_to_result_censored) %>% if_else(.env$unit == "year", floor(./365), .)
    ) |>
    pull({{var}})

}

# Report registry with most (by `rank`) registrations
report_registry_max <- function(registrations,
                                trials,
                                rank = 1,
                                pattern = "{registry} (n = {n} trials, {p}%)",
                                digits = 2,
                                reg = NULL){

  df <-
    registrations |>
    semi_join(trials, by = "id") |>
    distinct(id, .data$registry) |>
    count(.data$registry) |>
    arrange(desc(n)) |>
    slice_max(n, n = rank) |>
    slice_min(n)

  registry <- df$registry

  # Check registry matches input, if specified
  if (!is_empty(reg) && registry != reg) {
    return(glue::glue("Error: expected {reg} not {registry}"))
  }

  # Registries aside from ctgov are abbreviations, which should be defined
  if (registry != "ClinicalTrials.gov") {
    registry <- glue::glue(
      "{full_name} ({abbreviation})",
      full_name =
        ctregistries::registries |>
        filter(.data$registry == .env$registry) |>
        pull(databank_full_name),
      abbreviation = registry
    )
  }

  N <- nrow(trials)
  n <- df$n
  p <- n/N

  glue::glue(
    pattern,
    n = format(n, big.mark = ","),
    N = format(N, big.mark = ","),
    p = format(p * 100, digits = digits)
  ) |>

    # Combine parenthethicals
    stringr::str_replace("\\) \\(", ", ")
}

# Export flowchart figure
export_flowchart <- function(flowchart, project, dir_fig) {

  flow_width <- 350
  flow_heigth <- 300

  # # Export PDF
  # flowchart |>
  #   DiagrammeRsvg::export_svg() |>
  #   charToRaw() |>
  #   rsvg::rsvg_pdf(fs::path(dir_fig, paste0(project, "-flow.pdf")),
  #                  width = flow_width,
  #                  height = flow_heigth
  #   )

  # Export PNG
  flowchart |>
    DiagrammeRsvg::export_svg() |>
    charToRaw() |>
    rsvg::rsvg_png(fs::path(dir_fig, paste0(project, "-flow.png")),
                   width = flow_width*15,
                   height = flow_heigth*15
    )

  # Return PNG path
  fs::path(dir_fig, paste0(project, "-flow.png"))
}

export_figure <- function(plot, project, plot_type, dir_fig){
  if (plot_type == "links") {
    width <-  1344
    heigth <-  960
    res <- 180
  } else if (plot_type == "km"){
    width <-  1536
    heigth <-  960
    res <- 150
  } else {stop('Invalid `plot_type`. Must be "links" or "km"')}

  path_fig <- fs::path(dir_fig, paste0(project, "-", plot_type ,".png"))

  png(
    path_fig,
    width = width,
    height = heigth,
    units = "px",
    res = res
  )
  print(plot)
  dev.off()

  # Return PNG path
  path_fig

}


# Tabulate practice
tbl_summary_practice <- function(data, variable, var_label) {

  data |>
    tidyr::pivot_longer(cols = everything(), values_to = variable) |>
    gtsummary::tbl_summary(
      by = name,
      label = everything() ~  var_label,
      statistic = list(all_categorical() ~ "{p}% ({n}/{N})")
    ) |>
    modify_header(all_stat_cols() ~ "**{level}**")  |>
    modify_footnote(all_stat_cols() ~ NA)

}

# Tabulate stratified practice
tbl_summary_practice_strata <- function(data, variable_strata, variable, var_label) {

  data |>
    tidyr::pivot_longer(cols = -all_of(variable_strata)) |>
    gtsummary::tbl_strata2(
      strata = all_of(variable_strata),
      .tbl_fun =
        ~ .x |>
        tbl_summary(
          by = name,
          label = list(value = .y),
          statistic = list(all_categorical() ~ "{p}% ({n}/{N})")
        ) |>
        modify_header(all_stat_cols() ~ "**{level}**") |>
        modify_footnote(all_stat_cols() ~ NA),
      .header = "{strata}",
      .combine_with = "tbl_stack",
      .combine_args = list(group_header = NULL)
    ) |>

    modify_table_body(

      ~.x |>

        # Change categories to levels
        mutate(row_type = "level") |>

        # Add category label
        add_row(var_type = "dichotomous", row_type = "label", label = var_label, .before = 1) |>

        # Add variable name and label
        mutate(variable = {{variable}}, var_label = {{var_label}})
    )

}
