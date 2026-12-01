"""STEP 3 - Exploratory analysis and visuals (Pandas + Matplotlib + Seaborn).

Input : data/processed/telco_cleaned.csv
Output: charts in /images and a findings summary printed to the console.
Run   : python 03_eda_analysis_visuals.py
"""
import matplotlib
matplotlib.use("Agg")          # lets the script run without a display window
import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
import seaborn as sns
from config import CLEAN_FILE, IMAGES_DIR

IMAGES_DIR.mkdir(exist_ok=True)
sns.set_theme(style="whitegrid", palette="deep")
df = pd.read_csv(CLEAN_FILE)


def churn_rate_by(col):
    """Return customers, churners and churn rate % for each value of `col`."""
    out = df.groupby(col).agg(customers=("customer_id", "count"),
                              churned=("churn_flag", "sum"))
    out["churn_rate_pct"] = (out["churned"] / out["customers"] * 100).round(2)
    return out.sort_values("churn_rate_pct", ascending=False)


def save(name):
    plt.tight_layout()
    plt.savefig(IMAGES_DIR / name, dpi=150)
    plt.close()


# ---------------- Headline KPIs ----------------
total = len(df)
churned = int(df["churn_flag"].sum())
print("=" * 60, "\nHEADLINE KPIs")
print(f"Total customers        : {total:,}")
print(f"Churned customers      : {churned:,}  ({churned / total:.2%})")
print(f"Monthly revenue (MRR)  : ${df['monthly_charges'].sum():,.2f}")
print(f"Monthly revenue lost   : ${df['monthly_revenue_lost'].sum():,.2f} "
      f"({df['monthly_revenue_lost'].sum() / df['monthly_charges'].sum():.2%} of MRR)")
print(f"Avg monthly charge     : churned ${df.loc[df.churn_flag==1,'monthly_charges'].mean():.2f} "
      f"vs retained ${df.loc[df.churn_flag==0,'monthly_charges'].mean():.2f}")
print(f"Avg tenure (months)    : churned {df.loc[df.churn_flag==1,'tenure_months'].mean():.1f} "
      f"vs retained {df.loc[df.churn_flag==0,'tenure_months'].mean():.1f}")

# ---------------- Churn rate by segment ----------------
segments = ["contract", "internet_service", "payment_method", "tenure_group",
            "senior_citizen", "partner", "dependents", "paperless_billing",
            "tech_support", "online_security", "charge_segment", "num_addon_services",
            "autopay", "gender"]
for col in segments:
    print(f"\nCHURN RATE BY {col.upper()}")
    print(churn_rate_by(col))

# ---------------- Chart 1: churn distribution ----------------
plt.figure(figsize=(5, 5))
counts = df["churn"].value_counts()
plt.pie(counts, labels=counts.index, autopct="%1.1f%%", startangle=90,
        colors=["#4C9F70", "#D1495B"], wedgeprops={"width": 0.45})
plt.title("Customer Churn Distribution")
save("01_churn_distribution.png")

# ---------------- Chart 2-5: churn rate by key dimensions ----------------
for i, (col, title) in enumerate([
        ("contract", "Churn Rate by Contract Type"),
        ("internet_service", "Churn Rate by Internet Service"),
        ("payment_method", "Churn Rate by Payment Method"),
        ("tenure_group", "Churn Rate by Tenure Group")], start=2):
    data = churn_rate_by(col).reset_index()
    if col == "tenure_group":
        data = data.sort_values("tenure_group")
    plt.figure(figsize=(8, 4.5))
    ax = sns.barplot(data=data, y=col, x="churn_rate_pct", color="#D1495B")
    ax.bar_label(ax.containers[0], fmt="%.1f%%", padding=3)
    ax.axvline(churned / total * 100, color="black", ls="--", lw=1, label="Overall churn")
    ax.set_xlabel("Churn rate (%)"); ax.set_ylabel(""); ax.set_title(title); ax.legend()
    save(f"{i:02d}_{col}_churn.png")

# ---------------- Chart 6: tenure distribution ----------------
plt.figure(figsize=(8, 4.5))
sns.histplot(data=df, x="tenure_months", hue="churn", bins=36, multiple="stack",
             palette={"No": "#4C9F70", "Yes": "#D1495B"})
plt.title("Tenure Distribution: Churned vs Retained")
save("06_tenure_distribution.png")

# ---------------- Chart 7: monthly charges boxplot ----------------
plt.figure(figsize=(6, 4.5))
sns.boxplot(data=df, x="churn", y="monthly_charges",
            palette={"No": "#4C9F70", "Yes": "#D1495B"}, hue="churn", legend=False)
plt.title("Monthly Charges by Churn Status")
save("07_monthly_charges_boxplot.png")

# ---------------- Chart 8: contract x internet heatmap ----------------
pivot = df.pivot_table(index="contract", columns="internet_service",
                       values="churn_flag", aggfunc="mean") * 100
plt.figure(figsize=(7, 4))
sns.heatmap(pivot, annot=True, fmt=".1f", cmap="Reds", cbar_kws={"label": "Churn %"})
plt.yticks(rotation=0); plt.ylabel(""); plt.xlabel("Internet service")
plt.title("Churn Rate (%): Contract x Internet Service")
save("08_contract_internet_heatmap.png")

# ---------------- Chart 9: add-on services vs churn (internet customers only) --------
# Customers with NO internet cannot buy add-ons and churn very little, so they would
# distort this chart. We therefore keep only customers who have internet service.
net = df[df["has_internet"] == "Yes"]
data = (net.groupby("num_addon_services")["churn_flag"].mean() * 100).round(2).reset_index()
print("\nCHURN RATE BY ADD-ON COUNT (internet customers only)\n", data)
plt.figure(figsize=(8, 4.5))
ax = sns.barplot(data=data, x="num_addon_services", y="churn_flag", color="#2E86AB")
ax.bar_label(ax.containers[0], fmt="%.1f%%", padding=3)
ax.set_xlabel("Number of add-on services"); ax.set_ylabel("Churn rate (%)")
ax.set_title("Add-on Services vs Churn (internet customers only)")
save("09_addon_services_churn.png")

# ---------------- Chart 10: correlation heatmap ----------------
num = df[["tenure_months", "monthly_charges", "total_charges",
          "num_addon_services", "churn_flag"]]
plt.figure(figsize=(6, 5))
sns.heatmap(num.corr(), annot=True, fmt=".2f", cmap="coolwarm", center=0)
plt.title("Correlation of Numeric Features")
save("10_correlation_heatmap.png")

print("\nCharts saved to:", IMAGES_DIR)
