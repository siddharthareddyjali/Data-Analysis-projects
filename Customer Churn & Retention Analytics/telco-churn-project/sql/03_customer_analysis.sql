-- =====================================================================
-- 03_customer_analysis.sql  |  Who are our customers?
-- Concepts: GROUP BY, JOINs, CASE, aggregate functions
-- =====================================================================
USE telco_churn;

-- Q1. Headline KPIs
SELECT
    COUNT(*)                                   AS total_customers,
    SUM(cs.churn_flag)                         AS churned_customers,
    ROUND(AVG(cs.churn_flag) * 100, 2)         AS churn_rate_pct,
    ROUND(AVG(b.tenure_months), 1)             AS avg_tenure_months,
    ROUND(AVG(b.monthly_charges), 2)           AS avg_monthly_charges
FROM customers c
JOIN billing b       ON b.customer_id  = c.customer_id
JOIN churn_status cs ON cs.customer_id = c.customer_id;

-- Q2. Customer demographics: gender, senior citizen, partner, dependents
SELECT 'Gender' AS dimension, gender AS segment, COUNT(*) AS customers,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_of_customers
FROM customers GROUP BY gender
UNION ALL
SELECT 'Senior Citizen', senior_citizen, COUNT(*),
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)
FROM customers GROUP BY senior_citizen
UNION ALL
SELECT 'Partner', partner, COUNT(*),
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)
FROM customers GROUP BY partner
UNION ALL
SELECT 'Dependents', dependents, COUNT(*),
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)
FROM customers GROUP BY dependents;

-- Q3. Customers and average charge by contract type
SELECT b.contract,
       COUNT(*)                         AS customers,
       ROUND(AVG(b.monthly_charges), 2) AS avg_monthly_charges,
       ROUND(AVG(b.tenure_months), 1)   AS avg_tenure_months
FROM billing b
GROUP BY b.contract
ORDER BY customers DESC;

-- Q4. Service adoption: how many customers use each product? (JOIN customers + services)
SELECT
    SUM(s.phone_service     = 'Yes') AS phone,
    SUM(s.internet_service <> 'No')  AS internet,
    SUM(s.online_security   = 'Yes') AS online_security,
    SUM(s.online_backup     = 'Yes') AS online_backup,
    SUM(s.device_protection = 'Yes') AS device_protection,
    SUM(s.tech_support      = 'Yes') AS tech_support,
    SUM(s.streaming_tv      = 'Yes') AS streaming_tv,
    SUM(s.streaming_movies  = 'Yes') AS streaming_movies
FROM services s;

-- Q5. Internet customers who have NO protection/support add-ons
SELECT COUNT(*) AS internet_customers_with_no_security_or_support
FROM services
WHERE has_internet = 'Yes'
  AND online_security = 'No' AND tech_support = 'No';

-- Q6. Customer lifecycle: how many customers sit in each tenure group?
SELECT tenure_group, COUNT(*) AS customers,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_of_customers
FROM billing
GROUP BY tenure_group
ORDER BY MIN(tenure_months);

-- Q7. Payment behaviour
SELECT payment_method, autopay, COUNT(*) AS customers
FROM billing
GROUP BY payment_method, autopay
ORDER BY customers DESC;
