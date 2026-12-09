-- Pharma analysis queries (SQLite syntax, MySQL notes at bottom)

-- 1. Revenue by medicine category
SELECT m.Category, SUM(s.Quantity * m.UnitPrice) AS Revenue, SUM(s.Quantity) AS UnitsSold
FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID
GROUP BY m.Category ORDER BY Revenue DESC;

-- 2. Top 10 medicines by revenue
SELECT m.MedicineName, m.Category, ROUND(SUM(s.Quantity * m.UnitPrice), 2) AS Revenue
FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID
GROUP BY m.MedicineID, m.MedicineName, m.Category ORDER BY Revenue DESC LIMIT 10;

-- 3. Monthly revenue trend
SELECT strftime('%Y-%m', s.SaleDate) AS Month, ROUND(SUM(s.Quantity * m.UnitPrice), 2) AS Revenue
FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID
GROUP BY Month ORDER BY Month;

-- 4. Month-over-month growth (CTE + LAG window function)
WITH monthly AS (
  SELECT strftime('%Y-%m', s.SaleDate) AS Month, SUM(s.Quantity * m.UnitPrice) AS Revenue
  FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID GROUP BY Month)
SELECT Month, ROUND(Revenue, 2) AS Revenue,
       ROUND(100.0 * (Revenue - LAG(Revenue) OVER (ORDER BY Month)) / LAG(Revenue) OVER (ORDER BY Month), 2) AS MoMGrowthPct
FROM monthly ORDER BY Month;

-- 5. Running total of units sold per medicine (PARTITION BY + ORDER BY inside OVER)
SELECT MedicineID, SaleDate, Quantity,
       SUM(Quantity) OVER (PARTITION BY MedicineID ORDER BY SaleDate, SaleID) AS RunningUnits
FROM sales WHERE MedicineID = 'M001' ORDER BY SaleDate;

-- 6. Rank medicines within each category by revenue
WITH rev AS (
  SELECT m.Category, m.MedicineName, SUM(s.Quantity * m.UnitPrice) AS Revenue
  FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID GROUP BY m.Category, m.MedicineName)
SELECT * FROM (SELECT Category, MedicineName, ROUND(Revenue,2) AS Revenue,
       DENSE_RANK() OVER (PARTITION BY Category ORDER BY Revenue DESC) AS RankInCategory FROM rev)
WHERE RankInCategory <= 3 ORDER BY Category, RankInCategory;

-- 7. Batches expiring within 90 days of a reference date, with stock still on hand
SELECT b.BatchID, m.MedicineName, b.QuantityOnHand, b.ExpiryDate
FROM inventory_batches b JOIN medicines m ON m.MedicineID = b.MedicineID
WHERE b.ExpiryDate BETWEEN '2026-11-05' AND date('2026-11-05', '+90 days') AND b.QuantityOnHand > 0
ORDER BY b.ExpiryDate;

-- 8. Reorder alerts: total stock below reorder level
SELECT m.MedicineID, m.MedicineName, m.ReorderLevel, COALESCE(SUM(b.QuantityOnHand), 0) AS TotalStock
FROM medicines m LEFT JOIN inventory_batches b ON b.MedicineID = m.MedicineID
GROUP BY m.MedicineID, m.MedicineName, m.ReorderLevel
HAVING TotalStock < m.ReorderLevel ORDER BY (m.ReorderLevel - TotalStock) DESC;

-- 9. Supplier scorecard: medicines supplied, revenue generated, lead time
SELECT su.SupplierName, su.AvgLeadDays, COUNT(DISTINCT m.MedicineID) AS Medicines,
       ROUND(SUM(s.Quantity * m.UnitPrice), 2) AS Revenue
FROM suppliers su JOIN medicines m ON m.SupplierID = su.SupplierID
LEFT JOIN sales s ON s.MedicineID = m.MedicineID
GROUP BY su.SupplierID, su.SupplierName, su.AvgLeadDays ORDER BY Revenue DESC;

-- 10. Store performance vs company average
WITH store_rev AS (
  SELECT s.Store, SUM(s.Quantity * m.UnitPrice) AS Revenue
  FROM sales s JOIN medicines m ON m.MedicineID = s.MedicineID GROUP BY s.Store)
SELECT Store, ROUND(Revenue,2) AS Revenue, ROUND(Revenue - AVG(Revenue) OVER (), 2) AS VsAverage FROM store_rev;

-- 11. Reusable view: medicine sales summary
DROP VIEW IF EXISTS vw_medicine_summary;
CREATE VIEW vw_medicine_summary AS
SELECT m.MedicineID, m.MedicineName, m.Category, SUM(s.Quantity) AS UnitsSold, ROUND(SUM(s.Quantity * m.UnitPrice), 2) AS Revenue
FROM medicines m LEFT JOIN sales s ON s.MedicineID = m.MedicineID GROUP BY m.MedicineID, m.MedicineName, m.Category;
SELECT * FROM vw_medicine_summary ORDER BY Revenue DESC LIMIT 10;

-- MySQL: replace strftime('%Y-%m', x) with DATE_FORMAT(x, '%Y-%m'), and date(d,'+90 days') with DATE_ADD(d, INTERVAL 90 DAY).
