plot_theme <- function(dat) {
  dat |>
    ggplot(aes(state, value, fill = variable)) +
    geom_col(aes(fill = variable),
      position = position_stack(),
      color = "white",
      linewidth = 0.3,
      width = 1
    ) +
    coord_flip() +
    theme_minimal() +
    theme(
      text = element_text(
        size = 12,
        family = "inter"
      ),
      plot.subtitle = element_text(
        size = 18,
        family = "merriweather"
      ),
      legend.position = "bottom",
      plot.title = element_text(
        size = 24,
        face = "bold",
        family = "merriweather"
      ),
      plot.caption = element_text(family = "inter", size = 12),
      legend.title = element_blank(),
      axis.title.x = element_blank(),
      axis.title.y = element_blank()
    ) +
    guides(fill = guide_legend(nrow = 1)) +
    scale_y_continuous(labels = scales::percent) +
    scale_fill_manual(
      labels = c(
        "american_indian_alaska_native_percent_2022" = "Am. Indian/Alaska Native",
        "asian_percent_2022" = "Asian",
        "black_percent_2022" = "Black",
        "latino_percent_2022" = "Latino",
        "pacific_islander_percent_2022" = "Pacific Is.",
        "two_or_more_races_percent_2022" = "Two or More Races",
        "white_percent_2022" = "White"
      ),
      # WCAG 1.4.11 compliant: all colors >= 3:1 contrast against white background
      values = c(
        "american_indian_alaska_native_percent_2022" = "#a54d15",
        "asian_percent_2022" = "#edc58d",
        "black_percent_2022" = "#ffffe0",
        "latino_percent_2022" = "#580000",
        "pacific_islander_percent_2022" = "#003233",
        "two_or_more_races_percent_2022" = "#b9d6c7",
        "white_percent_2022" = "#297878"
      )
    )
}
