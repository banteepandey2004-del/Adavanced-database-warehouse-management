use warehouse_management;

START TRANSACTION;

INSERT INTO Goods_Receipts (po_id, received_by_user_id, receipt_date, notes)
VALUES (1, 4, CURDATE(), 'Partial delivery received');

SET @receipt_id = LAST_INSERT_ID();

INSERT INTO Goods_Receipt_Items (receipt_id, product_id, quantity_received, shelf_id, batch_no, expiry_date)
VALUES
(@receipt_id, 1, 5, 1, 'B001', NULL),
(@receipt_id, 3, 2, 2, 'B002', NULL);

UPDATE Stock
SET quantity_on_hand = quantity_on_hand + 5
WHERE product_id = 1 AND shelf_id = 1;

UPDATE Stock
SET quantity_on_hand = quantity_on_hand + 2
WHERE product_id = 3 AND shelf_id = 2;

INSERT INTO Stock_Movements (
    product_id, from_shelf_id, to_shelf_id, movement_type, quantity, reference_type, reference_id, performed_by_user_id
)
VALUES
(1, NULL, 1, 'RECEIPT', 5, 'GOODS_RECEIPT', @receipt_id, 4),
(3, NULL, 2, 'RECEIPT', 2, 'GOODS_RECEIPT', @receipt_id, 4);

COMMIT;

ROLLBACK;