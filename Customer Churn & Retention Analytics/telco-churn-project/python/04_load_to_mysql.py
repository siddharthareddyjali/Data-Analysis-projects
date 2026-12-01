"""STEP 4 - Load the cleaned data into MySQL.

1. Runs sql/01_create_database_and_tables.sql (creates DB + 4 empty tables)
2. Splits the cleaned CSV into 4 DataFrames (one per table)
3. Inserts them and verifies the row counts

Before running:  pip install sqlalchemy pymysql
Run           :  python 04_load_to_mysql.py
"""
import pandas as pd
from sqlalchemy import create_engine, text
from config import (CLEAN_FILE, BASE_DIR, MYSQL_USER, MYSQL_PASSWORD,
                    MYSQL_HOST, MYSQL_PORT, MYSQL_DB)

# ---- 1. Create database and tables from the .sql file ----
server = create_engine(f"mysql+pymysql://{MYSQL_USER}:{MYSQL_PASSWORD}@{MYSQL_HOST}:{MYSQL_PORT}/")
ddl = (BASE_DIR / "sql" / "01_create_database_and_tables.sql").read_text()
statements = [s.strip() for s in ddl.split(";") if s.strip()]
with server.begin() as conn:
    for stmt in statements:
        # drop pure-comment lines so a statement that starts with comments still runs
        lines = [l for l in stmt.splitlines() if not l.strip().startswith("--")]
        clean_stmt = "\n".join(lines).strip()
        if clean_stmt:
            conn.execute(text(clean_stmt))
print("Database and tables created.")

# ---- 2. Split the cleaned file into one DataFrame per table ----
df = pd.read_csv(CLEAN_FILE)
tables = {
    "customers": ["customer_id", "gender", "senior_citizen", "partner", "dependents"],
    "services": ["customer_id", "phone_service", "multiple_lines", "internet_service",
                 "online_security", "online_backup", "device_protection", "tech_support",
                 "streaming_tv", "streaming_movies", "has_internet", "num_addon_services"],
    "billing": ["customer_id", "tenure_months", "tenure_group", "contract",
                "paperless_billing", "payment_method", "autopay", "monthly_charges",
                "total_charges", "charge_segment", "avg_monthly_spend", "lifetime_revenue"],
    "churn_status": ["customer_id", "churn", "churn_flag", "monthly_revenue_lost"],
}

# ---- 3. Insert (parents first, because of the foreign keys) ----
engine = create_engine(
    f"mysql+pymysql://{MYSQL_USER}:{MYSQL_PASSWORD}@{MYSQL_HOST}:{MYSQL_PORT}/{MYSQL_DB}")
for name, cols in tables.items():
    df[cols].to_sql(name, engine, if_exists="append", index=False, chunksize=1000)
    print(f"Loaded {len(df):,} rows -> {name}")

# ---- 4. Verify ----
with engine.connect() as conn:
    for name in tables:
        n = conn.execute(text(f"SELECT COUNT(*) FROM {name}")).scalar()
        print(f"  {name:13s}: {n:,} rows in MySQL")
        assert n == len(df), f"Row count mismatch in {name}"
print("Load complete and verified.")
