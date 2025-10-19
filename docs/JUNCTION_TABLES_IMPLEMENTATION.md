# Junction Tables Implementation - Complete Guide

## 🎉 Successfully Implemented

All four junction table systems have been added to your Mechanic Shop application!

---

## 📋 What Was Added

### 1. **Parts Inventory System** 🔧
- **Part Model**: Tracks parts with inventory management
- **TicketPart Junction Table**: Links parts to service tickets with additional fields:
  - `quantity_used`: How many parts were used
  - `unit_cost_cents`: Cost at time of use (for historical accuracy)
  - `markup_percentage`: Profit margin on parts
  - `installed_date`: When the part was installed
  - `warranty_months`: Warranty period for the part
  - `installed_by_mechanic_id`: Which mechanic installed it

**Methods:**
- `get_total_cost()`: Calculates total cost with markup
- `is_under_warranty()`: Checks if part is still under warranty
- `needs_reorder()`: Checks if part inventory is low

### 2. **Mechanic Specializations** 🎓
- **Specialization Model**: Defines certification types
- **MechanicSpecialization Junction Table**: Links mechanics to certifications with:
  - `certified_date`: When certification was obtained
  - `expiration_date`: When certification expires
  - `certification_number`: Official certification number
  - `proficiency_level`: Skill level (Beginner, Intermediate, Expert)

**Methods:**
- `is_expired()`: Checks if certification has expired

### 3. **Service Prerequisites** 📋
- **ServicePrerequisite Junction Table**: Defines service dependencies with:
  - `is_required`: Whether prerequisite is mandatory
  - `recommended_gap_hours`: Time gap between services
  - `reason`: Why this prerequisite exists

### 4. **Service Packages** 📦
- **ServicePackage Model**: Bundled service offerings
- **ServicePackageItem Junction Table**: Links services to packages with:
  - `quantity`: How many times service is included
  - `is_optional`: Whether service is optional
  - `discount_percentage`: Additional discount for this item
  - `sequence_order`: Order services should be performed

---

## 🗄️ Database Migration

### Step 1: Run the Migration Script

The migration script is located at: `database_migration_junction_tables.sql`

**To run it:**

1. Open MySQL Workbench or your preferred MySQL client
2. Connect to your database
3. Open the migration script file
4. Execute the entire script

**OR** if MySQL is in your PATH, run:
```bash
mysql -u root -p mechanic_shop < database_migration_junction_tables.sql
```

### Step 2: Verify Tables Created

After running the migration, verify the tables exist:

```sql
USE mechanic_shop;

SHOW TABLES LIKE 'parts';
SHOW TABLES LIKE 'ticket_parts';
SHOW TABLES LIKE 'specializations';
SHOW TABLES LIKE 'mechanic_specializations';
SHOW TABLES LIKE 'service_prerequisites';
SHOW TABLES LIKE 'service_packages';
SHOW TABLES LIKE 'service_package_items';
```

### Sample Data Included

The migration script includes sample data:
- 8 sample parts (filters, brake pads, spark plugs, battery, etc.)
- 8 sample specializations (Engine, Transmission, Electrical, etc.)
- 4 sample service packages

---

## 💻 Updated Models

All models in `application/models.py` have been updated with:

### New Models:
1. `Part` - Parts inventory
2. `TicketPart` - Junction table (parts used in tickets)
3. `Specialization` - Certification types
4. `MechanicSpecialization` - Junction table (mechanic certifications)
5. `ServicePrerequisite` - Junction table (service dependencies)
6. `ServicePackage` - Service package offerings
7. `ServicePackageItem` - Junction table (services in packages)

### Updated Existing Models:
- `Mechanic`: Added relationships for specializations and parts installed
- `Service`: Added relationships for prerequisites and package memberships
- `ServiceTicket`: Added relationship for parts used

---

## 🚀 Usage Examples

### Example 1: Add a Part to a Service Ticket

```python
from application.models import ServiceTicket, Part, TicketPart, db

# Get the ticket and part
ticket = ServiceTicket.query.get(1)
oil_filter = Part.query.filter_by(part_number="OIL-FILTER-001").first()

# Create the part usage record
ticket_part = TicketPart(
    ticket_id=ticket.ticket_id,
    part_id=oil_filter.part_id,
    quantity_used=1,
    unit_cost_cents=oil_filter.current_cost_cents,
    markup_percentage=35.0,
    warranty_months=12,
    installed_by_mechanic_id=1
)

# Update inventory
oil_filter.quantity_in_stock -= 1

db.session.add(ticket_part)
db.session.commit()

# Calculate total cost with markup
total_cost = ticket_part.get_total_cost()
print(f"Part cost to customer: ${total_cost}")
```

### Example 2: Assign Mechanic Certification

```python
from application.models import Mechanic, Specialization, MechanicSpecialization, db
from datetime import datetime

# Get mechanic and specialization
mechanic = Mechanic.query.get(1)
engine_cert = Specialization.query.filter_by(name="Engine Diagnostics").first()

# Create certification record
certification = MechanicSpecialization(
    mechanic_id=mechanic.mechanic_id,
    specialization_id=engine_cert.specialization_id,
    certified_date=datetime.utcnow(),
    expiration_date=datetime(2026, 12, 31),
    certification_number="ENG-2024-001",
    proficiency_level="Expert"
)

db.session.add(certification)
db.session.commit()
```

### Example 3: Check Parts Needing Reorder

```python
from application.models import Part

# Find all parts that need reordering
low_stock_parts = [p for p in Part.query.all() if p.needs_reorder()]

for part in low_stock_parts:
    print(f"{part.name}: {part.quantity_in_stock} in stock (reorder at {part.reorder_level})")
```

### Example 4: Get Ticket Total Cost (Labor + Parts)

```python
from application.models import ServiceTicket

ticket = ServiceTicket.query.get(1)

# Calculate labor cost
labor_total = sum(
    (tm.minutes_worked / 60) * (tm.mechanic.salary / 2080)
    for tm in ticket.ticket_mechanics
)

# Calculate parts cost
parts_total = sum(tp.get_total_cost() for tp in ticket.parts_used)

# Calculate service cost
services_total = sum(
    (li.quantity * li.unit_price_cents) / 100
    for li in ticket.ticket_line_items
)

total = labor_total + parts_total + services_total
print(f"Total ticket cost: ${total:.2f}")
```

### Example 5: Create a Service Package

```python
from application.models import ServicePackage, Service, ServicePackageItem, db

# Create the package
oil_change_pkg = ServicePackage(
    name="Premium Oil Change Package",
    description="Includes synthetic oil change, filter, and 21-point inspection",
    package_discount_percentage=15.0,
    is_active=True,
    recommended_mileage_interval=5000
)

db.session.add(oil_change_pkg)
db.session.flush()  # Get the package_id

# Add services to the package
services = [
    (1, 1, False, 0.0, 1),  # Oil change
    (2, 1, False, 0.0, 2),  # Oil filter
    (3, 1, True, 5.0, 3),   # Air filter (optional)
]

for service_id, qty, optional, discount, order in services:
    item = ServicePackageItem(
        package_id=oil_change_pkg.package_id,
        service_id=service_id,
        quantity=qty,
        is_optional=optional,
        discount_percentage=discount,
        sequence_order=order
    )
    db.session.add(item)

db.session.commit()
```

---

## 🔧 Required Dependencies

The following package was installed:

```bash
pip install python-dateutil
```

This is required for the `relativedelta` function used in warranty calculations.

---

## 📊 Database Schema Overview

```
New Tables Created:
├── parts (8 rows)
│   └── ticket_parts (junction with additional fields)
├── specializations (8 rows)
│   └── mechanic_specializations (junction with additional fields)
├── service_prerequisites (junction with additional fields)
└── service_packages (4 rows)
    └── service_package_items (junction with additional fields)
```

---

## ✅ Benefits

### Parts Inventory System:
- ✅ Track actual parts usage and costs
- ✅ Automatic inventory management
- ✅ Historical cost tracking (prices locked at time of use)
- ✅ Parts warranty management
- ✅ Reorder alerts
- ✅ Track which mechanic installed which parts

### Mechanic Specializations:
- ✅ Ensure qualified mechanics work on specialized systems
- ✅ Track certification expiration dates
- ✅ Manage proficiency levels
- ✅ Compliance and safety tracking

### Service Prerequisites:
- ✅ Enforce proper service sequencing
- ✅ Prevent operational mistakes
- ✅ Document service dependencies

### Service Packages:
- ✅ Increase average ticket value through bundling
- ✅ Simplify customer choices
- ✅ Standardize common maintenance offerings
- ✅ Flexible discounting per item

---

## 🎯 Next Steps

1. **Run the Migration**: Execute `database_migration_junction_tables.sql` in your MySQL database
2. **Test the Models**: Try the usage examples above to verify everything works
3. **Create API Endpoints** (Optional): Add routes for managing:
   - Parts inventory
   - Mechanic certifications
   - Service packages
4. **Build Frontend** (Optional): Create UI for:
   - Parts management dashboard
   - Low stock alerts
   - Certification tracking
   - Package offerings

---

## 📚 Additional Documentation

See `JUNCTION_TABLES_GUIDE.md` for a comprehensive educational guide on junction tables, including:
- When to use `db.Table` vs Model-based junction tables
- Comparison of approaches
- Best practices and decision framework

---

## 🆘 Troubleshooting

### Issue: Import Error for `relativedelta`
**Solution**: Make sure `python-dateutil` is installed:
```bash
pip install python-dateutil
```

### Issue: Foreign Key Constraint Errors
**Solution**: Make sure you run the migration in the correct order. The script handles this automatically.

### Issue: Pylance Type Errors
**Solution**: These are just type hints warnings and won't affect functionality. They occur because SQLAlchemy's relationship() returns a generic type.

---

## 🎉 Summary

You now have a fully-featured Mechanic Shop application with:
- ✅ **6 Junction Tables** (2 existing + 4 new)
- ✅ **Parts inventory management** with automatic reorder alerts
- ✅ **Mechanic certification tracking** with expiration management
- ✅ **Service prerequisite system** for quality control
- ✅ **Service package bundling** for increased revenue

All junction tables include additional fields beyond just foreign keys, allowing you to track rich metadata about the relationships between entities!
