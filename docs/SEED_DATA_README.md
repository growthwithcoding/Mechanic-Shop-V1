# Seed Data - Quick Reference

## Execution Order

**CRITICAL**: The seed data must be loaded BEFORE running Postman collection tests!

```sql
-- Step 1: Create database structure
SOURCE docs/recreate_database.sql;

-- Step 2: Load seed data
SOURCE docs/seed_sample_data.sql;

-- Step 3: Run Postman collection (adds 2 customers, 1 vehicle, 2 mechanics, 2 tickets)
```

## What the Seed Data Creates

### Core Data (No Foreign Keys)
- **20 Services** - Complete service catalog
- **12 Specializations** - Professional certifications
- **35 Parts** - Full inventory with stock levels

### Customer & Vehicle Data
- **8 Customers** (IDs 1-8) - Postman adds customers 9-10
- **15 Vehicles** (IDs 1-15) - Postman adds vehicle 16

### Mechanic Data  
- **8 Mechanics** (IDs 1-8) - Postman adds mechanics 9-10
- **20 Mechanic Specializations** - Only for mechanics 1-8

### Service Ticket Data
- **15 Service Tickets** (IDs 1-15) - Postman adds tickets 16-17
  - 4 Completed tickets
  - 3 In-progress tickets
  - 8 Open tickets
- **17 Ticket Mechanic Assignments** - Only using mechanics 1-8
- **22 Ticket Line Items** - Service charges
- **17 Ticket Parts** - Parts usage tracking

### Configuration Data
- **8 Service Prerequisites** - Service dependencies
- **12 Service Packages** - Bundled offerings
- **46 Service Package Items** - Package contents

## ID Ranges Summary

| Table | Seed Data IDs | Postman IDs | Total |
|-------|--------------|-------------|-------|
| Customers | 1-8 | 9-10 | 10 |
| Vehicles | 1-15 | 16 | 16 |
| Mechanics | 1-8 | 9-10 | 10 |
| Service Tickets | 1-15 | 16-17 | 17 |

## Key Features

✅ **No Duplication** - Seed data doesn't conflict with Postman data  
✅ **Proper References** - All foreign keys point to existing records  
✅ **Realistic Data** - Industry-standard formats and values  
✅ **Complete Coverage** - All 14 tables have sample data  
✅ **Interconnected** - Demonstrates all relationships  

## Quick Verification

After loading seed data, run:

```sql
-- Check record counts
SELECT 'Services' as Table_Name, COUNT(*) as Record_Count FROM services
UNION ALL SELECT 'Customers', COUNT(*) FROM customers
UNION ALL SELECT 'Vehicles', COUNT(*) FROM vehicles
UNION ALL SELECT 'Mechanics', COUNT(*) FROM mechanics
UNION ALL SELECT 'Service Tickets', COUNT(*) FROM service_tickets;

-- Expected results (BEFORE Postman):
-- Services: 20
-- Customers: 8
-- Vehicles: 15
-- Mechanics: 8
-- Service Tickets: 15
```

## Documentation

For complete details, see:
- `docs/SEED_DATA_GUIDE.md` - Comprehensive documentation
- `docs/seed_sample_data.sql` - The actual seed script
- `docs/recreate_database.sql` - Database structure creation

## Notes

- All passwords use bcrypt with 12 rounds
- Timestamps use realistic 2024 dates
- VINs follow 17-character standard format
- Prices stored in cents (no decimal issues)
- Part numbers use industry prefixes
- All data designed to work together seamlessly
