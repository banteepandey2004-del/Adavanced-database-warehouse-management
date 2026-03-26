SELECT * FROM Products;

SELECT product_name, unit_price
FROM Products;

SELECT product_name, unit_price
FROM Products
WHERE unit_price > 200;

SELECT supplier_name, country
FROM Suppliers
WHERE supplier_status = 'ACTIVE';

SELECT product_name, unit_price
FROM Products
ORDER BY unit_price DESC;

UPDATE Products
SET unit_price = 325.00
WHERE product_id = 2;

DELETE FROM Maintenance_Requests
WHERE request_id = 2;