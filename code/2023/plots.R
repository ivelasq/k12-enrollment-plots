# Plots - 2023 edition (most recent actual data: Fall 2022)

# Libraries ---------------------------------------------------------------

library(tidyverse)
library(showtext)
library(cowplot)

source(here::here("code", "2023", "functions.R"))

font_add_google("Merriweather", "merriweather")
font_add_google("Inter", "inter")

showtext_auto()

# Data --------------------------------------------------------------------

dat <-
  read_csv(here::here("data", "processed", "2023", "state_enroll_long_2023.csv"))

# Plots -------------------------------------------------------------------

# Enrollment Demographics Stacked Bar Plot

p1 <-
  dat |>
  filter(
    str_detect(variable, "percent_2022"),
    state != "United States"
  ) |>
  arrange(fct_relevel(variable, "white_percent_2022"), value) |>
  mutate(state = fct_inorder(state)) |>
  plot_theme() +
  labs(caption = "Source: National Center for Education Statistics")

p2 <-
  dat |>
  filter(
    str_detect(variable, "percent_2022"),
    state == "United States"
  ) |>
  arrange(fct_relevel(variable, "white_percent_2022"), value) |>
  mutate(state = fct_inorder(state)) |>
  plot_theme() +
  theme(
    legend.position = "none",
    plot.margin = unit(c(0.3, 0.2, 0, 1), "cm"),
    axis.text.x = element_blank()
  ) +
  scale_x_discrete(expand = expansion(add = 1)) +
  labs(
    title = "Percentage distribution of enrollment in public elementary and secondary schools",
    subtitle = "By race/ethnicity and state 2022"
  ) +
  geom_text(
    data = dat |>
      filter(
        variable %in% c("white_percent_2022"),
        state == "United States"
      ),
    aes(label = paste0(
      "White: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 0.5),
    family = "inter",
    color = "white",
    size = 4
  ) +
  geom_text(
    data = dat |>
      filter(
        variable %in% c("black_percent_2022"),
        state == "United States"
      ),
    aes(label = paste0(
      "Black: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 5.5),
    family = "inter",
    color = "black",
    size = 4
  ) +
  geom_text(
    data = dat |>
      filter(
        variable %in% c("latino_percent_2022"),
        state == "United States"
      ),
    aes(label = paste0(
      "Latino: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 2.7),
    family = "inter",
    color = "white",
    size = 4
  )

plot_grid(p2, p1,
  rel_heights = c(1, 4.5),
  ncol = 1
)

# Save Plots --------------------------------------------------------------

ggsave(here::here("output", "2023", "plot_2023.png"), dpi = "retina", width = 16, height = 9, units = "in")
