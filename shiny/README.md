# Marathon performance explorer

[App source](app.R) · [Runner data](marathon_runs.csv) · [All R projects](../)

How much does training volume tell us about finish time? Across 200 runners the fitted slope is **−0.73 minutes per additional weekly mile**. Mileage alone explains about 29% of the variation. Training decisions, experience and race conditions could all influence the relationship.

![Static preview of mileage and finish time with a linear fit](training.svg)

## Try the app

From the repository root in R:

```r
install.packages(c("shiny", "tidyverse", "DT"))
shiny::runApp("shiny")
```

1. Start with weekly miles and finish time. Color the points by corral.
2. Adjust the age and mileage sliders. Check **Summary** to see how many runners remain.
3. Switch to the histogram or boxplot. Open **Data** to inspect individual observations.

To reproduce the unfiltered trend in the preview, run `summary(lm(FinishTimeMin ~ WeeklyMiles, data = read.csv("shiny/marathon_runs.csv")))`.
