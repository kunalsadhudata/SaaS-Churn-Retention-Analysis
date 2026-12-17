
-- =====================================================
-- QUERY 1: Churn Analysis by Contract Type
-- =====================================================

SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY Contract
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 2: Churn Analysis by Payment Method
-- =====================================================

SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY PaymentMethod
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 3: Churn Analysis by Internet Service
-- =====================================================

SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY InternetService
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 4: Churn Analysis by Tenure Band
-- =====================================================

SELECT
    TenureBand,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY TenureBand
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 5: Churn Analysis by Senior Citizen Status
-- =====================================================

SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,
    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage
FROM customer_churn
GROUP BY SeniorCitizen
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 6: Churn Analysis by Monthly Charge Band
-- =====================================================

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS charge_band,

    COUNT(*) AS total_customers,
    SUM(Churn) AS churned_customers,

    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customer_churn

GROUP BY charge_band
ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 7: Revenue Analysis by Churn Status
-- =====================================================

SELECT
    Churn_Original AS churn_status,

    COUNT(*) AS total_customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS total_monthly_revenue,

    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge,

    ROUND(SUM(TotalCharges), 2)
        AS historical_total_charges

FROM customer_churn

GROUP BY Churn_Original
ORDER BY total_monthly_revenue DESC;


-- =====================================================
-- QUERY 8: Churned Revenue Exposure by Contract
-- =====================================================

SELECT
    Contract,

    COUNT(*) AS churned_customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_exposure,

    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge

FROM customer_churn

WHERE Churn = 1

GROUP BY Contract

ORDER BY monthly_revenue_exposure DESC;


-- =====================================================
-- QUERY 9: Churned Revenue Exposure by Payment Method
-- =====================================================

SELECT
    PaymentMethod,

    COUNT(*) AS churned_customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_exposure,

    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge

FROM customer_churn

WHERE Churn = 1

GROUP BY PaymentMethod

ORDER BY monthly_revenue_exposure DESC;


-- =====================================================
-- QUERY 10: Churn Analysis by Service Count
-- =====================================================

SELECT
    ServiceCount,

    COUNT(*) AS total_customers,

    SUM(Churn) AS churned_customers,

    ROUND(
        SUM(Churn) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage,

    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge

FROM customer_churn

GROUP BY ServiceCount

ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 11: Churned Revenue Exposure by Internet Service
-- =====================================================

SELECT
    InternetService,

    COUNT(*) AS churned_customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_exposure,

    ROUND(AVG(MonthlyCharges), 2)
        AS average_monthly_charge

FROM customer_churn

WHERE Churn = 1

GROUP BY InternetService

ORDER BY monthly_revenue_exposure DESC;


-- =====================================================
-- QUERY 12: Contract Types with More Than 100 Churned Customers
-- =====================================================

SELECT
    Contract,

    COUNT(*) AS churned_customers,

    ROUND(SUM(MonthlyCharges), 2)
        AS monthly_revenue_exposure

FROM customer_churn

WHERE Churn = 1

GROUP BY Contract

HAVING COUNT(*) > 100

ORDER BY churned_customers DESC;


-- =====================================================
-- QUERY 13: Retained vs Churned Customers by Contract
-- =====================================================

SELECT
    Contract,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 0 THEN 1
        ELSE 0
    END) AS retained_customers,

    SUM(CASE
        WHEN Churn = 1 THEN 1
        ELSE 0
    END) AS churned_customers,

    ROUND(
        SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM customer_churn

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;


-- =====================================================
-- QUERY 14: Customers Paying Above Average Monthly Charges
-- =====================================================

SELECT
    customerID,
    Contract,
    MonthlyCharges,
    Churn_Original

FROM customer_churn

WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM customer_churn
)

ORDER BY MonthlyCharges DESC

LIMIT 20;


-- =====================================================
-- QUERY 15: Churn Analysis of Above-Average-Paying Customers
-- =====================================================

WITH high_value_customers AS (

    SELECT
        customerID,
        Contract,
        MonthlyCharges,
        Churn

    FROM customer_churn

    WHERE MonthlyCharges > (
        SELECT AVG(MonthlyCharges)
        FROM customer_churn
    )

)

SELECT
    Contract,

    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN Churn = 1 THEN 1
        ELSE 0
    END) AS churned_customers,

    SUM(CASE
        WHEN Churn = 0 THEN 1
        ELSE 0
    END) AS retained_customers,

    ROUND(
        SUM(CASE WHEN Churn = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS churn_rate_percentage

FROM high_value_customers

GROUP BY Contract

ORDER BY churn_rate_percentage DESC;


