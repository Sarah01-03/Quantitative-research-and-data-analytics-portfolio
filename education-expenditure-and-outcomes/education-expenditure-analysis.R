#Load Packages
library(readxl)
library(dplyr)
library(tidyr)
library(ggplot2)
library(viridis)

# Import Data File
edu_data <- read_xlsx("Final_exam_data.xlsx")

### Data Processing and Manipulation 

# Rename the variables or column heading
colnames(edu_data) <- c(
  "country_name",
  "country_code",
  "year",
  "adv_labor",
  "gov_tertiary_usd",
  "gov_tertiary_gdp",
  "gov_secondary_usd",
  "gov_secondary_gdp",
  "tert_enrol_both",
  "tert_enrol_female",
  "tert_enrol_male",
  "lowsec_comp_both",
  "lowsec_comp_female",
  "prim_comp_both",
  "prim_comp_female",
  "upsec_comp_both",
  "upsec_comp_female"
)

#Inspect the data type and structure 
str(edu_data)

# Classifying data into income groups
edu_data1 <- edu_data %>%
  mutate(
    income_group = case_when(
      country_name %in% c("United Kingdom", "United States", "Italy", "Germany",
                          "France", "Canada", "Japan") ~ "High income countries",
      country_name %in% c("Malawi", "South Sudan", "Niger", "Mozambique", "Afghanistan",
                          "Burundi", "Congo, Dem. Rep.") ~ "Low income countries",
      TRUE ~ NA_character_
    )
  )%>%
  drop_na((income_group))


### Data Analysis 

#RQ1: Education outcome/level in high and low income countries

# Summary Statistics
summary_stats <- edu_data1 %>%
  group_by(income_group, year)%>%
  summarise(
    mean_tert_enrol = mean(tert_enrol_both, na.rm = TRUE),
    mean_upsec_comp = mean(upsec_comp_both, na.rm = TRUE),
    mean_gov_tertiary_gdp = mean(gov_tertiary_gdp, na.rm = TRUE),
    mean_gov_secondary_gdp = mean(gov_secondary_gdp, na.rm = TRUE))


# Plot Line chart to depict trend overtime. 
ggplot(summary_stats, aes(x = factor(year), y = mean_tert_enrol, color = income_group,
                          group = income_group))+
  geom_line(size = 1.2) +
  geom_point(size = 2)+
  labs(x = "Year", y = "Tertiary_Gross_Enrollment_Ratio (%)", color = "Income Group") 

#RQ2: Government Expenditure on Tertiary and Upper Secondary Education in high and low income countries
ggplot(summary_stats, aes(x = factor(year), y = mean_gov_tertiary_gdp, color = income_group,
                          group = income_group))+
  geom_line(size = 1.2) +
  geom_point(size = 2)+
  labs(x = "Year", y = "Tertiary_Expenditure (% of GDP)", color = "Income Group") 

ggplot(summary_stats, aes(x = factor(year), y = mean_gov_secondary_gdp, color = income_group,
                          group = income_group))+
  geom_line(size = 1.2) +
  geom_point(size = 2)+
  labs(x = "Year", y = "Upper_Sec_Expenditure (% of GDP)", color = "Income Group")

#RQ3: Relationship between government expenditure and education outcome
ggplot(edu_data1, aes(x= gov_tertiary_gdp, y=tert_enrol_both, color = income_group))+
  geom_point(alpha = 0.6) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_log10()+
  scale_y_log10()+
  labs(x= "Gov_Expenditure_in_Tertiary_Education %GDP",
       y = "Tertiary_Enrolment (%)", color = "income_group")+
  theme_minimal()

#RQ4: Gender gaps in tertiary enrollment rates

gender_bar <- edu_data1 %>%
  group_by(income_group) %>%
  summarise(
    male   = mean(tert_enrol_male, na.rm = TRUE),
    female = mean(tert_enrol_female, na.rm = TRUE)
  ) %>%
  pivot_longer(
    cols = c(male, female),
    names_to = "gender",
    values_to = "mean_enrolment"
  )

# Plot Bar Plot to depict gender gaps
ggplot(gender_bar, aes(x = income_group, y = mean_enrolment, fill = gender)) +
  geom_col(position = "dodge") +
  labs(
    x = "",
    y = "Average Enrolment (%)",
    fill = "Gender"
  ) +
  theme_minimal()

# RQ5:Upper Secondary completion and labor force outcome

# Compute yearly means of upper secondary completion and advanced labor

labour_stat <- edu_data1 %>%
  group_by(income_group, year) %>%
  summarise(
    upper_sec_completion = mean(upsec_comp_both, na.rm = TRUE),
    advanced_labor  = mean(adv_labor, na.rm = TRUE)
  ) %>%
  pivot_longer(
    cols = c(upper_sec_completion, advanced_labor),
    names_to = "indicator",
    values_to = "value"
  )

# Plot grouped bar chart
ggplot(labour_stat, aes(x = income_group, y = value, fill = indicator)) +
  geom_col(position = "dodge") +
  labs(
    x = "",
    y = "Percentage (%)",
    fill = "Indicator"
  ) +
  theme_minimal()

