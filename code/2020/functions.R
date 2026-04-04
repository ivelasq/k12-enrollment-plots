plot_theme <- function(dat) {
  dat %>%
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
        size = 9,
        family = "inter"
      ),
      plot.subtitle = element_text(
        size = 14,
        family = "merriweather"
      ),
      legend.position = "bottom",
      plot.title = element_text(
        size = 18,
        face = "bold",
        family = "merriweather"
      ),
      plot.caption = element_text(family = "inter"),
      legend.title = element_blank(),
      axis.title.x = element_blank(),
      axis.title.y = element_blank()
    ) +
    guides(fill = guide_legend(nrow = 1)) +
    scale_y_continuous(labels = scales::percent) +
    scale_fill_manual(
      labels = c(
        "american_indian_alaska_native_percent_2020" = "Am. Indian/Alaska Native",
        "asian_percent_2020" = "Asian",
        "black_percent_2020" = "Black",
        "latino_percent_2020" = "Latino",
        "pacific_islander_percent_2020" = "Pacific Is.",
        "two_or_more_races_percent_2020" = "Two or More Races",
        "white_percent_2020" = "White"
      ),
      values = c(
        "american_indian_alaska_native_percent_2020" = "#F6C564",
        "asian_percent_2020" = "#C6473E",
        "black_percent_2020" = "#EE8C3D",
        "latino_percent_2020" = "#89B790",
        "pacific_islander_percent_2020" = "#F0755D",
        "two_or_more_races_percent_2020" = "#742614",
        "white_percent_2020" = "#06485E"
      )
    )
}
