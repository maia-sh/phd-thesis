# Project variables -------------------------------------------------------

dir_fig <- fs::dir_create(here::here("writing", "images"))

# Global variables --------------------------------------------------------

IV_REGISTRY_QUERY <- as.Date("2021-08-15")

DIRECCT_PHASE_3_CUTOFF <- as.Date("2021-07-01")
DIRECCT_RESULTS_CUTOFF <- as.Date("2021-08-15")


# Screening variables -----------------------------------------------------

iv_trials_screening_criteria <- c(
  "is_not_iv1_dupe",
  "iv_completion",
  "iv_status",
  "iv_interventional"
)

iv_trials_link_screening_criteria <- c(
  "has_publication",
  "has_pmid",
  "has_pubmed",
  "has_ft"
)

direcct_trials_screening_criteria <- c(
  "in_ictrp",                         # Must be in ictrp (auto)
  "is_reg_2020",                      # Must have 2020+ registration (auto)
  "is_intervention",                  # Must be intervention/prevention (auto)
  "is_not_withdrawn_auto",            # Must not be withdrawn (auto)
  "is_not_phase_1_manually_excluded", # Must not have been excluded in phase 1 (auto)
  "is_any_rcd_cutoff_3",              # Must be complete by cutoff per any registration (auto)
  "is_clinical_trial_manual",         # Must be clinical trial (manual)
  "is_covid_manual",                  # Must be covid intervention/prevention (manual)
  "is_not_withdrawn_manual",          # Must not be withdrawn (manual)
  "is_cd_cutoff_3"                    # Must be complete by cutoff per most recent registration (auto)
)

direcct_trials_link_screening_criteria <- c(
  "is_direcct_included_result",
  "has_ft",
  "is_earliest_pub",
  "is_iv_registry",
  "is_best_linked"
)


# Upset levels ------------------------------------------------------------

# Specify order of link practice labels
upset_levels <- c("TRN in full-text", "TRN in abstract", "TRN in PubMed metadata", "Publication in registration")
