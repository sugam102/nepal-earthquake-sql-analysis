import re
import sqlite3
import pandas as pd
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

con = sqlite3.connect("data/earthquake.db")

# Split the .sql file into named queries
sql_text = open("sql/analysis.sql").read()
parts = re.split(r"-- name: (\w+)\n", sql_text)
queries = dict(zip(parts[1::2], parts[2::2]))

results = {}
for name, q in queries.items():
    results[name] = pd.read_sql_query(q, con)
    results[name].to_csv(f"outputs/{name}.csv", index=False)
    print(f"\n{name}\n{results[name]}")

def bar(df, x, y, title, fname, horizontal=False):
    fig, ax = plt.subplots(figsize=(8, 5))
    if horizontal:
        ax.barh(df[x].astype(str), df[y], color="#c0392b")
        ax.invert_yaxis()
        ax.set_xlabel("% of buildings with grade 3 damage")
    else:
        ax.bar(df[x].astype(str), df[y], color="#c0392b")
        ax.set_ylabel("% of buildings with grade 3 damage")
    ax.set_title(title, fontweight="bold")
    ax.spines[["top", "right"]].set_visible(False)
    fig.tight_layout()
    fig.savefig(f"charts/{fname}.png", dpi=150)
    plt.close(fig)

bar(results["severe_by_material"], "material", "pct_severe",
    "Severe damage rate by building material", "material", horizontal=True)
bar(results["severe_by_floors"], "floors", "pct_severe",
    "Severe damage rate by number of floors", "floors")
bar(results["severe_by_age"], "age_group", "pct_severe",
    "Severe damage rate by building age (years)", "age")
bar(results["severe_by_region"], "region_id", "pct_severe",
    "Top 10 regions by severe damage rate (anonymised IDs)", "region")

con.close()
print("\nDone. Charts saved in charts/, tables in outputs/")
