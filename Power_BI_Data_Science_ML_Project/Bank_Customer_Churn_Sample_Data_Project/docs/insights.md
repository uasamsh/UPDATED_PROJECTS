# Key Analytical Insights & Findings

All numbers were recomputed from the CSV files in `data/` and match the notebooks, the SQL queries, the README and the DAX expected values.

## 1. Who leaves?
- **20.4%** of customers left (2,037 of 10,000).
- **Country:** Germany 32.4% (814 of 2,509), Spain 16.7%, France 16.2%. Germany is about double the others.
- **Age is the strongest factor:** 18-30 years 7.5%, 31-40 12.1%, 41-50 34.0%, **51-60 56.2%**, 61+ 24.8%. Average age of churners 44.8 vs 37.4 for those who stayed (t-test p < 0.001).
- **Gender:** female 25.1% vs male 16.5%.
- **Activity:** inactive members 26.9% vs active 14.3%.
- **Products:** 1 product 27.7%, **2 products 7.6% (lowest)**, 3 products 82.7% (266 customers), 4 products 100% (60 customers). The 3-4 product groups are small, so treat them with care.
- **Credit score band:** 18.6% to 22.0% in every band, so it has almost no effect. Credit card ownership also makes no difference (20.2% with card vs 20.8% without).

## 2. Balance and country are mixed
Churners have a higher average balance (91,109 vs 72,745). But 48% of French and Spanish customers have a zero balance and no German customer does, so part of the balance effect is really the country effect.

## 3. Salary
`estimated_salary` is spread almost perfectly evenly (uniform test p = 0.84) and has almost no link with churn (correlation 0.01), so it is kept but not used for conclusions.

## 4. Model results (test data, 2,000 customers)
| Model | Accuracy | Precision | Recall | F1 | ROC-AUC |
|---|---|---|---|---|---|
| Logistic Regression | 0.714 | 0.387 | 0.700 | 0.499 | 0.777 |
| Random Forest | 0.802 | 0.508 | 0.742 | 0.603 | 0.865 |
| **Gradient Boosting (selected)** | **0.870** | **0.793** | **0.489** | **0.605** | **0.871** |

- The model was chosen by cross-validated ROC-AUC on the training data (0.865), so the test data is a fair final check.
- At the default 50% cut-off the model finds 48.9% of churners with 79.3% precision. At a 30% cut-off it finds 65.4% with 63.5% precision.
- Most important features: age and number of products, then activity status, balance and country.

## 5. Risk levels (every customer predicted by a model that did not see that customer)
| Risk level | Customers | Actual churn rate |
|---|---|---|
| Low (30% or less) | 7,932 | 9.5% |
| Medium (30% to 60%) | 1,098 | 42.5% |
| High (over 60%) | 970 | **83.9%** |

High and Medium together contain **62.9%** of all customers who really left. Expected balance loss is **185,060,005** (24.2% of the total balance 764,858,893); High-risk customers hold 90,649,841 of balance.

## Reading the numbers correctly
The data is a snapshot with no dates, so it cannot show when or why a customer decided to leave. The dataset is a public practice dataset (Kaggle style), not data from one real bank. The models were not tuned.
