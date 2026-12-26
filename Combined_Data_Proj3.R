library(rvest)
library(dplyr)
library(ggplot2)
library(stringr)
library(tidyr)


names(Averages_1990_1999)

names(Payroll_Combined)

Payroll_Combined <- Payroll_Combined %>%
  mutate(
    Team = case_when(
      Team == "N.Y. Yankees"                  ~ "New York Yankees",
      Team == "N.Y. Mets"                     ~ "New York Mets",
      Team == "Los Angeles"                   ~ "Los Angeles Dodgers",
      Team == "California" & Year <= 1996     ~ "California Angels",
      Team == "California" & Year >= 1997     ~ "Anaheim Angels",  
      Team == "Anaheim"                       ~ "Anaheim Angels",
      Team == "Boston"                        ~ "Boston Red Sox",
      Team == "Baltimore"                     ~ "Baltimore Orioles",
      Team == "Cleveland"                     ~ "Cleveland Indians",
      Team == "Detroit"                       ~ "Detroit Tigers",
      Team == "Chicago Cubs"                  ~ "Chicago Cubs",
      Team == "Chicago White Sox"             ~ "Chicago White Sox",
      Team == "Toronto"                       ~ "Toronto Blue Jays",
      Team == "Texas"                         ~ "Texas Rangers",
      Team == "Atlanta"                       ~ "Atlanta Braves",
      Team == "Houston"                       ~ "Houston Astros",
      Team == "Seattle"                       ~ "Seattle Mariners",
      Team == "Oakland"                       ~ "Oakland Athletics",
      Team == "Minnesota"                     ~ "Minnesota Twins",
      Team == "Kansas City"                   ~ "Kansas City Royals",
      Team == "Milwaukee"                     ~ "Milwaukee Brewers",
      Team == "Cincinnati"                    ~ "Cincinnati Reds",
      Team == "Pittsburgh"                    ~ "Pittsburgh Pirates",
      Team == "Philadelphia"                  ~ "Philadelphia Phillies",
      Team == "Colorado"                      ~ "Colorado Rockies",
      Team == "Florida"                       ~ "Florida Marlins",
      Team == "San Diego"                     ~ "San Diego Padres",
      Team == "San Francisco"                 ~ "San Francisco Giants",
      Team == "St. Louis"                     ~ "St. Louis Cardinals",
      Team == "Montreal"                      ~ "Montreal Expos",
      Team == "Arizona"                       ~ "Arizona Diamondbacks",
      Team == "Tampa Bay"                     ~ "Tampa Bay Devil Rays",
      TRUE                                    ~ Team
    )
  )

# Optional: check that all payroll team names exist in Averages_1990_1999$Tm
setdiff(Payroll_Combined$Team, Averages_1990_1999$Tm)

#----------------------------------------------------------
# 4. Join with Averages_1990_1999
#    (Averages_1990_1999 must already exist)
#----------------------------------------------------------

MLB_Joined <- Payroll_Combined %>%
  left_join(
    Averages_1990_1999,
    by = c("Team" = "Tm", "Year" = "Year")
  )





