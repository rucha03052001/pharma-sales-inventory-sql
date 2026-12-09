"""Generates synthetic pharmacy data: medicines, suppliers, inventory batches, sales."""
import numpy as np, pandas as pd
rng = np.random.default_rng(11)

suppliers = pd.DataFrame({
    "SupplierID": [f"SUP{i:02d}" for i in range(1, 16)],
    "SupplierName": [f"{n} Pharma Distributors" for n in ["Apex","Beacon","Cura","Dhanvantari","Elixir","Firstline","Genix","Healix","Ivy","Jivan","Keystone","Lifeline","Medico","Nexa","Optima"]],
    "City": rng.choice(["Pune","Mumbai","Delhi","Chennai","Hyderabad"], 15),
    "AvgLeadDays": rng.integers(2, 12, 15),
})
cats = ["Antibiotic","Painkiller","Antacid","Vitamin","Antidiabetic","Cardiac","Respiratory","Dermatology"]
medicines = pd.DataFrame({
    "MedicineID": [f"M{i:03d}" for i in range(1, 121)],
    "MedicineName": [f"Med-{i:03d}" for i in range(1, 121)],
    "Category": rng.choice(cats, 120),
    "UnitPrice": np.round(rng.uniform(5, 450, 120), 2),
    "SupplierID": rng.choice(suppliers["SupplierID"], 120),
    "ReorderLevel": rng.integers(20, 80, 120),
})
b = 400
inventory = pd.DataFrame({
    "BatchID": [f"B{i:04d}" for i in range(1, b+1)],
    "MedicineID": rng.choice(medicines["MedicineID"], b),
    "QuantityOnHand": rng.integers(0, 400, b),
    "ManufactureDate": (pd.to_datetime("2025-01-01") + pd.to_timedelta(rng.integers(0, 365, b), unit="D")).date,
})
inventory["ExpiryDate"] = (pd.to_datetime(inventory["ManufactureDate"]) + pd.to_timedelta(rng.integers(300, 900, b), unit="D")).dt.date
n = 8000
sales = pd.DataFrame({
    "SaleID": [f"SL{100000+i}" for i in range(n)],
    "SaleDate": (pd.to_datetime("2025-07-01") + pd.to_timedelta(rng.integers(0, 480, n), unit="D")).date,
    "MedicineID": rng.choice(medicines["MedicineID"], n),
    "Quantity": rng.integers(1, 12, n),
    "Store": rng.choice(["Pune-1","Pune-2","Mumbai-1","Delhi-1","Chennai-1"], n),
})
medicines.to_csv("medicines.csv", index=False); suppliers.to_csv("suppliers.csv", index=False)
inventory.to_csv("inventory_batches.csv", index=False); sales.to_csv("sales.csv", index=False)
print("medicines", len(medicines), "suppliers", len(suppliers), "batches", len(inventory), "sales", len(sales))
