# 💊 Pharmacy Management System

**Author:** Manraj Singh Labana  
**Project Type:** DBMS / Oracle SQL  
**Date Generated:** 2025-11-01

## 📖 Project Description
The Pharmacy Management System manages medicine inventory, prescriptions, sales, supplier orders, and expiry tracking.  
It supports stock management, prescription recording, point-of-sale sales, supplier ordering, and audit logs for compliance.

## 🎯 System Features
- Medicine catalog with categories and batch-level expiry tracking.  
- Inventory management per batch with quantity and expiry_date.  
- Prescription management and dispensing (prescription items).  
- Sales and sales items (POS), with customer info and payments.  
- Supplier orders and receipts for restocking.  
- Alerts for near-expiry medicines and stock below reorder level.  
- Audit logs for critical operations (sales, prescriptions, stock changes).

## 📁 Database Tables (suggested)
- Suppliers
- Medicines, Categories
- Medicine_Batches (batch-level inventory with expiry)
- Inventory (aggregate or pointers to batches)
- Prescriptions, Prescription_Items
- Sales, Sale_Items
- Customers
- Supplier_Orders, Order_Items
- Audit_Log

## ⚙️ How to Run
1. Install Oracle Database or use [Oracle Live SQL](https://livesql.oracle.com/).  
2. Execute scripts in the following order:
   ```sql
   tables.sql
   insert_data.sql
   queries.sql
   ```
3. Verify created tables:
   ```sql
   SELECT table_name FROM user_tables ORDER BY table_name;
   ```

## 🧾 Files in this package
- `README.md` — Project documentation (this file)  
- `tables.sql` — Oracle-compatible table creation script  
- `insert_data.sql` — Sample data to populate the schema  
- `queries.sql` — Useful queries and reports  
- `er_diagram.png` — ER diagram placeholder image

---
