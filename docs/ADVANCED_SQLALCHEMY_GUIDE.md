# Advanced SQLAlchemy Queries Guide

This guide documents the implementation of advanced SQLAlchemy features in the Mechanic Shop API, including relationship manipulation, custom sorting, query parameters, and pagination.

## Overview

This implementation demonstrates:
1. **Many-to-Many Relationship Management**: Adding/removing mechanics from service tickets
2. **Custom Sorting with Lambda Functions**: Sorting mechanics by ticket activity
3. **Query Parameters**: Filtering and controlling data retrieval
4. **Pagination**: Efficient data retrieval with limit/offset

---

## 1. Service Ticket Blueprint

### Editing Many-to-Many Relationships

**Endpoint**: `PUT /service_tickets/<ticket_id>/edit`

This endpoint demonstrates how to manipulate many-to-many relationships in SQLAlchemy by adding and removing mechanics from service tickets through the `TicketMechanic` junction table.

**Request Example**:
```json
{
  "add_ids": [1, 2, 3],
  "remove_ids": [4, 5],
  "role": "Technician",
  "minutes_worked": 0
}
```

**Response Example**:
```json
{
  "message": "Ticket mechanics updated successfully",
  "ticket_id": 10,
  "added_mechanics": [1, 2, 3],
  "removed_mechanics": [4, 5],
  "errors": []
}
```

**Key Concepts Demonstrated**:
- Working with junction tables (`TicketMechanic`)
- Adding associations to many-to-many relationships
- Removing associations from many-to-many relationships
- Validation and error handling for relationship modifications
- Transaction management with database commits

**Code Snippet**:
```python
# Removing mechanics
for mechanic_id in remove_ids:
    ticket_mechanic = db.session.execute(
        select(TicketMechanic).where(
            TicketMechanic.ticket_id == ticket_id,
            TicketMechanic.mechanic_id == mechanic_id
        )
    ).scalar_one_or_none()
    
    if ticket_mechanic:
        db.session.delete(ticket_mechanic)

# Adding mechanics
for mechanic_id in add_ids:
    new_ticket_mechanic = TicketMechanic(
        ticket_id=ticket_id,
        mechanic_id=mechanic_id,
        role=role,
        minutes_worked=minutes_worked
    )
    db.session.add(new_ticket_mechanic)
```

---

## 2. Mechanic Blueprint

### Sorting by Activity with Lambda Functions

**Endpoint**: `GET /mechanics/by-activity`

This endpoint returns mechanics sorted by the number of tickets they've worked on, demonstrating custom sorting using Python's lambda functions.

**Query Parameters**:
- `order`: 'desc' (default) for most active first, 'asc' for least active first
- `active_only`: 'true' to filter only active mechanics (default: 'false')

**Request Examples**:
```
GET /mechanics/by-activity
GET /mechanics/by-activity?order=asc
GET /mechanics/by-activity?active_only=true&order=desc
```

**Response Example**:
```json
[
  {
    "mechanic_id": 5,
    "full_name": "John Smith",
    "email": "john@example.com",
    "phone": "555-1234",
    "salary": 75000,
    "is_active": true,
    "ticket_count": 45
  },
  {
    "mechanic_id": 3,
    "full_name": "Jane Doe",
    "email": "jane@example.com",
    "phone": "555-5678",
    "salary": 80000,
    "is_active": true,
    "ticket_count": 38
  }
]
```

**Key Concepts Demonstrated**:
- Accessing relationship attributes as Python lists
- Using `len()` on relationship lists to count related records
- Custom sorting with lambda functions: `lambda mechanic: len(mechanic.ticket_mechanics)`
- Query parameters for filtering and sorting control
- Creating insightful business intelligence queries

**Code Snippet**:
```python
# Get all mechanics
mechanics = db.session.execute(query).scalars().all()
mechanics_list = list(mechanics)

# Sort by ticket count using lambda function
mechanics_list.sort(
    key=lambda mechanic: len(mechanic.ticket_mechanics),
    reverse=(order == 'desc')
)

# Add ticket count to response
for mechanic in mechanics_list:
    result.append({
        'mechanic_id': mechanic.mechanic_id,
        'full_name': mechanic.full_name,
        'ticket_count': len(mechanic.ticket_mechanics)
    })
```

**Lambda Function Explanation**:
- `lambda mechanic: len(mechanic.ticket_mechanics)` creates an anonymous function
- Takes one parameter: `mechanic` (each mechanic in the list)
- Returns: `len(mechanic.ticket_mechanics)` (the count of tickets)
- The `.sort()` method uses this value to order the list

---

## 3. Customer Blueprint - Pagination

### Efficient Data Retrieval with Pagination

**Endpoint**: `GET /customers`

This endpoint demonstrates pagination using limit and offset for efficient data retrieval.

**Query Parameters**:
- `page`: Page number (default: 1)
- `per_page`: Results per page (default: 10, max: 100)

**Request Examples**:
```
GET /customers
GET /customers?page=2
GET /customers?page=3&per_page=20
```

**Response Example**:
```json
{
  "customers": [
    {
      "customer_id": 11,
      "first_name": "Alice",
      "last_name": "Johnson",
      "email": "alice@example.com",
      "phone": "555-1111",
      "address": "123 Main St",
      "city": "Springfield",
      "state": "IL",
      "postal_code": "62701"
    }
  ],
  "pagination": {
    "page": 2,
    "per_page": 10,
    "total_customers": 47,
    "total_pages": 5,
    "has_next": true,
    "has_prev": true
  }
}
```

**Key Concepts Demonstrated**:
- Using `limit()` to control page size
- Using `offset()` to skip to specific pages
- Calculating offset: `offset = (page - 1) * per_page`
- Providing pagination metadata for client navigation
- Input validation for query parameters

**Code Snippet**:
```python
# Get pagination parameters
page = request.args.get('page', 1, type=int)
per_page = request.args.get('per_page', 10, type=int)

# Validate parameters
if page < 1 or per_page < 1 or per_page > 100:
    return jsonify({"error": "Invalid pagination parameters"}), 400

# Calculate offset
offset = (page - 1) * per_page

# Build paginated query
query = select(Customer).limit(per_page).offset(offset)
customers = db.session.execute(query).scalars().all()

# Get total count
count_query = select(db.func.count(Customer.customer_id))
total_customers = db.session.execute(count_query).scalar()

# Calculate metadata
total_pages = (total_customers + per_page - 1) // per_page
```

---

## Benefits of These Approaches

### 1. Relationship Management
- **Flexibility**: Easy to add/remove associations dynamically
- **Validation**: Built-in checks prevent invalid operations
- **Atomicity**: All changes committed together or rolled back

### 2. Custom Sorting
- **Business Intelligence**: Identify most active/productive mechanics
- **Flexibility**: Sort by any relationship attribute
- **Client Control**: Query parameters allow custom sorting

### 3. Pagination
- **Performance**: Reduces server load and response time
- **Scalability**: Handles large datasets efficiently
- **User Experience**: Manageable data chunks improve usability
- **Bandwidth**: Reduces data transfer per request

---

## Testing the Implementation

### 1. Test Service Ticket Mechanics Update

```bash
# Login first to get JWT token
curl -X POST http://localhost:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "user@example.com", "password": "password123"}'

# Add mechanics to ticket
curl -X PUT http://localhost:5000/service_tickets/1/edit \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "add_ids": [1, 2],
    "role": "Lead Technician",
    "minutes_worked": 120
  }'

# Remove mechanics from ticket
curl -X PUT http://localhost:5000/service_tickets/1/edit \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "remove_ids": [1]
  }'
```

### 2. Test Mechanics Sorted by Activity

```bash
# Get mechanics sorted by activity (descending)
curl -X GET http://localhost:5000/mechanics/by-activity \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Get active mechanics only (ascending order)
curl -X GET "http://localhost:5000/mechanics/by-activity?active_only=true&order=asc" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 3. Test Customer Pagination

```bash
# Get first page (default 10 per page)
curl -X GET http://localhost:5000/customers \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"

# Get second page with 20 results per page
curl -X GET "http://localhost:5000/customers?page=2&per_page=20" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## Database Schema Reference

### TicketMechanic Junction Table
```sql
CREATE TABLE ticket_mechanics (
    ticket_id INT,
    mechanic_id INT,
    role VARCHAR(100) NOT NULL,
    minutes_worked INT NOT NULL,
    PRIMARY KEY (ticket_id, mechanic_id),
    FOREIGN KEY (ticket_id) REFERENCES service_tickets(ticket_id),
    FOREIGN KEY (mechanic_id) REFERENCES mechanics(mechanic_id)
);
```

### Relationships in Models

**ServiceTicket Model**:
```python
ticket_mechanics: Mapped[List['TicketMechanic']] = db.relationship(
    back_populates='service_ticket'
)
```

**Mechanic Model**:
```python
ticket_mechanics: Mapped[List['TicketMechanic']] = db.relationship(
    back_populates='mechanic'
)
```

---

## Best Practices Implemented

1. **Input Validation**: All endpoints validate query parameters and request data
2. **Error Handling**: Comprehensive error messages for invalid operations
3. **JWT Authentication**: All endpoints require authentication
4. **Rate Limiting**: Applied to creation endpoints to prevent abuse
5. **Pagination Limits**: Maximum page size enforced (100 items)
6. **Transaction Management**: Database operations committed atomically
7. **Informative Responses**: Detailed metadata in responses

---

## Key Takeaways

1. **Relationships as Lists**: SQLAlchemy relationships can be treated as Python lists, enabling use of `.append()`, `.remove()`, `len()`, `.sort()`, etc.

2. **Lambda Functions for Sorting**: Provide flexible, inline sorting logic without defining separate functions.

3. **Query Parameters**: Enable dynamic filtering and control without modifying endpoints.

4. **Pagination**: Essential for scalable applications with large datasets.

5. **Junction Tables**: Manage many-to-many relationships explicitly for fine-grained control.

---

## Additional Resources

- [SQLAlchemy Relationship Documentation](https://docs.sqlalchemy.org/en/20/orm/relationships.html)
- [Python Lambda Functions](https://docs.python.org/3/tutorial/controlflow.html#lambda-expressions)
- [Flask Request Arguments](https://flask.palletsprojects.com/en/2.3.x/api/#flask.Request.args)
- [API Pagination Best Practices](https://stackoverflow.blog/2020/03/02/best-practices-for-rest-api-design/)
