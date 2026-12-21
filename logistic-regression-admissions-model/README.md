# Logistic Regression: Graduate School Admissions Model

This project builds a logistic regression model to predict admission outcomes using the UCLA graduate admissions dataset. 
The analysis evaluates predictors such as GRE score, GPA, and institutional ranking.

## Skills Demonstrated
- Logistic regression modeling (`glm`)
- Odds ratios and percent-change interpretation
- McFadden’s pseudo-R² and model fit evaluation
- ROC curve creation and threshold optimization
- Confusion matrix classification

## Run the analysis

[Source code](logistic-regression-admissions-model.R) · [All R projects](../)

From the repository root in R:

```r
install.packages(c("pscl", "ROCR", "pROC"))
source("logistic-regression-admissions-model/logistic-regression-admissions-model.R", chdir = TRUE, echo = TRUE)
```

The script downloads the sample from UCLA and requires internet access. The ROC curve and cutoff comparisons use the training data, so they describe in-sample fit.
