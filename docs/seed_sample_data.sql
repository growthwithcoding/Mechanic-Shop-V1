-- ================================================
-- Mechanic Shop V1 - Sample Data Seed Script
-- ================================================
-- CRITICAL: You MUST run recreate_database.sql FIRST to drop/recreate the database!
-- 
-- CORRECT ORDER:
-- 1. SOURCE docs/recreate_database.sql;  <-- Run this FIRST
-- 2. SOURCE docs/seed_sample_data.sql;   <-- Then run this
-- 3. Run Postman collection              <-- Finally test with Postman
--
-- If you get duplicate key errors, you didn't run recreate_database.sql first!
-- ================================================

USE mechanic_shop_v1;

-- ================================================
-- SERVICES DATA
-- ================================================
INSERT INTO services (name, default_labor_minutes, base_price_cents) VALUES
('Oil Change', 30, 3999),
('Brake Inspection', 45, 4999),
('Tire Rotation', 30, 2999),
('Engine Diagnostic', 60, 8999),
('Transmission Service', 120, 15999),
('Air Filter Replacement', 15, 2499),
('Battery Replacement', 30, 12999),
('Wheel Alignment', 60, 7999),
('Coolant Flush', 45, 6999),
('Spark Plug Replacement', 90, 9999),
('Fuel System Cleaning', 60, 12999),
('Exhaust System Inspection', 30, 4999),
('Suspension Inspection', 45, 5999),
('AC System Recharge', 60, 14999),
('Timing Belt Replacement', 240, 49999),
('Cabin Air Filter Replacement', 15, 2999),
('Headlight Restoration', 45, 7999),
('Windshield Wiper Replacement', 10, 1999),
('Fluid Top-Off Service', 15, 2499),
('Multi-Point Inspection', 45, 0);

-- ================================================
-- SPECIALIZATIONS DATA
-- ================================================
INSERT INTO specializations (name, description, category) VALUES
('ASE Brake Certification', 'Certified in brake system repair and maintenance', 'Brakes'),
('ASE Engine Performance', 'Certified in engine diagnostics and repair', 'Engine'),
('Transmission Specialist', 'Expert in automatic and manual transmission repair', 'Transmission'),
('Electrical Systems', 'Certified in automotive electrical systems', 'Electrical'),
('HVAC Certification', 'Heating, ventilation, and air conditioning specialist', 'Climate Control'),
('ASE Suspension & Steering', 'Certified in suspension and steering systems', 'Suspension'),
('Hybrid Vehicle Technician', 'Specialized in hybrid and electric vehicle systems', 'Alternative Fuel'),
('Diesel Engine Specialist', 'Expert in diesel engine repair and maintenance', 'Engine'),
('Master Technician', 'ASE Master Certified with all 8 certifications', 'Advanced'),
('Welding & Fabrication', 'Certified in automotive welding and custom fabrication', 'Body Work'),
('Collision Repair', 'Specialized in body damage repair and painting', 'Body Work'),
('Performance Tuning', 'Expert in performance upgrades and tuning', 'Performance');

-- ================================================
-- PARTS INVENTORY DATA
-- ================================================
INSERT INTO parts (part_number, name, description, category, manufacturer, current_cost_cents, quantity_in_stock, reorder_level, supplier) VALUES
-- Filters
('OF-123', 'Oil Filter', 'Standard oil filter for most sedans', 'Filters', 'ACDelco', 899, 50, 10, 'AutoZone'),
('AF-789', 'Air Filter', 'Engine air filter', 'Filters', 'K&N', 1999, 40, 10, 'NAPA'),
('CF-456', 'Cabin Air Filter', 'HEPA cabin air filter', 'Filters', 'Bosch', 1499, 35, 8, 'NAPA'),
('FF-234', 'Fuel Filter', 'Inline fuel filter', 'Filters', 'ACDelco', 1299, 25, 8, 'AutoZone'),

-- Brakes
('BP-456', 'Brake Pads - Front', 'Ceramic brake pads - front axle', 'Brakes', 'Brembo', 4999, 30, 5, 'RockAuto'),
('BP-457', 'Brake Pads - Rear', 'Ceramic brake pads - rear axle', 'Brakes', 'Brembo', 4499, 28, 5, 'RockAuto'),
('BR-789', 'Brake Rotors - Front', 'Vented brake rotors - front pair', 'Brakes', 'Raybestos', 8999, 15, 4, 'RockAuto'),
('BR-790', 'Brake Rotors - Rear', 'Solid brake rotors - rear pair', 'Brakes', 'Raybestos', 7999, 14, 4, 'RockAuto'),
('BF-111', 'Brake Fluid DOT 3', '32oz brake fluid bottle', 'Brakes', 'Valvoline', 799, 60, 15, 'AutoZone'),
('BC-222', 'Brake Caliper', 'Front brake caliper assembly', 'Brakes', 'Cardone', 12999, 8, 3, 'RockAuto'),

-- Electrical
('BAT-12V', 'Car Battery', '12V automotive battery 650CCA', 'Electrical', 'Interstate', 8999, 15, 5, 'Interstate Batteries'),
('BAT-12VP', 'Premium Car Battery', '12V battery 850CCA', 'Electrical', 'Optima', 19999, 8, 3, 'Interstate Batteries'),
('ALT-500', 'Alternator', '130-amp alternator', 'Electrical', 'Bosch', 24999, 6, 2, 'RockAuto'),
('STAR-100', 'Starter Motor', 'Remanufactured starter', 'Electrical', 'Denso', 14999, 5, 2, 'RockAuto'),
('SPK-001', 'Spark Plugs', 'Iridium spark plugs - set of 4', 'Electrical', 'NGK', 3999, 40, 10, 'NAPA'),
('IGN-200', 'Ignition Coil', 'OEM ignition coil', 'Electrical', 'Delphi', 8999, 12, 4, 'NAPA'),

-- Fluids
('OIL-5W30', 'Engine Oil 5W-30', 'Full synthetic motor oil - quart', 'Fluids', 'Mobil 1', 899, 200, 40, 'AutoZone'),
('OIL-0W20', 'Engine Oil 0W-20', 'Full synthetic motor oil - quart', 'Fluids', 'Mobil 1', 949, 150, 30, 'AutoZone'),
('ATF-001', 'Transmission Fluid', 'Automatic transmission fluid - quart', 'Fluids', 'Valvoline', 999, 80, 20, 'NAPA'),
('COOL-50', 'Coolant/Antifreeze', 'Pre-mixed coolant - gallon', 'Fluids', 'Prestone', 1499, 60, 15, 'AutoZone'),
('PS-FLUID', 'Power Steering Fluid', 'Power steering fluid - quart', 'Fluids', 'Lucas', 699, 45, 12, 'AutoZone'),

-- Belts & Hoses
('BELT-SERP', 'Serpentine Belt', 'Multi-rib serpentine belt', 'Belts', 'Gates', 3999, 25, 8, 'NAPA'),
('BELT-TIME', 'Timing Belt Kit', 'Complete timing belt kit with tensioners', 'Belts', 'Gates', 15999, 10, 3, 'NAPA'),
('HOSE-RAD-U', 'Upper Radiator Hose', 'Upper radiator hose', 'Hoses', 'Dayco', 2499, 20, 6, 'NAPA'),
('HOSE-RAD-L', 'Lower Radiator Hose', 'Lower radiator hose', 'Hoses', 'Dayco', 2499, 20, 6, 'NAPA'),

-- Suspension
('SHOCK-F', 'Front Shock Absorber', 'Gas-charged shock - front', 'Suspension', 'Monroe', 7999, 12, 4, 'RockAuto'),
('SHOCK-R', 'Rear Shock Absorber', 'Gas-charged shock - rear', 'Suspension', 'Monroe', 7499, 12, 4, 'RockAuto'),
('STRUT-F', 'Front Strut Assembly', 'Complete strut assembly', 'Suspension', 'KYB', 14999, 8, 3, 'RockAuto'),
('BALL-JT', 'Ball Joint', 'Lower ball joint', 'Suspension', 'Moog', 4999, 15, 5, 'NAPA'),

-- Accessories & Misc
('WF-321', 'Windshield Wipers', 'Premium wiper blades - pair', 'Accessories', 'Bosch', 2499, 25, 8, 'AutoZone'),
('HL-BULB', 'Headlight Bulb', 'H11 halogen bulb', 'Accessories', 'Sylvania', 1999, 30, 10, 'AutoZone'),
('TPMS-001', 'TPMS Sensor', 'Tire pressure monitoring sensor', 'Accessories', 'Schrader', 4999, 20, 6, 'Tire Rack'),
('TIRE-215', 'All-Season Tire', '215/60R16 all-season tire', 'Tires', 'Michelin', 12999, 40, 10, 'Tire Rack');

-- ================================================
-- CUSTOMERS DATA
-- ================================================
-- NOTE: Postman will add 2 more customers AFTER this seed data runs
-- These will be customers 1-8, Postman adds 9-10
INSERT INTO customers (first_name, last_name, email, phone, address, city, state, postal_code, password_hash) VALUES
('Robert', 'Johnson', 'robert.johnson@email.com', '555-2345', '789 Elm Street', 'Denver', 'CO', '80203', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('Emily', 'Williams', 'emily.williams@email.com', '555-3456', '321 Pine Road', 'Aurora', 'CO', '80012', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('Michael', 'Brown', 'michael.brown@email.com', '555-4567', '654 Oak Lane', 'Littleton', 'CO', '80120', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('Sarah', 'Davis', 'sarah.davis@email.com', '555-5678', '987 Maple Drive', 'Lakewood', 'CO', '80226', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('David', 'Martinez', 'david.martinez@email.com', '555-6789', '147 Cedar Court', 'Thornton', 'CO', '80229', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('Jennifer', 'Garcia', 'jennifer.garcia@email.com', '555-7890', '258 Birch Way', 'Westminster', 'CO', '80030', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('James', 'Rodriguez', 'james.rodriguez@email.com', '555-8901', '369 Spruce Avenue', 'Arvada', 'CO', '80002', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq'),
('Lisa', 'Wilson', 'lisa.wilson@email.com', '555-9012', '741 Willow Street', 'Centennial', 'CO', '80112', '$2b$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYIwNoRtHdq');

-- ================================================
-- VEHICLES DATA
-- ================================================
-- NOTE: Postman will add 1 more vehicle AFTER this seed data runs
-- These will be vehicles 1-15, Postman adds vehicle 16
INSERT INTO vehicles (customer_id, vin, make, model, year, color) VALUES
-- Customer 1 (Robert) vehicles
(1, '1FA6P8CF5H5312345', 'Ford', 'Mustang', 2017, 'Red'),
(1, '1C4RJFBG5FC123456', 'Jeep', 'Grand Cherokee', 2015, 'Black'),
-- Customer 2 (Emily) vehicles
(2, '5FNRL6H79JB123456', 'Honda', 'Odyssey', 2018, 'Blue'),
(2, 'JTDKARFU9J3123456', 'Toyota', 'Prius', 2018, 'White'),
-- Customer 3 (Michael) vehicles
(3, '3VWCX7AJ8FM123456', 'Volkswagen', 'Jetta', 2015, 'Silver'),
(3, '1FTFW1EF8EFA12345', 'Ford', 'F-150', 2014, 'Gray'),
-- Customer 4 (Sarah) vehicles
(4, '5YFBURHE0HP123456', 'Toyota', 'Corolla', 2017, 'Blue'),
(4, '4T1BF1FK5CU123456', 'Toyota', 'Camry', 2012, 'Silver'),
-- Customer 5 (David) vehicles
(5, '1HGCR2F59EA123456', 'Honda', 'Accord', 2014, 'Black'),
-- Customer 6 (Jennifer) vehicles
(6, '5NPE24AF4FH123456', 'Hyundai', 'Elantra', 2015, 'White'),
-- Customer 7 (James) vehicles
(7, '1G1ZD5ST6GF123456', 'Chevrolet', 'Malibu', 2016, 'Red'),
(7, 'WBAPH5G59BNK12345', 'BMW', '328i', 2011, 'Gray'),
-- Customer 8 (Lisa) vehicles
(8, '3MZBM1U77FM123456', 'Mazda', 'CX-5', 2015, 'White'),
(8, 'JM1BK32F781123456', 'Mazda', '3', 2008, 'Blue'),
(8, '2T1BU4EE1EC123456', 'Toyota', 'Corolla', 2014, 'Silver');

-- ================================================
-- MECHANICS DATA
-- ================================================
-- NOTE: Postman will add 2 more mechanics AFTER this seed data runs
-- These will be mechanics 1-8, Postman adds mechanics 9-10
INSERT INTO mechanics (full_name, email, phone, salary, is_active) VALUES
('Carlos Martinez', 'carlos.martinez@mechanicshop.com', '555-1111', 68000, TRUE),
('Amanda Chen', 'amanda.chen@mechanicshop.com', '555-2222', 71000, TRUE),
('Robert Thompson', 'robert.thompson@mechanicshop.com', '555-3333', 75000, TRUE),
('Jessica Brown', 'jessica.brown@mechanicshop.com', '555-4444', 69000, TRUE),
('David Lee', 'david.lee@mechanicshop.com', '555-5555', 73000, TRUE),
('Michelle Davis', 'michelle.davis@mechanicshop.com', '555-6666', 70000, TRUE),
('James Wilson', 'james.wilson@mechanicshop.com', '555-7777', 66000, TRUE),
('Patricia Garcia', 'patricia.garcia@mechanicshop.com', '555-8888', 72000, FALSE);

-- ================================================
-- MECHANIC SPECIALIZATIONS
-- ================================================
-- Assigning specializations to seed data mechanics ONLY (1-8)
-- Postman will add mechanics 9-10 later
INSERT INTO mechanic_specializations (mechanic_id, specialization_id, certified_date, expiration_date, certification_number, proficiency_level) VALUES
-- Mechanic 1 (Carlos Martinez) - Transmission specialist
(1, 3, '2018-09-15 10:00:00', '2023-09-15 10:00:00', 'ASE-TRN-004567', 'Expert'),
(1, 8, '2019-11-20 10:00:00', '2024-11-20 10:00:00', 'DSL-SPEC-005678', 'Advanced'),

-- Mechanic 2 (Amanda Chen) - Suspension and hybrid specialist
(2, 6, '2021-04-10 10:00:00', '2026-04-10 10:00:00', 'ASE-SUS-006789', 'Advanced'),
(2, 7, '2022-01-15 10:00:00', '2027-01-15 10:00:00', 'HYB-TECH-007890', 'Expert'),

-- Mechanic 3 (Robert Thompson) - Master technician
(3, 9, '2017-08-20 10:00:00', '2022-08-20 10:00:00', 'ASE-MST-008901', 'Master'),
(3, 1, '2017-03-15 10:00:00', '2022-03-15 10:00:00', 'ASE-BRK-009012', 'Expert'),
(3, 2, '2017-03-15 10:00:00', '2022-03-15 10:00:00', 'ASE-ENG-010123', 'Expert'),

-- Mechanic 4 (Jessica Brown) - Brake and engine specialist
(4, 1, '2019-07-10 10:00:00', '2024-07-10 10:00:00', 'ASE-BRK-011234', 'Advanced'),
(4, 2, '2020-02-25 10:00:00', '2025-02-25 10:00:00', 'ASE-ENG-012345', 'Advanced'),

-- Mechanic 5 (David Lee) - Performance tuning specialist
(5, 12, '2020-06-15 10:00:00', '2025-06-15 10:00:00', 'PERF-TUN-013456', 'Expert'),
(5, 2, '2019-09-20 10:00:00', '2024-09-20 10:00:00', 'ASE-ENG-014567', 'Advanced'),

-- Mechanic 6 (Michelle Davis) - Electrical and diagnostics
(6, 4, '2021-03-30 10:00:00', '2026-03-30 10:00:00', 'ASE-ELC-015678', 'Advanced'),
(6, 2, '2020-11-15 10:00:00', '2025-11-15 10:00:00', 'ASE-ENG-016789', 'Advanced'),

-- Mechanic 7 (James Wilson) - General technician
(7, 1, '2022-01-20 10:00:00', '2027-01-20 10:00:00', 'ASE-BRK-017890', 'Intermediate'),
(7, 6, '2022-05-10 10:00:00', '2027-05-10 10:00:00', 'ASE-SUS-018901', 'Intermediate'),

-- Mechanic 8 (Patricia Garcia) - Inactive but certified
(8, 11, '2015-03-15 10:00:00', '2020-03-15 10:00:00', 'COL-REP-019012', 'Expert'),
(8, 10, '2015-06-20 10:00:00', '2020-06-20 10:00:00', 'WELD-FAB-020123', 'Advanced');

-- ================================================
-- SERVICE TICKETS DATA
-- ================================================
-- NOTE: Postman will add 2 more tickets AFTER this seed data runs
-- These will be tickets 1-15, Postman adds tickets 16-17
INSERT INTO service_tickets (vehicle_id, customer_id, status, problem_description, odometer_miles, priority, opened_at, closed_at) VALUES
-- Completed tickets
(1, 1, 'completed', 'Routine oil change and tire rotation', 28500, 1, '2024-01-15 09:00:00', '2024-01-15 10:30:00'),
(3, 2, 'completed', '60k mile service - transmission flush needed', 60000, 2, '2024-01-18 08:00:00', '2024-01-18 14:00:00'),
(4, 2, 'completed', 'Battery replacement and electrical system check', 45000, 2, '2024-02-05 10:00:00', '2024-02-05 11:30:00'),
(5, 3, 'completed', 'Brake pads and rotors replacement all around', 75000, 3, '2024-02-10 09:00:00', '2024-02-10 15:00:00'),

-- In progress tickets
(6, 3, 'in_progress', 'Timing belt replacement due at 100k', 98500, 2, '2024-03-01 08:00:00', NULL),
(7, 4, 'in_progress', 'Transmission slipping, needs diagnostic', 120000, 3, '2024-03-05 09:00:00', NULL),
(8, 4, 'in_progress', 'AC not cooling properly, recharge needed', 55000, 2, '2024-03-10 10:00:00', NULL),

-- Open tickets
(9, 5, 'open', 'Check engine light on, needs diagnostic', 88000, 3, '2024-03-12 11:00:00', NULL),
(10, 6, 'open', 'Strange noise from front suspension', 65000, 2, '2024-03-14 09:00:00', NULL),
(11, 7, 'open', 'Scheduled maintenance - 30k service', 30000, 1, '2024-03-15 08:00:00', NULL),
(12, 7, 'open', 'Oil leak detected, needs inspection', 95000, 3, '2024-03-16 10:00:00', NULL),
(13, 8, 'open', 'Coolant leak and overheating issue', 110000, 4, '2024-03-17 08:00:00', NULL),
(14, 8, 'open', 'Performance tuning and spark plug replacement', 72000, 1, '2024-03-18 09:00:00', NULL),
(15, 8, 'open', 'Brake inspection and fluid flush', 125000, 2, '2024-03-19 10:00:00', NULL),
(2, 2, 'open', 'Tire rotation and alignment', 25000, 1, '2024-03-20 08:00:00', NULL);

-- ================================================
-- TICKET MECHANICS ASSIGNMENTS
-- ================================================
-- Assigning mechanics to service tickets (only using mechanics 1-8 from seed data)
INSERT INTO ticket_mechanics (ticket_id, mechanic_id, role, minutes_worked) VALUES
-- Ticket 1: Oil change (completed)
(1, 1, 'Lead Technician', 90),

-- Ticket 2: Transmission service (completed)
(2, 1, 'Lead Technician', 360),
(2, 7, 'Assistant', 240),

-- Ticket 3: Battery replacement (completed)
(3, 6, 'Lead Technician', 90),

-- Ticket 4: Brake job (completed)
(4, 3, 'Lead Technician', 300),
(4, 4, 'Assistant', 180),

-- Ticket 5: Timing belt (in progress)
(5, 3, 'Lead Technician', 180),
(5, 7, 'Assistant', 120),

-- Ticket 6: Transmission diagnostic (in progress)
(6, 1, 'Lead Technician', 120),

-- Ticket 7: AC recharge (in progress)
(7, 6, 'Lead Technician', 60),

-- Ticket 8: Engine diagnostic (open)
(8, 3, 'Lead Technician', 0),

-- Ticket 9: Suspension noise (open)
(9, 2, 'Lead Technician', 0),

-- Ticket 10: 30k service (open)
(10, 6, 'Lead Technician', 0),

-- Ticket 11: Oil leak (open)
(11, 3, 'Lead Technician', 0),

-- Ticket 12: Coolant leak (open - high priority)
(12, 3, 'Lead Technician', 0),
(12, 6, 'Assistant', 0),

-- Ticket 13: Performance tuning (open)
(13, 5, 'Lead Technician', 0),

-- Ticket 14: Brake service (open)
(14, 4, 'Lead Technician', 0),

-- Ticket 15: Brake inspection (open)
(15, 2, 'Lead Technician', 0);

-- ================================================
-- TICKET LINE ITEMS
-- ================================================
-- Adding line items for various tickets
INSERT INTO ticket_line_items (ticket_id, service_id, line_type, description, quantity, unit_price_cents) VALUES
-- Ticket 1: Oil change (completed)
(1, 1, 'labor', 'Oil change labor', 1.00, 3999),
(1, 3, 'labor', 'Tire rotation labor', 1.00, 2999),

-- Ticket 2: Transmission service (completed)
(2, 5, 'labor', 'Transmission fluid service', 1.00, 15999),
(2, 20, 'labor', 'Multi-point inspection', 1.00, 0),

-- Ticket 3: Battery replacement (completed)
(3, 7, 'labor', 'Battery replacement labor', 1.00, 12999),
(3, 4, 'labor', 'Engine diagnostic', 1.00, 8999),

-- Ticket 4: Brake job (completed)
(4, 2, 'labor', 'Brake inspection', 4.00, 4999),

-- Ticket 5: Timing belt (in progress)
(5, 15, 'labor', 'Timing belt replacement', 1.00, 49999),
(5, 9, 'labor', 'Coolant flush while apart', 1.00, 6999),

-- Ticket 6: Transmission diagnostic (in progress)
(6, 4, 'labor', 'Transmission diagnostic', 1.00, 8999),

-- Ticket 7: AC recharge (in progress)
(7, 14, 'labor', 'AC system recharge', 1.00, 14999),

-- Ticket 8: Engine diagnostic (open)
(8, 4, 'labor', 'Engine diagnostic scan', 1.00, 8999),

-- Ticket 9: Suspension noise (open)
(9, 13, 'labor', 'Suspension inspection', 1.00, 5999),

-- Ticket 10: 30k service (open)
(10, 1, 'labor', 'Oil change', 1.00, 3999),
(10, 3, 'labor', 'Tire rotation', 1.00, 2999),
(10, 6, 'labor', 'Air filter replacement', 1.00, 2499),
(10, 20, 'labor', 'Multi-point inspection', 1.00, 0),

-- Ticket 11: Oil leak (open)
(11, 4, 'labor', 'Oil leak diagnostic', 1.00, 8999),

-- Ticket 12: Coolant leak (open)
(12, 9, 'labor', 'Coolant system flush', 1.00, 6999),

-- Ticket 13: Performance tuning (open)
(13, 10, 'labor', 'Spark plug replacement', 1.00, 9999),

-- Ticket 14: Brake service (open)
(14, 2, 'labor', 'Brake inspection', 1.00, 4999),

-- Ticket 15: Suspension/alignment (open)
(15, 13, 'labor', 'Suspension inspection', 1.00, 5999);

-- ================================================
-- TICKET PARTS USAGE
-- ================================================
-- Tracking parts used in service tickets
INSERT INTO ticket_parts (ticket_id, part_id, quantity_used, unit_cost_cents, markup_percentage, warranty_months, installed_by_mechanic_id) VALUES
-- Ticket 1: Oil change parts
(1, 1, 1, 899, 35.00, 12, 1),  -- Oil filter
(1, 17, 5, 899, 30.00, NULL, 1),  -- Engine oil

-- Ticket 2: Transmission service parts
(2, 19, 12, 999, 30.00, 36, 1),  -- Transmission fluid

-- Ticket 3: Battery replacement parts
(3, 11, 1, 8999, 25.00, 36, 6),  -- Car battery

-- Ticket 4: Brake job parts
(4, 5, 1, 4999, 40.00, 12, 3),  -- Front brake pads
(4, 6, 1, 4499, 40.00, 12, 3),  -- Rear brake pads
(4, 7, 1, 8999, 35.00, 12, 3),  -- Front rotors
(4, 8, 1, 7999, 35.00, 12, 3),  -- Rear rotors
(4, 9, 2, 799, 30.00, NULL, 4),  -- Brake fluid

-- Ticket 5: Timing belt parts (in progress)
(5, 24, 1, 15999, 35.00, 60, 3),  -- Timing belt kit
(5, 20, 1, 1499, 30.00, 12, 3),  -- Coolant

-- Ticket 7: AC recharge parts (in progress)
(7, 20, 2, 1499, 30.00, NULL, 6),  -- Coolant for AC system

-- Ticket 10: 30k service parts (planned)
(10, 1, 1, 899, 35.00, 12, NULL),  -- Oil filter
(10, 17, 5, 899, 30.00, NULL, NULL),  -- Engine oil
(10, 2, 1, 1999, 35.00, 12, NULL),  -- Air filter

-- Ticket 12: Coolant leak parts (planned)
(12, 20, 2, 1499, 30.00, 12, NULL),  -- Coolant
(12, 25, 1, 2499, 35.00, 24, NULL),  -- Upper radiator hose
(12, 26, 1, 2499, 35.00, 24, NULL),  -- Lower radiator hose

-- Ticket 13: Performance tuning parts (planned)
(13, 15, 1, 3999, 35.00, 24, NULL),  -- Spark plugs

-- Ticket 14: Brake service parts (planned)
(14, 5, 1, 4999, 40.00, 12, NULL),  -- Front brake pads
(14, 9, 2, 799, 30.00, NULL, NULL);  -- Brake fluid

-- ================================================
-- SERVICE PREREQUISITES
-- ================================================
-- Define service dependencies (which services should be done before others)
INSERT INTO service_prerequisites (service_id, prerequisite_service_id, is_required, recommended_gap_hours, reason) VALUES
-- Timing belt should have coolant flush
(15, 9, FALSE, 0, 'Coolant system should be serviced while timing belt is replaced'),

-- Transmission service benefits from prior diagnostic
(5, 4, FALSE, 0, 'Diagnostic helps identify specific transmission issues'),

-- Brake work should follow inspection
(2, 2, FALSE, 0, 'Inspection determines what brake work is needed'),

-- Engine work benefits from diagnostic
(10, 4, TRUE, 0, 'Diagnostic required to identify which spark plugs and ignition components need replacement'),

-- Fuel system cleaning after engine diagnostic
(11, 4, FALSE, 0, 'Engine diagnostic can identify fuel system issues'),

-- AC recharge should follow inspection
(14, 12, FALSE, 0, 'Exhaust system should be checked for AC compressor function'),

-- Multi-point inspection recommended before major service
(15, 20, FALSE, 0, 'Full inspection recommended before major timing belt service'),
(5, 20, FALSE, 0, 'Full inspection recommended before transmission service');

-- ================================================
-- SERVICE PACKAGES
-- ================================================
-- Create bundled service packages
INSERT INTO service_packages (name, description, package_discount_percentage, is_active, recommended_mileage_interval) VALUES
('Basic Maintenance Package', 'Essential maintenance services: oil change, tire rotation, and multi-point inspection', 15.00, TRUE, 5000),
('30K Mile Service', 'Comprehensive 30,000 mile service including all filters and fluids', 20.00, TRUE, 30000),
('60K Mile Service', 'Major 60,000 mile service with transmission service and brake inspection', 25.00, TRUE, 60000),
('90K Mile Service', 'Extensive 90,000 mile service including timing belt and cooling system', 30.00, TRUE, 90000),
('Brake Service Package', 'Complete brake service: inspection, pads, rotors, and fluid flush', 18.00, TRUE, NULL),
('Winter Prep Package', 'Prepare your vehicle for winter: battery test, coolant check, and wiper replacement', 12.00, TRUE, NULL),
('Summer Prep Package', 'Get ready for summer driving: AC check, coolant flush, and tire inspection', 12.00, TRUE, NULL),
('Pre-Purchase Inspection', 'Thorough inspection for used car buyers', 10.00, TRUE, NULL),
('Fleet Maintenance Bronze', 'Basic fleet vehicle maintenance package', 20.00, TRUE, 10000),
('Fleet Maintenance Silver', 'Intermediate fleet vehicle maintenance package', 25.00, TRUE, 10000),
('Fleet Maintenance Gold', 'Premium fleet vehicle maintenance package', 30.00, TRUE, 10000),
('Engine Performance Package', 'Boost engine performance: spark plugs, air filter, fuel system cleaning', 15.00, TRUE, NULL);

-- ================================================
-- SERVICE PACKAGE ITEMS
-- ================================================
-- Define which services are included in each package
INSERT INTO service_package_items (package_id, service_id, quantity, is_optional, discount_percentage, sequence_order) VALUES
-- Package 1: Basic Maintenance (services 1, 3, 20)
(1, 1, 1, FALSE, 15.00, 1),  -- Oil change
(1, 3, 1, FALSE, 15.00, 2),  -- Tire rotation
(1, 20, 1, FALSE, 15.00, 3),  -- Multi-point inspection

-- Package 2: 30K Mile Service
(2, 1, 1, FALSE, 20.00, 1),  -- Oil change
(2, 3, 1, FALSE, 20.00, 2),  -- Tire rotation
(2, 6, 1, FALSE, 20.00, 3),  -- Air filter replacement
(2, 16, 1, FALSE, 20.00, 4),  -- Cabin air filter
(2, 2, 1, FALSE, 20.00, 5),  -- Brake inspection
(2, 20, 1, FALSE, 20.00, 6),  -- Multi-point inspection

-- Package 3: 60K Mile Service
(3, 1, 1, FALSE, 25.00, 1),  -- Oil change
(3, 3, 1, FALSE, 25.00, 2),  -- Tire rotation
(3, 5, 1, FALSE, 25.00, 3),  -- Transmission service
(3, 2, 1, FALSE, 25.00, 4),  -- Brake inspection
(3, 6, 1, FALSE, 25.00, 5),  -- Air filter replacement
(3, 16, 1, FALSE, 25.00, 6),  -- Cabin air filter
(3, 9, 1, TRUE, 25.00, 7),  -- Coolant flush (optional)
(3, 20, 1, FALSE, 25.00, 8),  -- Multi-point inspection

-- Package 4: 90K Mile Service
(4, 15, 1, FALSE, 30.00, 1),  -- Timing belt replacement
(4, 5, 1, FALSE, 30.00, 2),  -- Transmission service
(4, 9, 1, FALSE, 30.00, 3),  -- Coolant flush
(4, 10, 1, FALSE, 30.00, 4),  -- Spark plug replacement
(4, 2, 1, FALSE, 30.00, 5),  -- Brake inspection
(4, 1, 1, FALSE, 30.00, 6),  -- Oil change
(4, 3, 1, FALSE, 30.00, 7),  -- Tire rotation
(4, 20, 1, FALSE, 30.00, 8),  -- Multi-point inspection

-- Package 5: Brake Service Package
(5, 2, 1, FALSE, 18.00, 1),  -- Brake inspection
(5, 8, 1, TRUE, 18.00, 2),  -- Wheel alignment (optional)

-- Package 6: Winter Prep Package
(6, 7, 1, TRUE, 12.00, 1),  -- Battery replacement (if needed)
(6, 9, 1, FALSE, 12.00, 2),  -- Coolant flush
(6, 18, 1, FALSE, 12.00, 3),  -- Windshield wiper replacement
(6, 20, 1, FALSE, 12.00, 4),  -- Multi-point inspection

-- Package 7: Summer Prep Package
(7, 14, 1, FALSE, 12.00, 1),  -- AC system recharge
(7, 9, 1, TRUE, 12.00, 2),  -- Coolant flush (optional)
(7, 3, 1, FALSE, 12.00, 3),  -- Tire rotation
(7, 20, 1, FALSE, 12.00, 4),  -- Multi-point inspection

-- Package 8: Pre-Purchase Inspection
(8, 20, 1, FALSE, 10.00, 1),  -- Multi-point inspection
(8, 2, 1, FALSE, 10.00, 2),  -- Brake inspection
(8, 13, 1, FALSE, 10.00, 3),  -- Suspension inspection
(8, 12, 1, FALSE, 10.00, 4),  -- Exhaust inspection
(8, 4, 1, TRUE, 10.00, 5),  -- Engine diagnostic (optional)

-- Package 9: Fleet Maintenance Bronze
(9, 1, 1, FALSE, 20.00, 1),  -- Oil change
(9, 3, 1, FALSE, 20.00, 2),  -- Tire rotation
(9, 19, 1, FALSE, 20.00, 3),  -- Fluid top-off

-- Package 10: Fleet Maintenance Silver
(10, 1, 1, FALSE, 25.00, 1),  -- Oil change
(10, 3, 1, FALSE, 25.00, 2),  -- Tire rotation
(10, 2, 1, FALSE, 25.00, 3),  -- Brake inspection
(10, 6, 1, FALSE, 25.00, 4),  -- Air filter replacement
(10, 20, 1, FALSE, 25.00, 5),  -- Multi-point inspection

-- Package 11: Fleet Maintenance Gold
(11, 1, 1, FALSE, 30.00, 1),  -- Oil change
(11, 3, 1, FALSE, 30.00, 2),  -- Tire rotation
(11, 2, 1, FALSE, 30.00, 3),  -- Brake inspection
(11, 6, 1, FALSE, 30.00, 4),  -- Air filter replacement
(11, 16, 1, FALSE, 30.00, 5),  -- Cabin air filter
(11, 19, 1, FALSE, 30.00, 6),  -- Fluid top-off
(11, 20, 1, FALSE, 30.00, 7),  -- Multi-point inspection

-- Package 12: Engine Performance Package
(12, 10, 1, FALSE, 15.00, 1),  -- Spark plug replacement
(12, 6, 1, FALSE, 15.00, 2),  -- Air filter replacement
(12, 11, 1, FALSE, 15.00, 3),  -- Fuel system cleaning
(12, 4, 1, TRUE, 15.00, 4);  -- Engine diagnostic (optional)

-- ================================================
-- VERIFICATION & SUMMARY
-- ================================================
SELECT 'Sample data has been successfully loaded!' as Status;

-- Show summary of inserted data
SELECT 'Services' as Table_Name, COUNT(*) as Record_Count FROM services
UNION ALL
SELECT 'Specializations', COUNT(*) FROM specializations
UNION ALL
SELECT 'Parts', COUNT(*) FROM parts
UNION ALL
SELECT 'Customers', COUNT(*) FROM customers
UNION ALL
SELECT 'Vehicles', COUNT(*) FROM vehicles
UNION ALL
SELECT 'Mechanics', COUNT(*) FROM mechanics
UNION ALL
SELECT 'Mechanic Specializations', COUNT(*) FROM mechanic_specializations
UNION ALL
SELECT 'Service Tickets', COUNT(*) FROM service_tickets
UNION ALL
SELECT 'Ticket Mechanics', COUNT(*) FROM ticket_mechanics
UNION ALL
SELECT 'Ticket Line Items', COUNT(*) FROM ticket_line_items
UNION ALL
SELECT 'Ticket Parts', COUNT(*) FROM ticket_parts
UNION ALL
SELECT 'Service Prerequisites', COUNT(*) FROM service_prerequisites
UNION ALL
SELECT 'Service Packages', COUNT(*) FROM service_packages
UNION ALL
SELECT 'Service Package Items', COUNT(*) FROM service_package_items;
