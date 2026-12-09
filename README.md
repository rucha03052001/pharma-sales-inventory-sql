# Pharma Sales and Inventory Analysis (SQL)

## Problem
A pharmacy chain keeps sales, stock and supplier data in separate tables. The owner needs to know what sells, what is about to expire, what to reorder, and which suppliers and stores perform well.

## Data (synthetic)
| Table | Rows | Holds |
|---|---|---|
| `medicines` | 120 | name, category, unit price, supplier, reorder level |
| `suppliers` | 15 | name, city, average lead days |
| `inventory_batches` | 400 | quantity on hand, manufacture and expiry dates |
| `sales` | 8,000 | date, medicine, quantity, store |

Revenue is not stored; it is calculated as `Quantity x UnitPrice` by joining `sales` to `medicines`.

## What the 11 queries do
| # | Question | SQL used |
|---|---|---|
| 1 | Revenue by category | JOIN, GROUP BY, SUM |
| 2 | Top 10 medicines | ORDER BY, LIMIT |
| 3 | Monthly revenue trend | date grouping |
| 4 | Month-over-month growth | CTE, LAG() |
| 5 | Running units for one medicine | SUM() OVER (PARTITION BY ... ORDER BY ...) |
| 6 | Top 3 medicines per category | DENSE_RANK() OVER (PARTITION BY ...) |
| 7 | Batches expiring in 90 days | date filter, JOIN |
| 8 | Reorder alerts | LEFT JOIN, COALESCE, HAVING |
| 9 | Supplier scorecard | multi-table JOIN, COUNT(DISTINCT) |
| 10 | Store vs company average | AVG() OVER () |
| 11 | Reusable medicine summary | CREATE VIEW |

## Key findings
- Dermatology is the top category (about 1.98M revenue); Med-093 (Antibiotic) is the top medicine (about 258K).
- Monthly revenue runs between about 640K and 800K (the last month in the data is partial); August 2025 grew 16.28% over July.
- 67 batches with stock expire within 90 days of 5 Nov 2026.
- Only 2 medicines are under their reorder level; M021 has zero stock.
- Beacon Pharma Distributors earns the most (about 1.18M) but has a 9-day lead time.
- Pune-1 is about 107K above the store average; Mumbai-1 is about 110K below.

See `sample_output.md` for the tables behind these numbers.

## Files
`schema_and_load.sql` (create tables), `analysis_queries.sql` (11 queries), `run_queries.py` (runs everything and saves `results/`), `pharma_query_outputs.xlsx` (every query with its output), `sample_output.md`, four CSVs.

## How to run
```
pip install pandas
python run_queries.py
```
Or create the tables with `schema_and_load.sql` in MySQL, import the CSVs, and run the queries (MySQL date-function changes are noted at the bottom of `analysis_queries.sql`).

> The dataset is synthetic, generated for portfolio purposes.
