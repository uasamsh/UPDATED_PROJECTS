# Problem-Solving Framework & Decisions

## 1. Approach
1. **Define the problem.** The bank loses customers. It needs to know who leaves, why, and whom to contact first.
2. **Audit the data.** No missing values, no duplicates, no impossible values; outliers and the odd salary column were checked and documented.
3. **Explain with statistics and charts.** Churn rate by group, t-test (age), chi-square test (country), correlation heatmap, SQL queries.
4. **Predict.** Three models compared in one pipeline; the best was chosen by cross-validation on the training data.
5. **Act.** Every customer gets a churn probability, a risk level and a balance at risk, shown in a 2-page Power BI dashboard.

## 2. Key decisions and why
| Decision | Reason |
|---|---|
| Keep outliers | They are real customers, not errors |
| Do not draw conclusions from `estimated_salary` | It looks artificially uniform and has no link with churn |
| Read balance together with country | Germany has no zero-balance customers, so the effects are mixed |
| Use `class_weight="balanced"` for Logistic Regression and Random Forest | Only 20% of customers churn |
| Choose the model by cross-validated ROC-AUC on the training data | The test data stays a fair final check |
| Pick Gradient Boosting although recall is only 48.9% at a 50% cut-off | Best ROC-AUC (0.871) and highest precision (79.3%); the cut-off analysis and risk levels cover more churners |
| Predict all 10,000 customers with `cross_val_predict` | Each customer is scored by a model that did not see them, so the risk levels are honest (High = 83.9% really left) |
| Risk levels at 30% and 60% | Gives three clear groups: Low 9.5%, Medium 42.5% and High 83.9% real churn |
| Store the data inside the Power BI project | The dashboard opens without setting a file path |

## 3. Recommendations
1. Contact **High-risk customers with large balances** first (`balance_at_risk`, SQL Q10 or the dashboard table).
2. Create retention offers for customers aged **41 to 60** and for **Germany**.
3. Run re-engagement campaigns for **inactive** customers (26.9% churn).
4. Encourage customers with **1 product** to take a second product (2 products churn only 7.6%).
5. Investigate why customers with **3 or 4 products** leave so often.

## 4. Limitations and next steps
- Snapshot data with no dates: it cannot show when or why customers left.
- Public practice dataset, not one real bank.
- Models were not tuned; hyperparameter tuning is a next step.
- The 3- and 4-product groups are small (326 customers).
- Next steps: add time-based data, tune the models, test cut-offs against a real retention budget.
