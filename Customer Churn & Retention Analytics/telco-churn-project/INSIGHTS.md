# Business Insights (all numbers calculated from the dataset)

Source: IBM Telco Customer Churn, 7,043 customers. Every figure below was produced by the
Python scripts and re-verified with the SQL queries in `/sql` (both give identical results).
The dataset is a **snapshot** (no calendar dates), so "revenue" = monthly recurring revenue (MRR).

## Headline numbers
| KPI | Value |
|---|---|
| Customers | 7,043 (5,174 retained, 1,869 churned) |
| Churn rate | **26.54%** |
| Total MRR | $456,116.60 |
| MRR lost to churn | **$139,130.85 (30.50% of MRR)**, about $1.67M annualised |
| ARPU | $64.76 (churned $74.44 vs retained $61.27) |
| Avg tenure | churned 18.0 months vs retained 37.6 months |  

Churners pay MORE than retained customers, so churn costs a larger share of revenue (30.5%) than of customers (26.5%).

## 1. Contract type is the strongest driver
- Month-to-month churn: **42.71%**, One year: 11.27%, Two year: 2.83%.
- Month-to-month customers are 55.0% of the base but **88.55% of all churners** and **86.86% of MRR lost**.

## 2. Customers leave early
- 0-12 months churn: **47.44%**; this falls to 28.71% (13-24), 20.39% (25-48), 9.51% (49-72 months).
- The first 12 months hold 31.0% of customers but **55.48% of all churners**.

## 3. Fiber optic is a problem segment
- Fiber optic churn **41.89%** vs DSL 18.96% vs no internet 7.40%.
- Fiber is 69.40% of churners and **$114,300 (82%) of MRR lost**; fiber customers pay $91.50 on average.
- Even within contract types fiber is worst: month-to-month fiber 54.6%, vs month-to-month DSL 32.2%.
- Why fiber churns (price vs service quality vs competitors) cannot be determined from this data.

## 4. Payment method
- Electronic check churn **45.29%** vs 15.2% to 19.1% for the other three methods.
- Month-to-month + Fiber + Electronic check is the worst segment found: 1,307 customers, **60.37% churn**, $68,281.50 MRR lost (49% of all MRR lost).
- Auto-pay customers churn 15.98% vs 34.67% for non-auto-pay. Among month-to-month customers: 33.48% vs 46.52%.

## 5. Support and security services go with lower churn
- Internet customers WITHOUT tech support churn 41.64% vs 15.17% with it. Without online security 41.77% vs 14.61% with it.
- Churn falls steadily as add-on count rises (internet customers): 52.24% (0 add-ons) to 5.28% (6 add-ons). ARPU rises from $58.59 to $99.37.
- Caveat: this is an association, not proof of cause. Engaged customers may simply buy more.

## 6. Demographics
- Senior citizens churn 41.68% vs 23.61%. No partner 32.96% vs 19.66%. No dependents 31.28% vs 15.45%.
- Gender makes no meaningful difference (26.92% vs 26.16%).

## 7. Revenue concentration
- High-bill customers (>$70) generate 70.88% of MRR and churn at 35.36%.
- Three segments (Month-to-month x Fiber / DSL, One year x Fiber) account for 93.02% of MRR lost.

## 8. Rule-based risk score (no machine learning)
Score 0-6 = one point each for: month-to-month, tenure <= 12 months, fiber optic, electronic check, no tech support, no online security.
Actual churn by score: 0 -> 1.92%, 1 -> 6.28%, 2 -> 15.05%, 3 -> 23.00%, 4 -> 40.02%, 5 -> 58.13%, 6 -> 74.45%.
**533 currently active customers score 5-6, representing $41,839.70 MRR** - the retention target list.

## Recommendations (each tied to a finding above)
1. **Contract migration**: offer discounts or perks to move month-to-month customers to 1-year plans (finding 1).
2. **First-year onboarding programme**: check-ins in months 1-12 when almost half of customers leave (finding 2).
3. **Fiber review**: investigate pricing and service quality for fiber customers (finding 3).
4. **Move electronic-check payers to auto-pay** with a small incentive (finding 4).
5. **Bundle tech support / online security** free for 3-6 months for at-risk internet customers, then A/B test it (finding 5).
6. **Proactive outreach to the 533 high-risk active customers**, ranked by monthly charge (finding 8).

## Limitations
- Snapshot data: no time series, no churn dates, no cohort trend over calendar time.
- Findings are correlations. Recommended actions should be A/B tested.
- Segment sizes are large enough to be reliable (SQL filters out groups under 100 customers).
