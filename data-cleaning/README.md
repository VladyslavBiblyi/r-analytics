# Data Cleaning & Modeling Pipeline: Subscription Customers

This project performs a full data-cleaning workflow on a customer subscription dataset, including name standardization, 
typo correction, duplicate detection, missing-value handling, and outlier treatment. After cleaning, the project applies 
ANOVA, multiple regression, clustering, and logistic regression to explore customer behavior and churn.

## Skills Demonstrated
- `tidyverse` data wrangling (cleaning, recoding, restructuring)
- Detecting and fixing category inconsistencies
- Outlier handling and median imputation
- ANOVA for group comparisons
- Linear regression for spend prediction
- K-means clustering for customer segmentation
- Logistic regression for churn prediction

## Run the analysis

[Source code](subscription-customer-data-cleaning.R) · [All R projects](../)

From the repository root in R:

```r
install.packages(c("tidyverse", "janitor"))
source("data-cleaning/subscription-customer-data-cleaning.R", chdir = TRUE, echo = TRUE)
```

The [raw CSV](subscription_customers_raw.csv) includes a negative age and negative spending. The script flags these values before median imputation. The final churn table measures in-sample fit.
