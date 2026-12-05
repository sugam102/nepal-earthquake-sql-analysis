import sqlite3
import pandas as pd

values = pd.read_csv("data/raw/train_values.csv")
labels = pd.read_csv("data/raw/train_labels.csv")

df = values.merge(labels, on="building_id", how="inner")
print(f"Rows: {len(df):,} | Columns: {df.shape[1]}")

con = sqlite3.connect("data/earthquake.db")
df.to_sql("buildings", con, if_exists="replace", index=False)
con.close()
print("Saved to data/earthquake.db")
