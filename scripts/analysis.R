source("scripts/build.R")
pooled <- lm(millions ~ points10,d)
within_year <- lm(millions ~ points10 + factor(yearID),d)
within_team <- lm(millions ~ points10 + factor(yearID) + factor(franchID),d)
# Cluster by franchise to allow correlated errors across years.
# CR1 finite-sample correction and t critical value with G-1 degrees of freedom.
result <- function(model) {
  X <- model.matrix(model)
  G <- length(unique(d$franchID))
  n <- nrow(X)
  k <- ncol(X)
  stopifnot(qr(X)$rank==k,n==nrow(d))
  scores <- rowsum(X*residuals(model),d$franchID)
  bread <- solve(crossprod(X))
  V <- G/(G-1)*(n-1)/(n-k)*bread %*% crossprod(scores) %*% bread
  b <- unname(coef(model)["points10"])
  margin <- qt(.975,G-1)*sqrt(V["points10","points10"])
  c(slope=b,lower=b-margin,upper=b+margin)
}
results <- t(vapply(list(Pooled=pooled,Season=within_year,
                          Franchise_and_season=within_team),result,numeric(3)))
print(round(results,3))
print(length(unique(d$franchID)))
print(summary(pooled)$r.squared)
print(range(d$BA))
print(range(d$millions))

draw <- function() {
  ink <- "#112F46"
  teal <- "#007B73"
  orange <- "#B74718"
  par(mar=rep(0,4),family="sans",xaxs="i",yaxs="i")
  plot.new()
  plot.window(xlim=c(0,160),ylim=c(0,100))
  label <- function(x,y,s,size=1,col=ink,font=1,adj=0)
    text(x,y,s,cex=size,col=col,font=font,adj=c(adj,.5))
  label(5,94,"MLB    /    1990–99 EXCLUDING 1994                                      250 TEAM-SEASONS",.94,teal,2)
  label(5,86,"Higher batting averages went with bigger payrolls",1.75,ink,2)
  label(5,79,"The estimated difference shrinks when we compare teams in the same season.",1.13)
  label(5,69,"Team payroll in millions of dollars",1,ink,2)
  label(92,69,"Payroll difference per .010 higher average",1,ink,2)
  x <- function(ba) 14+(ba-.230)*1000
  y <- function(pay) 15+pay*.54
  ticks <- seq(0,80,20)
  segments(14,y(ticks),84,y(ticks),col="#DDE6EA")
  label(12,y(ticks),paste0("$",ticks),.88,adj=1)
  marks <- seq(.23,.30,.01)
  label(x(marks),11,sub("^0","",sprintf("%.3f",marks)),.86,adj=.5)
  label(49,5.8,"Team batting average",.95,adj=.5)
  points(x(d$BA),y(d$millions),pch=16,col="#007B7380",cex=.78)
  b <- range(d$BA)
  lines(x(b),y(predict(pooled,data.frame(points10=100*(b-.260)))),col=orange,lwd=4)
  axis_x <- function(v) 93+7.25*v
  rows <- c(55,38,21)
  segments(axis_x(0),17,axis_x(0),59,col="#CCD6DD")
  label(92,rows+6,c("All seasons pooled","Season adjusted","Season + franchise adjusted"),.95)
  label(155,rows+6,sprintf("+$%.2fM",results[,1]),.97,ink,2,1)
  colors <- c(orange,teal,teal)
  segments(axis_x(results[,2]),rows,axis_x(results[,3]),rows,col=colors,lwd=4)
  points(axis_x(results[,1]),rows,pch=16,cex=1.35,col=colors)
  label(axis_x(seq(0,8,2)),11,paste0("$",seq(0,8,2),"M"),.86,adj=.5)
  label(92,5.8,"95% intervals clustered by franchise",.9)
}
if (requireNamespace("ragg",quietly=TRUE)) {
  ragg::agg_png("figures/payroll.png",2100,1230,res=160)
} else {
  png("figures/payroll.png",width=2100,height=1230,res=160)
}
draw()
invisible(dev.off())
