import pandas as pd

df = pd.read_csv("data/raw/data.csv")

# Clean column names
df.columns = [c.strip().lower() for c in df.columns]

print("=" * 50)
print("1. SHAPE")
print("=" * 50)
print(f"Rows: {df.shape[0]}, Columns: {df.shape[1]}")

print("\n" + "=" * 50)
print("2. DATA TYPES")
print("=" * 50)
print(df.dtypes)

print("\n" + "=" * 50)
print("3. MISSING VALUES (nulls)")
print("=" * 50)
print(df.isnull().sum())

print("\n" + "=" * 50)
print("4. '?' SENTINEL VALUES")
print("=" * 50)
for col in df.columns:
    count = (df[col].astype(str).str.strip() == "?").sum()
    if count > 0:
        print(f"  {col}: {count} '?' values")

print("\n" + "=" * 50)
print("5. DUPLICATE ROWS")
print("=" * 50)
print(f"Duplicates: {df.duplicated().sum()}")

print("\n" + "=" * 50)
print("6. BASIC STATISTICS")
print("=" * 50)
print(df.describe())

print("\n" + "=" * 50)
print("7. UNIQUE VALUES PER COLUMN")
print("=" * 50)
for col in df.columns:
    print(f"  {col}: {df[col].nunique()} unique values")