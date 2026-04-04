# Plots

# Libraries ---------------------------------------------------------------

library(tidyverse)
library(geofacet)
library(showtext)
library(cowplot)

source(here::here("code", "2020", "functions.R"))

font_add_google("Merriweather", "merriweather")
font_add_google("Inter", "inter")

showtext_auto()

# Data --------------------------------------------------------------------

dat <-
  read_csv(here::here("data", "processed", "2020", "state_enroll_long_2020.csv"))

# Plots -------------------------------------------------------------------

# Enrollment Demographics Stacked Bar Plot

p1 <-
  dat %>%
  filter(
    str_detect(variable, "percent_2020"),
    state != "United States"
  ) %>%
  arrange(fct_relevel(variable, "white_percent_2020"), value) %>%
  mutate(state = fct_inorder(state)) %>%
  plot_theme() +
  labs(caption = "Source: National Center for Education Statistics")

p2 <-
  dat %>%
  filter(
    str_detect(variable, "percent_2020"),
    state == "United States"
  ) %>%
  arrange(fct_relevel(variable, "white_percent_2020"), value) %>%
  mutate(state = fct_inorder(state)) %>%
  plot_theme() +
  theme(
    legend.position = "none",
    plot.margin = unit(c(0.3, 0.2, 0, 1), "cm"),
    axis.text.x = element_blank()
  ) +
  scale_x_discrete(expand = expansion(add = 1)) +
  labs(
    title = "Percentage distribution of enrollment in public elementary and secondary schools",
    subtitle = "By race/ethnicity and state 2020"
  ) +
  geom_text(
    data = dat %>%
      filter(
        variable %in% c("white_percent_2020"),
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
    data = dat %>%
      filter(
        variable %in% c("black_percent_2020"),
        state == "United States"
      ),
    aes(label = paste0(
      "Black: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 5.75),
    family = "inter",
    color = "black",
    size = 4
  ) +
  geom_text(
    data = dat %>%
      filter(
        variable %in% c("latino_percent_2020"),
        state == "United States"
      ),
    aes(label = paste0(
      "Latino: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 2.4),
    family = "inter",
    color = "black",
    size = 4
  )

plot_grid(p2, p1,
  rel_heights = c(1, 4.5),
  ncol = 1
)

# Public Enrollment Area Plot

# p3 <-
#   dat %>%
#   filter(str_detect(variable, "percent"),
#          state == "United States",
#          variable != "two_or_more_races_percent_2020") %>%
#   mutate(group = str_sub(variable, 1, 4)) %>%
#   ggplot(aes(x = year, y = value, group = group, fill = group)) +
#   geom_area(alpha = 1)

# Save Plots --------------------------------------------------------------

ggsave(here::here("output", "2020", "plot_2020.png"), dpi = "retina", width = 16, height = 9, units = "in")
