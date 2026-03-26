SELECT
    YEAR(po_date) AS order_year,
    MONTH(po_date) AS order_month,
    SUM(total_amount) AS total_purchase_amount
FROM Purchase_Orders
GROUP BY YEAR(po_date), MONTH(po_date)
ORDER BY order_year, order_month;
use warehouse_management;
SELECT
    p.product_id,
    p.product_name,
    p.reorder_level,
    COALESCE(SUM(st.quantity_on_hand), 0) AS total_stock
FROM Products p
LEFT JOIN Stock st ON p.product_id = st.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level
HAVING COALESCE(SUM(st.quantity_on_hand), 0) <= p.reorder_level;

SELECT
    s.supplier_name,
    SUM(po.total_amount) AS total_purchase_value
FROM Suppliers s
JOIN Purchase_Orders po ON s.supplier_id = po.supplier_id
GROUP BY s.supplier_name
ORDER BY total_purchase_value DESC
LIMIT 5;

SELECT
    w.warehouse_name,
    z.zone_name,
    sh.shelf_code,
    sh.shelf_capacity,
    COALESCE(SUM(st.quantity_on_hand), 0) AS current_load
FROM Shelves sh
JOIN Zones z ON sh.zone_id = z.zone_id
JOIN Warehouses w ON z.warehouse_id = w.warehouse_id
LEFT JOIN Stock st ON sh.shelf_id = st.shelf_id
GROUP BY w.warehouse_name, z.zone_name, sh.shelf_code, sh.shelf_capacity;

SELECT
    e.equipment_name,
    SUM(ml.cost) AS total_maintenance_cost,
    SUM(ml.downtime_hours) AS total_downtime
FROM Equipment e
JOIN Maintenance_Requests mr ON e.equipment_id = mr.equipment_id
JOIN Maintenance_Logs ml ON mr.request_id = ml.request_id
GROUP BY e.equipment_name
ORDER BY total_maintenance_cost DESC;