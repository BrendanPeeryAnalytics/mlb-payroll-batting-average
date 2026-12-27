# Optional comparison with the original course file. Never overwrites it.
source("scripts/build.R")
original <- read.csv(Sys.getenv("MLB_ORIGINAL", "data/MLB.csv"))
stopifnot(nrow(original)==250,!anyDuplicated(original[c("Year","Team")]))
matched <- merge(original,d,by.x=c("Team","Year"),by.y=c("name","yearID"))
stopifnot(nrow(matched)==250,all(round(matched$BA.x,3)==matched$BA.y))
inversions <- sapply(split(original,original$Year),function(x) {
  sum(diff(x$Payroll[order(x$Rank)])>0)
})
print(inversions)
print(sum(inversions))
old <- lm(I(Payroll/1e6) ~ BA_100,original)
print(coef(old))
print(confint(old))
