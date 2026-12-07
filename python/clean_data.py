
import pandas as pd
from pathlib import Path

# Project paths
BASE_DIR = Path(__file__).resolve().parents[1]
INPUT_FILE = BASE_DIR / "data" / "Sample - Superstore.csv"
OUTPUT_FILE = BASE_DIR / "data" / "superstore_clean.csv"

# Read original dataset (the downloaded file uses Windows encoding)
df = pd.read_csv(INPUT_FILE, encoding="cp1252")

print("Original dataset shape:", df.shape)

# Standardize column names
df.columns = (
    df.columns.str.strip()
    .str.lower()
    .str.replace(" ", "_")
    .str.replace("-", "_")
)

# Convert date columns
df["order_date"] = pd.to_datetime(
    df["order_date"], format="%m/%d/%Y", errors="coerce"
)

df["ship_date"] = pd.to_datetime(
    df["ship_date"], format="%m/%d/%Y", errors="coerce"
)

# Convert postal code to text
df["postal_code"] = df["postal_code"].astype("string")

# Remove duplicate records
before = len(df)
df = df.drop_duplicates()
print("Duplicate rows removed:", before - len(df))

# Check missing values
print("\nMissing values:")
print(df.isnull().sum())

# Check invalid dates
print("\nInvalid order dates:", df["order_date"].isna().sum())
print("Invalid ship dates:", df["ship_date"].isna().sum())

# Remove records with invalid essential fields
df = df.dropna(
    subset=["order_id", "order_date", "sales", "profit"]
)

# Save clean dataset
df.to_csv(OUTPUT_FILE, index=False, encoding="utf-8-sig")

print("\nCleaning completed!")
print("Final dataset shape:", df.shape)
print("Saved to:", OUTPUT_FILE)
