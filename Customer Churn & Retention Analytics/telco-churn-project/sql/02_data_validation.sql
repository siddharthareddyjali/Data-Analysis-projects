-- =====================================================================
-- 02_data_validation.sql  |  Check that the load into MySQL is correct
-- =====================================================================
USE telco_churn;

-- Q1. Row count of every table (all four must be equal)
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'services',     COUNT(*) FROM services
UNION ALL SELECT 'billing',      COUNT(*) FROM billing
UNION ALL SELECT 'churn_status', COUNT(*) FROM churn_status;

-- Q2. Orphan check: customers that are missing in another table (expect 0)
SELECT COUNT(*) AS customers_without_billing
FROM customers c
LEFT JOIN billing b ON b.customer_id = c.customer_id
WHERE b.customer_id IS NULL;

-- Q3. Business-rule checks (expect 0 rows violating each rule)
SELECT
    SUM(monthly_charges <= 0)                              AS non_positive_monthly,
    SUM(total_charges < 0)                                 AS negative_total,
    SUM(tenure_months = 0 AND total_charges <> 0)          AS new_customers_with_billing
FROM billing;

-- Q4. Does churn_flag agree with the churn text column? (expect 0)
SELECT COUNT(*) AS inconsistent_rows
FROM churn_status
WHERE (churn = 'Yes' AND churn_flag <> 1) OR (churn = 'No' AND churn_flag <> 0);
