use warehouse_management;
CREATE TABLE Purchase_Orders (
    po_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT NOT NULL,
    ordered_by_user_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    po_date DATE NOT NULL,
    expected_delivery_date DATE,
    po_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    total_amount DECIMAL(12,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_po_supplier
        FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id),
    CONSTRAINT fk_po_user
        FOREIGN KEY (ordered_by_user_id) REFERENCES Users(user_id),
    CONSTRAINT fk_po_warehouse
        FOREIGN KEY (warehouse_id) REFERENCES Warehouses(warehouse_id)
);

CREATE TABLE Purchase_Order_Items (
    po_item_id INT AUTO_INCREMENT PRIMARY KEY,
    po_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_ordered INT NOT NULL,
    unit_cost DECIMAL(10,2) NOT NULL,
    line_total DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_poi_po
        FOREIGN KEY (po_id) REFERENCES Purchase_Orders(po_id),
    CONSTRAINT fk_poi_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id),
    CONSTRAINT chk_quantity_ordered CHECK (quantity_ordered > 0),
    CONSTRAINT chk_unit_cost CHECK (unit_cost >= 0),
    CONSTRAINT chk_line_total CHECK (line_total >= 0)
);

CREATE TABLE Goods_Receipts (
    receipt_id INT AUTO_INCREMENT PRIMARY KEY,
    po_id INT NOT NULL,
    received_by_user_id INT NOT NULL,
    receipt_date DATE NOT NULL,
    notes VARCHAR(255),
    CONSTRAINT fk_receipt_po
        FOREIGN KEY (po_id) REFERENCES Purchase_Orders(po_id),
    CONSTRAINT fk_receipt_user
        FOREIGN KEY (received_by_user_id) REFERENCES Users(user_id)
);

CREATE TABLE Goods_Receipt_Items (
    receipt_item_id INT AUTO_INCREMENT PRIMARY KEY,
    receipt_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_received INT NOT NULL,
    shelf_id INT NOT NULL,
    batch_no VARCHAR(50),
    expiry_date DATE,
    CONSTRAINT fk_gri_receipt
        FOREIGN KEY (receipt_id) REFERENCES Goods_Receipts(receipt_id),
    CONSTRAINT fk_gri_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id),
    CONSTRAINT fk_gri_shelf
        FOREIGN KEY (shelf_id) REFERENCES Shelves(shelf_id),
    CONSTRAINT chk_quantity_received CHECK (quantity_received > 0)
);

CREATE TABLE Stock (
    stock_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    shelf_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_stock_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id),
    CONSTRAINT fk_stock_shelf
        FOREIGN KEY (shelf_id) REFERENCES Shelves(shelf_id),
    CONSTRAINT uq_stock_product_shelf UNIQUE (product_id, shelf_id),
    CONSTRAINT chk_quantity_on_hand CHECK (quantity_on_hand >= 0)
);

CREATE TABLE Stock_Movements (
    movement_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    from_shelf_id INT NULL,
    to_shelf_id INT NULL,
    movement_type VARCHAR(30) NOT NULL,
    quantity INT NOT NULL,
    movement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_type VARCHAR(30),
    reference_id INT,
    performed_by_user_id INT NOT NULL,
    CONSTRAINT fk_sm_product
        FOREIGN KEY (product_id) REFERENCES Products(product_id),
    CONSTRAINT fk_sm_from_shelf
        FOREIGN KEY (from_shelf_id) REFERENCES Shelves(shelf_id),
    CONSTRAINT fk_sm_to_shelf
        FOREIGN KEY (to_shelf_id) REFERENCES Shelves(shelf_id),
    CONSTRAINT fk_sm_user
        FOREIGN KEY (performed_by_user_id) REFERENCES Users(user_id),
    CONSTRAINT chk_sm_quantity CHECK (quantity > 0)
);
