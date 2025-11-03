-- Useful queries for Pharmacy Management System (Oracle SQL)

-- 1. List medicines near expiry (within 90 days)
SELECT mb.batch_id, m.medicine_name, mb.expiry_date, mb.quantity
FROM Medicine_Batches mb
JOIN Medicines m ON mb.medicine_id = m.medicine_id
WHERE mb.expiry_date <= (SYSDATE + 90)
ORDER BY mb.expiry_date;

-- 2. Current stock per medicine (sum of batches)
SELECT m.medicine_id, m.medicine_name, SUM(mb.quantity) AS total_quantity
FROM Medicines m
JOIN Medicine_Batches mb ON m.medicine_id = mb.medicine_id
GROUP BY m.medicine_id, m.medicine_name;

-- 3. Sales report for date range
SELECT s.sale_date, c.full_name, si.medicine_id, si.quantity, si.line_total
FROM Sales s
JOIN Sale_Items si ON s.sale_id = si.sale_id
JOIN Customers c ON s.customer_id = c.customer_id
WHERE s.sale_date BETWEEN TO_DATE('2025-10-01','YYYY-MM-DD') AND TO_DATE('2025-10-31','YYYY-MM-DD');

-- 4. Prescriptions dispensed but not fully sold (compare prescribed qty vs sold qty)
SELECT p.prescription_id, p.customer_id, pi.medicine_id, pi.quantity AS prescribed_qty,
       NVL(SUM(si.quantity),0) AS sold_qty
FROM Prescriptions p
JOIN Prescription_Items pi ON p.prescription_id = pi.prescription_id
LEFT JOIN Sale_Items si ON pi.medicine_id = si.medicine_id
GROUP BY p.prescription_id, p.customer_id, pi.medicine_id, pi.quantity
HAVING NVL(SUM(si.quantity),0) < pi.quantity;

-- 5. Supplier order status
SELECT so.order_id, s.supplier_name, so.order_date, so.status
FROM Supplier_Orders so
JOIN Suppliers s ON so.supplier_id = s.supplier_id;
