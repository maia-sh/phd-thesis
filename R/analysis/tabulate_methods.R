tabulate_methods <- function() {

  # Prepare methods -------------------------------------------------------

  phase_registrations <- "(a) Identify trial registrations"
  phase_results <- "(b) Identify trial results"
  phase_links <- "(c) Identify links between registrations & publications"

  reg_data_iv <- '
- ClinicalTrials.gov via Aggregate Content of ClinicalTrials.gov (AACT) database (IntoValue 1: 17 April 2017; IntoValue 2: 3 June 2020; Last update: 15 August 2021)
- German Clinical Trials Register [DRKS] (IntoValue 1: 27 July 2017; IntoValue 2: 3 June 2020; Last update: 15 August 2021)
'
  reg_data_direcct <- '
- WHO ICTRP list of registered COVID-19 studies (1 July 2021)
- All 18 WHO ICTRP registries (July 2021 & April 2022)
'
  reg_criteria_iv <- '
- Intervention
- Completion date between 2009 and 2013 (IntoValue 1) and 2014 and 2017 (IntoValue 2)
- Study status "completed," "terminated," "suspended," or "unknown" (ClinicalTrials.gov) or "recruiting complete, follow-up complete," "recruiting suspended on temporary hold," "recruiting stopped after recruiting started" (DRKS)
- German UMC listed as responsible party, lead sponsor or affiliated principal investigator (ClinicalTrials.gov), or primary sponsor (DRKS)
'
  reg_criteria_direcct <- '
- Intervention for COVID-19 acute treatment or prevention (not side-effects or rehab)
- Completion or primary completion date on or before 30 June 2021
- Registration date on or after 1 January 2020
- Study status not "withdrawn" prior to enrollment
'
  reg_procedure_iv <- '
1. Download trial registration data, via API (ClinicalTrials.gov) and manual/web scraping (DRKS)
2. Account for cross-registrations (remove DRKS trials with duplicate ClinicalTrials.gov ids)
3. Apply screening criteria (automated with manual validation)
'
  reg_procedure_direcct <- '
1. Download ICTRP COVID list and web scrape registries
2. Apply screening criteria (automated with manual validation)
3. Account for cross-registrations (preserve and link registrations of the same trial; automated and manual checks of registry data and results publications)
'
  results_data_iv <- '
- Trial registrations, as above
- PubMed (IntoValue 1)
- Google Scholar (IntoValue 1)
- Web of Science (IntoValue 1)
- Google (IntoValue 2)
'
  results_data_direcct <- '
- Trial registrations, as above
- COVID-19 Open Research Dataset Challenge (CORD-19)
- COVID-evidence PRESS Peer Reviewed search strategy for COVID-19 trial publications on PubMed
- Cochrane COVID-19 Study Register
- PubMed
- Europe PMC
- Google Scholar
- Google
'
  results_criteria_iv <- '
- Article 500 word minimum
- Results Type
    - Registry summary results
    - Journal articles and dissertations
'
  results_criteria_direcct <- '
- Full results must report at least one primary outcome for all trial participants. Results publications that did not include full results of at least one primary outcome were considered interim results.
- Results Type
    - Registry summary results
    - Journal articles
    - Preprints
'
  results_searchtime_iv <- '
1 July 2017 to 1 December 2017 (IntoValue 1) and 1 July 2020 to 1 September 2020 (IntoValue 2)
'
  results_searchtime_direcct <- '
March 2021 to January 2022, with at least 1 search per trial after 15 August 2021 to ensure a 6-week minimum after trial’s registered completion date.
'
  results_procedure_iv <- '
1. Manually check registration for summary results and linked publications
2. Manually search publication databases with trial registration number
3. Manually search publication databases with keywords
4. Searches stopped when article or dissertation found
'
  results_procedure_direcct <- '
1. Download then automated and manually screen CORD-19 and COVID-evidence publications
2. Automated and manually check registration for summary results and linked publications
3. Manually search publication databases with trial registration number
4. Manually search publication databases with keywords
5. Searches stopped when full-results preprint and article found
'
  links_data_iv <- '
- Trial registrations, as above
- PubMed (15 August 2021)
- Publication PDFs
'
  links_data_direcct <- '
- Trial registrations, as above
- PubMed (July/August 2024)
- Publication PDFs
'
  links_criteria_iv <- '
- Journal article
- PubMed and full-text PDF available
- ClinicalTrials.gov or DRKS registration
'
  links_criteria_direcct <- '
- Journal article (full results)
- PubMed and full-text PDF available
- Earliest publication (if multiple available)
- ClinicalTrials.gov or DRKS registration
- Best linked trial registration number (if multiple registrations)
'
  links_procedure_iv <- "
1. Download PubMed records and publication PDFs
2. Convert PDFs to XML using Grobid machine learning library for technical and scientific publications
3. Automated search (regular expressions) registry data for the results publication identifiers (DOI or PubMed ID)
4. Automated search (regular expressions) search PubMed abstract and meta-data and the body of journal articles for the trial registration number
"
  links_procedure_direcct <- links_procedure_iv


  # Tabulate methods ------------------------------------------------------

  tbl_methods <-
    tribble(
      ~phase, ~element, ~IntoValue, ~DIRECCT,
      phase_registrations, "Data sources (date accessed)", reg_data_iv, reg_data_direcct,
      phase_registrations, "Criteria", reg_criteria_iv, reg_criteria_direcct,
      phase_registrations, "Procedure overview", reg_procedure_iv, reg_procedure_direcct,
      phase_results, "Data sources", results_data_iv, results_data_direcct,
      phase_results, "Criteria", results_criteria_iv, results_criteria_direcct,
      phase_results, "Results search timeframes", results_searchtime_iv, results_searchtime_direcct,
      phase_results, "Procedure overview", results_procedure_iv, results_procedure_direcct,
      phase_links, "Data sources", links_data_iv, links_data_direcct,
      phase_links, "Criteria", links_criteria_iv, links_criteria_direcct,
      phase_links, "Procedure overview", links_procedure_iv, links_procedure_direcct,
    ) |>

    mutate(across(IntoValue:DIRECCT, ~stringr::str_remove_all(., "^\n|\n$"))) |>

    as_grouped_data("phase") |>

    add_row(IntoValue = "IntoValue", DIRECCT = "DIRECCT", .after = 1) |>
    add_row(IntoValue = "IntoValue", DIRECCT = "DIRECCT", .after = 6) |>
    add_row(IntoValue = "IntoValue", DIRECCT = "DIRECCT", .after = 12) |>

    mutate(element = coalesce(phase, element)) |>
    select(-phase) |>

    flextable::flextable() |>
    flextable::set_table_properties(width = 1, layout = "autofit") |>
    merge_h_range(i = ~is.na(IntoValue), j1 = "element", j2 = "DIRECCT") |>
    merge_h_range(i = 16, j1 = "IntoValue", j2 = "DIRECCT") |>
    # merge_v(j = "element", target = "element") |>
    # ftExtra::colformat_md(j = c("IntoValue", "DIRECCT"), part = "body") |>
    bold(j = "element") |>
    bold(~ IntoValue == "IntoValue", ~ IntoValue) |>
    bold(~ DIRECCT == "DIRECCT", ~ DIRECCT) |>
    delete_part(part = "header") |>
    theme_zebra() |>
    valign(j = c("IntoValue", "DIRECCT"), valign = "top", part = "all") |>
    align(i = ~is.na(IntoValue), align = "center") |>
    hline_top(part = "all" ) |>
    hline_bottom(part = "all") |>
    hline(i = 1:2, part = "all") |>
    hline(i = 5:7, part = "all") |>
    hline(i = 11:13, part = "all")|>
    width(width = c(1, 2.75, 2.75))
  # paginate(init = FALSE, group = "IntoValue", group_def = "nonempty")

  return(tbl_methods)
}
