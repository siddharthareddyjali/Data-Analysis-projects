-- =====================================================================
-- 04_churn_analysis.sql  |  Why are customers leaving?
-- Concepts: multi-table JOINs, GROUP BY, HAVING, subqueries, CASE
-- =====================================================================
USE telco_churn;

-- Q1. Overall churn
SELECT COUNT(*)                                  AS customers,
       SUM(churn_flag)                           AS churned,
       ROUND(SUM(churn_flag) * 100.0 / COUNT(*), 2) AS churn_rate_pct
FROM churn_status;

-- Q2. Churn by contract type
SELECT b.contract,
       COUNT(*)                          AS customers,
       SUM(cs.churn_flag)                AS churned,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.contract
ORDER BY churn_rate_pct DESC;

-- Q3. Churn by internet service
SELECT s.internet_service,
       COUNT(*) AS customers, SUM(cs.churn_flag) AS churned,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM services s
JOIN churn_status cs ON cs.customer_id = s.customer_id
GROUP BY s.internet_service
ORDER BY churn_rate_pct DESC;

-- Q4. Churn by payment method
SELECT b.payment_method,
       COUNT(*) AS customers, SUM(cs.churn_flag) AS churned,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.payment_method
ORDER BY churn_rate_pct DESC;

-- Q5. Churn by tenure group
SELECT b.tenure_group,
       COUNT(*) AS customers, SUM(cs.churn_flag) AS churned,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.tenure_group
ORDER BY MIN(b.tenure_months);

-- Q6. Churn by demographics (4-table JOIN not needed, but shows customers + churn)
SELECT c.senior_citizen, c.partner, c.dependents,
       COUNT(*) AS customers,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM customers c
JOIN churn_status cs ON cs.customer_id = c.customer_id
GROUP BY c.senior_citizen, c.partner, c.dependents
HAVING COUNT(*) >= 100                -- ignore tiny groups
ORDER BY churn_rate_pct DESC;

-- Q7. Do protection services reduce churn? (internet customers only)
SELECT s.online_security, s.tech_support,
       COUNT(*) AS customers,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM services s
JOIN churn_status cs ON cs.customer_id = s.customer_id
WHERE s.has_internet = 'Yes'
GROUP BY s.online_security, s.tech_support
ORDER BY churn_rate_pct DESC;

-- Q8. Segments churning ABOVE the company average (subquery in HAVING)
SELECT b.contract, s.internet_service, b.payment_method,
       COUNT(*) AS customers,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN services s      ON s.customer_id  = b.customer_id
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.contract, s.internet_service, b.payment_method
HAVING COUNT(*) >= 100
   AND AVG(cs.churn_flag) > (SELECT AVG(churn_flag) FROM churn_status)
ORDER BY churn_rate_pct DESC;

-- Q9. Month-to-month contract: churn by charge segment
SELECT b.charge_segment, COUNT(*) AS customers,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
WHERE b.contract = 'Month-to-month'
GROUP BY b.charge_segment
ORDER BY churn_rate_pct DESC;
