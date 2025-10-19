-- ================================================
-- Mechanic Shop V1 Database Recreation Script
-- ================================================
-- This script will drop and recreate the entire database
-- Run this script with MySQL admin privileges
-- ================================================

-- Drop database if exists and create new one
DROP DATABASE IF EXISTS mechanic_shop_v1;
CREATE DATABASE mechanic_shop_v1;
USE mechanic_shop_v1;

-- ================================================
-- TABLE CREATION
-- ================================================

-- Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255) NOT NULL,
    last_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(50) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_customer_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Vehicles Table
CREATE TABLE vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    vin VARCHAR(100) NOT NULL UNIQUE,
    make VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    year INT NOT NULL,
    color VARCHAR(50) NOT NULL,
    INDEX idx_vehicle_customer (customer_id),
    INDEX idx_vehicle_vin (vin),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Mechanics Table
CREATE TABLE mechanics (
    mechanic_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50) NOT NULL,
    salary INT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    INDEX idx_mechanic_email (email),
    INDEX idx_mechanic_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Services Table
CREATE TABLE services (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    default_labor_minutes INT NOT NULL,
    base_price_cents INT NOT NULL,
    INDEX idx_service_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Service Tickets Table
CREATE TABLE service_tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_id INT NOT NULL,
    customer_id INT NOT NULL,
    status VARCHAR(50) NOT NULL,
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    closed_at TIMESTAMP NULL,
    problem_description TEXT NOT NULL,
    odometer_miles INT NOT NULL,
    priority INT NOT NULL,
    INDEX idx_ticket_vehicle (vehicle_id),
    INDEX idx_ticket_customer (customer_id),
    INDEX idx_ticket_status (status),
    INDEX idx_ticket_opened (opened_at),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ticket Line Items Table
CREATE TABLE ticket_line_items (
    line_item_id INT AUTO_INCREMENT PRIMARY KEY,
    ticket_id INT NOT NULL,
    service_id INT NOT NULL,
    line_type VARCHAR(50) NOT NULL,
    description TEXT NOT NULL,
    quantity DECIMAL(10, 2) NOT NULL,
    unit_price_cents INT NOT NULL,
    INDEX idx_line_item_ticket (ticket_id),
    INDEX idx_line_item_service (service_id),
    FOREIGN KEY (ticket_id) REFERENCES service_tickets(ticket_id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ticket Mechanics Junction Table
CREATE TABLE ticket_mechanics (
    ticket_id INT NOT NULL,
    mechanic_id INT NOT NULL,
    role VARCHAR(100) NOT NULL,
    minutes_worked INT NOT NULL,
    PRIMARY KEY (ticket_id, mechanic_id),
    INDEX idx_tm_ticket (ticket_id),
    INDEX idx_tm_mechanic (mechanic_id),
    FOREIGN KEY (ticket_id) REFERENCES service_tickets(ticket_id) ON DELETE CASCADE,
    FOREIGN KEY (mechanic_id) REFERENCES mechanics(mechanic_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Parts Table
CREATE TABLE parts (
    part_id INT AUTO_INCREMENT PRIMARY KEY,
    part_number VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    category VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(255) NULL,
    current_cost_cents INT NOT NULL,
    quantity_in_stock INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 5,
    supplier VARCHAR(255) NULL,
    INDEX idx_part_number (part_number),
    INDEX idx_part_category (category),
    INDEX idx_part_stock (quantity_in_stock)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Ticket Parts Junction Table
CREATE TABLE ticket_parts (
    ticket_id INT NOT NULL,
    part_id INT NOT NULL,
    quantity_used INT NOT NULL,
    unit_cost_cents INT NOT NULL,
    markup_percentage DECIMAL(5, 2) NOT NULL DEFAULT 30.00,
    installed_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    warranty_months INT NULL,
    installed_by_mechanic_id INT NULL,
    PRIMARY KEY (ticket_id, part_id),
    INDEX idx_tp_ticket (ticket_id),
    INDEX idx_tp_part (part_id),
    INDEX idx_tp_mechanic (installed_by_mechanic_id),
    FOREIGN KEY (ticket_id) REFERENCES service_tickets(ticket_id) ON DELETE CASCADE,
    FOREIGN KEY (part_id) REFERENCES parts(part_id) ON DELETE CASCADE,
    FOREIGN KEY (installed_by_mechanic_id) REFERENCES mechanics(mechanic_id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Specializations Table
CREATE TABLE specializations (
    specialization_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    category VARCHAR(100) NOT NULL,
    INDEX idx_specialization_category (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Mechanic Specializations Junction Table
CREATE TABLE mechanic_specializations (
    mechanic_id INT NOT NULL,
    specialization_id INT NOT NULL,
    certified_date TIMESTAMP NOT NULL,
    expiration_date TIMESTAMP NULL,
    certification_number VARCHAR(100) NULL,
    proficiency_level VARCHAR(50) NOT NULL,
    PRIMARY KEY (mechanic_id, specialization_id),
    INDEX idx_ms_mechanic (mechanic_id),
    INDEX idx_ms_specialization (specialization_id),
    FOREIGN KEY (mechanic_id) REFERENCES mechanics(mechanic_id) ON DELETE CASCADE,
    FOREIGN KEY (specialization_id) REFERENCES specializations(specialization_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Service Prerequisites Junction Table
CREATE TABLE service_prerequisites (
    service_id INT NOT NULL,
    prerequisite_service_id INT NOT NULL,
    is_required BOOLEAN DEFAULT TRUE,
    recommended_gap_hours INT NULL,
    reason TEXT NULL,
    PRIMARY KEY (service_id, prerequisite_service_id),
    INDEX idx_sp_service (service_id),
    INDEX idx_sp_prerequisite (prerequisite_service_id),
    FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE CASCADE,
    FOREIGN KEY (prerequisite_service_id) REFERENCES services(service_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Service Packages Table
CREATE TABLE service_packages (
    package_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT NULL,
    package_discount_percentage DECIMAL(5, 2) DEFAULT 10.00,
    is_active BOOLEAN DEFAULT TRUE,
    recommended_mileage_interval INT NULL,
    INDEX idx_package_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Service Package Items Junction Table
CREATE TABLE service_package_items (
    package_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    is_optional BOOLEAN DEFAULT FALSE,
    discount_percentage DECIMAL(5, 2) DEFAULT 0.00,
    sequence_order INT NOT NULL,
    PRIMARY KEY (package_id, service_id),
    INDEX idx_spi_package (package_id),
    INDEX idx_spi_service (service_id),
    FOREIGN KEY (package_id) REFERENCES service_packages(package_id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ================================================
-- VERIFICATION QUERIES
-- ================================================
-- Run these queries to verify the database was created correctly:
-- 
-- SELECT COUNT(*) as table_count FROM information_schema.tables 
-- WHERE table_schema = 'mechanic_shop_v1';
-- 
-- SHOW TABLES;
-- 
-- SELECT table_name, constraint_name, constraint_type 
-- FROM information_schema.table_constraints 
-- WHERE table_schema = 'mechanic_shop_v1' 
-- ORDER BY table_name, constraint_type;

-- ================================================
-- COMPLETION MESSAGE
-- ================================================
SELECT 'Database mechanic_shop_v1 has been successfully created!' as Status;
SELECT COUNT(*) as 'Total Tables' FROM information_schema.tables WHERE table_schema = 'mechanic_shop_v1';
