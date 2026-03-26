DELIMITER $$

CREATE TRIGGER trg_before_poi_insert
BEFORE INSERT ON Purchase_Order_Items
FOR EACH ROW
BEGIN
    SET NEW.line_total = NEW.quantity_ordered * NEW.unit_cost;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_before_stock_update
BEFORE UPDATE ON Stock
FOR EACH ROW
BEGIN
    IF NEW.quantity_on_hand < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock quantity cannot be negative';
    END IF;
END $$

DELIMITER ;

DELIMITER $$

CREATE TRIGGER trg_after_maintenance_request_update
AFTER UPDATE ON Maintenance_Requests
FOR EACH ROW
BEGIN
    IF OLD.request_status <> NEW.request_status THEN
        INSERT INTO Audit_Log (
            table_name,
            record_id,
            action_type,
            old_value,
            new_value,
            changed_by_user_id
        )
        VALUES (
            'Maintenance_Requests',
            NEW.request_id,
            'UPDATE',
            OLD.request_status,
            NEW.request_status,
            NEW.reported_by_user_id
        );
    END IF;
END $$

DELIMITER ;

