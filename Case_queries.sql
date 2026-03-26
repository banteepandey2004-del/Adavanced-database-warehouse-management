SELECT
    p.product_name,
    SUM(st.quantity_on_hand) AS total_stock,
    CASE
        WHEN SUM(st.quantity_on_hand) = 0 THEN 'OUT OF STOCK'
        WHEN SUM(st.quantity_on_hand) <= p.reorder_level THEN 'LOW STOCK'
        ELSE 'NORMAL'
    END AS stock_status
FROM Stock st
JOIN Products p ON st.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.reorder_level;

SELECT
    request_id,
    issue_description,
    priority_level,
    CASE
        WHEN priority_level = 'HIGH' THEN 'Immediate Attention'
        WHEN priority_level = 'MEDIUM' THEN 'Schedule Soon'
        ELSE 'Routine'
    END AS urgency_label
FROM Maintenance_Requests;

