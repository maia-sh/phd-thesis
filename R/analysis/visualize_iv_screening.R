visualize_iv_screening <- function(iv_screening_counts){

  # Prepare counts ----------------------------------------------------------

  # Results reporting
  n_iv_trials_1 = report_n(iv_screening_counts, "iv1", TRUE)
  n_iv_trials_2 = report_n(iv_screening_counts, "iv2", TRUE)
  n_iv_trials_all = n_iv_trials_1 + n_iv_trials_2
  n_iv_trials_deduped = report_n(iv_screening_counts, "is_not_iv1_dupe", TRUE)
  n_iv_trials_dupes_ex = report_n(iv_screening_counts, "is_not_iv1_dupe", FALSE)
  n_iv_trials_completion_date = report_n(iv_screening_counts, "iv_completion", TRUE)
  n_iv_trials_completion_date_ex = report_n(iv_screening_counts, "iv_completion", FALSE)
  n_iv_trials_status = report_n(iv_screening_counts, "iv_status", TRUE)
  n_iv_trials_status_ex = report_n(iv_screening_counts, "iv_status", FALSE)
  n_iv_trials = report_n(iv_screening_counts, "iv_interventional", TRUE)
  n_iv_trials_interventional_ex = report_n(iv_screening_counts, "iv_interventional", FALSE)

  # Link
  n_iv_trials_pub = report_n(iv_screening_counts, "has_publication", TRUE)
  n_iv_trials_pub_ex = report_n(iv_screening_counts, "has_publication", FALSE)
  n_iv_trials_pmid = report_n(iv_screening_counts, "has_pmid", TRUE)
  n_iv_trials_pmid_ex = report_n(iv_screening_counts, "has_pmid", FALSE)
  n_iv_trials_pubmed = report_n(iv_screening_counts, "has_pubmed", TRUE)
  n_iv_trials_pubmed_ex = report_n(iv_screening_counts, "has_pubmed", FALSE)
  n_iv_trials_link = report_n(iv_screening_counts, "has_ft", TRUE)
  n_iv_trials_ft_ex = report_n(iv_screening_counts, "has_ft", FALSE)
  n_iv_pubs_unique = report_n(iv_screening_counts, "is_unique_pmid", TRUE)
  n_iv_pubs_dupes_ex = report_n(iv_screening_counts, "is_unique_pmid", FALSE)


  # Prepare labels ----------------------------------------------------------

  label_iv_all <- glue('IntoValue trials\n(n = {n_iv_trials_all})\nIV1 = {n_iv_trials_1} & IV2 = {n_iv_trials_2}')
  label_iv_deduped <- glue('Trials with duplicates removed\n(n = {n_iv_trials_deduped})')
  label_iv_screened <- glue('Trials meeting IntoValue criteria\nwith new registry data\n(n = {n_iv_trials})')
  label_iv_fulltext <- glue('Trials with results article\nin PubMed and as PDF\n(n = {n_iv_trials_link})')

  label_iv_dupes_ex <- glue('Duplicate trials\n(n = {n_iv_trials_dupes_ex})')
  label_iv_screened_ex <- glue('Trials not meeting IntoValue criteria\nwith new registry data\n(n = {n_iv_trials_completion_date_ex + n_iv_trials_status_ex + n_iv_trials_interventional_ex})\nNot completed 2009-2017 (n = {n_iv_trials_completion_date_ex})\nNot included status (n = {n_iv_trials_status_ex})\nNot interventional (n = {n_iv_trials_interventional_ex})')
  label_iv_fulltext_ex <- glue('No results article (n = {n_iv_trials_pub_ex})\nArticle not in PubMed (n = {n_iv_trials_pmid_ex})\nNo full-text found (n = {n_iv_trials_ft_ex})')


  # Prepare flowchart -------------------------------------------------------

  DiagrammeR::grViz("digraph trials {

# GRAPH
graph [layout = dot, rankdir = LR, splines = false]
node [shape = rectangle, width = 3, height = 1, fixedsize = true, penwidth = 1, fontname = Arial, fontsize = 12]
edge [penwidth = 1]

# INCLUSION SUBGRAPH
subgraph included {

# NODES INCLUSION
iv_all [label = '@@1']
iv_deduped [label = '@@2']
iv_screened [label = '@@3'] [color = black, fillcolor = dimgray, fontcolor = white, shape = rounded, style='filled,dashed']
iv_fulltext [label = '@@4'] [color = black, fillcolor = lightgray, fontcolor = black, shape = rounded, style='filled,dotted']

# NODES BLANK
node [label = '', width = 0.01, height = 0.01, style = invis]

rank = same

# EDGES INCLUSION
edge [minlen = 1]
iv_all -> iv_deduped -> iv_screened -> iv_fulltext

# EDGES BLANK
edge [dir = none, style = invis]
iv_all -> blank_1
iv_deduped -> blank_2
iv_screened -> blank_3
}

# EXCLUSION SUBGRAPH
subgraph excluded {

node [width = 2.4]

# NODES EXCLUSION
iv_dupes_ex [label = '@@5']
iv_screened_ex [label = '@@6'] [width = 3, height = 1.6]
iv_fulltext_ex [label = '@@7'] [width = 3]
}

# EDGES EXCLUSION
blank_1 -> iv_dupes_ex
blank_2 -> iv_screened_ex
blank_3 -> iv_fulltext_ex
}

# LABELS
[1]: label_iv_all
[2]: label_iv_deduped
[3]: label_iv_screened
[4]: label_iv_fulltext
[5]: label_iv_dupes_ex
[6]: label_iv_screened_ex
[7]: label_iv_fulltext_ex
")

}
