-- Overall churn rate
SELECT ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers;

-- Churn by age group
SELECT 
  CASE 
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 45 THEN '30-45'
    WHEN age BETWEEN 46 AND 60 THEN '46-60'
    ELSE '60+'
  END AS age_group,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY age_group
ORDER BY churn_rate_pct DESC;

-- Churn by activity status
SELECT 
  active_member,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY active_member
ORDER BY churn_rate_pct DESC;

-- Churn by number of products
SELECT 
  products_number,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY products_number
ORDER BY churn_rate_pct DESC;

-- Churn by credit card ownership
SELECT 
  credit_card,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY credit_card
ORDER BY churn_rate_pct DESC;

-- Churn by tenure bucket
SELECT
  CASE
    WHEN tenure BETWEEN 0 AND 2 THEN '0-2'
    WHEN tenure BETWEEN 3 AND 5 THEN '3-5'
    WHEN tenure BETWEEN 6 AND 8 THEN '6-8'
    ELSE '9-10'
  END AS tenure_bucket,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY tenure_bucket
ORDER BY churn_rate_pct DESC;

-- Churn by balance bucket
SELECT
  CASE
    WHEN balance = 0 THEN 'Zero balance'
    WHEN balance < 50000 THEN '<50k'
    WHEN balance < 100000 THEN '50k-100k'
    ELSE '100k+'
  END AS balance_bucket,
  COUNT(*) AS customers,
  ROUND(AVG(churn)*100, 2) AS churn_rate_pct
FROM customers
GROUP BY balance_bucket
ORDER BY churn_rate_pct DESC;
