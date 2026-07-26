library(dplyr)
library(ggplot2)
targets::tar_load(direcct_links)
targets::tar_load(direcct_results)
targets::tar_load(direcct_registrations)
targets::tar_load(direcct_completion_dates)

# Find a trial with all practices: results (article, preprint, registry) (timely?), all links

example_trial <-
  direcct_links |>

  # Find trial with all links
  filter(has_trn_abstract, has_trn_ft, has_trn_secondary_id, has_reg_pub_link) |>

  # Get max result count
  semi_join(direcct_results, y = _, by = "id") |>
  add_count(id) |>
  relocate(n, .after = "id") |>
  slice_max(n)


semi_join(direcct_registrations, example_trial, by = "id")

semi_join(direcct_completion_dates, example_trial, by = "id")

# Dates
# ctgov primary completion: 2020-06-24
# ctgov study completion: 2020-07-28
# isrctn completion: 2020-07-28
# euctr completion: 2020-07-28
# ctgov results: 2021-06-30
# euctr results: 2021-07-14
# preprint: 2023-09-20
# article: 2021-02-25

example_trial_dates <-
  tibble::tribble(
    ~type, ~event, ~date,
    "completion", "primary completion (ctgov)", "2020-06-24",
    "completion", "study completion (ctgov, isrctn, euctr)", "2020-07-28",
    # "completion", "ctgov study completion", "2020-07-28",
    # "completion", "isrctn completion", "2020-07-28",
    # "completion", "euctr completion", "2020-07-28",
    "results", "ctgov results", "2021-06-30",
    "results", "euctr results", "2021-07-14",
    "results", "preprint", "2020-09-20",
    "results", "article", "2021-02-25"
  ) |>
  mutate(date = as.Date(date)) |>
  arrange(desc(date)) |>
  mutate(order = row_number())

example_trial_timeline <-
  example_trial_dates |>
  ggplot(aes(x = date, y = order)) +
  geom_point(size = 4)+
  geom_line() +
  theme_void()

# ggsave("example-trial-timeline.svg", example_trial_timeline, path = here::here("R", "additional-analyses"), width = 10, height = 5, units = "cm")
