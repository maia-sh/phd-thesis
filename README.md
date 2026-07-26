
<!-- README.md is generated from README.Rmd. Please edit that file -->

<!-- badges: start -->

💻 [![Software
DOI](https://zenodo.org/badge/1091200002.svg)](https://zenodo.org/badge/latestdoi/1091200002)

📖 [![Dissertation
DOI](https://img.shields.io/badge/DOI-https%3A%2F%2Fdoi.org%2F10.17169%2Frefubium-49902)](https://doi.org/10.17169/refubium-49902)

<!-- badges: end -->

This repository is a computationally reproducible version of my [PhD
Dissertation](https://doi.org/10.17169/refubium-49902). An HTML version
is available at <https://maia-sh.github.io/phd-thesis>. Intermediary
files are pushed to GitHub.

To reproduce the dissertation:

1.  Clone this repository
2.  Run `renv::restore()` to ensure you have the necessary packages and
    versions
3.  Run `targets::tar_make()` to run the pipeline that produces the
    dissertation

A minimal reproducible version of this repository requires the following
directories and files:

    ├── R
    ├── _quarto.yml
    ├── _targets.R
    ├── apa.csl
    ├── charite-dissertation-template.docx
    ├── index.qmd
    ├── phd-thesis.Rproj
    ├── references.bib
    ├── renv
    ├── renv.lock
    └── writing

<details>

<summary>

Dependency graph
</summary>

<!-- https://docs.ropensci.org/targets/reference/tar_mermaid.html  -->

``` mermaid
graph LR
  style Legend fill:#FFFFFF00,stroke:#000000;
  style Graph fill:#FFFFFF00,stroke:#000000;
  subgraph Legend
    xf1522833a4d242c5(["Up to date"]):::uptodate
    xbecb13963f49e50b{{"Object"}}:::none
    xeb2d7cac8a1ce544>"Function"]:::none
    xd03d7c7dd2ddda2b(["Regular target"]):::none
  end
  subgraph Graph
    direction LR
    x75788b651a61ad8a{{"upset_levels"}}:::uptodate --> x44d1bb37ccb9399b>"change_label_order"]:::uptodate
    x03b27855e4868c95(["direcct_arms_file"]):::uptodate --> x3b9fb2a80463c41c(["direcct_arms"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> x03b27855e4868c95(["direcct_arms_file"]):::uptodate
    x3bc687f7d426202a>"prepare_direcct_characteristics"]:::uptodate --> x439e009a275897d9(["direcct_characteristics"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> x439e009a275897d9(["direcct_characteristics"]):::uptodate
    x9f432be406305083(["direcct_registrations"]):::uptodate --> x439e009a275897d9(["direcct_characteristics"]):::uptodate
    x3dc6608ab9308919(["direcct_completion_dates"]):::uptodate --> x439e009a275897d9(["direcct_characteristics"]):::uptodate
    x74557557c90360b2(["direcct_ictrp"]):::uptodate --> x439e009a275897d9(["direcct_characteristics"]):::uptodate
    x92b1684710602b95(["direcct_completion_dates_file"]):::uptodate --> x3dc6608ab9308919(["direcct_completion_dates"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> x92b1684710602b95(["direcct_completion_dates_file"]):::uptodate
    xb980854f0a9e4e3c>"visualize_direcct_screening"]:::uptodate --> x1831e16516a7ba28(["direcct_flowchart"]):::uptodate
    xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate --> x1831e16516a7ba28(["direcct_flowchart"]):::uptodate
    x1831e16516a7ba28(["direcct_flowchart"]):::uptodate --> x92f7fc3adcd480e0(["direcct_flowchart_png"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> x92f7fc3adcd480e0(["direcct_flowchart_png"]):::uptodate
    x6a85cf32c44178e2>"export_flowchart"]:::uptodate --> x92f7fc3adcd480e0(["direcct_flowchart_png"]):::uptodate
    xb807aecbf205980f(["direcct_ictrp_file"]):::uptodate --> x74557557c90360b2(["direcct_ictrp"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> xb807aecbf205980f(["direcct_ictrp_file"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> xf15cd01767fd9caf(["direcct_km_plot"]):::uptodate
    xc4e757a059f34b89>"visualize_direcct_km"]:::uptodate --> xf15cd01767fd9caf(["direcct_km_plot"]):::uptodate
    xa09e001d5d920c74>"export_figure"]:::uptodate --> xcd8ed608d169de59(["direcct_km_png"]):::uptodate
    xf15cd01767fd9caf(["direcct_km_plot"]):::uptodate --> xcd8ed608d169de59(["direcct_km_png"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> xcd8ed608d169de59(["direcct_km_png"]):::uptodate
    x53835bb6b1bfe2ce{{"direcct_trials_link_screening_criteria"}}:::uptodate --> x4087302f44803818(["direcct_links"]):::uptodate
    xc8dd8a1693ce006b(["direcct_links_to_screen"]):::uptodate --> x4087302f44803818(["direcct_links"]):::uptodate
    x33e488e123428ca7(["direcct_links_all_file"]):::uptodate --> xaaecd586b01dd3ed(["direcct_links_all"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> x33e488e123428ca7(["direcct_links_all_file"]):::uptodate
    xaaecd586b01dd3ed(["direcct_links_all"]):::uptodate --> xc8dd8a1693ce006b(["direcct_links_to_screen"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> xc8dd8a1693ce006b(["direcct_links_to_screen"]):::uptodate
    x60c9d090f0e06b14>"prepare_direcct_links_to_screen"]:::uptodate --> xc8dd8a1693ce006b(["direcct_links_to_screen"]):::uptodate
    xd64cc0649fcf1b1e(["direcct_registrations_file"]):::uptodate --> x9f432be406305083(["direcct_registrations"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> xd64cc0649fcf1b1e(["direcct_registrations_file"]):::uptodate
    x992c72eeb59b1e87{{"DIRECCT_RESULTS_CUTOFF"}}:::uptodate --> x98d04953aa984b19(["direcct_results"]):::uptodate
    xd3e54e9f46e1f7b9(["direcct_results_full"]):::uptodate --> x98d04953aa984b19(["direcct_results"]):::uptodate
    xc5f31272d91bac86(["direcct_results_all_file"]):::uptodate --> xe6076b1093bbd135(["direcct_results_all"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> xc5f31272d91bac86(["direcct_results_all_file"]):::uptodate
    xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate --> xd3e54e9f46e1f7b9(["direcct_results_full"]):::uptodate
    x3be4edcd2ba10ffa>"filter_direcct_results_full"]:::uptodate --> xd3e54e9f46e1f7b9(["direcct_results_full"]):::uptodate
    xe6076b1093bbd135(["direcct_results_all"]):::uptodate --> xd3e54e9f46e1f7b9(["direcct_results_full"]):::uptodate
    xc8dd8a1693ce006b(["direcct_links_to_screen"]):::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    x74557557c90360b2(["direcct_ictrp"]):::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    xb1b02ba928c93c72>"tabulate_direcct_screening"]:::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    xfb858f028049f3c7(["direcct_trials_to_screen"]):::uptodate --> xf38b88a2ba45bb57(["direcct_screening_counts"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> x4e81fb15f4cfead9(["direcct_surv_fit"]):::uptodate
    xd3e54e9f46e1f7b9(["direcct_results_full"]):::uptodate --> x9a86c1021d198307(["direcct_trials"]):::uptodate
    xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate --> x9a86c1021d198307(["direcct_trials"]):::uptodate
    xbd02c72c6a9c6df3>"prepare_direcct_trials"]:::uptodate --> x9a86c1021d198307(["direcct_trials"]):::uptodate
    xf76fd7feb7f6db89{{"direcct_trials_screening_criteria"}}:::uptodate --> xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate
    xfb858f028049f3c7(["direcct_trials_to_screen"]):::uptodate --> xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate
    x85f068de74f2a294>"count_filter"]:::uptodate --> xf5b0d26f54c95592(["direcct_trials_screened"]):::uptodate
    xd5a7674a0efeb7fe(["direcct_trials_screening_file"]):::uptodate --> x1228584fc2dc5685(["direcct_trials_screening"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> xd5a7674a0efeb7fe(["direcct_trials_screening_file"]):::uptodate
    x3dc6608ab9308919(["direcct_completion_dates"]):::uptodate --> xfb858f028049f3c7(["direcct_trials_to_screen"]):::uptodate
    x1228584fc2dc5685(["direcct_trials_screening"]):::uptodate --> xfb858f028049f3c7(["direcct_trials_to_screen"]):::uptodate
    x51063d4b2ee0f582>"prepare_direcct_trials_to_screen"]:::uptodate --> xfb858f028049f3c7(["direcct_trials_to_screen"]):::uptodate
    x4087302f44803818(["direcct_links"]):::uptodate --> x914596fd70d85896(["direcct_upset"]):::uptodate
    x1d463a0090fc6f6a>"visualize_link_upset"]:::uptodate --> x914596fd70d85896(["direcct_upset"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> xfb376f9af9da4ef7(["direcct_upset_png"]):::uptodate
    xa09e001d5d920c74>"export_figure"]:::uptodate --> xfb376f9af9da4ef7(["direcct_upset_png"]):::uptodate
    x914596fd70d85896(["direcct_upset"]):::uptodate --> xfb376f9af9da4ef7(["direcct_upset_png"]):::uptodate
    x93be46ad7ff03e63>"here_rel"]:::uptodate --> x4d807b01a31fb64c>"download_file"]:::uptodate
    x6a4bf7064c4564a2>"visualize_iv_screening"]:::uptodate --> x68079c9b93797d58(["iv_flowchart"]):::uptodate
    xb9065b64c3f304b8(["iv_screening_counts"]):::uptodate --> x68079c9b93797d58(["iv_flowchart"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> x35a8fef43f025a84(["iv_flowchart_png"]):::uptodate
    x68079c9b93797d58(["iv_flowchart"]):::uptodate --> x35a8fef43f025a84(["iv_flowchart_png"]):::uptodate
    x6a85cf32c44178e2>"export_flowchart"]:::uptodate --> x35a8fef43f025a84(["iv_flowchart_png"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> xfb717f0033643971(["iv_km_plot"]):::uptodate
    xf9aae630ecf4765c>"visualize_iv_km"]:::uptodate --> xfb717f0033643971(["iv_km_plot"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> xdb6153054cb65e71(["iv_km_png"]):::uptodate
    xfb717f0033643971(["iv_km_plot"]):::uptodate --> xdb6153054cb65e71(["iv_km_png"]):::uptodate
    xa09e001d5d920c74>"export_figure"]:::uptodate --> xdb6153054cb65e71(["iv_km_png"]):::uptodate
    xfe0cace7ee7cccba(["iv_raw_file"]):::uptodate --> xb35821a9df4f3e21(["iv_raw"]):::uptodate
    x4d807b01a31fb64c>"download_file"]:::uptodate --> xfe0cace7ee7cccba(["iv_raw_file"]):::uptodate
    xd533db65eaf96d2e(["iv_trials_to_screen"]):::uptodate --> xb9065b64c3f304b8(["iv_screening_counts"]):::uptodate
    x3ad6d461fbddccf0>"tabulate_iv_screeing"]:::uptodate --> xb9065b64c3f304b8(["iv_screening_counts"]):::uptodate
    x4e60da9178afe8bc(["iv_trials_screened"]):::uptodate --> xb9065b64c3f304b8(["iv_screening_counts"]):::uptodate
    x172b5a45bfb6e4b0(["iv_trials_link_screened"]):::uptodate --> xb9065b64c3f304b8(["iv_screening_counts"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> x92c8502ac8dc9cab(["iv_surv_fit"]):::uptodate
    x4e60da9178afe8bc(["iv_trials_screened"]):::uptodate --> x52b62601a9198da1(["iv_trials"]):::uptodate
    x172b5a45bfb6e4b0(["iv_trials_link_screened"]):::uptodate --> xbcf21dcde24627ef(["iv_trials_link"]):::uptodate
    x85f068de74f2a294>"count_filter"]:::uptodate --> x172b5a45bfb6e4b0(["iv_trials_link_screened"]):::uptodate
    x491c399da9e870d8{{"iv_trials_link_screening_criteria"}}:::uptodate --> x172b5a45bfb6e4b0(["iv_trials_link_screened"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> x172b5a45bfb6e4b0(["iv_trials_link_screened"]):::uptodate
    x85f068de74f2a294>"count_filter"]:::uptodate --> x4e60da9178afe8bc(["iv_trials_screened"]):::uptodate
    xd533db65eaf96d2e(["iv_trials_to_screen"]):::uptodate --> x4e60da9178afe8bc(["iv_trials_screened"]):::uptodate
    xeedd514a7deea8a3{{"iv_trials_screening_criteria"}}:::uptodate --> x4e60da9178afe8bc(["iv_trials_screened"]):::uptodate
    xb35821a9df4f3e21(["iv_raw"]):::uptodate --> xd533db65eaf96d2e(["iv_trials_to_screen"]):::uptodate
    xe01e28c9e266a6cd>"prepare_iv"]:::uptodate --> xd533db65eaf96d2e(["iv_trials_to_screen"]):::uptodate
    xbcf21dcde24627ef(["iv_trials_link"]):::uptodate --> xf581c4b1728eb5fb(["iv_upset"]):::uptodate
    x1d463a0090fc6f6a>"visualize_link_upset"]:::uptodate --> xf581c4b1728eb5fb(["iv_upset"]):::uptodate
    xf581c4b1728eb5fb(["iv_upset"]):::uptodate --> xa977ae5b89f82dd0(["iv_upset_png"]):::uptodate
    xc878e6272c4db154{{"dir_fig"}}:::uptodate --> xa977ae5b89f82dd0(["iv_upset_png"]):::uptodate
    xa09e001d5d920c74>"export_figure"]:::uptodate --> xa977ae5b89f82dd0(["iv_upset_png"]):::uptodate
    x8c559cc943aa668b(["tbl_methods"]):::uptodate --> xb31fdeee5c171a76(["output_quarto"]):::uptodate
    x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate --> xb31fdeee5c171a76(["output_quarto"]):::uptodate
    xaebe8a73071a2ee2(["tbl_iv_practices"]):::uptodate --> xb31fdeee5c171a76(["output_quarto"]):::uptodate
    x992c72eeb59b1e87{{"DIRECCT_RESULTS_CUTOFF"}}:::uptodate --> x60c9d090f0e06b14>"prepare_direcct_links_to_screen"]:::uptodate
    x992c72eeb59b1e87{{"DIRECCT_RESULTS_CUTOFF"}}:::uptodate --> xbd02c72c6a9c6df3>"prepare_direcct_trials"]:::uptodate
    x2a66454493c633bf>"duration_days"]:::uptodate --> xbd02c72c6a9c6df3>"prepare_direcct_trials"]:::uptodate
    x2fb70266b986d425{{"DIRECCT_PHASE_3_CUTOFF"}}:::uptodate --> x51063d4b2ee0f582>"prepare_direcct_trials_to_screen"]:::uptodate
    x2a66454493c633bf>"duration_days"]:::uptodate --> xe01e28c9e266a6cd>"prepare_iv"]:::uptodate
    x72053a62eb0ac2d1{{"IV_REGISTRY_QUERY"}}:::uptodate --> xe01e28c9e266a6cd>"prepare_iv"]:::uptodate
    x18743c6006deca5c>"tbl_summary_practice"]:::uptodate --> xbd20d9a4cb096d6b>"tabulate_direcct_practices"]:::uptodate
    xc22d511b63a67837>"tbl_summary_practice_strata"]:::uptodate --> xbd20d9a4cb096d6b>"tabulate_direcct_practices"]:::uptodate
    xf76fd7feb7f6db89{{"direcct_trials_screening_criteria"}}:::uptodate --> xb1b02ba928c93c72>"tabulate_direcct_screening"]:::uptodate
    x494930d117dbeda1>"n_distinct_filter"]:::uptodate --> xb1b02ba928c93c72>"tabulate_direcct_screening"]:::uptodate
    xc22d511b63a67837>"tbl_summary_practice_strata"]:::uptodate --> x6d246d5f0422907d>"tabulate_iv_practices"]:::uptodate
    x18743c6006deca5c>"tbl_summary_practice"]:::uptodate --> x6d246d5f0422907d>"tabulate_iv_practices"]:::uptodate
    xfae2c4e9b597cdb8>"tabulate_characteristics"]:::uptodate --> xf8ac84c96c294758(["tbl_characteristics"]):::uptodate
    xe4a8d172b464eb30(["tbl_iv_characteristics"]):::uptodate --> xf8ac84c96c294758(["tbl_characteristics"]):::uptodate
    xe27b0f8d1364c530(["tbl_direcct_characteristics"]):::uptodate --> xf8ac84c96c294758(["tbl_characteristics"]):::uptodate
    x899ae017cdbe1bbe>"tabulate_direcct_characteristics"]:::uptodate --> xe27b0f8d1364c530(["tbl_direcct_characteristics"]):::uptodate
    x3b9fb2a80463c41c(["direcct_arms"]):::uptodate --> xe27b0f8d1364c530(["tbl_direcct_characteristics"]):::uptodate
    x439e009a275897d9(["direcct_characteristics"]):::uptodate --> xe27b0f8d1364c530(["tbl_direcct_characteristics"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> xe27b0f8d1364c530(["tbl_direcct_characteristics"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate
    x439e009a275897d9(["direcct_characteristics"]):::uptodate --> x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate
    x4087302f44803818(["direcct_links"]):::uptodate --> x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate
    x9f432be406305083(["direcct_registrations"]):::uptodate --> x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate
    xbd20d9a4cb096d6b>"tabulate_direcct_practices"]:::uptodate --> x87ee0f4e77465abb(["tbl_direcct_practices"]):::uptodate
    xb32ba36fa440f228>"tabulate_iv_characteristics"]:::uptodate --> xe4a8d172b464eb30(["tbl_iv_characteristics"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> xe4a8d172b464eb30(["tbl_iv_characteristics"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> xaebe8a73071a2ee2(["tbl_iv_practices"]):::uptodate
    x6d246d5f0422907d>"tabulate_iv_practices"]:::uptodate --> xaebe8a73071a2ee2(["tbl_iv_practices"]):::uptodate
    xbcf21dcde24627ef(["iv_trials_link"]):::uptodate --> xaebe8a73071a2ee2(["tbl_iv_practices"]):::uptodate
    x94c2c3d50c51648a>"tabulate_methods"]:::uptodate --> x8c559cc943aa668b(["tbl_methods"]):::uptodate
    x4087302f44803818(["direcct_links"]):::uptodate --> xca4bfcd339d2ce1a(["tbl_practices"]):::uptodate
    x52b62601a9198da1(["iv_trials"]):::uptodate --> xca4bfcd339d2ce1a(["tbl_practices"]):::uptodate
    x61c2370cf9d1e6a4>"tabulate_practices"]:::uptodate --> xca4bfcd339d2ce1a(["tbl_practices"]):::uptodate
    xbcf21dcde24627ef(["iv_trials_link"]):::uptodate --> xca4bfcd339d2ce1a(["tbl_practices"]):::uptodate
    x9a86c1021d198307(["direcct_trials"]):::uptodate --> xca4bfcd339d2ce1a(["tbl_practices"]):::uptodate
    xe912fe97bcd2a5dc>"report_n"]:::uptodate --> xb980854f0a9e4e3c>"visualize_direcct_screening"]:::uptodate
    xe912fe97bcd2a5dc>"report_n"]:::uptodate --> x6a4bf7064c4564a2>"visualize_iv_screening"]:::uptodate
    x44d1bb37ccb9399b>"change_label_order"]:::uptodate --> x1d463a0090fc6f6a>"visualize_link_upset"]:::uptodate
    x092d2a0b1ffad748>"add_font"]:::uptodate
    x10826ee451736bd4{{"darkgray"}}:::uptodate
    x12f7a1791cf67940>"format_prop"]:::uptodate
    xe2ecca8d4f85883b{{"lightgray"}}:::uptodate
    x0a298ac460700887>"n_unreported_followup"]:::uptodate
    xcfbcc225c1d71769{{"registry_colors"}}:::uptodate
    x4584bd6fa40e0808>"report_extreme"]:::uptodate
    x936771f133bcade5>"report_prop"]:::uptodate
    x3ebd3ad9f14050cf>"report_registry_max"]:::uptodate
  end
  classDef uptodate stroke:#000000,color:#ffffff,fill:#354823;
  classDef none stroke:#000000,color:#000000,fill:#94a4ac;
```

</details>

# Citation

💻 To cite this **software**, please use:

> Salholz-Hillel, M. (2026). *Clinical trial transparency: Timely
> results reporting and threaded evidence to increase value and reduce
> waste in biomedical research* \[Software\].
> [doi:10.5281/zenodo.17546392](https://doi.org/10.5281/zenodo.17546392)

📖 To cite this **PhD dissertation**, please use:

> Salholz-Hillel, M. (2026). *Clinical trial transparency: Timely
> results reporting and threaded evidence to increase value and reduce
> waste in biomedical research* \[Doctoral Thesis, Charité -
> Universitätsmedizin Berlin\].
> [doi:10.17169/refubium-49902](https://doi.org/10.17169/refubium-49902)
