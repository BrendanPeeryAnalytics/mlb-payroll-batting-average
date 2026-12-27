# MLB payroll and batting-average data dictionary

`MLB.csv` is the unchanged archived coursework dataset of 250 team-seasons (1990–1999, excluding 1994). Payroll values and ranks are retained even where inconsistent.

| Variable | Type and unit | Definition |
|---|---|---|
| Team | character | Historical team name. |
| Payroll | numeric, nominal US dollars | Archived team payroll value collected from Fueled by Sports. |
| Rank | integer, ordinal rank | Archived payroll rank within the season; 45 adjacent ranking inversions were identified. |
| BA | numeric, proportion | Team batting average, hits divided by at-bats, reported to three decimal places. |
| Year | integer, calendar year | MLB season. |
| BA_100 | numeric, percentage points | BA multiplied by 100; one unit is ten batting-average points (.010). |

The original data combined [Baseball Reference batting tables](https://www.baseball-reference.com/leagues/majors/1990.shtml) and [Fueled by Sports payroll tables](https://www.fueledbysports.com/mlb-payroll-1984-1999/). The historical collection and reconciliation scripts are preserved in [scripts/](../scripts/). The archived dataset has one unique team/year row for each of the same 250 team-seasons; the audit checks batting-average matches and preserves the 45 rank/payroll inconsistencies rather than correcting amounts without evidence.

The revised analysis reconstructs total listed player salaries with Lahman 14.0-0: Teams supplies yearID, teamID, franchID, name, H and AB; Salaries supplies salary in nominal dollars. Salaries are summed per year/team; a validated join requires 250 unique nonmissing rows. BA is rounded H/AB, points10 = 100 × (BA − .260), and millions = salary / 1,000,000. No missing revised rows are accepted.

Payroll definitions and contract timing differ; pitching, defense and unmeasured roster factors affect salaries. The observational regressions describe associations, not causal effects. See the [archived study](../reports/course-study.qmd), [revised report](../reports/report.qmd) and [audit](../scripts/audit.R).
