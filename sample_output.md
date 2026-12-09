# Query outputs (real results from this dataset)

Each block is the output of the matching query in `analysis_queries.sql`. Full outputs are in `results/` and `pharma_query_outputs.xlsx`.

## Query 1: Revenue by medicine category
Dermatology leads, Antacid and Antibiotic follow.

| Category | Revenue | UnitsSold |
|---|---|---|
| Dermatology | 1,983,880.73 | 7129 |
| Antacid | 1,715,724.24 | 5644 |
| Antibiotic | 1,671,570.72 | 7530 |
| Respiratory | 1,399,235.85 | 6640 |
| Cardiac | 1,273,240.45 | 5682 |
| Painkiller | 1,249,020.02 | 7072 |
| Vitamin | 964,674.01 | 4565 |
| Antidiabetic | 717,195.89 | 3891 |

## Query 2: Top 10 medicines by revenue
Med-093 (Antibiotic) is the top seller.

| MedicineName | Category | Revenue |
|---|---|---|
| Med-093 | Antibiotic | 258,320.52 |
| Med-008 | Respiratory | 235,181.25 |
| Med-023 | Cardiac | 208,452.26 |
| Med-056 | Antacid | 190,759.68 |
| Med-039 | Antacid | 186,744.32 |
| Med-007 | Dermatology | 180,979.74 |
| Med-029 | Dermatology | 174,156.48 |
| Med-099 | Cardiac | 172,760.93 |
| Med-102 | Painkiller | 170,239.70 |
| Med-017 | Respiratory | 165,029.29 |

## Query 4: Month-over-month revenue growth (CTE + LAG)
August 2025 grew the most; the first month has no previous month, so growth is blank.

| Month | Revenue | MoMGrowthPct |
|---|---|---|
| 2025-07 | 641,633.43 |  |
| 2025-08 | 746,076.88 | 16.28 |
| 2025-09 | 689,583.52 | -7.57 |
| 2025-10 | 668,395.03 | -3.07 |
| 2025-11 | 681,039.72 | 1.89 |
| 2025-12 | 642,206.68 | -5.70 |
| 2026-01 | 797,453.14 | 24.17 |
| 2026-02 | 665,943.71 | -16.49 |

## Query 6: Top 3 medicines in each category (DENSE_RANK + PARTITION BY)
24 rows: 8 categories x 3 medicines.

| Category | MedicineName | Revenue | RankInCategory |
|---|---|---|---|
| Antacid | Med-056 | 190,759.68 | 1 |
| Antacid | Med-039 | 186,744.32 | 2 |
| Antacid | Med-087 | 157,881.48 | 3 |
| Antibiotic | Med-093 | 258,320.52 | 1 |
| Antibiotic | Med-110 | 158,798.04 | 2 |
| Antibiotic | Med-071 | 152,848.26 | 3 |

## Query 7: Batches expiring within 90 days of 2026-11-05
67 batches still hold stock; the earliest are listed.

| BatchID | MedicineName | QuantityOnHand | ExpiryDate |
|---|---|---|---|
| B0114 | Med-026 | 200 | 2026-11-06 |
| B0236 | Med-039 | 78 | 2026-11-06 |
| B0334 | Med-038 | 292 | 2026-11-07 |
| B0096 | Med-036 | 383 | 2026-11-08 |
| B0173 | Med-005 | 359 | 2026-11-09 |
| B0270 | Med-086 | 115 | 2026-11-09 |

## Query 8: Reorder alerts: stock below reorder level
Only two medicines are under their reorder level; M021 has no stock at all.

| MedicineID | MedicineName | ReorderLevel | TotalStock |
|---|---|---|---|
| M021 | Med-021 | 28 | 0 |
| M091 | Med-091 | 54 | 29 |

## Query 9: Supplier scorecard
Beacon earns the most revenue but has a 9-day lead time.

| SupplierName | AvgLeadDays | Medicines | Revenue |
|---|---|---|---|
| Beacon Pharma Distributors | 9 | 12 | 1,177,602.61 |
| Medico Pharma Distributors | 4 | 12 | 1,143,909.71 |
| Nexa Pharma Distributors | 10 | 13 | 1,116,119.14 |
| Genix Pharma Distributors | 5 | 12 | 1,024,598.56 |
| Healix Pharma Distributors | 3 | 9 | 828,631.39 |
| Firstline Pharma Distributors | 10 | 7 | 763,719.98 |

## Query 10: Store revenue versus company average
Pune-1 is the strongest store, Mumbai-1 the weakest.

| Store | Revenue | VsAverage |
|---|---|---|
| Chennai-1 | 2,152,054.16 | -42,854.22 |
| Delhi-1 | 2,231,673.18 | 36,764.80 |
| Mumbai-1 | 2,085,275.30 | -109,633.08 |
| Pune-1 | 2,302,640.02 | 107,731.64 |
| Pune-2 | 2,202,899.25 | 7,990.87 |
