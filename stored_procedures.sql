use warehouse_management;
DELIMITER $$

CREATE PROCEDURE AddSupplier (
    IN p_supplier_name VARCHAR(100),
    IN p_contact_person VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(20),
    IN p_country VARCHAR(50)
)
BEGIN
    INSERT INTO Suppliers (
        supplier_name,
        contact_person,
        email,
        phone,
        country
    )
    VALUES (
        p_supplier_name,
        p_contact_person,
        p_email,
        p_phone,
        p_country
    );
END $$

DELIMITER ;

CALL AddSupplier('Industrial Source Ltd', 'Hamza', 'hamza@industrial.com', '03009998888', 'Pakistan');

SELECT * FROM Suppliers WHERE email =  'hamza@industrial.com';

DELIMITER $$

CREATE PROCEDURE TransferStock (
    IN p_product_id INT,
    IN p_from_shelf_id INT,
    IN p_to_shelf_id INT,
    IN p_quantity INT,
    IN p_user_id INT
)
BEGIN
    DECLARE current_qty INT;

    START TRANSACTION;

    SELECT quantity_on_hand
    INTO current_qty
    FROM Stock
    WHERE product_id = p_product_id
      AND shelf_id = p_from_shelf_id
    FOR UPDATE;

    IF current_qty IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Source stock record not found';
    END IF;

    IF current_qty < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock in source shelf';
    END IF;

    UPDATE Stock
    SET quantity_on_hand = quantity_on_hand - p_quantity
    WHERE product_id = p_product_id
      AND shelf_id = p_from_shelf_id;

    INSERT INTO Stock (product_id, shelf_id, quantity_on_hand)
    VALUES (p_product_id, p_to_shelf_id, p_quantity)
    ON DUPLICATE KEY UPDATE quantity_on_hand = quantity_on_hand + p_quantity;

    INSERT INTO Stock_Movements (
        product_id,
        from_shelf_id,
        to_shelf_id,
        movement_type,
        quantity,
        reference_type,
        reference_id,
        performed_by_user_id
    )
    VALUES (
        p_product_id,
        p_from_shelf_id,
        p_to_shelf_id,
        'TRANSFER',
        p_quantity,
        'STOCK_TRANSFER',
        NULL,
        p_user_id
    );

    COMMIT;
END $$

DELIMITER ;

CALL TransferStock(1, 1, 2, 5, 4);

DELIMITER $$

CREATE PROCEDURE AssignTechnicianToRequest (
    IN p_request_id INT,
    IN p_technician_id INT
)
BEGIN
    INSERT INTO Maintenance_Assignments (
        request_id,
        technician_id,
        assigned_date,
        assignment_status
    )
    VALUES (
        p_request_id,
        p_technician_id,
        CURDATE(),
        'ASSIGNED'
    );

    UPDATE Maintenance_Requests
    SET request_status = 'ASSIGNED'
    WHERE request_id = p_request_id;

    UPDATE Technicians
    SET availability_status = 'BUSY'
    WHERE technician_id = p_technician_id;
END $$

DELIMITER ;

CALL AssignTechnicianToRequest(1, 1);