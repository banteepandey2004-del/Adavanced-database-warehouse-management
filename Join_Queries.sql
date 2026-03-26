SELECT 
    p.product_id,
    p.product_name,
    p.sku,
    p.unit_price,
    s.supplier_name
FROM Products p
JOIN Suppliers s ON p.supplier_id = s.supplier_id;

SELECT
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.unit_price
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
JOIN Suppliers s ON p.supplier_id = s.supplier_id;

SELECT
    po.po_id,
    po.po_date,
    po.po_status,
    w.warehouse_name,
    u.full_name AS ordered_by,
    s.supplier_name
FROM Purchase_Orders po
JOIN Warehouses w ON po.warehouse_id = w.warehouse_id
JOIN Users u ON po.ordered_by_user_id = u.user_id
JOIN Suppliers s ON po.supplier_id = s.supplier_id;

SELECT
    p.product_name,
    st.quantity_on_hand,
    sh.shelf_code,
    z.zone_name,
    w.warehouse_name
FROM Stock st
JOIN Products p ON st.product_id = p.product_id
JOIN Shelves sh ON st.shelf_id = sh.shelf_id
JOIN Zones z ON sh.zone_id = z.zone_id
JOIN Warehouses w ON z.warehouse_id = w.warehouse_id;

SELECT
    mr.request_id,
    e.equipment_name,
    mr.issue_description,
    mr.priority_level,
    mr.request_status,
    u.full_name AS reported_by
FROM Maintenance_Requests mr
JOIN Equipment e ON mr.equipment_id = e.equipment_id
JOIN Users u ON mr.reported_by_user_id = u.user_id;

