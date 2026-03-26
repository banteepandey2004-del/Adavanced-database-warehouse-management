use warehouse_management;
SELECT
    p.product_name,
    st.quantity_on_hand,
    RANK() OVER (ORDER BY st.quantity_on_hand DESC) AS stock_rank
FROM Stock st
JOIN Products p ON st.product_id = p.product_id;

WITH ProductStock AS (
    SELECT
        p.product_id,
        p.product_name,
        COALESCE(SUM(st.quantity_on_hand), 0) AS total_stock
    FROM Products p
    LEFT JOIN Stock st ON p.product_id = st.product_id
    GROUP BY p.product_id, p.product_name
)
SELECT *
FROM ProductStock
WHERE total_stock < 10;
