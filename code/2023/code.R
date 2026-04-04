# Public School Enrollment Data
# By state and by race - 2023 edition (most recent actual data: Fall 2022)

# Libraries ---------------------------------------------------------------

library(tidyverse)
library(readxl)
library(janitor)

# Read data ---------------------------------------------------------------

# State enrollment numbers
# Selects: state, Fall 1990, Fall 2000, Fall 2011-2019 (actual),
#          Fall 2020 (actual), Fall 2021 (actual), Fall 2022 (actual)

num <-
  read_excel(here::here("data", "raw", "2023", "tabn203.20.xlsx"),
    skip = 2
  ) |>
  slice(-1, -3:-8, -60:-73) |>
  select(1:12, 14, 16, 18) |>
  rename(State = 1) |>
  rename_with(~ c(
    "State", "Fall 1990", "Fall 2000",
    "Fall 2011", "Fall 2012", "Fall 2013", "Fall 2014",
    "Fall 2015", "Fall 2016", "Fall 2017", "Fall 2018",
    "Fall 2019", "Fall 2020", "Fall 2021", "Fall 2022"
  )) |>
  mutate(
    State = str_remove_all(State, "\u00a0") |> trimws(),
    across(2:15, as.numeric)
  )

# Column names for pct dataset
# pct file structure (skip=2):
#   cols 3-9  = 2022 percentages (Am. Indian, Asian, Black, Hispanic,
#               Pacific Is., White, Two or more)
#   cols 26,28,30,32,34,36,38 = 2012 percentages (same order)

col_names <- c(
  "State",
  "American Indian/ Alaska Native Percent 2022",
  "Asian Percent 2022",
  "Black Percent 2022",
  "Latino Percent 2022",
  "Pacific Islander Percent 2022",
  "White Percent 2022",
  "Two or more races Percent 2022",
  "American Indian/ Alaska Native Percent 2012",
  "Asian Percent 2012",
  "Black Percent 2012",
  "Latino Percent 2012",
  "Pacific Islander Percent 2012",
  "White Percent 2012",
  "Two or more races Percent 2012"
)

# State percentages by race

pct <-
  read_excel(here::here("data", "raw", "2023", "tabn203.70.xlsx"),
    skip = 2
  ) |>
  rename(State = `State or jurisdiction`) |>
  mutate(State = str_remove_all(State, "\u00a0") |> trimws()) |>
  slice(-1, -54:-66) |>
  select(1, 3:9, 26, 28, 30, 32, 34, 36, 38) |>
  setNames(col_names) |>
  mutate(across(2:15, ~ as.numeric(.) / 100))

# Join data

state_enrollments <-
  left_join(num, pct, by = "State")

state_enroll_wide <-
  state_enrollments |>
  mutate(
    `White Enrollment 2022` = round(`Fall 2022` * `White Percent 2022`, 0),
    `Black Enrollment 2022` = round(`Fall 2022` * `Black Percent 2022`, 0),
    `Latino Enrollment 2022` = round(`Fall 2022` * `Latino Percent 2022`, 0),
    `Asian Enrollment 2022` = round(`Fall 2022` * `Asian Percent 2022`, 0),
    `Pacific Islander Enrollment 2022` = round(`Fall 2022` * `Pacific Islander Percent 2022`, 0),
    `American Indian/ Alaska Native Enrollment 2022` = round(`Fall 2022` * `American Indian/ Alaska Native Percent 2022`, 0),
    `Two or more races Enrollment 2022` = round(`Fall 2022` * `Two or more races Percent 2022`, 0)
  ) |>
  clean_names()

state_enroll_long <-
  state_enroll_wide |>
  pivot_longer(
    cols = fall_1990:two_or_more_races_enrollment_2022,
    names_to = "variable",
    values_to = "value"
  ) |>
  mutate(year = as.Date(paste0(str_sub(variable, -4, -1), "-01-01")))

# Write data --------------------------------------------------------------

write_csv(state_enroll_wide, here::here("data", "processed", "2023", "state_enroll_wide_2023.csv"))
write_csv(state_enroll_long, here::here("data", "processed", "2023", "state_enroll_long_2023.csv"))
