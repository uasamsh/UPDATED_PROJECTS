# Research Questions & Analytical Framework

These questions were defined first and guided the cleaning, the statistics, the 10 SQL queries, the machine-learning model and the 2-page Power BI dashboard for the 10,000 bank customers.

| ID | Question | Metrics / techniques | Where it is answered |
|---|---|---|---|
| **Q1** | What percentage of customers leave the bank? | Churn rate (2,037 of 10,000) | Notebook 1 Step 4; SQL Q1 |
| **Q2** | Which countries have the highest churn? | Churn rate by country, chi-square test | Notebook 1 Steps 4.3, 5.2; SQL Q2 |
| **Q3** | Does age affect churn? | Churn rate by age group, t-test, correlation | Notebook 1 Steps 4.3, 5.2; SQL Q3 |
| **Q4** | Do male and female customers churn differently? | Churn rate by gender | Notebook 1 Step 5.2; SQL Q4 |
| **Q5** | Does the number of products affect churn? | Churn rate by number of products (1 to 4) | Notebook 1 Step 5.2; SQL Q5 |
| **Q6** | Are inactive customers more likely to leave? | Churn rate by activity status | Notebook 1 Step 5.2; SQL Q6 |
| **Q7** | Do credit score, credit card or salary affect churn? | Churn rate by credit score band and card; correlation heatmap | Notebook 1 Steps 5.2, 5.4; SQL Q7 |
| **Q8** | Can we predict which customers will leave? | Logistic Regression, Random Forest, Gradient Boosting; ROC-AUC, precision, recall | Notebook 2 Steps 4 to 6 |
| **Q9** | Which features matter most for the prediction? | Permutation importance | Notebook 2 Step 7 |
| **Q10** | Which customers should the bank contact first? | Churn probability, risk level, balance at risk | Notebook 2 Step 9; SQL Q9, Q10; dashboard page 2 |

## Dashboard KPIs (16 DAX measures in `dax/DAX_Measures.dax`)
Total, Churned and Retained Customers, Churn Rate %, Total and Average Balance, Average Age, Average Credit Score, Avg Churn Probability, High Risk Customers and %, Expected Balance Loss and %, High Risk Balance, Actual Churn Rate in High Risk, Churners Caught in High and Medium %.

## Rules that apply to every question
- `estimated_salary` looks artificially uniform, so no conclusions are drawn from it.
- Balance and country are mixed (Germany has no zero-balance customers), so the balance effect is not read as a separate cause.
- Results show association, not cause.
