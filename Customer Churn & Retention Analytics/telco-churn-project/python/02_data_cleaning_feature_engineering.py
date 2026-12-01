"""STEP 2 - Cleaning, preprocessing and feature creation.

Input : data/raw/Telco-Customer-Churn.csv
Output: data/processed/telco_cleaned.csv
Run   : python 02_data_cleaning_feature_engineering.py
"""
import numpy as np
import pandas as pd
from config import RAW_FILE, CLEAN_FILE

df = pd.read_csv(RAW_FILE)
print("Raw shape:", df.shape)

# ------------------------------------------------------------------
# A. CLEANING
# ------------------------------------------------------------------
# A1. Standardise column names -> snake_case (easier in SQL / Power BI)
df = df.rename(columns={
    "customerID": "customer_id", "SeniorCitizen": "senior_citizen",
    "Partner": "partner", "Dependents": "dependents", "tenure": "tenure_months",
    "PhoneService": "phone_service", "MultipleLines": "multiple_lines",
    "InternetService": "internet_service", "OnlineSecurity": "online_security",
    "OnlineBackup": "online_backup", "DeviceProtection": "device_protection",
    "TechSupport": "tech_support", "StreamingTV": "streaming_tv",
    "StreamingMovies": "streaming_movies", "Contract": "contract",
    "PaperlessBilling": "paperless_billing", "PaymentMethod": "payment_method",
    "MonthlyCharges": "monthly_charges", "TotalCharges": "total_charges",
    "Churn": "churn", "gender": "gender",
})

# A2. Fix TotalCharges: text -> number. 11 blank values belong to customers
#     with tenure = 0 (never billed), so the correct total is 0, not "unknown".
df["total_charges"] = pd.to_numeric(df["total_charges"], errors="coerce")
mask_new = df["total_charges"].isnull() & (df["tenure_months"] == 0)
print("Blank TotalCharges fixed (tenure=0 customers):", mask_new.sum())
df.loc[mask_new, "total_charges"] = 0.0
assert df["total_charges"].isnull().sum() == 0

# A3. Strip stray spaces in text columns
text_cols = df.select_dtypes(include=["object", "string"]).columns
df[text_cols] = df[text_cols].apply(lambda s: s.str.strip())

# A4. Remove duplicates (none expected, but a good professional habit)
before = len(df)
df = df.drop_duplicates(subset="customer_id")
print("Duplicates removed:", before - len(df))

# A5. Make SeniorCitizen readable (0/1 -> No/Yes) like all other columns
df["senior_citizen"] = df["senior_citizen"].map({0: "No", 1: "Yes"})

# ------------------------------------------------------------------
# B. FEATURE ENGINEERING
# ------------------------------------------------------------------
# B1. Numeric churn flag (makes averages = churn rate)
df["churn_flag"] = (df["churn"] == "Yes").astype(int)

# B2. Tenure groups (customer lifecycle stage)
df["tenure_group"] = pd.cut(
    df["tenure_months"], bins=[-1, 12, 24, 48, 72],
    labels=["0-12 months", "13-24 months", "25-48 months", "49-72 months"],
).astype(str)

# B3. Monthly charge segments (Low / Medium / High) using fixed bands
df["charge_segment"] = pd.cut(
    df["monthly_charges"], bins=[0, 35, 70, 200],
    labels=["Low (<=35)", "Medium (35-70)", "High (>70)"],
).astype(str)

# B4. Number of add-on services each customer uses
addon_cols = ["online_security", "online_backup", "device_protection",
              "tech_support", "streaming_tv", "streaming_movies"]
df["num_addon_services"] = (df[addon_cols] == "Yes").sum(axis=1)

# B5. Has internet / has phone
df["has_internet"] = np.where(df["internet_service"] == "No", "No", "Yes")

# B6. Auto-pay customers (bank transfer / credit card automatic)
df["autopay"] = np.where(df["payment_method"].str.contains("automatic"), "Yes", "No")

# B7. Average spend per tenure month (guard against divide-by-zero)
df["avg_monthly_spend"] = np.where(
    df["tenure_months"] > 0, df["total_charges"] / df["tenure_months"], df["monthly_charges"]
).round(2)

# B8. Revenue at risk = monthly revenue of churned customers
df["monthly_revenue_lost"] = np.where(df["churn_flag"] == 1, df["monthly_charges"], 0.0)

# B9. Estimated customer lifetime value so far (what they have paid)
df["lifetime_revenue"] = df["total_charges"]

# ------------------------------------------------------------------
# C. FINAL VALIDATION + SAVE
# ------------------------------------------------------------------
print("Final shape:", df.shape)
print("Nulls left :", int(df.isnull().sum().sum()))
CLEAN_FILE.parent.mkdir(parents=True, exist_ok=True)
df.to_csv(CLEAN_FILE, index=False)
print("Saved ->", CLEAN_FILE)
