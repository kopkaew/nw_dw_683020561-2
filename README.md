# Northwind Data Warehouse

## เตรียม environment

ใช้ Python 3.12 สำหรับโปรเจกต์นี้

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

## รัน dbt และตรวจ warehouse

```powershell
$env:PYTHONUTF8 = "1"
.\.venv\Scripts\dbt.exe build --profiles-dir .
.\.venv\Scripts\python.exe scripts/check_warehouse.py
```

หรือรัน dbt ด้วย wrapper แบบ `.bat`:

```powershell
.\scripts\run_dbt.bat
.\scripts\run_dbt.bat test
.\.venv\Scripts\python.exe scripts/check_warehouse.py
```

ส่งคำสั่งและ options ให้ dbt ผ่าน wrapper ได้ เช่น:

```powershell
.\scripts\run_dbt.bat build --select dim_shipper fact_sales
```