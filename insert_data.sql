-- Sample data for Pharmacy Management System

-- Suppliers
INSERT INTO Suppliers VALUES (1,'HealthCorp Pharma','sales@healthcorp.com','+911234567800','12, Pharma Street, Mumbai');
INSERT INTO Suppliers VALUES (2,'Medico Suppliers','contact@medico.com','+911234567801','45, Medical Lane, Delhi');

-- Categories
INSERT INTO Categories VALUES (1,'Analgesics');
INSERT INTO Categories VALUES (2,'Antibiotics');
INSERT INTO Categories VALUES (3,'Vitamins');

-- Medicines
INSERT INTO Medicines VALUES (101,'Paracetamol 500mg',1,'tablet');
INSERT INTO Medicines VALUES (102,'Amoxicillin 250mg',2,'capsule');
INSERT INTO Medicines VALUES (103,'Vitamin C 500mg',3,'tablet');

-- Medicine Batches
INSERT INTO Medicine_Batches VALUES (1001,101,1,'BATCH-PARA-001',TO_DATE('2024-01-01','YYYY-MM-DD'),TO_DATE('2026-12-31','YYYY-MM-DD'),500,12.5);
INSERT INTO Medicine_Batches VALUES (1002,102,2,'BATCH-AMOX-010',TO_DATE('2025-02-01','YYYY-MM-DD'),TO_DATE('2026-02-01','YYYY-MM-DD'),200,25);
INSERT INTO Medicine_Batches VALUES (1003,103,1,'BATCH-VITC-05',TO_DATE('2024-06-01','YYYY-MM-DD'),TO_DATE('2025-12-01','YYYY-MM-DD'),150,8);

-- Customers
INSERT INTO Customers VALUES (201,'Ravi Kumar','+919876543210','ravi@example.com');
INSERT INTO Customers VALUES (202,'Sita Sharma','+919876543211','sita@example.com');

-- Prescriptions
INSERT INTO Prescriptions VALUES (3001,201,'Dr. Amit',TO_DATE('2025-10-20','YYYY-MM-DD'),'Take after meals');
INSERT INTO Prescriptions VALUES (3002,202,'Dr. Meera',TO_DATE('2025-10-22','YYYY-MM-DD'),'Two times a day');

-- Prescription Items
INSERT INTO Prescription_Items VALUES (3001,101,'500mg, 1 tablet','5 days',10);
INSERT INTO Prescription_Items VALUES (3001,103,'500mg, 1 tablet','7 days',7);
INSERT INTO Prescription_Items VALUES (3002,102,'250mg, 1 capsule','5 days',10);

-- Sales
INSERT INTO Sales VALUES (4001,TO_DATE('2025-10-21','YYYY-MM-DD'),201,125, 'Cash');
INSERT INTO Sales VALUES (4002,TO_DATE('2025-10-22','YYYY-MM-DD'),202,250, 'Card');

-- Sale Items
INSERT INTO Sale_Items VALUES (4001,1001,101,2,15,30);
INSERT INTO Sale_Items VALUES (4002,1002,102,4,30,120);
INSERT INTO Sale_Items VALUES (4002,1003,103,5,10,50);

-- Supplier Orders
INSERT INTO Supplier_Orders VALUES (5001,1,TO_DATE('2025-10-01','YYYY-MM-DD'),TO_DATE('2025-10-10','YYYY-MM-DD'),'Received');
INSERT INTO Order_Items VALUES (5001,101,100,'BATCH-PARA-002');

-- Audit Log
INSERT INTO Audit_Log VALUES (1,'Sales','4001','Created',TO_DATE('2025-10-21','YYYY-MM-DD'),'System','Sale recorded at POS');
INSERT INTO Audit_Log VALUES (2,'Medicine_Batches','1003','Expiry check',TO_DATE('2025-10-01','YYYY-MM-DD'),'System','Batch near expiry flagged');
