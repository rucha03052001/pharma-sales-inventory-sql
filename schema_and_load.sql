-- SQLite / MySQL-compatible schema. Load the CSVs with your tool's import wizard
-- (SQLite: .mode csv / .import ; MySQL Workbench: Table Data Import Wizard).
DROP TABLE IF EXISTS sales; DROP TABLE IF EXISTS inventory_batches;
DROP TABLE IF EXISTS medicines; DROP TABLE IF EXISTS suppliers;

CREATE TABLE suppliers (SupplierID VARCHAR(10) PRIMARY KEY, SupplierName VARCHAR(80), City VARCHAR(40), AvgLeadDays INT);
CREATE TABLE medicines (MedicineID VARCHAR(10) PRIMARY KEY, MedicineName VARCHAR(60), Category VARCHAR(40),
    UnitPrice DECIMAL(10,2), SupplierID VARCHAR(10), ReorderLevel INT,
    FOREIGN KEY (SupplierID) REFERENCES suppliers(SupplierID));
CREATE TABLE inventory_batches (BatchID VARCHAR(10) PRIMARY KEY, MedicineID VARCHAR(10), QuantityOnHand INT,
    ManufactureDate DATE, ExpiryDate DATE, FOREIGN KEY (MedicineID) REFERENCES medicines(MedicineID));
CREATE TABLE sales (SaleID VARCHAR(12) PRIMARY KEY, SaleDate DATE, MedicineID VARCHAR(10), Quantity INT, Store VARCHAR(20),
    FOREIGN KEY (MedicineID) REFERENCES medicines(MedicineID));
