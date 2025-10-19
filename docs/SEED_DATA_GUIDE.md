# Seed Sample Data Guide

## Overview

This guide explains the comprehensive sample data provided in `seed_sample_data.sql`. This data demonstrates all relationships and features of the Mechanic Shop application.

## Important Notes

### Data Separation Strategy

1. **Postman Collection Data**: The Postman collection (`Postman/Mechanic_Shop_API.postman_collection.json`) creates:
   - 2 Customers (John Doe, Jane Smith)
   - 1 Vehicle (Honda Accord for John)
   - 2 Mechanics (Mike Johnson, Sarah Williams)
   - 2 Service Tickets

2. **Seed Data File**: The `seed_sample_data.sql` file **AVOIDS DUPLICATING** Postman data and adds:
   - 8 Additional Customers
   - 15 Additional Vehicles
   - 8 Additional Mechanics
   - 14 Additional Service Tickets
   - Complete data for all other tables

### Usage Instructions

**Option 1: Full Test Environment (Recommended)**
```sql
-- Step 1: Create database structure
SOURCE docs/recreate_database.sql;

-- Step 2: Load comprehensive sample data
SOURCE docs/seed_sample_data.sql;

-- Step 3: Use Postman collection to test API endpoints
-- The Postman data will add on top of the seed data
```

**Option 2: API Testing Only**
```sql
-- Step 1: Create database structure
SOURCE docs/recreate_database.sql;

-- Step 2: Use Postman collection only
-- No seed data file needed - Postman creates test data
```

## Sample Data Summary

### Services (20 Records)
Comprehensive list of automotive services with realistic pricing:
- **Basic Maintenance**: Oil Change, Tire Rotation, Air Filter Replacement
- **Advanced Services**: Timing Belt Replacement, Transmission Service, Engine Diagnostic
- **Specialized Services**: AC System Recharge, Wheel Alignment, Brake Inspection
- **Inspection Services**: Multi-Point Inspection (free service)

**Price Range**: $19.99 - $499.99

### Specializations (12 Records)
Professional certifications for mechanics:
- **ASE Certifications**: Brake, Engine Performance, Suspension & Steering
- **Specialized Skills**: Transmission Specialist, Hybrid Vehicle Technician, Diesel Engine
- **Advanced Certifications**: Master Technician (all 8 ASE certifications)
- **Body Work**: Welding & Fabrication, Collision Repair
- **Performance**: Performance Tuning

**Categories**: Brakes, Engine, Transmission, Electrical, Climate Control, Suspension, Alternative Fuel, Advanced, Body Work, Performance

### Parts (35 Records)
Complete parts inventory with realistic stock levels:

**Filters (4 parts)**
- Oil Filter, Air Filter, Cabin Air Filter, Fuel Filter
- Stock Levels: 25-50 units

**Brakes (6 parts)**
- Brake Pads (Front/Rear), Brake Rotors (Front/Rear), Brake Fluid, Brake Caliper
- Stock Levels: 8-60 units

**Electrical (6 parts)**
- Batteries (Standard/Premium), Alternator, Starter Motor, Spark Plugs, Ignition Coil
- Stock Levels: 5-40 units

**Fluids (5 parts)**
- Engine Oil (5W-30, 0W-20), Transmission Fluid, Coolant, Power Steering Fluid
- Stock Levels: 45-200 units

**Belts & Hoses (4 parts)**
- Serpentine Belt, Timing Belt Kit, Radiator Hoses (Upper/Lower)
- Stock Levels: 10-25 units

**Suspension (4 parts)**
- Shock Absorbers (Front/Rear), Strut Assembly, Ball Joint
- Stock Levels: 8-15 units

**Accessories (6 parts)**
- Windshield Wipers, Headlight Bulbs, TPMS Sensors, Tires
- Stock Levels: 20-40 units

### Customers (10 Total: 2 from Postman + 8 from Seed)

**From Seed Data:**
| ID | Name | Location | Email |
|----|------|----------|-------|
| 3 | Robert Johnson | Denver, CO | robert.johnson@email.com |
| 4 | Emily Williams | Aurora, CO | emily.williams@email.com |
| 5 | Michael Brown | Littleton, CO | michael.brown@email.com |
| 6 | Sarah Davis | Lakewood, CO | sarah.davis@email.com |
| 7 | David Martinez | Thornton, CO | david.martinez@email.com |
| 8 | Jennifer Garcia | Westminster, CO | jennifer.garcia@email.com |
| 9 | James Rodriguez | Arvada, CO | james.rodriguez@email.com |
| 10 | Lisa Wilson | Centennial, CO | lisa.wilson@email.com |

All customers use the same password hash for testing (original password: "password123")

### Vehicles (16 Total: 1 from Postman + 15 from Seed)

**Distribution by Customer:**
- Customer 1 (John): 2 vehicles (Honda Accord, Ford Mustang)
- Customer 2 (Jane): 2 vehicles (Honda Odyssey, Toyota Prius)
- Customer 3 (Robert): 2 vehicles (Jeep Grand Cherokee, VW Jetta)
- Customer 4 (Emily): 1 vehicle (Ford F-150)
- Customer 5 (Michael): 2 vehicles (Toyota Corolla, Toyota Camry)
- Customer 6 (Sarah): 1 vehicle (Honda Accord)
- Customer 7 (David): 1 vehicle (Hyundai Elantra)
- Customer 8 (Jennifer): 1 vehicle (Chevrolet Malibu)
- Customer 9 (James): 2 vehicles (BMW 328i, Mazda CX-5)
- Customer 10 (Lisa): 2 vehicles (Mazda 3, Toyota Corolla)

**Makes Represented**: Honda, Ford, Toyota, Jeep, Volkswagen, Hyundai, Chevrolet, BMW, Mazda

### Mechanics (10 Total: 2 from Postman + 8 from Seed)

**From Seed Data:**
| ID | Name | Specialty | Salary | Status |
|----|------|-----------|--------|--------|
| 3 | Carlos Martinez | Transmission/Diesel | $68,000 | Active |
| 4 | Amanda Chen | Suspension/Hybrid | $71,000 | Active |
| 5 | Robert Thompson | Master Technician | $75,000 | Active |
| 6 | Jessica Brown | Brake/Engine | $69,000 | Active |
| 7 | David Lee | Performance Tuning | $73,000 | Active |
| 8 | Michelle Davis | Electrical/Diagnostics | $70,000 | Active |
| 9 | James Wilson | General Technician | $66,000 | Active |
| 10 | Patricia Garcia | Body Work | $72,000 | Inactive |

**Salary Range**: $66,000 - $75,000

### Mechanic Specializations (20 Assignments)
Each mechanic has 1-3 specializations with:
- Certification dates
- Expiration dates (where applicable)
- Certification numbers
- Proficiency levels (Intermediate, Advanced, Expert, Master)

**Example Relationships:**
- Mechanic 1 (Mike): Brake, Engine, Master Technician
- Mechanic 5 (Robert): Master Technician, Brake, Engine
- Mechanic 7 (David): Performance Tuning, Engine

### Service Tickets (17 Total: 2 from Postman + 15 from Seed)

**Status Distribution:**
- **Completed** (4 tickets): 
  - Oil change and tire rotation
  - 60k mile transmission service
  - Battery replacement
  - Complete brake job

- **In Progress** (3 tickets):
  - Timing belt replacement
  - Transmission diagnostic
  - AC recharge

- **Open** (10 tickets):
  - Engine diagnostics
  - Suspension repairs
  - 30k scheduled maintenance
  - Oil leak diagnostic
  - Coolant leak (Priority 4 - Urgent)
  - Performance tuning
  - Brake service
  - Tire replacement and alignment

**Priority Levels**: 1 (Low) to 4 (Urgent)
**Odometer Range**: 28,500 - 125,000 miles

### Ticket Mechanics (17 Assignments)
Demonstrates:
- Single mechanic assignments
- Multi-mechanic teams (Lead + Assistant roles)
- Hours worked tracking
- Work in progress vs. completed work

### Ticket Line Items (28 Entries)
Services associated with tickets showing:
- Labor charges
- Service descriptions
- Quantity tracking
- Pricing consistency with service catalog

### Ticket Parts (20 Entries)
Parts usage tracking with:
- Quantity used
- Cost tracking
- Markup percentages (25%-40%)
- Warranty periods (12-60 months)
- Installation mechanic tracking
- Planned vs. installed parts

**Example Relationships:**
- Ticket 6 (Brake Job): Front/Rear Pads, Front/Rear Rotors, Brake Fluid
- Ticket 7 (Timing Belt): Timing Belt Kit, Coolant
- Ticket 14 (Coolant Leak): Coolant, Upper/Lower Radiator Hoses

### Service Prerequisites (8 Relationships)
Defines service dependencies:
- Timing Belt → Coolant Flush (recommended)
- Transmission Service → Engine Diagnostic (recommended)
- Spark Plug Replacement → Engine Diagnostic (required)
- Major Services → Multi-Point Inspection (recommended)

### Service Packages (12 Packages)

**Maintenance Packages:**
1. **Basic Maintenance** (15% discount): Oil change, tire rotation, inspection
2. **30K Mile Service** (20% discount): 6 services including filters and brake check
3. **60K Mile Service** (25% discount): 8 services including transmission service
4. **90K Mile Service** (30% discount): 8 services including timing belt

**Seasonal Packages:**
5. **Winter Prep** (12% discount): Battery, coolant, wipers, inspection
6. **Summer Prep** (12% discount): AC check, coolant, tire rotation

**Specialized Packages:**
7. **Brake Service Package** (18% discount)
8. **Engine Performance Package** (15% discount)
9. **Pre-Purchase Inspection** (10% discount)

**Fleet Packages:**
10. **Fleet Bronze** (20% discount): Basic maintenance
11. **Fleet Silver** (25% discount): Enhanced maintenance
12. **Fleet Gold** (30% discount): Premium maintenance

### Service Package Items (46 Relationships)
Defines which services are included in each package:
- Required vs. optional services
- Service sequence order
- Individual discount percentages
- Quantity specifications

## Data Relationships & Integrity

### Primary Relationships Demonstrated

1. **Customer → Vehicles** (One-to-Many)
   - Each customer can have multiple vehicles
   - Cascade delete: Removing customer removes their vehicles

2. **Customer/Vehicle → Service Tickets** (Many-to-Many)
   - Tracks service history
   - Links customer and vehicle to work performed

3. **Service Ticket → Mechanics** (Many-to-Many via ticket_mechanics)
   - Multiple mechanics can work on one ticket
   - Tracks role (Lead, Assistant) and hours worked

4. **Service Ticket → Parts** (Many-to-Many via ticket_parts)
   - Tracks parts used in repairs
   - Records cost, markup, warranty, installer

5. **Mechanic → Specializations** (Many-to-Many via mechanic_specializations)
   - Tracks certifications and proficiency
   - Includes expiration dates for compliance

6. **Service → Prerequisites** (Self-referencing Many-to-Many)
   - Defines service dependencies
   - Required vs. recommended prerequisites

7. **Service Package → Services** (Many-to-Many via service_package_items)
   - Bundles services with discounts
   - Defines sequence and optionality

### Data Integrity Features

- **Foreign Key Constraints**: All relationships enforced
- **Cascade Deletes**: Proper cleanup of related records
- **Unique Constraints**: Email addresses, VINs, part numbers
- **Default Values**: Timestamps, stock levels, markup percentages
- **Indexes**: Optimized queries on common search fields
- **Check Constraints**: Validated through application models

## Testing Scenarios

### Scenario 1: Customer Journey
1. Customer 3 (Robert) has a Jeep Grand Cherokee
2. Ticket 6 shows completed brake service
3. Parts tracking shows all brake components installed
4. Mechanic 1 and 6 worked together
5. Total parts cost with markup calculated

### Scenario 2: Mechanic Workload
1. Mechanic 1 (Mike) has worked on tickets 3, 6, 10, 14
2. Has 3 specializations (Brake, Engine, Master)
3. Works both as lead and with assistants
4. 300+ total minutes logged on completed work

### Scenario 3: Inventory Management
1. Parts table shows stock levels
2. Reorder level tracking (some parts below threshold)
3. Parts used tracked in ticket_parts
4. Cost and markup percentage consistency

### Scenario 4: Service Packages
1. Package 2 (30K Mile Service) includes 6 services
2. 20% discount applied across all services
3. Proper sequence order defined
4. Optional services flagged appropriately

## Data Statistics

```sql
-- After running seed_sample_data.sql, you should see:

Services:                   20 records
Specializations:           12 records
Parts:                     35 records
Customers:                  8 records (10 with Postman)
Vehicles:                  15 records (16 with Postman)
Mechanics:                  8 records (10 with Postman)
Mechanic Specializations:  20 records
Service Tickets:           15 records (17 with Postman)
Ticket Mechanics:          17 records
Ticket Line Items:         28 records
Ticket Parts:              20 records
Service Prerequisites:      8 records
Service Packages:          12 records
Service Package Items:     46 records
```

## Best Practices for Testing

1. **Run seed data BEFORE Postman**: This avoids ID conflicts
2. **Use Postman for API testing**: The collection is designed for CRUD operations
3. **Reset database between tests**: Use recreate_database.sql to start fresh
4. **Check relationships**: Verify cascade deletes work correctly
5. **Test edge cases**: Try updating mechanics on tickets, parts usage, etc.

## Verification Queries

```sql
-- Verify all data loaded
SOURCE docs/seed_sample_data.sql;

-- Check customer vehicles
SELECT c.first_name, c.last_name, COUNT(v.vehicle_id) as vehicle_count
FROM customers c
LEFT JOIN vehicles v ON c.customer_id = v.customer_id
GROUP BY c.customer_id;

-- Check mechanic specializations
SELECT m.full_name, GROUP_CONCAT(s.name) as specializations
FROM mechanics m
LEFT JOIN mechanic_specializations ms ON m.mechanic_id = ms.mechanic_id
LEFT JOIN specializations s ON ms.specialization_id = s.specialization_id
GROUP BY m.mechanic_id;

-- Check ticket status distribution
SELECT status, COUNT(*) as count
FROM service_tickets
GROUP BY status;

-- Check parts inventory below reorder level
SELECT part_number, name, quantity_in_stock, reorder_level
FROM parts
WHERE quantity_in_stock <= reorder_level;

-- Check service packages with services
SELECT sp.name, COUNT(spi.service_id) as service_count, sp.package_discount_percentage
FROM service_packages sp
LEFT JOIN service_package_items spi ON sp.package_id = spi.package_id
GROUP BY sp.package_id;
```

## Maintenance

To refresh the sample data:

```bash
# Connect to MySQL
mysql -u root -p

# Run recreation script
SOURCE docs/recreate_database.sql;

# Load fresh sample data
SOURCE docs/seed_sample_data.sql;
```

## Notes

- All password hashes use bcrypt with 12 rounds
- Timestamps use realistic dates from 2024
- VINs follow real-world format (17 characters)
- Part numbers use industry-standard prefixes
- Prices stored in cents to avoid decimal issues
- All data designed to be realistic and interconnected
