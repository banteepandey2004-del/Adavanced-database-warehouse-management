SELECT product_name, unit_price
FROM Products
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM Products
);

SELECT supplier_name
FROM Suppliers
WHERE supplier_id IN (
    SELECT supplier_id
    FROM Purchase_Orders
    GROUP BY supplier_id
    HAVING SUM(total_amount) = (
        SELECT MAX(total_sum)
        FROM (
            SELECT SUM(total_amount) AS total_sum
            FROM Purchase_Orders
            GROUP BY supplier_id
        ) x
    )
);

