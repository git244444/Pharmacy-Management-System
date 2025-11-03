-- Pharmacy Management System Tables (Oracle SQL compatible)

-- Suppliers
CREATE TABLE Suppliers (
    supplier_id NUMBER PRIMARY KEY,
    supplier_name VARCHAR2(200),
    contact_email VARCHAR2(150),
    phone VARCHAR2(30),
    address VARCHAR2(300)
);

-- Categories
CREATE TABLE Categories (
    category_id NUMBER PRIMARY KEY,
    category_name VARCHAR2(100)
);

-- Medicines (master catalog)
CREATE TABLE Medicines (
    medicine_id NUMBER PRIMARY KEY,
    medicine_name VARCHAR2(200),
    category_id NUMBER REFERENCES Categories(category_id),
    unit VARCHAR2(50) -- e.g., tablet, syrup, ml
);

-- Medicine Batches (batch-level inventory with expiry)
CREATE TABLE Medicine_Batches (
    batch_id NUMBER PRIMARY KEY,
    medicine_id NUMBER REFERENCES Medicines(medicine_id),
    supplier_id NUMBER REFERENCES Suppliers(supplier_id),
    batch_number VARCHAR2(100),
    manufacture_date DATE,
    expiry_date DATE,
    quantity NUMBER,
    purchase_price NUMBER
);

-- Customers (for sales/prescriptions)
CREATE TABLE Customers (
    customer_id NUMBER PRIMARY KEY,
    full_name VARCHAR2(200),
    phone VARCHAR2(30),
    email VARCHAR2(150)
);

-- Prescriptions
CREATE TABLE Prescriptions (
    prescription_id NUMBER PRIMARY KEY,
    customer_id NUMBER REFERENCES Customers(customer_id),
    prescribed_by VARCHAR2(200),
    prescribed_date DATE,
    notes VARCHAR2(1000)
);

CREATE TABLE Prescription_Items (
    prescription_id NUMBER REFERENCES Prescriptions(prescription_id),
    medicine_id NUMBER REFERENCES Medicines(medicine_id),
    dosage VARCHAR2(100),
    duration VARCHAR2(100),
    quantity NUMBER,
    PRIMARY KEY (prescription_id, medicine_id)
);

-- Sales (POS)
CREATE TABLE Sales (
    sale_id NUMBER PRIMARY KEY,
    sale_date DATE,
    customer_id NUMBER REFERENCES Customers(customer_id),
    total_amount NUMBER,
    payment_method VARCHAR2(50)
);

CREATE TABLE Sale_Items (
    sale_id NUMBER REFERENCES Sales(sale_id),
    batch_id NUMBER REFERENCES Medicine_Batches(batch_id),
    medicine_id NUMBER REFERENCES Medicines(medicine_id),
    quantity NUMBER,
    unit_price NUMBER,
    line_total NUMBER,
    PRIMARY KEY (sale_id, batch_id)
);

-- Supplier Orders (purchase orders)
CREATE TABLE Supplier_Orders (
    order_id NUMBER PRIMARY KEY,
    supplier_id NUMBER REFERENCES Suppliers(supplier_id),
    order_date DATE,
    expected_date DATE,
    status VARCHAR2(50)
);

CREATE TABLE Order_Items (
    order_id NUMBER REFERENCES Supplier_Orders(order_id),
    medicine_id NUMBER REFERENCES Medicines(medicine_id),
    quantity NUMBER,
    expected_batch VARCHAR2(100),
    PRIMARY KEY (order_id, medicine_id)
);

-- Audit Log
CREATE TABLE Audit_Log (
    audit_id NUMBER PRIMARY KEY,
    entity VARCHAR2(100),
    entity_id VARCHAR2(100),
    action VARCHAR2(100),
    action_time DATE,
    performed_by VARCHAR2(200),
    details VARCHAR2(1000)
);
