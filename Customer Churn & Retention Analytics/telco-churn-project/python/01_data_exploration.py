"""STEP 1 - Data exploration.

Goal: understand the raw data BEFORE changing anything.
Run:  python 01_data_exploration.py
"""
import pandas as pd
from config import RAW_FILE

df = pd.read_csv(RAW_FILE)

print("=" * 60)
print("1. SHAPE (rows, columns)")
print(df.shape)

print("\n2. COLUMN NAMES AND DATA TYPES")
print(df.dtypes)

print("\n3. FIRST 5 ROWS")
print(df.head())

print("\n4. MISSING VALUES (NaN)")
print(df.isnull().sum()[df.isnull().sum() > 0] if df.isnull().any().any() else "No NaN values")

print("\n5. DUPLICATE ROWS / DUPLICATE CUSTOMER IDs")
print("Duplicate rows       :", df.duplicated().sum())
print("Duplicate customerID :", df["customerID"].duplicated().sum())

print("\n6. HIDDEN PROBLEM - TotalCharges is text, not numeric. Why?")
converted = pd.to_numeric(df["TotalCharges"], errors="coerce")
bad = df[converted.isnull()]
print("Rows that cannot be converted to a number:", len(bad))
print(bad[["customerID", "tenure", "MonthlyCharges", "TotalCharges", "Churn"]])
print("-> These customers all have tenure = 0 (brand-new customers, not billed yet).")

print("\n7. NUMERIC SUMMARY")
print(df[["tenure", "MonthlyCharges"]].describe().round(2))

print("\n8. CATEGORICAL COLUMNS - unique values")
for col in df.select_dtypes(include=["object", "string"]).columns:
    if col not in ("customerID", "TotalCharges"):
        print(f"{col:18s}: {sorted(df[col].unique())}")

print("\n9. TARGET: CHURN DISTRIBUTION")
print(df["Churn"].value_counts())
print((df["Churn"].value_counts(normalize=True) * 100).round(2).astype(str) + " %")
