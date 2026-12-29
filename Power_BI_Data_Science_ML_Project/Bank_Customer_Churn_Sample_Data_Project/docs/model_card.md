# Model Card: Bank Customer Churn Model

| Item | Detail |
|---|---|
| **Purpose** | Estimate the chance that a bank customer leaves, so the bank can contact the riskiest customers first |
| **Model** | Gradient Boosting classifier (scikit-learn) inside one Pipeline: StandardScaler for 6 number columns, OneHotEncoder for country and gender, 2 yes/no columns passed through |
| **File** | `notebooks/churn_model.joblib` (scikit-learn 1.9.1; load it with `joblib.load`) |
| **Target** | `churn` (1 = left, 0 = stayed) |
| **Features (10)** | credit_score, age, tenure, balance, products_number, estimated_salary, credit_card, active_member, country, gender. `customer_id` is not used |
| **Training data** | 8,000 customers (80%), stratified split, `random_state = 42`. The saved model was trained on these 8,000 only |
| **Test data** | 2,000 customers (20%), used only for the final check |
| **Model choice** | Highest 5-fold cross-validated ROC-AUC on the training data (0.865), compared with Logistic Regression (0.767) and Random Forest (0.861) |

## Test results (2,000 customers, 50% cut-off)
Accuracy 0.870, precision 0.793, recall 0.489, F1 0.605, ROC-AUC 0.871. Confusion matrix: 1,541 stayed correctly, 52 false alarms, 208 missed churners, 199 churners caught.

## Cut-off options
| Cut-off | Customers flagged | Precision | Recall |
|---|---|---|---|
| 0.5 | 251 | 0.793 | 0.489 |
| 0.4 | 316 | 0.712 | 0.553 |
| 0.3 | 419 | 0.635 | 0.654 |
| 0.2 | 612 | 0.515 | 0.774 |

## Risk levels in `data/churn_predictions.csv`
Predictions for all 10,000 customers come from 5-fold `cross_val_predict` (each customer is scored by a model that did not see them). Low (30% or less) = 7,932 customers with 9.5% real churn, Medium (30% to 60%) = 1,098 with 42.5%, High (over 60%) = 970 with 83.9%.

## Most important features (permutation importance, drop in test ROC-AUC)
age 0.124, products_number 0.109, active_member 0.032, balance 0.029, country 0.020, gender 0.007. The others are close to zero.

## Example
A 52-year-old inactive female customer in Germany with 1 product and a balance of 120,000 gets a churn probability of 90.7%.

## Intended use and limits
- Intended use: ranking customers for retention campaigns in a practice/portfolio setting.
- Not for automatic decisions about people. The data is a public practice dataset (France, Germany, Spain), not one real bank, and has no dates.
- Recall at the default cut-off is only 48.9%; use a lower cut-off or the risk levels to cover more churners.
- The models were not tuned. The 3- and 4-product groups are small, so their very high churn rates are uncertain.
- Predictions show association, not the reason why a customer leaves.
