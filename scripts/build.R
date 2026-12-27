# Rebuild the nine-season sample from the Lahman R package.
if (!requireNamespace("Lahman",quietly=TRUE)) stop("Run install.packages('Lahman') first.")
years <- setdiff(1990:1999,1994)
bat <- subset(Lahman::Teams,yearID %in% years,
              select=c(yearID,teamID,franchID,name,H,AB))
sal <- subset(Lahman::Salaries,yearID %in% years)
stopifnot(!anyNA(sal$salary),all(bat$AB>0))
pay <- aggregate(salary ~ yearID + teamID,sal,sum)
d <- merge(bat,pay,by=c("yearID","teamID"),all=TRUE)
stopifnot(nrow(d)==250,!anyNA(d),!anyDuplicated(d[c("yearID","teamID")]))
d$BA <- round(d$H/d$AB,3)
d$points10 <- 100*(d$BA-.260)
d$millions <- d$salary/1e6
