install.packages("tidyverse")
library(tidyverse)
library(readr)

#In this Guided Project, we use a dataset, from Kaggle, that we have prepared and made available here for download. This dataset was collected between the 20th of January and the 1st of June 2020. The purpose of this Guided Project is to build our skills and understanding of the data analysis workflow by evaluating the COVID-19 situation through this dataset. At the end of this project, feel free to download the updated version of the dataset and take the same steps to analyze it.

#Our analysis tries to provide an answer to this question: Which countries have reported the highest number of positive cases in relation to the number of tests conducted?
  
#Start by importing the dataset and determining its dimensions
WVS <- readRDS("C:\\Users\\Sanjana\\Downloads\\covid19.xls.xlsm")
dim(covid19_xls)
vector_cols <- colnames(covid19_xls)
head(covid19_xls)
glimpse(covid19_xls)

#Extract only country level data
covid_df_all_states <- covid19_xls %>%
  filter(Province_State == "All States") %>% 
  select(-Province_State)
covid_df_all_states

#Extract columns related to daily measures of cases, deaths, tested, and positive
covid_df_all_states_daily <- covid19_xls %>%
  select(Country_Region, active, hospitalizedCurr, daily_tested, daily_positive)
covid_df_all_states_daily

#summarize the dataframe by computing the overall number of tested, positive, active and hospitalized cases. Then, arrange this aggregated data by the overall number of tested cases. Finally, extract the first ten rows as the top ten countries with the highest number of tests.
covid_df_all_states_daily_sum <- covid19_xls %>%
  group_by(Country_Region)%>%
summarise(
  tested = sum(daily_tested),
  positive = sum(daily_positive),
  active = sum(active),
  hospitalizedc= sum(hospitalizedCurr)
)%>%
arrange(desc(tested))
covid_df_all_states_daily_sum
covid_top_10 <- head(covid_df_all_states_daily_sum, 10)
covid_top_10

#Identify highest positive cases against the number of tests
countries <- covid_top_10$Country_Region
countries

tested_cases <- covid_top_10$tested
positive_cases <- covid_top_10$positive
active_cases <- covid_top_10$active
hospitalized_cases <- covid_top_10$hospitalizedc

names(positive_cases) <- countries
names(tested_cases) <- countries
names(active_cases) <- countries
names(hospitalized_cases) <- countries

positive_tested_top_3 <- positive_cases / tested_cases
positive_tested_top_3
positive_tested_top_3 <- c("United Kingdom" = 0.11, "United States" = 0.10, "Turkey" = 0.08)

#Create a vector nad matrix usin the numbers given in the project and display the matrix
united_kingdom <- c(0.11, 1473672, 166909, 0, 0)
united_states <- c(0.10, 17282363, 1877179, 0, 0)
turkey <- c(0.08, 2031192, 163941, 2980960, 0)

covid_mat <- rbind (united_kingdom, united_states, turkey)
covid_mat
colnames(covid_mat) <- c("Ratio", "tested", "positive", "active", "hospitalized")
covid_mat

#Create a list to put all the above data together
#On the previous steps we answered the following questions:
  
  #Which Top Ten Countries with Most Covid-19 Cases?
  #Which countries have had the highest number of positive cases against the number of tests?
question <- "Which countries have had the highest number of positive cases against the number of tests?"
answer <- c("Positive tested cases" = positive_tested_top_3)
datasets <- list(
  original = covid19_xls,
  allstates = covid_df_all_states,
  daily = covid_df_all_states_daily,
  top_10 = covid_top_10
)

matrices <- list(covid_mat)
vectors <- list(vector_cols, countries)

data_structure_list <- list("dataframe" = datasets, "matrix" = matrices, "vector" = vectors)

covid_analysis_list <- list(question, answer, data_structure_list)

covid_analysis_list[[2]]