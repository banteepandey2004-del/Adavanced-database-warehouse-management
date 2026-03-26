#Inserting roles
INSERT INTO Roles (role_name)
VALUES ('Admin'), ('Manager'), ('Procurement Officer'), ('Store Keeper');

#Inserting users
INSERT INTO Users (role_id, full_name, email, phone, username)
VALUES
(1, 'Ali Khan', 'ali@warehouse.com', '1234567890', 'alik'),
(2, 'Sara Malik', 'sara@warehouse.com', '1234567891', 'saram'),
(3, 'Usman Tariq', 'usman@warehouse.com', '1234567892', 'usmant'),
(4, 'Hina Noor', 'hina@warehouse.com', '1234567893', 'hinan');

#Inserting warehouses
INSERT INTO Warehouses (warehouse_name, location, capacity, manager_name)
VALUES
('Central Warehouse', 'Lahore', 10000, 'Sara Malik'),
('North Warehouse', 'Islamabad', 7000, 'Ali Khan');

#Inserting zones
INSERT INTO Zones (warehouse_id, zone_name, zone_type, temperature_type, max_capacity)
VALUES
(1, 'A1', 'Storage', 'Normal', 3000),
(1, 'B1', 'Cold Storage', 'Cold', 2000),
(2, 'C1', 'Storage', 'Normal', 2500);

#Inserting shelves
INSERT INTO Shelves (zone_id, shelf_code, shelf_level, shelf_capacity)
VALUES
(1, 'A1-S1', 1, 500),
(1, 'A1-S2', 2, 500),
(2, 'B1-S1', 1, 300),
(3, 'C1-S1', 1, 400);

#Inserting suppliers
INSERT INTO Suppliers (supplier_name, contact_person, email, phone, country)
VALUES
('Global Supplies Ltd', 'Ahmed Raza', 'contact@globalsupplies.com', '03001112222', 'Pakistan'),
('Tech Parts Co', 'Muneeb Shah', 'sales@techparts.com', '03002223333', 'UAE');

#Inserting categories
INSERT INTO Categories (category_name, category_description)
VALUES
('Electronics', 'Electronic warehouse items'),
('Mechanical', 'Mechanical tools and parts');

#Inserting products
INSERT INTO Products (category_id, supplier_id, sku, product_name, unit_price, reorder_level, unit_of_measure, expiry_tracking_required)
VALUES
(1, 1, 'ELEC-001', 'Barcode Scanner', 150.00, 10, 'Piece', FALSE),
(1, 2, 'ELEC-002', 'RFID Reader', 300.00, 8, 'Piece', FALSE),
(2, 1, 'MECH-001', 'Hydraulic Pump', 500.00, 5, 'Piece', FALSE);

#Inserting purchase order
INSERT INTO Purchase_Orders (supplier_id, ordered_by_user_id, warehouse_id, po_date, expected_delivery_date, po_status, total_amount)
VALUES
(1, 3, 1, '2025-03-01', '2025-03-07', 'PENDING', 3000.00),
(2, 3, 2, '2025-03-02', '2025-03-08', 'PENDING', 2400.00);

#Inserting purchase order items
INSERT INTO Purchase_Order_Items (po_id, product_id, quantity_ordered, unit_cost, line_total)
VALUES
(1, 1, 10, 150.00, 1500.00),
(1, 3, 3, 500.00, 1500.00),
(2, 2, 8, 300.00, 2400.00);

#Inserting into stock
INSERT INTO Stock (product_id, shelf_id, quantity_on_hand)
VALUES
(1, 1, 20),
(2, 4, 15),
(3, 2, 6);

#Insering into Equipment
INSERT INTO Equipment (warehouse_id, equipment_name, equipment_type, serial_number, purchase_date, last_service_date, next_service_due, equipment_status)
VALUES
(1, 'Forklift A', 'Forklift', 'FL-1001', '2024-01-10', '2025-01-15', '2025-07-15', 'WORKING'),
(2, 'Cooling Unit B', 'Cooling System', 'CU-2001', '2023-06-01', '2025-02-01', '2025-08-01', 'WORKING');

#Inserting into technician
INSERT INTO Technicians (technician_name, specialization, phone, email)
VALUES
('Bilal Ahmed', 'Mechanical', '03110001111', 'bilal@tech.com'),
('Noman Yousaf', 'Electrical', '03110002222', 'noman@tech.com');

#Insering into maintenance request
INSERT INTO Maintenance_Requests (equipment_id, reported_by_user_id, issue_description, priority_level, request_date, request_status)
VALUES
(1, 2, 'Forklift hydraulic leak detected', 'HIGH', '2025-03-05', 'OPEN'),
(2, 4, 'Cooling system temperature fluctuation', 'MEDIUM', '2025-03-06', 'OPEN');



select * from Purchase_Orders;