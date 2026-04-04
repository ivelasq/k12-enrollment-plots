# Public School Enrollment Data
# By state and by race

# Libraries ---------------------------------------------------------------

library(tidyverse)
library(readxl)
library(janitor)

# Read data ---------------------------------------------------------------

# State enrollment numbers

num <-
  read_excel(here::here("data", "raw", "2020", "tabn203.20.xls"),
    skip = 2
  ) %>%
  slice(-1, -3:-8, -60:-74) %>%
  select(1:14, 16) %>%
  rename(State = `...1`) %>%
  mutate_at(vars(2:15), list(~ as.numeric(.)))

col_names <- c("State", "White Percent 2010", "Black Percent 2010", "Latino Percent 2010", "Asian Percent 2010", "Pacific Islander Percent 2010", "American Indian/ Alaska Native Percent 2010", "Two or more races Percent 2010", "White Percent 2020", "Black Percent 2020", "Latino Percent 2020", "Asian Percent 2020", "Pacific Islander Percent 2020", "American Indian/ Alaska Native Percent 2020", "Two or more races Percent 2020")

# State percentages by race

pct <-
  read_excel(here::here("data", "raw", "2020", "tabn203.70.xls"),
    skip = 2
  ) %>%
  rename(State = `...1`) %>%
  mutate(State = case_when(
    State == "California\\1\\" ~ "California",
    State == "Oregon\\1\\" ~ "Oregon",
    TRUE ~ State
  )) %>%
  slice(-1, -54:-67) %>%
  select(1, 3:9, 28, 30, 32, 34, 36, 38, 40) %>%
  setNames(col_names) %>%
  mutate_at(vars(2:15), list(~ as.numeric(.) / 100))

# Join data

state_enrollments <-
  left_join(num, pct)

state_enroll_wide <-
  state_enrollments %>%
  mutate(
    `White Enrollment 2020` = round(`Fall 2020` * `White Percent 2020`, 0),
    `Black Enrollment 2020` = round(`Fall 2020` * `Black Percent 2020`, 0),
    `Latino Enrollment 2020` = round(`Fall 2020` * `Latino Percent 2020`, 0),
    `Asian Enrollment 2020` = round(`Fall 2020` * `Asian Percent 2020`, 0),
    `Pacific Islander Enrollment 2020` = round(`Fall 2020` * `Pacific Islander Percent 2020`, 0),
    `American Indian/ Alaska Native Enrollment 2020` = round(`Fall 2020` * `American Indian/ Alaska Native Percent 2020`, 0),
    `Two or more races Enrollment 2020` = round(`Fall 2020` * `Two or more races Percent 2020`, 0),
    `White Enrollment 2010` = round(`Fall 2010` * `White Percent 2010`, 0),
    `Black Enrollment 2010` = round(`Fall 2010` * `Black Percent 2010`, 0),
    `Latino Enrollment 2010` = round(`Fall 2010` * `Latino Percent 2010`, 0),
    `Asian Percent 2010` = round(`Fall 2010` * `Asian Percent 2010`, 0),
    `Pacific Islander Percent 2010` = round(`Fall 2010` * `Pacific Islander Percent 2010`, 0),
    `American Indian/ Alaska Native Enrollment 2010` = round(`Fall 2010` * `American Indian/ Alaska Native Percent 2010`, 0)
  ) %>%
  clean_names()

state_enroll_long <-
  state_enroll_wide %>%
  pivot_longer(
    cols = fall_1990:american_indian_alaska_native_enrollment_2010,
    names_to = "variable",
    values_to = "value"
  ) %>%
  mutate(year = as.Date(paste0(str_sub(variable, -4, -1), "-01-01")))

# Write data --------------------------------------------------------------

write_csv(state_enroll_wide, here::here("data", "processed", "2020", "state_enroll_wide_2020.csv"))

write_csv(state_enroll_long, here::here("data", "processed", "2020", "state_enroll_long_2020.csv"))
