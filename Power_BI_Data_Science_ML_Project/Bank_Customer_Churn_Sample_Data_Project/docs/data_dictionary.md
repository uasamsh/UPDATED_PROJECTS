# Data Dictionary

## 1. Original data (`data/Bank_Customer_Churn_Prediction.csv`, 10,000 x 12)
| Column | Type | Meaning |
|---|---|---|
| `customer_id` | integer | Unique customer ID (unique in all files) |
| `credit_score` | integer | Credit score, 350 to 850 |
| `country` | text | France, Germany or Spain |
| `gender` | text | Male or Female |
| `age` | integer | Age in years (18 to 92) |
| `tenure` | integer | Years with the bank (0 to 10) |
| `balance` | number | Account balance (0 to 250,898) |
| `products_number` | integer | Number of bank products (1 to 4) |
| `credit_card` | 0/1 | 1 = has a credit card |
| `active_member` | 0/1 | 1 = active customer |
| `estimated_salary` | number | Estimated yearly salary |
| `churn` | 0/1 | **Target:** 1 = left the bank, 0 = stayed |

## 2. Cleaned data (`data/bank_churn_cleaned.csv`, 10,000 x 18)
The 12 original columns plus 6 new ones: `age_group`, `credit_score_band`, `balance_status`, `churn_label`, `active_member_label`, `credit_card_label` (rules in `cleaning_log.md`).

## 3. Predictions (`data/churn_predictions.csv`, 10,000 x 18, used by Power BI)
| Column | Meaning |
|---|---|
| `customer_id`, `country`, `gender`, `age`, `age_group`, `credit_score`, `credit_score_band`, `tenure`, `balance`, `products_number`, `credit_card_label`, `active_member_label`, `estimated_salary`, `churn_label` | Copied from the cleaned data |
| `churn_probability` | Chance (0 to 1) that the customer leaves, from 5-fold cross-validation, so the model never saw that customer |
| `risk_level` | Low (30% or less), Medium (over 30% up to 60%) or High (over 60%) |
| `risk_sort` | 1 = Low, 2 = Medium, 3 = High (sorts the risk levels correctly in Power BI) |
| `balance_at_risk` | `balance x churn_probability`, the expected balance loss for that customer |

## 4. Other project files
| File | Content |
|---|---|
| `notebooks/churn_model.joblib` | Trained Gradient Boosting pipeline (scikit-learn 1.9.1) |
| `docs/model_card.md` | Short model card: purpose, data, metrics, limits |
| `sql/SQL_Queries.sql` | 10 queries on tables `customers` and `predictions` |
| `dax/DAX_Measures.dax` | 16 Power BI measures with expected values (table `churn_predictions`) |
| `powerbi/Bank_Churn_Dashboard.pbip` | Power BI project with 2 pages |
| `docs/PowerBI_Dashboard_Guide.md` | How to open the dashboard and build it by hand |
