visualize_iv_km <- function(trials) {
  tidycmprsk::cuminc(survival::Surv(days_cd_to_result_censored, as.factor(has_results)) ~ 1, trials) |>
    ggsurvfit::ggcuminc() +
    add_censor_mark() +
    add_confidence_interval() +
    add_quantile(linetype = 5) +
    ggplot2::annotate("label", x = 10, y = 0.5, label = "50%", fill = "white") +
    add_quantile(0.2, linetype = 5) +
    add_quantile(x = 365, linetype = 3) +
    ggplot2::annotate("label", x = 10, y = 0.2, label = "20%", fill = "white") +
    ggplot2::annotate("label", x = 365, y = 0, label = "1 year", fill = "white") +

    add_quantile(x = 2*365, linetype = 3) +
    ggplot2::annotate("label", x = 2*365, y = 0, label = "2 years", fill = "white") +

    add_quantile(x = 5*365, linetype = 3) +
    ggplot2::annotate("label", x = 5*365, y = 0, label = "5 years", fill = "white") +

    add_risktable(risktable_stats = c("cum.event", "n.risk", "cum.censor")) +
    scale_ggsurvfit(
      x_scales=list(
        breaks = scales::breaks_width(200),
        expand = c(0.023, 0) # Create space for x axis text
      ),
      y_scales = list(limits = c(0, 1))
    ) +
    xlab("Time in days")
}

visualize_direcct_km <- function(trials) {
  tidycmprsk::cuminc(survival::Surv(days_cd_to_result_censored, as.factor(has_results)) ~ 1, trials) |>
  ggsurvfit::ggcuminc() +
  add_censor_mark() +
  add_confidence_interval() +

  add_quantile(0.2, linetype = 5) +
  ggplot2::annotate("label", x = 10, y = 0.2, label = "20%", fill = "white") +

  add_quantile(x = 90, linetype = 3) +
  ggplot2::annotate("label", x = 90, y = 0, label = "3 months", fill = "white") +

  add_quantile(x = 180, linetype = 3) +
  ggplot2::annotate("label", x = 180, y = 0, label = "6 months", fill = "white") +

  add_quantile(x = 365, linetype = 3) +
  ggplot2::annotate("label", x = 365, y = 0, label = "1 year", fill = "white") +

  add_risktable(risktable_stats = c("cum.event", "n.risk", "cum.censor")) +
  scale_ggsurvfit(
    x_scales=list(breaks = seq(0, 365+180, by = 30)),
    y_scales = list(expand = c(0.025, 0), limits = c(0, 1))
  ) +
  xlab("Time in days")
}
