# Bank Customer Churn Prediction

An end-to-end beginner-friendly data science project: find out **which bank customers are likely to leave** and what the bank can do about it.

**Tools:** Python (pandas, matplotlib, seaborn, scipy, scikit-learn), Jupyter Notebook, Power BI (DAX)

## Business problem
Customer churn means a customer leaves the bank. Keeping a customer is cheaper than finding a new one. This project answers three questions:
1. Who is leaving the bank?
2. Why might they leave?
3. Which customers should the bank contact first?

## Dataset
- **File:** `data/Bank_Customer_Churn_Prediction.csv`
- **Size:** 10,000 customers, 12 columns, no missing values, no duplicates
- **Source:** Public "Bank Customer Churn Prediction" practice dataset (Kaggle) with customers from France, Germany and Spain. Its origin is not documented, so this project is used to show the full data science process and does not claim to describe one real bank.
- **Data note:** `estimated_salary` is spread almost perfectly evenly and has no relationship with churn, so no conclusions are drawn from it.

| Column | Meaning |
|---|---|
| customer_id | Unique customer ID |
| credit_score | Credit score (350 to 850) |
| country | France, Germany or Spain |
| gender | Male or Female |
| age | Age in years |
| tenure | Years with the bank |
| balance | Account balance |
| products_number | Number of bank products (1 to 4) |
| credit_card | 1 = has a credit card |
| active_member | 1 = active customer |
| estimated_salary | Estimated yearly salary |
| churn | **Target:** 1 = left the bank, 0 = stayed |

## Project files
```
Bank_Customer_Churn_Project/
├── README.md
├── Urdu_Guide.md                         full Urdu guide: file by file, DAX appendix, interview Q&A
├── LICENSE.txt
├── requirements.txt
├── .gitignore
├── data/
│   ├── Bank_Customer_Churn_Prediction.csv    original dataset
│   ├── bank_churn_cleaned.csv                output of notebook 1
│   └── churn_predictions.csv                 output of notebook 2 (used in Power BI)
├── docs/                                  questions, insights, cleaning log, data dictionary, decisions, model card, Power BI guide
├── images/                                charts and dashboard previews
├── notebooks/
│   ├── 01_data_cleaning_and_eda.ipynb        cleaning, statistics, charts
│   ├── 02_churn_model.ipynb                  machine learning model, predictions and SQL
│   └── churn_model.joblib                    trained model (created by notebook 2)
├── dax/
│   └── DAX_Measures.dax                      16 DAX measures with expected values
├── sql/
│   └── SQL_Queries.sql                       10 SQL queries
└── powerbi/
    ├── Bank_Churn_Dashboard.pbip             Power BI project: double-click this file
    ├── Bank_Churn_Dashboard.Report/          needed by the .pbip (do not open or move)
    └── Bank_Churn_Dashboard.SemanticModel/   needed by the .pbip (do not open or move)
```
The two folders inside `powerbi/` are the standard Power BI Project format. They must stay next to the `.pbip` file; you never need to open them.

## Tested with
Python 3.13, pandas 3.0.5, numpy 2.5.3, scipy 1.18.1, scikit-learn 1.9.1, seaborn 0.13.2, matplotlib 3.11.2, joblib 1.6.0. Older versions listed in `requirements.txt` should also work.

## Business questions and where they are answered

| # | Question | Answered in |
|---|---|---|
| 1 | What percentage of customers leave the bank? | Notebook 1, Step 4 |
| 2 | Which countries have the highest churn? | Notebook 1, Step 5.2 |
| 3 | Does age affect churn? | Notebook 1, Steps 4.3 and 5.2 |
| 4 | Do male and female customers churn differently? | Notebook 1, Step 5.2 |
| 5 | Does the number of products affect churn? | Notebook 1, Step 5.2 |
| 6 | Are inactive customers more likely to leave? | Notebook 1, Step 5.2 |
| 7 | Do credit score, credit card or salary affect churn? | Notebook 1, Steps 5.2 and 5.4 |
| 8 | Can we predict which customers will leave? | Notebook 2, Steps 4 to 6 |
| 9 | Which features matter most for the prediction? | Notebook 2, Step 7 |
| 10 | Which customers should the bank contact first? | Notebook 2, Step 9, SQL Q10 and Power BI page 2 |

## How to run
```bash
pip install -r requirements.txt
jupyter notebook
```
Open the `notebooks/` folder, run `01_data_cleaning_and_eda.ipynb` first, then `02_churn_model.ipynb`, each from top to bottom. The notebooks find the `data/`, `images/` and `sql/` folders by themselves, and notebook 2 saves the trained model next to itself in `notebooks/`. Results were reproduced exactly on a clean run (same CSV files and metrics). For the dashboard, follow `docs/PowerBI_Dashboard_Guide.md`.

## Project steps
1. **Data cleaning:** checked missing values, duplicates, impossible values, outliers and the salary column.
2. **Feature engineering:** created age groups, credit score bands and easy-to-read labels.
3. **Statistics:** t-test (age vs churn) and chi-square test (country vs churn).
4. **EDA:** churn rate by country, gender, age, products, activity and credit score.
5. **Machine learning:** trained Logistic Regression, Random Forest and Gradient Boosting inside one pipeline, and chose the best by cross-validation on the training data.
6. **Evaluation:** accuracy, precision, recall, F1, ROC-AUC, confusion matrix, cut-off analysis and feature importance.
7. **Prediction:** churn probability and risk level (Low, Medium, High) for every customer.
8. **SQL:** 10 queries in `sql/SQL_Queries.sql`, run inside notebook 2 (Step 11).
9. **Dashboard:** 2-page Power BI dashboard with 16 DAX measures (`dax/DAX_Measures.dax`).

## Key insights

![Churn distribution](images/01_churn_distribution.png)

![Churn rate by group](images/02_churn_rate_by_group.png)

![Age and balance](images/03_age_and_balance.png)

![Correlation heatmap](images/04_correlation_heatmap.png)

- **20.4%** of customers left the bank (2,037 of 10,000).
- **Germany** has the highest churn (32.4%), about double France (16.2%) and Spain (16.7%).
- **Age matters most:** customers aged 51-60 churn at 56.2%, while customers aged 18-30 churn at only 7.5%.
- **Products:** customers with 2 products churn the least (7.6%). Customers with 3 or 4 products churn very often, but this group is small (326 customers).
- **Inactive members** churn almost twice as much (26.9%) as active members (14.3%).
- **Female customers** churn more (25.1%) than male customers (16.5%).
- Customers who left had a **higher average balance**. Part of this is the country effect: Germany has no zero-balance customers, while about 48% of French and Spanish customers have zero balance.
- Credit card ownership, credit score and salary show little effect on churn.

## Model results (test data, 2,000 customers)

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC | CV ROC-AUC (train) |
|---|---|---|---|---|---|---|
| Logistic Regression | 0.714 | 0.387 | 0.700 | 0.499 | 0.777 | 0.767 |
| Random Forest | 0.802 | 0.508 | 0.742 | 0.603 | 0.865 | 0.861 |
| **Gradient Boosting (selected)** | **0.870** | **0.793** | **0.489** | **0.605** | **0.871** | **0.865** |

The model is selected using the cross-validated score on the training data, so the test data stays a fair final check.

![ROC curves](images/05_roc_curves.png)

![Confusion matrix](images/06_confusion_matrix.png)

![Feature importance](images/07_feature_importance.png)

**Most important features:** age and number of products, followed by activity status, balance and country.

**Cut-off analysis (test data):** at the default 50% cut-off the model catches 48.9% of churners with 79.3% precision. At a 30% cut-off it catches 65.4% of churners with 63.5% precision. The bank can choose the cut-off that fits its retention budget.

## Risk levels
Every customer gets a churn probability and a risk level: Low (30% or less), Medium (more than 30% up to 60%) or High (more than 60%). Predictions come from `cross_val_predict`, so each customer is predicted by a model that did not see that customer.

| Risk level | Customers | Actual churn rate |
|---|---|---|
| Low | 7,932 | 9.5% |
| Medium | 1,098 | 42.5% |
| High | 970 | 83.9% |

The High and Medium groups together contain 62.9% of all customers who really left.

![Risk levels](images/08_risk_levels.png)

## Business recommendations
1. Contact **High-risk customers with large balances** first (use `balance_at_risk` or the dashboard table).
2. Create retention offers for customers aged **41 to 60** and for **Germany**.
3. Run re-engagement campaigns for **inactive** customers.
4. Encourage customers with **1 product** to take a second product.
5. Investigate why customers with **3 or 4 products** leave so often.

## Power BI dashboard
The dashboard (`powerbi/Bank_Churn_Dashboard.pbip`) has two pages and 16 DAX measures. The data is stored inside the project, so no file path has to be set.

- **Page 1, Portfolio Overview and EDA:** KPI cards and churn rate by country, age, products, activity and gender.
- **Page 2, ML Risk Scoring and Expected Loss:** risk levels, expected balance loss, and a table of customers to contact first.

![Dashboard page 1](images/09_dashboard_page1_overview.png)

![Dashboard page 2](images/10_dashboard_page2_risk.png)

The two images above are drawn directly from the dashboard definition and the same data, so they show the same layout and numbers; they are not Power BI screenshots. Steps to open the dashboard and all DAX formulas are in `docs/PowerBI_Dashboard_Guide.md` and `dax/DAX_Measures.dax`.

## Limitations
- The data is a snapshot with no time information, so it cannot show *why* or *when* customers decided to leave.
- The saved model is trained on the 80% training part only (the same model whose test results are reported above).
- The models were not tuned. Hyperparameter tuning is a possible next step.
- At the default 50% cut-off the selected model catches about half of the churners. Lower cut-offs and the risk levels help to cover more of them.
- `notebooks/churn_model.joblib` was saved with scikit-learn 1.9.1; with a very different version, re-run notebook 2 to create a fresh model file.
- The 3-product and 4-product groups are small, so their very high churn rates should be treated with care.

## More documentation
See the `docs/` folder: research questions, key insights, cleaning log, data dictionary, problem-solving decisions, model card and the Power BI guide.

## License
All rights reserved, see [LICENSE.txt](LICENSE.txt).

*Author: Uzma Ejaz.*
