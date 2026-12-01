-- =====================================================================
-- 05_revenue_analysis.sql  |  How much money is at stake?
-- Concepts: SUM/AVG, CASE, JOINs, window functions for share-of-total
-- NOTE: The dataset is a snapshot (no calendar dates), so "revenue" means
--       monthly recurring revenue (MRR) = sum of monthly_charges, and
--       "lifetime revenue" = total_charges billed to date.
-- =====================================================================
USE telco_churn;

-- Q1. Revenue KPIs
SELECT
    ROUND(SUM(b.monthly_charges), 2)                                   AS total_mrr,
    ROUND(SUM(CASE WHEN cs.churn_flag = 1 THEN b.monthly_charges END), 2) AS mrr_lost_to_churn,
    ROUND(SUM(CASE WHEN cs.churn_flag = 0 THEN b.monthly_charges END), 2) AS mrr_retained,
    ROUND(SUM(CASE WHEN cs.churn_flag = 1 THEN b.monthly_charges END)
          / SUM(b.monthly_charges) * 100, 2)                           AS pct_mrr_lost,
    ROUND(SUM(b.total_charges), 2)                                     AS lifetime_revenue_billed
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id;

-- Q2. ARPU (average revenue per user): churned vs retained
SELECT cs.churn,
       COUNT(*)                         AS customers,
       ROUND(AVG(b.monthly_charges), 2) AS arpu_monthly,
       ROUND(AVG(b.total_charges), 2)   AS avg_lifetime_revenue,
       ROUND(AVG(b.tenure_months), 1)   AS avg_tenure
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY cs.churn;

-- Q3. Revenue and revenue lost by contract, with share of total (window function)
SELECT b.contract,
       ROUND(SUM(b.monthly_charges), 2)               AS mrr,
       ROUND(SUM(cs.monthly_revenue_lost), 2)         AS mrr_lost,
       ROUND(SUM(b.monthly_charges) * 100.0 /
             SUM(SUM(b.monthly_charges)) OVER (), 2)  AS pct_of_total_mrr,
       ROUND(SUM(cs.monthly_revenue_lost) * 100.0 /
             SUM(SUM(cs.monthly_revenue_lost)) OVER (), 2) AS pct_of_total_mrr_lost
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.contract
ORDER BY mrr_lost DESC;

-- Q4. Revenue lost by internet service
SELECT s.internet_service,
       ROUND(SUM(b.monthly_charges), 2)       AS mrr,
       ROUND(SUM(cs.monthly_revenue_lost), 2) AS mrr_lost,
       ROUND(SUM(cs.monthly_revenue_lost) / SUM(b.monthly_charges) * 100, 2) AS pct_mrr_lost
FROM billing b
JOIN services s      ON s.customer_id  = b.customer_id
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY s.internet_service
ORDER BY mrr_lost DESC;

-- Q5. Revenue by tenure group
SELECT b.tenure_group,
       COUNT(*)                                 AS customers,
       ROUND(SUM(b.monthly_charges), 2)         AS mrr,
       ROUND(SUM(cs.monthly_revenue_lost), 2)   AS mrr_lost,
       ROUND(SUM(b.total_charges), 2)           AS lifetime_revenue
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.tenure_group
ORDER BY MIN(b.tenure_months);

-- Q6. Revenue concentration by charge segment
SELECT b.charge_segment,
       COUNT(*)                         AS customers,
       ROUND(SUM(b.monthly_charges), 2) AS mrr,
       ROUND(SUM(b.monthly_charges) * 100.0 / SUM(SUM(b.monthly_charges)) OVER (), 2) AS pct_of_mrr,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM billing b
JOIN churn_status cs ON cs.customer_id = b.customer_id
GROUP BY b.charge_segment
ORDER BY mrr DESC;

-- Q7. Does an add-on bundle raise ARPU? (internet customers only)
SELECT s.num_addon_services,
       COUNT(*)                         AS customers,
       ROUND(AVG(b.monthly_charges), 2) AS arpu,
       ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
FROM services s
JOIN billing b       ON b.customer_id  = s.customer_id
JOIN churn_status cs ON cs.customer_id = s.customer_id
WHERE s.has_internet = 'Yes'
GROUP BY s.num_addon_services
ORDER BY s.num_addon_services;
