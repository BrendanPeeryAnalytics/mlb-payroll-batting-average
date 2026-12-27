# Historical collection appendix. Table indexes and original currency parsing
# are retained for audit. Verify any new extraction before using it.
library(tidyverse)
library(rvest)

#Batting Averages 1990-1999 per team 

#Averages_1990

sheet_path <- "https://www.baseball-reference.com/leagues/majors/1990.shtml"

page1 <- read_html(sheet_path)

# Extract the first (and only) table from that sheet
waa_raw <- page1 |>
  html_element("table") |>
  html_table(fill = TRUE)

Averages_1990 <- waa_raw %>% 
  slice(-c(27, 28, 29))



#--------------------------------------------------------------------------

#Averages_1991


sheet_path2 <- "https://www.baseball-reference.com/leagues/majors/1991.shtml"

page2 <- read_html(sheet_path2)

waa_raw2 <- page2 |>
  html_element("table")|>
  html_table(fill = TRUE)

Averages_1991 <- waa_raw2 %>% 
  slice(-c(27, 28, 29))



#----------------------------------------------------------------------------

#Averages_1992


Sheet_path3 <- "https://www.baseball-reference.com/leagues/majors/1992.shtml"

page3 <- read_html(Sheet_path3)

waa_raw3 <- page3 |>
  html_element("table")|>
  html_table(fill = TRUE)

Averages_1992 <- waa_raw3 %>% 
  slice(-c(27, 28, 29))



#--------------------------------------------------------------------------

#Averages_1993 

Sheet_path4 <- "https://www.baseball-reference.com/leagues/majors/1993.shtml"

page4 <- read_html(Sheet_path4)


waa_raw4 <- page4 |> 
  html_element("table")|>
  html_table(fill = TRUE)


Averages_1993 <- waa_raw4 %>% 
  slice(-c(29, 30, 31))




#--------------------------------------------------------------------------

#Averages_1995

Sheet_path5 <- "https://www.baseball-reference.com/leagues/majors/1995.shtml"

page5 <- read_html(Sheet_path5)

waa_raw5 <- page5 |>
  html_element("table") |>
  html_table(fill = TRUE)


Averages_1995 <- waa_raw5 %>% 
  slice(-c(29, 30, 31))




#--------------------------------------------------------------------------

#Averages_1996

Sheet_path6 <- "https://www.baseball-reference.com/leagues/majors/1996.shtml"

page6 <- read_html(Sheet_path6)


waa_raw6 <- page6 |>
  html_element("table") |>
  html_table(fill = TRUE)


Averages_1996 <- waa_raw6 %>% 
  slice(-c(29, 30, 31))




#--------------------------------------------------------------------------


#Averages_1997 

Sheet_path7 <- "https://www.baseball-reference.com/leagues/majors/1997.shtml"

page7 <- read_html(Sheet_path7)

waa_raw7 <- page7 |>
  html_element("table") |>
  html_table(fill = TRUE)


Averages_1997 <- waa_raw7 %>% 
  slice(-c(29, 30, 31))




#--------------------------------------------------------------------------

#Averages_1998 

Sheet_path8 <- "https://www.baseball-reference.com/leagues/majors/1998.shtml"

page8 <- read_html(Sheet_path8)

waa_raw8 <- page8 |>
  html_element("table") |>
  html_table(fill = TRUE)

Averages_1998 <- waa_raw8 %>% 
  slice(-c(31, 32, 33))


#--------------------------------------------------------------------------

#Averages_1999 

Sheet_path9 <- "https://www.baseball-reference.com/leagues/majors/1999.shtml"

page9 <- read_html(Sheet_path9)

waa_raw9 <- page9 |>
  html_element("table") |>
  html_table(fill = TRUE)


Averages_1999 <- waa_raw9 %>% 
  slice(-c(31, 32, 33))



#--------------------------------------------------------------------------

#Putting them all together


Averages_1990 <- Averages_1990 %>% mutate(Year = 1990)
Averages_1991 <- Averages_1991 %>% mutate(Year = 1991)
Averages_1992 <- Averages_1992 %>% mutate(Year = 1992)
Averages_1993 <- Averages_1993 %>% mutate(Year = 1993)
Averages_1995 <- Averages_1995 %>% mutate(Year = 1995)
Averages_1996 <- Averages_1996 %>% mutate(Year = 1996)
Averages_1997 <- Averages_1997 %>% mutate(Year = 1997)
Averages_1998 <- Averages_1998 %>% mutate(Year = 1998)
Averages_1999 <- Averages_1999 %>% mutate(Year = 1999)

Averages_1990_1999 <- bind_rows(
  Averages_1990 %>% mutate(Year = 1990), 
  Averages_1991 %>% mutate(Year = 1991), 
  Averages_1992 %>% mutate(Year = 1992), 
  Averages_1993 %>% mutate(Year = 1993), 
  Averages_1995 %>% mutate(Year = 1995), 
  Averages_1996 %>% mutate(Year = 1996), 
  Averages_1997 %>% mutate(Year = 1997), 
  Averages_1998 %>% mutate(Year = 1998), 
  Averages_1999 %>% mutate(Year = 1999), 
) %>% 
  relocate(Year, .before = 1)

#Payroll Data 1990-1999 

#Payroll 1999

url1 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/"

slide <- read_html(url1)

slide_raw <- slide |>
  html_element("table") |>
  html_table(fill = TRUE)

Payroll_1999 <- slide_raw




#----------------------------------------------------------------------------

#Payroll 1998 

url2 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/"

slide2 <- read_html(url1)

all_table2 <- slide2 |>
  html_elements("table") 

slide_raw2 <- all_table2[[2]]|>
  html_table(fill = TRUE )

Payroll_1998 <- slide_raw2



#----------------------------------------------------------------------------

#Payroll 1997 

url3 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide3 <- read_html(url3)

all_table3 <- slide3 |>
  html_elements("table")

slide_raw3 <- all_table3[[3]]|>
  html_table(fill = TRUE)

Payroll_1997 <- slide_raw3



#----------------------------------------------------------------------------

#Payroll 1996

url4 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide4 <- read_html(url4)

all_table4 <- slide4 |>
  html_elements("table")

slide_raw4 <- all_table4[[4]]|>
  html_table(fill = TRUE)

Payroll_1996 <- slide_raw4


                    
#----------------------------------------------------------------------------

#Payroll 1995 

url5 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide5 <- read_html(url5)

all_table5 <- slide5 |>
  html_elements("table")

slide_raw5 <- all_table5[[5]]|>
  html_table(fill = TRUE)

Payroll_1995 <- slide_raw5




#----------------------------------------------------------------------------
    
#Payroll 1993 

url7 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide7 <- read_html(url7)

all_table7 <- slide7 |>
  html_elements("table")

slide_raw7 <- all_table7[[7]]|>
  html_table(fill = TRUE)

Payroll_1993 <- slide_raw7



#----------------------------------------------------------------------------

#Payroll 1992 

url8 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide8 <- read_html(url8)

all_table8 <- slide8 |>
  html_elements("table")

slide_raw8 <- all_table7[[8]]|>
  html_table(fill = TRUE)

Payroll_1992 <- slide_raw8



#----------------------------------------------------------------------------

#Payroll 1991

url9 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide9 <- read_html(url9)

all_table9 <- slide9 |>
  html_elements("table")

slide_raw9 <- all_table9[[9]]|>
  html_table(fill = TRUE)

Payroll_1991 <- slide_raw9



#----------------------------------------------------------------------------

#Payroll 1990 

url10 <- "https://www.fueledbysports.com/mlb-payroll-1984-1999/#1999payroll"

slide10 <- read_html(url10)

all_table10 <- slide10 |>
  html_elements("table")

slide_raw10 <- all_table10[[10]]|>
  html_table(fill = TRUE)

Payroll_1990 <- slide_raw10


#----------------------------------------------------------------------------

#All Payrolls together



Payroll_Combined <- bind_rows(
  Payroll_1999  %>% mutate(Year = 1999),
  Payroll_1998  %>% mutate(Year = 1998),
  Payroll_1997  %>% mutate(Year = 1997),
  Payroll_1996  %>% mutate(Year = 1996),
  Payroll_1995  %>% mutate(Year = 1995),
  Payroll_1993  %>% mutate(Year = 1993),
  Payroll_1992  %>% mutate(Year = 1992),
  Payroll_1991  %>% mutate(Year = 1991),
  Payroll_1990  %>% mutate(Year = 1990)
)

Payroll_Clean <- Payroll_Combined %>%
  # Separate rank (1., 2., etc.) from team name
  mutate(
    Rank = str_extract(Team, "^[0-9]+"),              # Extract numbers at start
    Team = str_replace(Team, "^[0-9]+\\.\\s*", ""),   # Remove number + period + spaces
    Team = str_replace_all(Team, "\\*|\\#", ""),      # Remove * and # symbols
    Team = str_trim(Team)                             # Remove leftover spaces
  ) 

Payroll_Clean <- Payroll_Clean %>%
  mutate(
    Payroll = as.numeric(gsub("[\\$,]", "", Payroll)),  
    Payroll = Payroll / 10                               
  )

Payroll_Combined <- Payroll_Clean

#----------------------------------------------------------------------------

#Putting The Two Data Sets together 

names(Averages_1990_1999)

names(Payroll_Combined)

Payroll_Combined <- Payroll_Combined %>%
  mutate(
    Team = case_when(
      Team == "N.Y. Yankees"                  ~ "New York Yankees",
      Team == "N.Y. Mets"                     ~ "New York Mets",
      Team == "Los Angeles"                   ~ "Los Angeles Dodgers",
      Team == "California" & Year <= 1996     ~ "California Angels",
      Team == "California" & Year >= 1997     ~ "Anaheim Angels",  #This team changed names in 1997, so any year after 1997, the California Angels will be called the Anhahim Angels 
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

MLB_Joined <- Payroll_Combined %>% 
  left_join(
    Averages_1990_1999,
    by = c("Team" = "Tm", "Year" = "Year")
  ) %>%
  select(Team, Payroll, Rank, BA, Year) %>%
  filter(Year %in% 1990:1999) %>%
  mutate(Payroll = as.numeric(gsub("[//$.,]", "", Payroll))) %>% 
  mutate(BA = parse_number(BA)) %>% 
  mutate(BA_100 = BA * 100)


dir.create("refresh", showWarnings=FALSE)
write_csv(MLB_Joined, file = "refresh/refreshed-MLB.csv")



