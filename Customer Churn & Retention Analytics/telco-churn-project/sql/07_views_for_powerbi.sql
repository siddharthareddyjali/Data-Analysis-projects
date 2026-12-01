-- =====================================================================
-- 07_views_for_powerbi.sql  |  Clean, ready-to-use views for Power BI
-- =====================================================================
USE telco_churn;

-- One row per customer, everything joined. This is the MAIN Power BI table.
CREATE OR REPLACE VIEW vw_customer_360 AS
SELECT
    c.customer_id, c.gender, c.senior_citizen, c.partner, c.dependents,
    s.phone_service, s.multiple_lines, s.internet_service, s.online_security,
    s.online_backup, s.device_protection, s.tech_support, s.streaming_tv,
    s.streaming_movies, s.has_internet, s.num_addon_services,
    b.tenure_months, b.tenure_group, b.contract, b.paperless_billing,
    b.payment_method, b.autopay, b.monthly_charges, b.total_charges,
    b.charge_segment, b.avg_monthly_spend,
    cs.churn, cs.churn_flag, cs.monthly_revenue_lost,
    -- sort helpers so Power BI shows categories in logical order
    CASE b.tenure_group WHEN '0-12 months' THEN 1 WHEN '13-24 months' THEN 2
                        WHEN '25-48 months' THEN 3 ELSE 4 END AS tenure_group_sort,
    CASE b.charge_segment WHEN 'Low (<=35)' THEN 1 WHEN 'Medium (35-70)' THEN 2 ELSE 3 END AS charge_segment_sort,
    -- rule-based risk score (same rule as SQL file 06, Q8)
    ( (b.contract = 'Month-to-month') + (b.tenure_months <= 12)
    + (s.internet_service = 'Fiber optic') + (b.payment_method = 'Electronic check')
    + (s.tech_support = 'No' AND s.has_internet = 'Yes')
    + (s.online_security = 'No' AND s.has_internet = 'Yes') ) AS risk_score
FROM customers c
JOIN services s      ON s.customer_id  = c.customer_id
JOIN billing b       ON b.customer_id  = c.customer_id
JOIN churn_status cs ON cs.customer_id = c.customer_id;

-- Pre-aggregated churn by segment (handy for quick visuals / validation)
CREATE OR REPLACE VIEW vw_churn_by_segment AS
SELECT 'Contract' AS dimension, contract AS segment,
       COUNT(*) AS customers, SUM(churn_flag) AS churned,
       ROUND(AVG(churn_flag) * 100, 2) AS churn_rate_pct,
       ROUND(SUM(monthly_revenue_lost), 2) AS mrr_lost
FROM vw_customer_360 GROUP BY contract
UNION ALL
SELECT 'Internet Service', internet_service, COUNT(*), SUM(churn_flag),
       ROUND(AVG(churn_flag) * 100, 2), ROUND(SUM(monthly_revenue_lost), 2)
FROM vw_customer_360 GROUP BY internet_service
UNION ALL
SELECT 'Payment Method', payment_method, COUNT(*), SUM(churn_flag),
       ROUND(AVG(churn_flag) * 100, 2), ROUND(SUM(monthly_revenue_lost), 2)
FROM vw_customer_360 GROUP BY payment_method
UNION ALL
SELECT 'Tenure Group', tenure_group, COUNT(*), SUM(churn_flag),
       ROUND(AVG(churn_flag) * 100, 2), ROUND(SUM(monthly_revenue_lost), 2)
FROM vw_customer_360 GROUP BY tenure_group;
