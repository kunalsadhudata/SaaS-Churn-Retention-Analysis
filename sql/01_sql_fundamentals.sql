
-- =====================================================
-- PROJECT: SaaS Churn & Retention Analysis
-- PHASE 3: SQL Business Analysis
-- FILE: 01_sql_fundamentals.sql
-- =====================================================

-- QUERY 1: Display all customer records
SELECT *
FROM customer_churn;


-- QUERY 2: Display selected customer information
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges,
    Churn
FROM customer_churn;


-- QUERY 3: Find customers who have churned
SELECT
    customerID,
    Contract,
    tenure,
    MonthlyCharges
FROM customer_churn
WHERE Churn = 1;


-- QUERY 4: Find customers with month-to-month contracts
SELECT
    customerID,
    Contract,
    MonthlyCharges,
    Churn
FROM customer_churn
WHERE Contract = 'Month-to-month';


-- QUERY 5: Display unique contract types
SELECT DISTINCT Contract
FROM customer_churn;


-- QUERY 6: Display customers with highest monthly charges
SELECT
    customerID,
    MonthlyCharges,
    Contract,
    Churn
FROM customer_churn
ORDER BY MonthlyCharges DESC
LIMIT 10;


-- QUERY 7: Display customers with the lowest tenure
SELECT
    customerID,
    tenure,
    Contract,
    Churn
FROM customer_churn
ORDER BY tenure ASC
LIMIT 10;
