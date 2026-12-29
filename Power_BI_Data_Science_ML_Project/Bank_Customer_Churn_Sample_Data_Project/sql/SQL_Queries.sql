-- ============================================================
-- Bank Customer Churn Prediction (10 beginner-friendly SQL queries)
-- Tables:  customers   = data/bank_churn_cleaned.csv   (one row per customer, cleaned data)
--          predictions = data/churn_predictions.csv    (one row per customer, model result)
-- Both tables have the column customer_id, so they can be joined.
-- Works in SQLite, MySQL, PostgreSQL and SQL Server (small syntax changes for LIMIT/TOP).
-- The notebook 02_churn_model.ipynb runs all of these automatically (last section).
-- ============================================================

-- Q1: What percentage of customers leave the bank?
SELECT COUNT(*) AS customers,
       SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers;

-- Q2: Which countries have the highest churn?
SELECT country, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY country
ORDER BY churn_rate_pct DESC;

-- Q3: Does age affect churn?
SELECT age_group, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY age_group;

-- Q4: Do male and female customers churn differently?
SELECT gender, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY gender
ORDER BY churn_rate_pct DESC;

-- Q5: Does the number of products affect churn?
SELECT products_number, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY products_number
ORDER BY products_number;

-- Q6: Are inactive customers more likely to leave?
SELECT active_member_label, COUNT(*) AS customers, SUM(churn) AS churned,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY active_member_label
ORDER BY churn_rate_pct DESC;

-- Q7: Does the credit score band matter?
SELECT credit_score_band, COUNT(*) AS customers,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_rate_pct
FROM customers
GROUP BY credit_score_band
ORDER BY MIN(credit_score);

-- Q8: Do customers who left have a different average balance, age and credit score?
SELECT churn_label, COUNT(*) AS customers,
       ROUND(AVG(balance), 0) AS avg_balance,
       ROUND(AVG(age), 1) AS avg_age,
       ROUND(AVG(credit_score), 0) AS avg_credit_score
FROM customers
GROUP BY churn_label
ORDER BY churn_label DESC;

-- Q9: Do the model's risk levels match real churn? (join the two tables)
SELECT p.risk_level,
       COUNT(*) AS customers,
       ROUND(100.0 * SUM(c.churn) / COUNT(*), 1) AS actual_churn_rate_pct,
       ROUND(SUM(p.balance_at_risk), 0) AS balance_at_risk
FROM predictions p
JOIN customers c ON c.customer_id = p.customer_id
GROUP BY p.risk_level
ORDER BY MIN(p.risk_sort);

-- Q10: Which 10 customers should the bank contact first? (largest balance at risk)
SELECT customer_id, country, age, products_number, active_member_label,
       ROUND(balance, 0) AS balance, churn_probability, risk_level,
       ROUND(balance_at_risk, 0) AS balance_at_risk
FROM predictions
ORDER BY balance_at_risk DESC
LIMIT 10;
