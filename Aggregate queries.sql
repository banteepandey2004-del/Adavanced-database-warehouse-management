SELECT
    p.product_name,
    SUM(st.quantity_on_hand) AS total_stock
FROM Stock st
JOIN Products p ON st.product_id = p.product_id
GROUP BY p.product_name;

SELECT
    w.warehouse_name,
    SUM(st.quantity_on_hand) AS total_stock
FROM Stock st
JOIN Shelves sh ON st.shelf_id = sh.shelf_id
JOIN Zones z ON sh.zone_id = z.zone_id
JOIN Warehouses w ON z.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_name;

SELECT
    s.supplier_name,
    COUNT(p.product_id) AS total_products
FROM Suppliers s
LEFT JOIN Products p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_name;

SELECT
    s.supplier_name,
    SUM(po.total_amount) AS total_purchase_amount
FROM Purchase_Orders po
JOIN Suppliers s ON po.supplier_id = s.supplier_id
GROUP BY s.supplier_name;

SELECT
    t.technician_name,
    AVG(ml.cost) AS avg_maintenance_cost
FROM Maintenance_Logs ml
JOIN Technicians t ON ml.technician_id = t.technician_id
GROUP BY t.technician_name;

SELECT
    s.supplier_name,
    COUNT(po.po_id) AS total_orders
FROM Suppliers s
JOIN Purchase_Orders po ON s.supplier_id = po.supplier_id
GROUP BY s.supplier_name
HAVING COUNT(po.po_id) >= 1;