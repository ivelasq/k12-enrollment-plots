library(tidyverse)
library(geofacet)
library(showtext)
library(cowplot)

source(here::here("code", "2018", "plot_theme.R"))

font_add_google("Noto Sans", "noto-sans")
font_add_google("Noto Serif", "noto-serif")

dat <-
  read_csv(here::here("data", "processed", "2018", "state_enroll_long_2018.csv"))

showtext_auto()

p1 <-
  dat %>%
  filter(
    str_detect(variable, "percent_2018"),
    state != "United States"
  ) %>%
  arrange(fct_relevel(variable, "white_percent_2018"), value) %>%
  mutate(state = fct_inorder(state)) %>%
  plot_theme() +
  labs(caption = "Source: National Center for Education Statistics")

p2 <-
  dat %>%
  filter(
    str_detect(variable, "percent_2018"),
    state == "United States"
  ) %>%
  arrange(fct_relevel(variable, "white_percent_2018"), value) %>%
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
    subtitle = "By race/ethnicity and state 2018"
  ) +
  geom_text(
    data = dat %>%
      filter(
        variable %in% c("white_percent_2018"),
        state == "United States"
      ),
    aes(label = paste0(
      "White: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 0.5),
    color = "white",
    size = 4
  ) +
  geom_text(
    data = dat %>%
      filter(
        variable %in% c("black_percent_2018"),
        state == "United States"
      ),
    aes(label = paste0(
      "Black: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 5.75),
    color = "black",
    size = 4
  ) +
  geom_text(
    data = dat %>%
      filter(
        variable %in% c("latino_percent_2018"),
        state == "United States"
      ),
    aes(label = paste0(
      "Latino: ",
      scales::percent(round(value, 2))
    )),
    position = position_stack(vjust = 2.4),
    color = "black",
    size = 4
  )

plot_grid(p2, p1,
  rel_heights = c(1, 4.5),
  ncol = 1
)

ggsave(here::here("output", "2018", "plot_2018.png"), dpi = "retina", width = 16, height = 9, units = "in")
