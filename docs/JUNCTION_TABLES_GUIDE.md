# Junction Tables with Additional Fields - Complete Guide

## 📚 Learning Objectives

- Understand the purpose of junction tables in many-to-many relationships
- Differentiate between `db.Table` and Model-based junction tables
- Learn when to use each approach
- Explore real implementation in the Mechanic Shop project

---

## Introduction

In SQLAlchemy, many-to-many relationships require a **junction table** (also called an association or join table) to link two entities. SQLAlchemy provides two approaches:

1. **`db.Table`**: Simple, unmodeled junction table (no additional fields)
2. **Model Class**: Full model for complex junction tables (with additional fields)

---

## Approach 1: Using `db.Table` (Simple Junction Table)

### When to Use
- The junction table **only** needs to store foreign keys
- No additional metadata or attributes required
- Simple many-to-many relationships

### Example Implementation

```python
from application.extensions import db
from sqlalchemy.orm import Mapped, mapped_column
from typing import List

# Simple junction table using db.Table
mechanic_service_ticket = db.Table(
    'mechanic_service_tickets',
    db.Model.metadata,
    db.Column('mechanic_id', db.ForeignKey('mechanics.mechanic_id'), primary_key=True),
    db.Column('ticket_id', db.ForeignKey('service_tickets.ticket_id'), primary_key=True)
)


class Mechanic(db.Model):
    __tablename__ = 'mechanics'
    
    mechanic_id: Mapped[int] = mapped_column(primary_key=True)
    full_name: Mapped[str] = mapped_column(db.String(255), nullable=False)
    email: Mapped[str] = mapped_column(db.String(255), nullable=False, unique=True)
    phone: Mapped[str] = mapped_column(db.String(50), nullable=False)
    salary: Mapped[int] = mapped_column(nullable=False)
    
    # Direct many-to-many relationship
    service_tickets: Mapped[List['ServiceTicket']] = db.relationship(
        'ServiceTicket',
        secondary=mechanic_service_ticket,
        back_populates='mechanics'
    )


class ServiceTicket(db.Model):
    __tablename__ = 'service_tickets'
    
    ticket_id: Mapped[int] = mapped_column(primary_key=True)
    vehicle_id: Mapped[int] = mapped_column(db.ForeignKey('vehicles.vehicle_id'), nullable=False)
    status: Mapped[str] = mapped_column(db.String(50), nullable=False)
    problem_description: Mapped[str] = mapped_column(db.Text, nullable=False)
    
    # Direct many-to-many relationship
    mechanics: Mapped[List['Mechanic']] = db.relationship(
        'Mechanic',
        secondary=mechanic_service_ticket,
        back_populates='service_tickets'
    )
```

### Usage Example

```python
# Create instances
mechanic = Mechanic(full_name="John Smith", email="john@shop.com", 
                    phone="555-0100", salary=50000)
ticket = ServiceTicket(vehicle_id=1, status="Open", 
                       problem_description="Engine noise")

# Associate them (simple append)
ticket.mechanics.append(mechanic)
db.session.add(ticket)
db.session.commit()

# Access the relationship
print(f"Ticket has {len(ticket.mechanics)} mechanics")
for mechanic in ticket.mechanics:
    print(f"- {mechanic.full_name}")
```

### ✅ Pros
- **Simple and clean** - minimal code required
- **Quick to implement** - no separate model class needed
- **Perfect for basic associations** - just links two tables

### ❌ Cons
- **Cannot store additional data** - only foreign keys
- **No extra metadata** - can't track when, how much, or what role
- **Limited functionality** - can't add custom methods or constraints

---

## Approach 2: Model-Based Junction Table (Complex)

### When to Use
- Need to store **additional attributes** beyond foreign keys
- Require metadata like timestamps, quantities, roles, or statuses
- Want custom methods or business logic on the association
- Need to track more details about the relationship

### Real Implementation: TicketMechanic Model

**Your project already uses this approach!** The `TicketMechanic` model is a perfect example of a junction table with additional fields.

```python
from application.extensions import db
from sqlalchemy.orm import Mapped, mapped_column
from typing import List


class TicketMechanic(db.Model):
    """
    Junction table between ServiceTicket and Mechanic with additional fields.
    Tracks which mechanics work on which tickets, their role, and hours worked.
    """
    __tablename__ = 'ticket_mechanics'
    
    # Composite primary key (both foreign keys together)
    ticket_id: Mapped[int] = mapped_column(
        db.ForeignKey('service_tickets.ticket_id'), 
        primary_key=True
    )
    mechanic_id: Mapped[int] = mapped_column(
        db.ForeignKey('mechanics.mechanic_id'), 
        primary_key=True
    )
    
    # Additional fields that make this a model-based junction table
    role: Mapped[str] = mapped_column(db.String(100), nullable=False)
    minutes_worked: Mapped[int] = mapped_column(nullable=False)
    
    # Relationships to access the parent entities
    service_ticket: Mapped['ServiceTicket'] = db.relationship(back_populates='ticket_mechanics')
    mechanic: Mapped['Mechanic'] = db.relationship(back_populates='ticket_mechanics')


class Mechanic(db.Model):
    __tablename__ = 'mechanics'
    
    mechanic_id: Mapped[int] = mapped_column(primary_key=True)
    full_name: Mapped[str] = mapped_column(db.String(255), nullable=False)
    email: Mapped[str] = mapped_column(db.String(255), nullable=False, unique=True)
    phone: Mapped[str] = mapped_column(db.String(50), nullable=False)
    salary: Mapped[int] = mapped_column(nullable=False)
    is_active: Mapped[bool] = mapped_column(db.Boolean, default=True)
    
    # Relationship to junction table (not directly to ServiceTicket)
    ticket_mechanics: Mapped[List['TicketMechanic']] = db.relationship(back_populates='mechanic')


class ServiceTicket(db.Model):
    __tablename__ = 'service_tickets'
    
    ticket_id: Mapped[int] = mapped_column(primary_key=True)
    vehicle_id: Mapped[int] = mapped_column(db.ForeignKey('vehicles.vehicle_id'), nullable=False)
    customer_id: Mapped[int] = mapped_column(db.ForeignKey('customers.customer_id'), nullable=False)
    status: Mapped[str] = mapped_column(db.String(50), nullable=False)
    problem_description: Mapped[str] = mapped_column(db.Text, nullable=False)
    
    # Relationship to junction table (not directly to Mechanic)
    ticket_mechanics: Mapped[List['TicketMechanic']] = db.relationship(back_populates='service_ticket')
```

### Usage Example

```python
from datetime import datetime

# Create instances
mechanic = Mechanic.query.get(1)
ticket = ServiceTicket.query.get(5)

# Create the association WITH additional data
ticket_mechanic = TicketMechanic(
    ticket_id=ticket.ticket_id,
    mechanic_id=mechanic.mechanic_id,
    role="Lead Mechanic",
    minutes_worked=120  # 2 hours
)

db.session.add(ticket_mechanic)
db.session.commit()

# Access the relationship and additional data
for tm in ticket.ticket_mechanics:
    print(f"Mechanic: {tm.mechanic.full_name}")
    print(f"Role: {tm.role}")
    print(f"Hours: {tm.minutes_worked / 60:.1f}")
    print("---")

# Calculate total labor hours for a ticket
total_minutes = sum(tm.minutes_worked for tm in ticket.ticket_mechanics)
print(f"Total labor: {total_minutes / 60:.1f} hours")
```

### Advanced Usage with Methods

You can add custom methods to your junction table model:

```python
class TicketMechanic(db.Model):
    __tablename__ = 'ticket_mechanics'
    
    ticket_id: Mapped[int] = mapped_column(
        db.ForeignKey('service_tickets.ticket_id'), 
        primary_key=True
    )
    mechanic_id: Mapped[int] = mapped_column(
        db.ForeignKey('mechanics.mechanic_id'), 
        primary_key=True
    )
    role: Mapped[str] = mapped_column(db.String(100), nullable=False)
    minutes_worked: Mapped[int] = mapped_column(nullable=False)
    
    service_ticket: Mapped['ServiceTicket'] = db.relationship(back_populates='ticket_mechanics')
    mechanic: Mapped['Mechanic'] = db.relationship(back_populates='ticket_mechanics')
    
    # Custom methods
    def get_hours_worked(self):
        """Convert minutes to hours"""
        return round(self.minutes_worked / 60, 2)
    
    def calculate_labor_cost(self):
        """Calculate labor cost based on mechanic's hourly rate"""
        hourly_rate = self.mechanic.salary / 2080  # Annual salary to hourly
        return round(self.get_hours_worked() * hourly_rate, 2)
    
    def is_lead_mechanic(self):
        """Check if this mechanic is the lead on this ticket"""
        return self.role.lower() == "lead mechanic"
```

### ✅ Pros
- **Stores additional data** - track role, time, status, etc.
- **Full model functionality** - custom methods, properties, validations
- **More control** - can add constraints, indexes, and business logic
- **Better for complex scenarios** - when the relationship itself has meaning

### ❌ Cons
- **More complex** - requires full model class with relationships
- **More code** - need to define the model and relationships explicitly
- **Indirect access** - must go through junction table to access related entities

---

## Comparison Table

| Feature | `db.Table` | Model Class |
|---------|-----------|-------------|
| **Complexity** | Simple | More Complex |
| **Code Required** | Minimal | More Extensive |
| **Additional Fields** | ❌ No | ✅ Yes |
| **Custom Methods** | ❌ No | ✅ Yes |
| **Direct Access** | ✅ Yes | ❌ No (through junction) |
| **Best For** | Simple associations | Complex relationships |
| **Use Case** | Tags, Categories | Orders, Assignments, Work tracking |

---

## Decision Guide

### Use `db.Table` when:
- ✅ Only need to link two entities
- ✅ No additional data required
- ✅ Simple many-to-many relationship
- ✅ Direct access pattern preferred

**Example scenarios:**
- Students enrolled in courses
- Products in categories
- Users following users
- Articles with tags

### Use Model Class when:
- ✅ Need additional attributes (timestamps, quantities, roles, status)
- ✅ Want custom business logic
- ✅ Relationship has meaning beyond just linking
- ✅ Need to query the association itself

**Example scenarios:**
- Order items (with quantity, price)
- Employee assignments (with role, hours)
- Course enrollments (with grade, completion date)
- **Mechanics on tickets (with role, time worked)** ← Your project!

---

## Real-World Examples from Your Project

### Example 1: Querying Mechanics on a Ticket

```python
# Get a service ticket
ticket = ServiceTicket.query.get(1)

# Get all mechanics working on it
for tm in ticket.ticket_mechanics:
    print(f"{tm.mechanic.full_name} - {tm.role} - {tm.minutes_worked} min")
```

### Example 2: Finding All Tickets for a Mechanic

```python
# Get a mechanic
mechanic = Mechanic.query.get(1)

# Get all their ticket assignments
for tm in mechanic.ticket_mechanics:
    ticket = tm.service_ticket
    print(f"Ticket #{ticket.ticket_id}: {ticket.problem_description}")
    print(f"  Role: {tm.role}, Time: {tm.minutes_worked} min")
```

### Example 3: Calculating Total Labor Cost

```python
def calculate_ticket_labor_cost(ticket_id):
    """Calculate total labor cost for a ticket"""
    ticket = ServiceTicket.query.get(ticket_id)
    total_cost = 0
    
    for tm in ticket.ticket_mechanics:
        hourly_rate = tm.mechanic.salary / 2080  # Annual to hourly
        hours_worked = tm.minutes_worked / 60
        total_cost += hourly_rate * hours_worked
    
    return round(total_cost, 2)

# Usage
cost = calculate_ticket_labor_cost(1)
print(f"Total labor cost: ${cost}")
```

### Example 4: API Endpoint to Assign Mechanic

```python
from flask import Blueprint, request, jsonify

@service_ticket_bp.route('/<int:ticket_id>/assign-mechanic', methods=['POST'])
def assign_mechanic(ticket_id):
    """Assign a mechanic to a service ticket"""
    data = request.get_json()
    
    # Create the association with additional fields
    assignment = TicketMechanic(
        ticket_id=ticket_id,
        mechanic_id=data['mechanic_id'],
        role=data['role'],
        minutes_worked=0  # Start at 0, update as they work
    )
    
    db.session.add(assignment)
    db.session.commit()
    
    return jsonify({
        'message': 'Mechanic assigned successfully',
        'ticket_id': ticket_id,
        'mechanic_id': data['mechanic_id'],
        'role': data['role']
    }), 201
```

---

## Practice Scenarios

Think about these scenarios and decide which approach to use:

### Scenario 1: Parts Inventory
You want to track which parts are used in which service tickets.
- Need to store: quantity used, price at time of use
- **Decision:** Model-based junction table ✅

### Scenario 2: Mechanic Certifications
Track which certifications each mechanic has.
- Only need to link mechanics to certifications
- **Decision:** `db.Table` ✅

### Scenario 3: Customers and Vehicles
Link customers to their vehicles (already one-to-many in project)
- **Decision:** Foreign key relationship (not many-to-many) ✅

### Scenario 4: Service Packages
Create service packages that bundle multiple services.
- Need to track: service order, optional/required, discount
- **Decision:** Model-based junction table ✅

---

## Key Takeaways

1. **Junction tables** are essential for many-to-many relationships in relational databases
2. **`db.Table`** is perfect for simple associations with no additional data
3. **Model classes** are necessary when the relationship itself has attributes
4. **Your project** already implements the best practice with `TicketMechanic`
5. **Choose based on requirements**: If you need more than just linking, use a model
6. **Both approaches are valid** - select based on your specific use case

---

## Additional Resources

- [SQLAlchemy Documentation: Association Tables](https://docs.sqlalchemy.org/en/20/orm/basic_relationships.html#many-to-many)
- [Flask-SQLAlchemy Relationships](https://flask-sqlalchemy.palletsprojects.com/en/3.1.x/models/#many-to-many-relationships)
- Your project's `models.py` file for real implementation examples

---

## Summary

✅ **You've learned:**
- The purpose and structure of junction tables
- Difference between `db.Table` and model-based junction tables
- When to use each approach
- How to implement both methods
- Real-world examples from your Mechanic Shop project

🎯 **Your project successfully implements:** A model-based junction table (`TicketMechanic`) that tracks the relationship between mechanics and service tickets with additional fields for role and time tracking!
