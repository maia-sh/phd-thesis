library(dplyr)
targets::tar_load(iv_trials)
targets::tar_load(direcct_trials)

n_trials_both_unreported <- iv_trials |> filter(!has_results) |> nrow() + direcct_trials |> filter(!has_results) |> nrow()
n_trials_both <- nrow(iv_trials) + nrow(direcct_trials)
p_trials_both_unreported <- n_trials_both_unreported/n_trials_both

n_trials_iv_unreported <- iv_trials |> filter(!has_results) |> nrow()
p_trials_iv_unreported <- n_trials_iv_unreported/nrow(iv_trials)

n_trials_direcct_unreported <- direcct_trials |> filter(!has_results) |> nrow()
p_trials_direcct_unreported <- n_trials_direcct_unreported/nrow(direcct_trials)
