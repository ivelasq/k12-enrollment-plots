plot_theme <- function(dat) {
  dat %>%
    ggplot(aes(state, value, fill = variable)) +
    geom_col(aes(fill = variable),
      position = position_stack(),
      color = "white",
      size = 0.3,
      width = 1
    ) +
    coord_flip() +
    theme_minimal() +
    theme(
      text = element_text(
        size = 9,
        family = "noto-sans"
      ),
      plot.subtitle = element_text(
        size = 14,
        family = "noto-serif"
      ),
      legend.position = "bottom",
      plot.title = element_text(
        size = 18,
        face = "bold",
        family = "noto-serif"
      ),
      plot.caption = element_text(family = "noto-sans"),
      legend.title = element_blank(),
      axis.title.x = element_blank(),
      axis.title.y = element_blank()
    ) +
    guides(fill = guide_legend(nrow = 1)) +
    scale_y_continuous(labels = scales::percent) +
    scale_fill_manual(
      labels = c(
        "american_indian_alaska_native_percent_2018" = "Am. Indian/Alaska Native",
        "asian_percent_2018" = "Asian",
        "black_percent_2018" = "Black",
        "latino_percent_2018" = "Latino",
        "pacific_islander_percent_2018" = "Pacific Is.",
        "two_or_more_races_percent_2018" = "Two or More Races",
        "white_percent_2018" = "White"
      ),
      values = c(
        "american_indian_alaska_native_percent_2018" = "#e96c3e",
        "asian_percent_2018" = "#69a89d",
        "black_percent_2018" = "#afdbf6",
        "latino_percent_2018" = "#c3e3d4",
        "pacific_islander_percent_2018" = "#355759",
        "two_or_more_races_percent_2018" = "#631c48",
        "white_percent_2018" = "#14256b"
      )
    )
}
