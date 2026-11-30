"""
Week 1 - Load the Online Retail II dataset into a SQLite database.

Before running:
  1. Download "online_retail_II.xlsx" from the UCI Machine Learning Repository
     (search "Online Retail II UCI") and put it in a folder called data/
  2. Install packages:  pip install pandas openpyxl

Run:  python load_data.py
Result: data/retail.db with one table called "transactions"
"""

import sqlite3
from pathlib import Path

import pandas as pd

DATA_DIR = Path("data")
EXCEL_FILE = DATA_DIR / "online_retail_II.xlsx"
DB_FILE = DATA_DIR / "retail.db"

# The Excel file has two sheets (2009-2010 and 2010-2011). Read both.
print("Reading Excel file (this can take a couple of minutes)...")
sheets = pd.read_excel(EXCEL_FILE, sheet_name=None)
df = pd.concat(sheets.values(), ignore_index=True)

# Tidy column names so they're easy to use in SQL (no spaces, lowercase)
df.columns = (
    df.columns.str.strip()
    .str.lower()
    .str.replace(" ", "_")
)
# Expected columns: invoice, stockcode, description, quantity,
#                   invoicedate, price, customer_id, country

# Store dates as text in a SQL-friendly format
df["invoicedate"] = pd.to_datetime(df["invoicedate"]).dt.strftime("%Y-%m-%d %H:%M:%S")

print(f"Loaded {len(df):,} rows. Columns: {list(df.columns)}")

with sqlite3.connect(DB_FILE) as conn:
    df.to_sql("transactions", conn, if_exists="replace", index=False)

print(f"Saved to {DB_FILE}, table 'transactions'")
