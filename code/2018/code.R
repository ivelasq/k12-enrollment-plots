# Public School Enrollment Data
# By state and by race

# Libraries ---------------------------------------------------------------

library(tidyverse)
library(readxl)
library(janitor)

# Read data ---------------------------------------------------------------

# State enrollment numbers

num <-
  read_excel(here::here("data", "raw", "2018", "tabn203.20.xls"),
    skip = 2
  ) %>%
  slice(-1, -3:-8, -60:-74) %>%
  select(1:14) %>%
  rename(State = `...1`) %>%
  mutate_at(vars(2:14), list(~ as.numeric(.)))

col_names <- c("State", "White Percent 2000", "Black Percent 2000", "Latino Percent 2000", "Asian/ Pacific Islander Percent 2000", "American Indian/ Alaska Native Percent 2000", "White Percent 2018", "Black Percent 2018", "Latino Percent 2018", "Asian Percent 2018", "Pacific Islander Percent 2018", "American Indian/ Alaska Native Percent 2018", "Two or more races Percent 2018")

# State percentages by race

pct <-
  read_excel(here::here("data", "raw", "2018", "tabn203.70.xls"),
    skip = 2
  ) %>%
  rename(State = `...1`) %>%
  mutate(State = case_when(
    State == "California\\1\\" ~ "California",
    State == "Oregon\\1\\" ~ "Oregon",
    TRUE ~ State
  )) %>%
  slice(-1, -54:-67) %>%
  select(1, 3:7, 9:15) %>%
  setNames(col_names) %>%
  mutate_at(vars(2:13), list(~ as.numeric(.) / 100))

# Join data

state_enrollments <-
  left_join(num, pct)

state_enroll_wide <-
  state_enrollments %>%
  mutate(
    `White Enrollment 2018` = round(`Fall 2018` * `White Percent 2018`, 0),
    `Black Enrollment 2018` = round(`Fall 2018` * `Black Percent 2018`, 0),
    `Latino Enrollment 2018` = round(`Fall 2018` * `Latino Percent 2018`, 0),
    `Asian Enrollment 2018` = round(`Fall 2018` * `Asian Percent 2018`, 0),
    `Pacific Islander Enrollment 2018` = round(`Fall 2018` * `Pacific Islander Percent 2018`, 0),
    `American Indian/ Alaska Native Enrollment 2018` = round(`Fall 2018` * `American Indian/ Alaska Native Percent 2018`, 0),
    `Two or more races Enrollment 2018` = round(`Fall 2018` * `Two or more races Percent 2018`, 0),
    `White Enrollment 2000` = round(`Fall 2000` * `White Percent 2000`, 0),
    `Black Enrollment 2000` = round(`Fall 2000` * `Black Percent 2000`, 0),
    `Latino Enrollment 2000` = round(`Fall 2000` * `Latino Percent 2000`, 0),
    `Asian/ Pacific Islander Enrollment 2000` = round(`Fall 2000` * `Asian/ Pacific Islander Percent 2000`, 0),
    `American Indian/ Alaska Native Enrollment 2000` = round(`Fall 2000` * `American Indian/ Alaska Native Percent 2000`, 0)
  ) %>%
  clean_names()

state_enroll_long <-
  state_enroll_wide %>%
  pivot_longer(
    cols = fall_1990:american_indian_alaska_native_enrollment_2000,
    names_to = "variable",
    values_to = "value"
  ) %>%
  mutate(year = as.Date(paste0(str_sub(variable, -4, -1), "-01-01")))

# Write data --------------------------------------------------------------

write_csv(state_enroll_wide, here::here("data", "processed", "2018", "state_enroll_wide_2018.csv"))

write_csv(state_enroll_long, here::here("data", "processed", "2018", "state_enroll_long_2018.csv"))
