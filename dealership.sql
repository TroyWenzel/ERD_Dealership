--+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
--                 CREATING TABLES FOR DATABASE
--+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- Salesperson Table
CREATE TABLE salesperson (
    salesperson_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

-- Customer Table
CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    street VARCHAR(200),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code INTEGER
);

-- Car Table
CREATE TABLE car (
    car_VIN VARCHAR(17) PRIMARY KEY,
    salesperson_id INTEGER,
    customer_id INTEGER NOT NULL,
    make VARCHAR(50),
    model VARCHAR(50),
    year INTEGER,
    cost DECIMAL(10, 2),
    is_new BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (salesperson_id) REFERENCES salesperson(salesperson_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Invoice Table
CREATE TABLE invoice (
    invoice_id INTEGER PRIMARY KEY,
    car_VIN VARCHAR(17) NOT NULL,
    salesperson_id INTEGER NOT NULL,
    customer INTEGER NOT NULL,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (car_VIN) REFERENCES car(car_VIN),
    FOREIGN KEY (salesperson_id) REFERENCES salesperson(salesperson_id),
    FOREIGN KEY (customer) REFERENCES customer(customer_id)
);

-- Mechanic Table
CREATE TABLE mechanic (
    mechanic_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    certification VARCHAR(100)
);

-- Service Ticket Table
CREATE TABLE service_ticket (
    ticket_id INTEGER PRIMARY KEY,
    car_VIN VARCHAR(17) NOT NULL,
    customer_id INTEGER NOT NULL,
    service_date DATE,
    service_type VARCHAR(100),
    description TEXT,
    labor_cost DECIMAL(10, 2),
    parts_cost DECIMAL(10, 2),
    total_cost DECIMAL(10, 2),
    status VARCHAR(50),
    FOREIGN KEY (car_VIN) REFERENCES car(car_VIN),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

-- Mechanical Service Ticket (Junction Table for Many-to-Many relationship)
CREATE TABLE mechanical_service_ticket (
    mechanic_id INTEGER NOT NULL,
    ticket_id INTEGER NOT NULL,
    hours_worked DECIMAL(5, 2),
    work_notes TEXT,
    PRIMARY KEY (mechanic_id, ticket_id),
    FOREIGN KEY (mechanic_id) REFERENCES mechanic(mechanic_id),
    FOREIGN KEY (ticket_id) REFERENCES service_ticket(ticket_id)
);
--+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
--                    INSERTING INFO INTO TABLES
--+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
-- Insert sample salespersons
INSERT INTO salesperson (first_name, last_name, phone, email) VALUES
('John', 'Smith', '555-0101', 'john.smith@dealership.com'),
('Sarah', 'Johnson', '555-0102', 'sarah.johnson@dealership.com'),
('Michael', 'Williams', '555-0103', 'michael.williams@dealership.com');

-- Insert sample customers
INSERT INTO customer (first_name, last_name, phone, email, street, city, state, zip_code) VALUES
('Emily', 'Davis', '555-0201', 'emily.davis@email.com', '123 Main St', 'Springfield', 'IL', 62701),
('Robert', 'Brown', '555-0202', 'robert.brown@email.com', '456 Oak Ave', 'Columbia', 'MO', 65201),
('Jennifer', 'Miller', '555-0203', 'jennifer.miller@email.com', '789 Elm St', 'Chicago', 'IL', 60601);

-- Insert sample cars
INSERT INTO car (car_VIN, salesperson_id, customer_id, make, model, year, cost, is_new) VALUES
(TRIM('7FARS6H56TE024561'), 1, 1, 'Honda', 'CR-V Hybrid', 2026, 35500.00, TRUE),
(TRIM('5TDAAAB56TS113579'), 2, 2, 'Toyota', 'Grand Highlander', 2026, 58777.00, TRUE),
(TRIM('1GCUYHEL3NZ104058'), 1, 3, 'Chevrolet', 'Silverado 1500', 2022, 42991.00, FALSE),
(TRIM('1C4HJXFG7JW193713'), '', 3, 'Jeep', 'Wrangler', 2018, '', FALSE),
(TRIM('1FADP3F29JL293071'), '', 4, 'Ford', 'Focus SE', 2018, '', FALSE);

-- Insert sample invoices
INSERT INTO invoice (car_VIN, salesperson_id, customer, sale_date, total_amount) VALUES
(TRIM('7FARS6H56TE024561'), 1, 1, '2025-10-15', 40000.00),
(TRIM('5TDAAAB56TS113579'), 2, 2, '2025-10-20', 60000.00),
(TRIM('1GCUYHEL3NZ104058'), 1, 3, '2023-10-22', 45000.00);

-- Insert sample mechanics
INSERT INTO mechanic (first_name, last_name, specialization, certification) VALUES
('David', 'Anderson', 'Engine Repair', 'ASE Master Technician'),
('Lisa', 'Taylor', 'Electrical Systems', 'ASE Electrical Specialist'),
('James', 'Wilson', 'Transmission', 'ASE Transmission Specialist');

-- Insert sample service tickets
INSERT INTO service_ticket (car_VIN, customer_id, service_date, service_type, description, labor_cost, parts_cost, total_cost, status) VALUES
(TRIM('1GCUYHEL3NZ104058'), 1, '2024-10-25', 'Oil Change', 'Regular maintenance oil change and filter replacement', 45.00, 35.00, 80.00, 'Completed'),
(TRIM('1C4HJXFG7JW193713'), 2, '2024-10-28', 'Brake Service', 'Front brake pad replacement', 120.00, 180.00, 300.00, 'Completed'),
(TRIM('1C4HJXFG7JW193713'), 2, '2024-10-31', 'Tire Rotation', 'Rotated all four tires and balanced wheels', 50.00, 0.00, 50.00, 'Completed'),
(TRIM('1FADP3F29JL293071'), 3, '2024-10-30', 'Diagnostic', 'Check engine light diagnostic', 90.00, 0.00, 90.00, 'In Progress'),
-- Historical services for VIN ending in 13
(TRIM('1C4HJXFG7JW193713'), 2, '2024-08-15', 'Oil Change', 'Regular oil change and multi-point inspection', 45.00, 32.00, 77.00, 'Completed'),
(TRIM('1C4HJXFG7JW193713'), 2, '2023-05-20', 'Battery Replacement', 'Replaced battery due to low voltage', 60.00, 145.00, 205.00, 'Completed'),
(TRIM('1C4HJXFG7JW193713'), 2, '2023-03-10', 'Air Filter Replacement', 'Replaced engine and cabin air filters', 30.00, 48.00, 78.00, 'Completed');

-- Insert sample mechanical service assignments
INSERT INTO mechanical_service_ticket (mechanic_id, ticket_id, hours_worked, work_notes) VALUES
(1, 1, 0.75, 'Performed oil change, checked fluid levels, inspected filters'),
(2, 2, 2.00, 'Replaced front brake pads, resurfaced rotors, test drove vehicle'),
(2, 3, 0.75, 'Rotated tires, checked tire pressure, balanced all wheels'),
(1, 4, 1.50, 'Ran diagnostic scan, identified oxygen sensor issue'),
-- Historical mechanical assignments for VIN ending in 13
(1, 5, 0.75, 'Completed oil change, found air filter dirty - recommended replacement'),
(2, 6, 1.00, 'Battery tested weak, replaced with new battery, cleaned terminals'),
(1, 7, 0.50, 'Replaced both engine and cabin air filters, inspected intake system');