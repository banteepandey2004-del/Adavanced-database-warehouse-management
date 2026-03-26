SELECT product_name, unit_price
FROM Products
WHERE unit_price BETWEEN 100 AND 400;

SELECT product_name
FROM Products
WHERE product_name LIKE 'B%';

SELECT po_id, po_status, po_date
FROM Purchase_Orders
WHERE po_status IN ('PENDING', 'APPROVED');

SELECT equipment_name, next_service_due
FROM Equipment
WHERE next_service_due <= '2025-08-01';