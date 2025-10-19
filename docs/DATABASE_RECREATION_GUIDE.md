# Database Recreation Guide

This guide explains how to recreate the Mechanic Shop V1 database from scratch using the provided SQL script.

## Prerequisites

- MySQL Server installed (version 5.7 or higher, or MySQL 8.0+)
- MySQL client or GUI tool (MySQL Workbench, DBeaver, phpMyAdmin, etc.)
- Admin/root privileges for MySQL

## Method 1: Using MySQL Command Line

### Step 1: Open MySQL Command Line

```bash
mysql -u root -p
```

Enter your MySQL root password when prompted.

### Step 2: Run the SQL Script

From within MySQL:

```sql
source K:\Mechanic-Shop-V1\docs\recreate_database.sql
```

Or from the command line directly:

```bash
mysql -u root -p < K:\Mechanic-Shop-V1\docs\recreate_database.sql
```

### Step 3: Verify Database Creation

```sql
USE mechanic_shop_v1;
SHOW TABLES;
```

You should see 14 tables:
- customers
- vehicles
- mechanics
- services
- service_tickets
- ticket_line_items
- ticket_mechanics
- parts
- ticket_parts
- specializations
- mechanic_specializations
- service_prerequisites
- service_packages
- service_package_items

## Method 2: Using MySQL Workbench

1. Open MySQL Workbench
2. Connect to your MySQL server
3. Go to **File** → **Open SQL Script**
4. Navigate to `K:\Mechanic-Shop-V1\docs\recreate_database.sql`
5. Click the lightning bolt icon (⚡) to execute the script
6. Check the Output panel for confirmation messages

## Method 3: Using DBeaver or Other GUI Tools

1. Open your database management tool
2. Connect to MySQL server
3. Open SQL Editor
4. Load the file `recreate_database.sql`
5. Execute the script
6. Refresh the database list to see the new database

## What the Script Does

1. **Drops existing database** (if it exists) named `mechanic_shop_v1`
2. **Creates new database** named `mechanic_shop_v1`
3. **Creates 14 tables** with proper relationships:
   - Core tables: customers, vehicles, mechanics, services, service_tickets
   - Junction tables: ticket_mechanics, ticket_line_items, ticket_parts, etc.
   - Supporting tables: parts, specializations, service_packages, etc.
4. **Sets up all foreign keys** and relationships
5. **Creates indexes** for optimized queries
6. **Includes sample data** (commented out by default)

## Optional: Adding Sample Data

If you want to populate the database with sample data, edit the SQL script and uncomment the INSERT statements in the "SAMPLE DATA" section:

```sql
-- Remove the -- from these lines:
INSERT INTO services (name, default_labor_minutes, base_price_cents) VALUES
('Oil Change', 30, 3999),
-- ... etc
```

Then run the script again.

## Database Schema Overview

### Core Tables

**customers** - Customer information and authentication
- Stores customer details, address, and hashed passwords
- One-to-many with vehicles and service_tickets

**vehicles** - Customer vehicle information
- Stores VIN, make, model, year, color
- Belongs to one customer

**mechanics** - Mechanic employee data
- Stores name, contact info, salary, active status
- Many-to-many with service_tickets through ticket_mechanics

**services** - Available service types
- Defines service catalog with pricing and labor time
- Used in ticket_line_items and service_packages

**service_tickets** - Work orders
- Central table for tracking repair jobs
- Links customers, vehicles, and mechanics

### Junction Tables

**ticket_mechanics** - Mechanic assignments to tickets
- Tracks which mechanics worked on which tickets
- Records role and minutes worked

**ticket_line_items** - Services performed on tickets
- Line items for services on a ticket
- Includes pricing and quantity

**ticket_parts** - Parts used in tickets
- Tracks parts installed with warranty and cost
- Links to installing mechanic

**mechanic_specializations** - Mechanic certifications
- Tracks certifications and skill levels
- Includes expiration dates

**service_prerequisites** - Service dependencies
- Defines which services require other services
- Used for service ordering and recommendations

**service_package_items** - Bundled service offerings
- Defines which services are in each package
- Includes discount information

### Supporting Tables

**parts** - Parts inventory
- Maintains parts catalog and stock levels
- Triggers reorder when stock is low

**specializations** - Certification types
- Defines available certifications
- Categories for different skill areas

**service_packages** - Service bundles
- Predefined service combinations
- Package-level discounts

## After Database Creation

### Step 1: Update Flask Configuration

Ensure your `config.py` has the correct database connection:

```python
SQLALCHEMY_DATABASE_URI = 'mysql+pymysql://root:password@localhost/mechanic_shop_v1'
```

Replace `password` with your actual MySQL root password.

### Step 2: Run Flask Migrations (if needed)

If you make model changes later, use Flask-Migrate:

```bash
flask db stamp head
```

This tells Flask-Migrate that the database is up to date.

### Step 3: Start the Application

```bash
python app.py
```

## Troubleshooting

### Error: "Database already exists"

The script drops the existing database, but if you have connections open, you may need to:

```sql
-- Check for active connections
SHOW PROCESSLIST;

-- Kill specific connection
KILL connection_id;
```

### Error: "Access denied"

Ensure you're running MySQL with admin privileges:

```bash
mysql -u root -p
```

### Error: "Unknown database"

The script creates the database, so this shouldn't happen. If it does, verify the script ran completely.

### Permission Issues

If you encounter permission errors, you may need to grant privileges:

```sql
GRANT ALL PRIVILEGES ON mechanic_shop_v1.* TO 'your_user'@'localhost';
FLUSH PRIVILEGES;
```

## Backup and Restore

### Creating a Backup

```bash
mysqldump -u root -p mechanic_shop_v1 > backup.sql
```

### Restoring from Backup

```bash
mysql -u root -p mechanic_shop_v1 < backup.sql
```

## Database Verification

After creation, verify the database structure:

```sql
USE mechanic_shop_v1;

-- Check table count
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'mechanic_shop_v1';

-- View all tables
SHOW TABLES;

-- Check foreign keys
SELECT table_name, constraint_name, constraint_type 
FROM information_schema.table_constraints 
WHERE table_schema = 'mechanic_shop_v1' 
AND constraint_type = 'FOREIGN KEY';

-- Check indexes
SELECT table_name, index_name, column_name 
FROM information_schema.statistics 
WHERE table_schema = 'mechanic_shop_v1'
ORDER BY table_name, index_name;
```

## Next Steps

1. **Test API endpoints** using Postman (see `POSTMAN_SETUP_GUIDE.md`)
2. **Register a test user** via `/auth/register`
3. **Create test data** (mechanics, vehicles, services)
4. **Test the complete workflow** from customer registration to service ticket completion

## Support

If you encounter issues:
1. Check MySQL error logs
2. Verify MySQL version compatibility
3. Ensure all prerequisites are met
4. Review the SQL script for any syntax errors specific to your MySQL version
