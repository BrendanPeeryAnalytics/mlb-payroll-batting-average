# Did better-hitting MLB teams spend more?

## Run and verify the public analysis

Install R 4.5.3 and [Quarto](https://quarto.org). Download and unpack the repository, open a terminal in its root and run:

```sh
Rscript --vanilla run_all.R
```

The first run needs internet access for missing R packages. Source builds may require compilers and system libraries (see the [Linux setup](.github/workflows/reproduce.yml)). The script checks versions against [renv.lock](renv.lock), restores missing or mismatched packages to a separate user cache, and checks the published estimates. It writes HTML reports, charts and session information into a fresh `run-*` directory. Keep that folder together to view the reports and exclude it from commits.

[GitHub Actions](https://github.com/BrendanPeeryAnalytics/mlb-payroll-batting-average/actions/workflows/reproduce.yml) runs the same command on pushes and pull requests. This check covers the public inputs below. Optional private inputs and live data collection are outside the check.

## Reproduce the full workflow

[Original regression and charts](reports/course-study.qmd) · [Archived team data](data/MLB.csv) · [Collection and merge appendix](scripts/collect.R)

Install tidyverse, rvest, kableExtra, scales, knitr and Lahman. From the repository root run:

    quarto render reports/course-study.qmd --to html
    Rscript scripts/audit.R
    Rscript scripts/analysis.R

The first command uses the archived input. The second checks it against Lahman and the third fits the revised models. The original CSV is supplied for audit only. It contains payroll inconsistencies. The archived report retains the analysis code with presentation fixes and updated interpretation.

The historical collection appendix is optional. Its page layouts, table indexes and original currency conversion need review before reuse. It writes refresh/refreshed-MLB.csv separately. Earlier working scripts are [batting tables](scripts/Averages_data.R), [salary tables](scripts/Payroll_Data.R) and [team-name reconciliation](scripts/Combined_Data_Proj3.R). They share objects in an R session. The saved CSV is the stable path for reproducing the historical model.

## Project overview

**Brendan Peery** · Applied statistics · 250 team-seasons across 30 franchises

A team batting .270 had an estimated **$3.14 million higher payroll** than a team batting .260 in the same season. Pooling all nine seasons gave a larger estimate of $5.36 million. The comparison changes because both salaries and the hitting environment varied across years.

![Scatterplot of payroll and batting average with a pooled regression line. Estimated payroll differences decline from $5.36M to $3.14M to $2.43M as adjustments are added.](figures/payroll.png)

## Three ways to compare teams

Each row estimates the payroll difference associated with ten batting-average points (.010). The orange line is the pooled fit. Intervals allow observations from the same franchise to be correlated across years.

| Comparison | Estimated difference | Approximate 95% interval |
| --- | ---: | ---: |
| All team-seasons pooled | +$5.36M | $3.11M to $7.61M |
| Allow each season its own baseline | +$3.14M | $0.90M to $5.37M |
| Allow each season and franchise its own baseline | +$2.43M | $0.37M to $4.49M |

Batting average alone explained **17.4%** of the variation in payroll in the pooled model. Teams with similar batting averages often spent very different amounts. Payroll also pays for pitching and defense, and contracts can predate the performance measured here. These comparisons cannot tell us what a team would gain by spending more.

## How the data changed

The original course project combined [Baseball Reference batting tables](https://www.baseball-reference.com/leagues/majors/1990.shtml) and [Fueled by Sports payroll tables](https://www.fueledbysports.com/mlb-payroll-1984-1999/). The saved file reproduced a pooled slope of **$4.46M** per .010. An audit found 45 adjacent pairs where the lower-ranked team had the larger payroll. That flags inconsistencies without identifying which amounts are wrong.

For this portfolio edition, every batting average matched hits divided by at-bats rounded to three decimals. I retained the same 250 team-seasons from 1990–1999, excluding 1994 as in the original sample. I rebuilt payroll as the sum of listed player salaries using the Lahman [Teams](https://cdalzell.github.io/Lahman/reference/Teams.html) and [Salaries](https://cdalzell.github.io/Lahman/reference/Salaries.html) tables. This measure uses nominal dollars and may differ from other payroll definitions. The change in estimates cannot be attributed solely to data errors.

## Run the analysis

Run these commands in R from the repository root. The Lahman package supplies the data locally. No separate CSV download is needed.

```r
install.packages("Lahman")  # once, if needed
source("scripts/analysis.R")
results
head(d)
```

- [build.R](scripts/build.R) aggregates salaries, joins team statistics by season and team ID, and checks completeness and uniqueness.
- [analysis.R](scripts/analysis.R) fits three linear models, computes franchise-clustered intervals and redraws the figure.
- [report.qmd](reports/report.qmd) renders an HTML report with Quarto and knitr.
- [audit.R](scripts/audit.R) optionally compares the original course CSV against the rebuild. It defaults to data/MLB.csv or accepts a custom path in MLB_ORIGINAL. The original CSV is included for audit only. See the [data dictionary](data/README.md) for definitions, provenance and limitations.

Tested with Lahman 14.0-0. The original question, data collection and simple regression are from Brendan Peery's coursework. The data audit, alternative salary series, adjusted models, chart and documentation are AI-assisted portfolio additions.
