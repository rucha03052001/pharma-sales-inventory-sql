"""Loads the CSVs into an in-memory SQLite database, runs every query in analysis_queries.sql,
prints a preview and saves each result to results/query_XX.csv.
Run: pip install pandas  then  python run_queries.py"""
import os, re, sqlite3
import pandas as pd

pd.set_option("display.width", 160)
os.makedirs("results", exist_ok=True)
con = sqlite3.connect(":memory:")
for t in ["suppliers", "medicines", "inventory_batches", "sales"]:
    pd.read_csv(f"{t}.csv").to_sql(t, con, index=False)

sql = open("analysis_queries.sql").read()
n = 0
for stmt in [s for s in sql.split(";") if re.sub(r"--.*", "", s).strip()]:
    lines = stmt.strip().split("\n")
    title = next((l[3:] for l in lines if l.startswith("-- ") and l[3].isdigit()), "Query")
    query = "\n".join(l for l in lines if not l.strip().startswith("--")).strip()
    cur = con.execute(query)
    if cur.description:
        n += 1
        df = pd.DataFrame(cur.fetchall(), columns=[d[0] for d in cur.description])
        df.to_csv(f"results/query_{n:02d}.csv", index=False)
        print(f"\n=== {title} ===\n{df.head(8).to_string(index=False)}\n({len(df)} rows)")
print(f"\nSaved {n} result files in /results")
