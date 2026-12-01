-- =====================================================================
-- 06_advanced_ctes_window_functions.sql
-- Interview-level SQL: CTEs, RANK, DENSE_RANK, ROW_NUMBER, NTILE,
-- running totals, LAG/LEAD, PERCENT_RANK, self-contained "what-if" logic.
-- =====================================================================
USE telco_churn;

-- ---------------------------------------------------------------------
-- Q1. CTE: churn rate per contract vs company average
-- ---------------------------------------------------------------------
WITH contract_stats AS (
    SELECT b.contract,
           COUNT(*)                           AS customers,
           ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
    FROM billing b
    JOIN churn_status cs ON cs.customer_id = b.customer_id
    GROUP BY b.contract
),
overall AS (
    SELECT ROUND(AVG(churn_flag) * 100, 2) AS overall_churn_pct FROM churn_status
)
SELECT cst.contract, cst.customers, cst.churn_rate_pct, o.overall_churn_pct,
       ROUND(cst.churn_rate_pct - o.overall_churn_pct, 2) AS diff_vs_overall_pts
FROM contract_stats cst CROSS JOIN overall o
ORDER BY cst.churn_rate_pct DESC;

-- ---------------------------------------------------------------------
-- Q2. RANK: rank payment methods by churn rate within each contract type
-- ---------------------------------------------------------------------
WITH pm AS (
    SELECT b.contract, b.payment_method,
           COUNT(*) AS customers,
           ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
    FROM billing b
    JOIN churn_status cs ON cs.customer_id = b.customer_id
    GROUP BY b.contract, b.payment_method
)
SELECT contract, payment_method, customers, churn_rate_pct,
       RANK() OVER (PARTITION BY contract ORDER BY churn_rate_pct DESC) AS churn_rank_in_contract
FROM pm
ORDER BY contract, churn_rank_in_contract;

-- ---------------------------------------------------------------------
-- Q3. Top 10 highest-paying customers that churned (ROW_NUMBER) = win-back list
-- ---------------------------------------------------------------------
WITH churned AS (
    SELECT c.customer_id, c.senior_citizen, b.contract, b.tenure_months,
           b.monthly_charges, b.total_charges,
           ROW_NUMBER() OVER (ORDER BY b.monthly_charges DESC, b.total_charges DESC) AS rn
    FROM customers c
    JOIN billing b       ON b.customer_id  = c.customer_id
    JOIN churn_status cs ON cs.customer_id = c.customer_id
    WHERE cs.churn_flag = 1
)
SELECT * FROM churned WHERE rn <= 10;

-- ---------------------------------------------------------------------
-- Q4. NTILE: split customers into revenue quartiles and compare churn
-- ---------------------------------------------------------------------
WITH quartiles AS (
    SELECT b.customer_id, b.monthly_charges, cs.churn_flag,
           NTILE(4) OVER (ORDER BY b.monthly_charges) AS revenue_quartile
    FROM billing b
    JOIN churn_status cs ON cs.customer_id = b.customer_id
)
SELECT revenue_quartile,
       COUNT(*)                            AS customers,
       MIN(monthly_charges)                AS min_charge,
       MAX(monthly_charges)                AS max_charge,
       ROUND(AVG(churn_flag) * 100, 2)     AS churn_rate_pct
FROM quartiles
GROUP BY revenue_quartile
ORDER BY revenue_quartile;

-- ---------------------------------------------------------------------
-- Q5. Retention curve: customers still active at each tenure year
--     (survival-style view built from tenure_months, no ML needed)
-- ---------------------------------------------------------------------
WITH tenure_buckets AS (
    SELECT b.tenure_group, COUNT(*) AS customers,
           SUM(cs.churn_flag) AS churned,
           MIN(b.tenure_months) AS sort_key
    FROM billing b
    JOIN churn_status cs ON cs.customer_id = b.customer_id
    GROUP BY b.tenure_group
)
SELECT tenure_group, customers, churned,
       ROUND(churned * 100.0 / customers, 2)                          AS churn_rate_pct,
       ROUND(100 - churned * 100.0 / customers, 2)                    AS retention_rate_pct,
       SUM(churned) OVER (ORDER BY sort_key)                           AS cumulative_churned,
       ROUND(SUM(churned) OVER (ORDER BY sort_key) * 100.0 /
             SUM(churned) OVER (), 2)                                  AS cumulative_pct_of_all_churn
FROM tenure_buckets
ORDER BY sort_key;

-- ---------------------------------------------------------------------
-- Q6. LAG: change in churn rate from one tenure group to the next
-- ---------------------------------------------------------------------
WITH t AS (
    SELECT b.tenure_group, MIN(b.tenure_months) AS sort_key,
           ROUND(AVG(cs.churn_flag) * 100, 2) AS churn_rate_pct
    FROM billing b
    JOIN churn_status cs ON cs.customer_id = b.customer_id
    GROUP BY b.tenure_group
)
SELECT tenure_group, churn_rate_pct,
       LAG(churn_rate_pct) OVER (ORDER BY sort_key)                    AS previous_group_churn_pct,
       ROUND(churn_rate_pct - LAG(churn_rate_pct) OVER (ORDER BY sort_key), 2) AS change_pts
FROM t
ORDER BY sort_key;

-- ---------------------------------------------------------------------
-- Q7. Pareto: which segments make up 80% of revenue lost?
--     (running total with window functions)
-- ---------------------------------------------------------------------
WITH seg AS (
    SELECT CONCAT(b.contract, ' | ', s.internet_service) AS segment,
           SUM(cs.monthly_revenue_lost) AS mrr_lost
    FROM billing b
    JOIN services s      ON s.customer_id  = b.customer_id
    JOIN churn_status cs ON cs.customer_id = b.customer_id
    GROUP BY b.contract, s.internet_service
)
SELECT segment, ROUND(mrr_lost, 2) AS mrr_lost,
       ROUND(mrr_lost * 100.0 / SUM(mrr_lost) OVER (), 2) AS pct_of_total_lost,
       ROUND(SUM(mrr_lost) OVER (ORDER BY mrr_lost DESC) * 100.0 /
             SUM(mrr_lost) OVER (), 2) AS cumulative_pct
FROM seg
ORDER BY mrr_lost DESC;

-- ---------------------------------------------------------------------
-- Q8. Customer risk score (rule-based, NOT machine learning)
--     Adds 1 point for each known churn driver found in this analysis.
--     Then lists the active customers with the highest risk and highest revenue.
-- ---------------------------------------------------------------------
WITH scored AS (
    SELECT c.customer_id, b.monthly_charges, b.contract, b.tenure_months,
           ( (b.contract = 'Month-to-month')
           + (b.tenure_months <= 12)
           + (s.internet_service = 'Fiber optic')
           + (b.payment_method = 'Electronic check')
           + (s.tech_support = 'No' AND s.has_internet = 'Yes')
           + (s.online_security = 'No' AND s.has_internet = 'Yes')
           ) AS risk_score,
           cs.churn_flag
    FROM customers c
    JOIN billing b       ON b.customer_id  = c.customer_id
    JOIN services s      ON s.customer_id  = c.customer_id
    JOIN churn_status cs ON cs.customer_id = c.customer_id
)
-- 8a. Does the score actually separate churners? (validation of the rule)
SELECT risk_score, COUNT(*) AS customers,
       ROUND(AVG(churn_flag) * 100, 2) AS actual_churn_rate_pct
FROM scored
GROUP BY risk_score
ORDER BY risk_score;

WITH scored AS (
    SELECT c.customer_id, b.monthly_charges, b.contract, b.tenure_months,
           ( (b.contract = 'Month-to-month')
           + (b.tenure_months <= 12)
           + (s.internet_service = 'Fiber optic')
           + (b.payment_method = 'Electronic check')
           + (s.tech_support = 'No' AND s.has_internet = 'Yes')
           + (s.online_security = 'No' AND s.has_internet = 'Yes')
           ) AS risk_score,
           cs.churn_flag
    FROM customers c
    JOIN billing b       ON b.customer_id  = c.customer_id
    JOIN services s      ON s.customer_id  = c.customer_id
    JOIN churn_status cs ON cs.customer_id = c.customer_id
)
-- 8b. Retention target list: ACTIVE customers with highest risk, biggest bills first
SELECT customer_id, contract, tenure_months, monthly_charges, risk_score,
       DENSE_RANK() OVER (ORDER BY risk_score DESC, monthly_charges DESC) AS priority_rank
FROM scored
WHERE churn_flag = 0 AND risk_score >= 5
ORDER BY priority_rank
LIMIT 15;

-- ---------------------------------------------------------------------
-- Q9. Customers whose bill is above the average of their own contract type
--     (window function replaces a correlated subquery)
-- ---------------------------------------------------------------------
SELECT customer_id, contract, monthly_charges, avg_in_contract,
       ROUND(monthly_charges - avg_in_contract, 2) AS above_avg_by
FROM (
    SELECT b.customer_id, b.contract, b.monthly_charges,
           ROUND(AVG(b.monthly_charges) OVER (PARTITION BY b.contract), 2) AS avg_in_contract
    FROM billing b
) x
WHERE monthly_charges > avg_in_contract * 1.25
ORDER BY above_avg_by DESC
LIMIT 10;
