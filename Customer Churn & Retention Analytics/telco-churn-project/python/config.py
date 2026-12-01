"""Central configuration: file paths and MySQL connection settings.

Edit the MySQL values below, or (recommended) set them as environment
variables so that your password never ends up on GitHub.
"""
import os
from pathlib import Path

# ---------- Paths ----------
BASE_DIR = Path(__file__).resolve().parent.parent
RAW_FILE = BASE_DIR / "data" / "raw" / "Telco-Customer-Churn.csv"
CLEAN_FILE = BASE_DIR / "data" / "processed" / "telco_cleaned.csv"
IMAGES_DIR = BASE_DIR / "images"

# ---------- MySQL ----------
MYSQL_USER = os.getenv("MYSQL_USER", "root")
MYSQL_PASSWORD = os.getenv("MYSQL_PASSWORD", "1234")
MYSQL_HOST = os.getenv("MYSQL_HOST", "localhost")
MYSQL_PORT = os.getenv("MYSQL_PORT", "3306")
MYSQL_DB = os.getenv("MYSQL_DB", "telco_churn")
