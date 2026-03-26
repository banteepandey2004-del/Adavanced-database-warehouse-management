CREATE TABLE Equipment (
    equipment_id INT AUTO_INCREMENT PRIMARY KEY,
    warehouse_id INT NOT NULL,
    equipment_name VARCHAR(100) NOT NULL,
    equipment_type VARCHAR(50) NOT NULL,
    serial_number VARCHAR(100) NOT NULL UNIQUE,
    purchase_date DATE,
    last_service_date DATE,
    next_service_due DATE,
    equipment_status VARCHAR(20) NOT NULL DEFAULT 'WORKING',
    CONSTRAINT fk_equipment_warehouse
        FOREIGN KEY (warehouse_id) REFERENCES Warehouses(warehouse_id)
);

CREATE TABLE Technicians (
    technician_id INT AUTO_INCREMENT PRIMARY KEY,
    technician_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(20),
    email VARCHAR(100) UNIQUE,
    availability_status VARCHAR(20) NOT NULL DEFAULT 'AVAILABLE'
);

CREATE TABLE Maintenance_Requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    equipment_id INT NOT NULL,
    reported_by_user_id INT NOT NULL,
    issue_description VARCHAR(255) NOT NULL,
    priority_level VARCHAR(20) NOT NULL,
    request_date DATE NOT NULL,
    request_status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT fk_mr_equipment
        FOREIGN KEY (equipment_id) REFERENCES Equipment(equipment_id),
    CONSTRAINT fk_mr_user
        FOREIGN KEY (reported_by_user_id) REFERENCES Users(user_id)
);

CREATE TABLE Maintenance_Assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    technician_id INT NOT NULL,
    assigned_date DATE NOT NULL,
    assignment_status VARCHAR(20) NOT NULL DEFAULT 'ASSIGNED',
    CONSTRAINT fk_ma_request
        FOREIGN KEY (request_id) REFERENCES Maintenance_Requests(request_id),
    CONSTRAINT fk_ma_technician
        FOREIGN KEY (technician_id) REFERENCES Technicians(technician_id)
);

CREATE TABLE Maintenance_Logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT NOT NULL,
    technician_id INT NOT NULL,
    maintenance_date DATE NOT NULL,
    action_taken VARCHAR(255) NOT NULL,
    downtime_hours DECIMAL(6,2) DEFAULT 0,
    cost DECIMAL(10,2) DEFAULT 0,
    completion_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_ml_request
        FOREIGN KEY (request_id) REFERENCES Maintenance_Requests(request_id),
    CONSTRAINT fk_ml_technician
        FOREIGN KEY (technician_id) REFERENCES Technicians(technician_id),
    CONSTRAINT chk_downtime_hours CHECK (downtime_hours >= 0),
    CONSTRAINT chk_maintenance_cost CHECK (cost >= 0)
);

CREATE TABLE Audit_Log (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    changed_by_user_id INT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_user
        FOREIGN KEY (changed_by_user_id) REFERENCES Users(user_id)
);