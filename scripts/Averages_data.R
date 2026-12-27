library(rvest)
library(dplyr)
library(ggplot2)

#Averages_1990

sheet_path <- "https://www.baseball-reference.com/leagues/majors/1990.shtml"

page1 <- read_html(sheet_path)

# Extract the first (and only) table from that sheet
waa_raw <- page1 |>
  html_element("table") |>
  html_table(fill = TRUE)

Averages_1990 <- waa_raw %>% 
  slice(-c(27, 28, 29))



Averages_1990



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


