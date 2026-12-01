"""Runs the full Python pipeline in order (steps 1-4).
Run from the python folder:  python run_all.py
Note: step 4 needs MySQL. Set MYSQL_* environment variables first.
"""
import subprocess
import sys

STEPS = [
    "01_data_exploration.py",
    "02_data_cleaning_feature_engineering.py",
    "03_eda_analysis_visuals.py",
    "04_load_to_mysql.py",
]
for step in STEPS:
    print(f"\n>>> Running {step}")
    subprocess.run([sys.executable, step], check=True)
print("\nPipeline finished. Now run sql/07_views_for_powerbi.sql in MySQL.")
