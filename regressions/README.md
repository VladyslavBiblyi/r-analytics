# Regression Modeling: Marketing Performance & Employee Productivity

This project contains two applied regression analyses.  
**Part 1:** A marketing dataset is used to model revenue based on ad spend, pricing strategy, email subscribers, and marketing channel.  
**Part 2:** An employee productivity dataset is analyzed using both linear and quadratic models to understand how work hours and experience affect productivity.

## Skills Demonstrated
- Multiple linear regression
- Model comparison with ANOVA
- Residual diagnostics and visualization
- Polynomial (quadratic) regression
- Hypothesis testing and interpretation

## Run the analysis

[Source code](data_marketing_dataset.R) · [All R projects](../)

From the repository root in R:

```r
install.packages(c("readxl"))
source("regressions/data_marketing_dataset.R", chdir = TRUE, echo = TRUE)
```

The [marketing](marketing_channel_sales.xlsx) and [productivity](employee_productivity_hours.xlsx) workbooks are included. The quadratic curve holds experience at its median.
