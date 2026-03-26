CREATE VIEW vw_current_inventory AS
SELECT
    p.product_id,
    p.product_name,
    p.sku,
    sh.shelf_code,
    z.zone_name,
    w.warehouse_name,
    st.quantity_on_hand
FROM Stock st
JOIN Products p ON st.product_id = p.product_id
JOIN Shelves sh ON st.shelf_id = sh.shelf_id
JOIN Zones z ON sh.zone_id = z.zone_id
JOIN Warehouses w ON z.warehouse_id = w.warehouse_id;

SELECT * FROM vw_current_inventory;

CREATE VIEW vw_low_stock_products AS
SELECT
    p.product_id,
    p.product_name,
    SUM(st.quantity_on_hand) AS total_stock,
    p.reorder_level
FROM Products p
LEFT JOIN Stock st ON p.product_id = st.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level
HAVING SUM(COALESCE(st.quantity_on_hand, 0)) <= p.reorder_level;

SELECT * FROM vw_low_stock_products;

CREATE VIEW vw_equipment_due_for_service AS
SELECT
    equipment_id,
    equipment_name,
    equipment_type,
    next_service_due,
    equipment_status
FROM Equipment
WHERE next_service_due <= CURDATE() + INTERVAL 30 DAY;
