# Data Cleaning Log

Source file: `data/Bank_Customer_Churn_Prediction.csv` (10,000 rows, 12 columns), a public practice dataset. All cleaning is done in `notebooks/01_data_cleaning_and_eda.ipynb`; the original file is never changed. Re-running both notebooks reproduces every output file exactly.

## 1. Quality checks and results
| Check | Result |
|---|---|
| Missing values | 0 in every column |
| Duplicate rows / duplicate `customer_id` | 0 / 0 |
| Impossible values | none: ages 18-92, credit scores 350-850, tenure 0-10, products 1-4, card/active/churn only 0 or 1, balance never negative |
| Outliers (IQR rule) | age 359, credit score 15. **Kept**, because they are real customers (for example older customers) |
| Salary column | spread almost perfectly evenly between 11.58 and 199,992 (uniform test p = 0.84); 59 customers below 1,000. **Kept**, but not used for conclusions |

No rows were removed.

## 2. New columns (feature engineering)
| New column | Rule | Why |
|---|---|---|
| `age_group` | 18-30, 31-40, 41-50, 51-60, 61+ | Easy-to-read churn charts |
| `credit_score_band` | Poor (up to 579), Fair (580-669), Good (670-739), Very Good (740-799), Excellent (800-850) | Standard FICO ranges |
| `balance_status` | Zero balance or Has balance | 3,617 customers (36.2%) have zero balance |
| `churn_label` | 1 = Churned, 0 = Stayed | Readable charts and Power BI slicers |
| `active_member_label` | 1 = Active, 0 = Inactive | Same |
| `credit_card_label` | 1 = Has card, 0 = No card | Same |

## 3. Output files
| File | Rows x columns | Created by |
|---|---|---|
| `data/bank_churn_cleaned.csv` | 10,000 x 18 | Notebook 1 |
| `data/churn_predictions.csv` | 10,000 x 18 | Notebook 2 (churn probability, risk level, balance at risk) |
| `notebooks/churn_model.joblib` | trained pipeline | Notebook 2 |

## 4. Modelling preparation (Notebook 2)
- Features: 6 numbers (credit score, age, tenure, balance, products, salary), 2 yes/no columns (credit card, active member) and 2 text columns (country, gender).
- Split: 80% train (8,000) and 20% test (2,000), stratified so both keep a 20.4% churn rate, `random_state = 42`.
- Numbers are scaled and text columns are one-hot encoded inside one scikit-learn Pipeline, so the test data never leaks into the training steps.
