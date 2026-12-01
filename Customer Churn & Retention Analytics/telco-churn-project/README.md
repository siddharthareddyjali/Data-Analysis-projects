# Customer Churn & Retention Analytics (IBM Telco Dataset)

End-to-end analytics project: Python (Pandas, NumPy, Matplotlib, Seaborn) for cleaning and analysis,
MySQL for storage and SQL analysis, and Power BI for a 3-page interactive dashboard.

## Key findings (calculated from the data, see INSIGHTS.md)
- Churn rate is **26.54%** (1,869 of 7,043 customers).
- **$139,130.85 of $456,116.60 monthly recurring revenue (30.5%) was lost to churn.**
- Month-to-month contracts churn at **42.71%** and make up **88.55%** of all churners.
- Customers in their first 12 months churn at **47.44%**.

## Project structure
```
telco-churn-project/
├── data/
│   ├── raw/                  Telco-Customer-Churn.csv (original, untouched)
│   └── processed/            telco_cleaned.csv (output of step 2)
├── python/                   Steps 1-4 + shared config
│   ├── config.py
│   ├── 01_data_exploration.py
│   ├── 02_data_cleaning_feature_engineering.py
│   ├── 03_eda_analysis_visuals.py
│   └── 04_load_to_mysql.py
├── sql/
│   ├── 01_create_database_and_tables.sql
│   ├── 02_data_validation.sql
│   ├── 03_customer_analysis.sql
│   ├── 04_churn_analysis.sql
│   ├── 05_revenue_analysis.sql
│   ├── 06_advanced_ctes_window_functions.sql
│   ├── 07_views_for_powerbi.sql
│   └── outputs/              Tested query results
├── powerbi/
│   ├── POWERBI_GUIDE.md      Step-by-step dashboard build
│   ├── dax_measures.dax      All DAX measures
│   ├── theme.json            Colour theme
│   └── screenshots/          Save dashboard screenshots here
├── images/                   10 charts from the EDA script
├── INSIGHTS.md               Business findings and recommendations
├── requirements.txt
└── .gitignore
```

## How to run (in this order)
1. Install packages: `pip install -r requirements.txt`
2. Download `Telco-Customer-Churn.csv` from https://github.com/IBM/telco-customer-churn-on-icp4d/blob/master/data/Telco-Customer-Churn.csv and save it to `data/raw/`.
3. Explore: `cd python && python 01_data_exploration.py`
4. Clean and engineer features: `python 02_data_cleaning_feature_engineering.py`
5. Charts and EDA: `python 03_eda_analysis_visuals.py`
6. Set your MySQL credentials as environment variables (do not hard-code passwords):
   - Windows PowerShell: `$env:MYSQL_USER="root"; $env:MYSQL_PASSWORD="yourpassword"`
   - macOS/Linux: `export MYSQL_USER=root MYSQL_PASSWORD=yourpassword`
7. Load into MySQL: `python 04_load_to_mysql.py`
8. Create the Power BI views: run `sql/07_views_for_powerbi.sql` in MySQL Workbench. **Run this after step 7**, because step 7 recreates the tables and drops the views.
9. Run the analysis queries `sql/02` to `sql/06` in MySQL Workbench (Ctrl+Shift+Enter runs a whole file).
10. Build the dashboard by following `powerbi/POWERBI_GUIDE.md`.

## Design decisions
- **Normalised schema**: four tables (customers, services, billing, churn_status) linked by `customer_id`, with foreign keys.
- **Data fix**: 11 customers with tenure 0 have blank `TotalCharges`. They are new customers who have not been billed, so the value is set to 0, not dropped.
- **"Revenue" means MRR**: the dataset has no dates, so it is a snapshot. Lifetime revenue is the sum of `total_charges`.
- **Risk score is rule-based**, not machine learning. It adds one point for each churn driver found in the analysis. Its validity is checked in SQL (file 06, Q8a): churn rises from 1.9% at score 0 to 74.5% at score 6.
- **Add-on analysis uses internet customers only**, because customers without internet cannot buy add-ons and would distort the result.

## Limitations
The data is a single snapshot with no time series, so trends over time cannot be shown. Findings are associations, not proven causes. Recommended actions should be tested with A/B experiments.
