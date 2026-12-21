# Customer analytics and visualization in R

[Portfolio](https://github.com/VladyslavBiblyi/Portfolio) · [Python statistics](https://github.com/VladyslavBiblyi/python-course-projects)

## [Marathon performance explorer](shiny/)

Explore 200 runners in a Shiny app. In the full sample, runners who trained 10 more miles per week finished about **7.3 minutes faster** on average according to a simple linear fit. Try narrowing the age range to see how the pattern changes.

![Marathon finish time by weekly training distance](shiny/training.svg)

## Customer behavior and business modeling

| Project | Question | Main tools |
| --- | --- | --- |
| [Subscription customers](data-cleaning/) | How do duplicate IDs and inconsistent plans affect the analysis? | tidyverse, janitor, k-means |
| [Marketing and productivity](regressions/) | Does adding a predictor improve the model? | readxl, linear models, ANOVA |
| [Graduate admissions](logistic-regression-admissions-model/) | How does a decision threshold affect prediction errors? | Logistic regression, ROCR, pROC |

## Run locally

Download or clone the repository. In R, start from the repository root and install the packages for the project you want. Each subfolder has its own instructions. For the dashboard:

```r
install.packages(c("shiny", "tidyverse", "DT"))
shiny::runApp("shiny")
```

These projects grew out of university work in applied analytics.
