visualize_direcct_screening <- function(direcct_screening_counts){

  # Prepare counts ----------------------------------------------------------

  # Include
  n_direcct_trials_ictrp <- report_n(direcct_screening_counts, "ictrp", TRUE)
  n_direcct_trials_auto_pass <- report_n(direcct_screening_counts, "is_any_rcd_cutoff_3", TRUE)
  n_direcct_trials <- report_n(direcct_screening_counts, "is_cd_cutoff_3", TRUE)
  n_direcct_trials_link <- report_n(direcct_screening_counts, "is_iv_registry", TRUE)

  # Exclude (auto)
  n_direcct_trials_crossreg_ex <- report_n(direcct_screening_counts, "unique_trial", FALSE)
  n_direcct_trials_reg_pre2020_ex <- report_n(direcct_screening_counts, "is_reg_2020", FALSE)
  n_direcct_trials_nonintervention_ex <- report_n(direcct_screening_counts, "is_intervention", FALSE)
  n_direcct_trials_withdrawn_ex <- report_n(direcct_screening_counts, "is_not_withdrawn_auto", FALSE)
  n_direcct_trials_phase1_ex <- report_n(direcct_screening_counts, "is_not_phase_1_manually_excluded", FALSE)
  n_direcct_trials_incomplete_all_ex <- report_n(direcct_screening_counts, "is_any_rcd_cutoff_3", FALSE)

  # Exclude (manual)
  n_direcct_trials_nontrial_manual_ex <- report_n(direcct_screening_counts, "is_clinical_trial_manual", FALSE)
  n_direcct_trials_noncovid_manual_ex <- report_n(direcct_screening_counts, "is_covid_manual", FALSE)
  n_direcct_trials_withdrawn_manual_ex <- report_n(direcct_screening_counts, "is_not_withdrawn_manual", FALSE)
  n_direcct_trials_incomplete_last_update_ex <- report_n(direcct_screening_counts, "is_cd_cutoff_3", FALSE)

  # Exclude (link)
  n_direcct_trials_full_article_ex <- report_n(direcct_screening_counts, "has_full_article", FALSE)
  n_direcct_trials_pubmed_ex <- report_n(direcct_screening_counts, "has_pubmed", FALSE)
  n_direcct_trials_ft_ex <- report_n(direcct_screening_counts, "has_ft", FALSE)
  n_direcct_trials_iv_registry_ex <- report_n(direcct_screening_counts, "is_iv_registry", FALSE)


  # Prepare labels ----------------------------------------------------------

  label_direcct_all <- glue('COVID-19 studies on ICTRP\nin July 2021\nn = ({n_direcct_trials_ictrp})')
  label_direcct_auto_pass <- glue('Trials passing automated screening\n(n = {n_direcct_trials_auto_pass})')
  label_direcct_screened <- glue('Trials meeting DIRECCT criteria\nafter manual screening\n(n = {n_direcct_trials})')
  label_direcct_fulltext <- glue('Trials (ClinicalTrials.gov, DRKS)\nwith full results article\nin PubMed and as PDF\n(n = {n_direcct_trials_link})')

  label_direcct_auto_ex <- glue(
    'Cross-registrations\t(n = {n_direcct_trials_crossreg_ex})
  Registered prior to 2020\t(n = {n_direcct_trials_reg_pre2020_ex})
  Not interventional\t(n = {n_direcct_trials_nonintervention_ex})
  Withdrawn on ICTRP/registry\t(n = {n_direcct_trials_withdrawn_ex})
  Excluded in phase 1\t(n = {n_direcct_trials_phase1_ex})
  All completion > 30 June 2021\t(n = {n_direcct_trials_incomplete_all_ex})'
  )

  label_direcct_screened_ex <- glue(
    'Not a clinical trial\t(n = {n_direcct_trials_nontrial_manual_ex})
  Not on treatment/prevention\t(n = {n_direcct_trials_noncovid_manual_ex})
  Withdrawn on manual review\t(n = {n_direcct_trials_withdrawn_manual_ex})
  Last updated completion > 30 June 2021\t(n = {n_direcct_trials_incomplete_last_update_ex})'
  )

  label_direcct_fulltext_ex <- glue(
    'No full results article (n = {n_direcct_trials_full_article_ex})
  Article not in PubMed (n = {n_direcct_trials_pubmed_ex})
  No full-text found (n = {n_direcct_trials_ft_ex})
  Non-IntoValue registry (n = {n_direcct_trials_iv_registry_ex})'
  )


  # Prepare flowchart -------------------------------------------------------

  DiagrammeR::grViz("digraph trials {

# GRAPH
graph [layout = dot, rankdir = LR, splines = false]
node [shape = rectangle, width = 3, height = 1, fixedsize = true, penwidth = 1, fontname = Arial, fontsize = 12]
edge [penwidth = 1]

# INCLUSION SUBGRAPH
subgraph included {

# NODES INCLUSION
direcct_all [label = '@@1']
direcct_auto_pass [label = '@@2']
direcct_screened [label = '@@3'] [color = black, fillcolor = dimgray, fontcolor = white, style='filled,dashed']
direcct_fulltext [label = '@@4'] [color = black, fillcolor = lightgray, fontcolor = black, style='filled,dotted']

# NODES BLANK
node [label = '', width = 0.01, height = 0.01, style = invis]

rank = same

# EDGES INCLUSION
edge [minlen = 1]
direcct_all -> direcct_auto_pass -> direcct_screened -> direcct_fulltext

# EDGES BLANK
edge [dir = none, style = invis]
direcct_all -> blank_1
direcct_auto_pass -> blank_2
direcct_screened -> blank_3
}

# EXCLUSION SUBGRAPH
subgraph excluded {

node [width = 3.65]

# NODES EXCLUSION
direcct_auto_ex [label = '@@5'] [height = 1.3]
direcct_screened_ex [label = '@@6']
direcct_fulltext_ex [label = '@@7']
}

# EDGES EXCLUSION
blank_1 -> direcct_auto_ex
blank_2 -> direcct_screened_ex
blank_3 -> direcct_fulltext_ex
}

# LABELS
[1]: label_direcct_all
[2]: label_direcct_auto_pass
[3]: label_direcct_screened
[4]: label_direcct_fulltext
[5]: label_direcct_auto_ex
[6]: label_direcct_screened_ex
[7]: label_direcct_fulltext_ex
")

}
