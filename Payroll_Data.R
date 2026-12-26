library(rvest)
library(dplyr)
library(stringr)
library(tidyr)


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

Payroll_Combined <- Payroll_Clean






