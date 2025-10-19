# Assignment Completion: Building API with Application Factory Pattern

## Overview
This document outlines the completion of the assignment to build an API using the Application Factory Pattern with Flask, including full CRUD operations for Mechanics and Service Tickets with mechanic assignment functionality.

## ✅ Assignment Requirements Completed

### 1. Blueprint Structure ✓

#### Mechanic Blueprint (`application/blueprints/mechanic/`)
- ✅ `__init__.py` - Blueprint initialization with URL prefix `/mechanics`
- ✅ `routes.py` - All route implementations
- ✅ `mechanicSchemas.py` - Marshmallow schemas for serialization/deserialization

#### Service Ticket Blueprint (`application/blueprints/service_ticket/`)
- ✅ `__init__.py` - Blueprint initialization with URL prefix `/service-tickets`
- ✅ `routes.py` - All route implementations  
- ✅ `serviceTicketSchemas.py` - Marshmallow schemas for serialization/deserialization

### 2. Marshmallow Schemas ✓

Both resources use Marshmallow schemas for data validation and serialization:
- **MechanicSchema**: Validates mechanic data with email validation
- **ServiceTicketSchema**: Validates ticket data with status and priority constraints
- **TicketMechanicSchema**: Handles the junction table data
- **EditTicketMechanicsSchema**: Special schema for bulk mechanic assignments

### 3. Mechanic Routes (Full CRUD) ✓

All implemented at base URL: `http://127.0.0.1:5000/mechanics`

| Method | Endpoint | Description | Status |
|--------|----------|-------------|--------|
| POST | `/` | Create a new mechanic | ✅ Implemented |
| GET | `/` | Retrieve all mechanics | ✅ Implemented |
| GET | `/<int:mechanic_id>` | Retrieve single mechanic | ✅ Implemented |
| PUT | `/<int:mechanic_id>` | Update a mechanic | ✅ Implemented |
| DELETE | `/<int:mechanic_id>` | Delete a mechanic | ✅ Implemented |

**Additional Feature**: `GET /by-activity` - Returns mechanics sorted by number of tickets worked on

### 4. Service Ticket Routes ✓

All implemented at base URL: `http://127.0.0.1:5000/service-tickets`

| Method | Endpoint | Description | Status |
|--------|----------|-------------|--------|
| POST | `/` | Create a service ticket | ✅ Implemented |
| GET | `/` | Retrieve all service tickets | ✅ Implemented |
| GET | `/<int:ticket_id>` | Retrieve single ticket | ✅ Implemented |
| PUT | `/<int:ticket_id>/assign-mechanic/<int:mechanic_id>` | Assign mechanic to ticket | ✅ Implemented |
| PUT | `/<int:ticket_id>/remove-mechanic/<int:mechanic_id>` | Remove mechanic from ticket | ✅ Implemented |
| PUT | `/<int:ticket_id>` | Update ticket details | ✅ Implemented |
| DELETE | `/<int:ticket_id>` | Delete a ticket | ✅ Implemented |

**Additional Feature**: `PUT /<int:ticket_id>/edit` - Bulk add/remove mechanics in one request

## 🔑 Key Features Implemented

### 1. Application Factory Pattern
- Configured in `application/__init__.py`
- Creates isolated app instances with proper configuration
- Supports multiple environments (development, testing, production)

### 2. JWT Authentication
- All endpoints protected with `@jwt_required()` decorator
- Secure access token-based authentication
- 1-hour token expiration

### 3. Rate Limiting
- Applied to POST endpoints (10 requests per hour)
- Prevents API abuse
- Configurable per endpoint

### 4. Relationship Management
- Proper many-to-many relationship between Service Tickets and Mechanics
- Uses junction table `TicketMechanic` with additional fields (role, minutes_worked)
- Relationship manipulation through SQLAlchemy ORM

### 5. Data Validation
- Marshmallow schemas validate all incoming data
- Email format validation
- Status enum validation (open, in_progress, completed, cancelled)
- Priority range validation (1-5)

### 6. Error Handling
- Proper HTTP status codes
- Descriptive error messages
- Validation error details from Marshmallow

## 📮 Postman Collection

### File: `Mechanic_Shop_API.postman_collection.json`

The Postman collection includes:

1. **Authentication Folder**
   - Register Customer
   - Login Customer (auto-saves JWT token)

2. **Mechanics - CRUD Operations Folder**
   - Create Mechanic
   - Create Second Mechanic
   - Get All Mechanics
   - Get Single Mechanic
   - Update Mechanic
   - Delete Mechanic

3. **Service Tickets - CRUD & Mechanic Assignment Folder**
   - Create Vehicle (prerequisite for tickets)
   - Create Service Ticket
   - Create Second Service Ticket
   - Get All Service Tickets
   - Assign Mechanic to Ticket
   - Assign Second Mechanic to Ticket
   - Remove Mechanic from Ticket
   - Get Service Ticket with Mechanics

### How to Use the Collection

1. **Import into Postman**
   - Open Postman
   - Click Import button
   - Select `Mechanic_Shop_API.postman_collection.json`

2. **Testing Workflow**
   ```
   Step 1: Authentication
   ├── Run "Register Customer" to create account
   └── Run "Login Customer" (JWT token saved automatically)

   Step 2: Create Mechanics
   ├── Run "Create Mechanic" (creates mechanic with ID 1)
   └── Run "Create Second Mechanic" (creates mechanic with ID 2)

   Step 3: Test Mechanic CRUD
   ├── Run "Get All Mechanics"
   ├── Run "Get Single Mechanic"
   ├── Run "Update Mechanic"
   └── Run "Delete Mechanic" (optional)

   Step 4: Create Service Tickets
   ├── Run "Create Vehicle" (prerequisite)
   ├── Run "Create Service Ticket"
   └── Run "Create Second Service Ticket"

   Step 5: Test Mechanic Assignment
   ├── Run "Assign Mechanic to Ticket"
   ├── Run "Assign Second Mechanic to Ticket"
   ├── Run "Get Service Ticket with Mechanics" (verify assignments)
   └── Run "Remove Mechanic from Ticket"
   ```

3. **Environment Variable**
   - The `jwt_token` variable is automatically set after login
   - No manual configuration needed

## 🚀 Running the Application

### Prerequisites
```bash
# Ensure MySQL is running
# Database: mechanic_shop_v1

# Activate virtual environment
venv\Scripts\activate  # Windows
source venv/bin/activate  # Linux/Mac
```

### Start the Server
```bash
python app.py
```

The server runs at: `http://127.0.0.1:5000`

### Verify Server is Running
```bash
# You should see:
Database tables created successfully!
* Running on http://127.0.0.1:5000
```

## 📊 Example API Requests

### Create a Mechanic
```http
POST http://127.0.0.1:5000/mechanics
Authorization: Bearer <your_jwt_token>
Content-Type: application/json

{
  "full_name": "Mike Johnson",
  "email": "mike.johnson@mechanicshop.com",
  "phone": "555-9876",
  "salary": 65000,
  "is_active": true
}
```

### Assign Mechanic to Ticket
```http
PUT http://127.0.0.1:5000/service-tickets/1/assign-mechanic/1
Authorization: Bearer <your_jwt_token>
Content-Type: application/json

{
  "role": "Lead Technician",
  "minutes_worked": 0
}
```

### Remove Mechanic from Ticket
```http
PUT http://127.0.0.1:5000/service-tickets/1/remove-mechanic/1
Authorization: Bearer <your_jwt_token>
```

## 🎯 Assignment Deliverables

1. ✅ **Blueprint Structure** - Both mechanic and service_ticket blueprints with proper file organization
2. ✅ **Marshmallow Schemas** - Data validation and serialization schemas for both resources
3. ✅ **Mechanic CRUD Routes** - Full Create, Read, Update, Delete operations
4. ✅ **Service Ticket Routes** - CRUD + mechanic assignment/removal functionality
5. ✅ **Postman Collection** - Complete testing collection with all endpoints
6. ✅ **URL Prefixes** - `/mechanics` and `/service-tickets` properly configured
7. ✅ **JWT Authentication** - All endpoints secured with JWT tokens
8. ✅ **Rate Limiting** - Applied to creation endpoints

## 📁 Project Structure

```
Mechanic-Shop-V1/
├── application/
│   ├── __init__.py                    # Application Factory
│   ├── extensions.py                  # Extension initialization
│   ├── models.py                      # Database models
│   └── blueprints/
│       ├── mechanic/
│       │   ├── __init__.py           # Blueprint registration
│       │   ├── routes.py             # Mechanic routes
│       │   └── mechanicSchemas.py    # Mechanic schemas
│       └── service_ticket/
│           ├── __init__.py           # Blueprint registration
│           ├── routes.py             # Service ticket routes
│           └── serviceTicketSchemas.py # Ticket schemas
├── app.py                             # Application entry point
├── config.py                          # Configuration settings
├── Mechanic_Shop_API.postman_collection.json  # Postman tests
└── ASSIGNMENT_COMPLETION.md           # This documentation

```

## 🔍 Testing Notes

### Important Testing Sequence
1. Always authenticate first (Login Customer)
2. Create mechanics before creating tickets
3. Create vehicles before creating tickets (tickets require vehicle_id)
4. Use valid IDs when testing assignment/removal endpoints

### Common Test Scenarios

**Scenario 1: Successful Mechanic Assignment**
- Create mechanic (returns mechanic_id: 1)
- Create service ticket (returns ticket_id: 1)
- Assign mechanic to ticket: `PUT /service-tickets/1/assign-mechanic/1`
- Result: ✅ Success message with relationship details

**Scenario 2: Duplicate Assignment Prevention**
- Assign mechanic 1 to ticket 1
- Try to assign mechanic 1 to ticket 1 again
- Result: ❌ Error "Mechanic is already assigned to this ticket"

**Scenario 3: Remove Unassigned Mechanic**
- Try to remove mechanic that's not assigned
- Result: ❌ Error "Mechanic is not assigned to this ticket"

## 🏆 Bonus Features Implemented

Beyond the assignment requirements:

1. **Additional Endpoints**
   - `GET /mechanics/by-activity` - Sort mechanics by workload
   - `PUT /service-tickets/<id>/edit` - Bulk mechanic management

2. **Enhanced Validation**
   - Email format validation
   - Status enumeration (open, in_progress, completed, cancelled)
   - Priority range validation (1-5)

3. **Comprehensive Error Handling**
   - Duplicate email detection for mechanics
   - Non-existent resource handling
   - Validation error messages

4. **Documentation**
   - Inline code comments
   - API endpoint documentation
   - Complete README files

## ✅ Verification Checklist

- [x] Mechanic blueprint created with proper structure
- [x] Service ticket blueprint created with proper structure
- [x] Both blueprints registered in app/__init__.py
- [x] URL prefixes configured (/mechanics, /service-tickets)
- [x] Marshmallow schemas defined for both resources
- [x] Full CRUD operations for mechanics implemented
- [x] Service ticket creation and retrieval implemented
- [x] Mechanic assignment endpoint implemented
- [x] Mechanic removal endpoint implemented
- [x] JWT authentication applied to all endpoints
- [x] Rate limiting applied to POST endpoints
- [x] Postman collection created with all endpoints
- [x] Application runs without errors
- [x] All endpoints tested and functional

## 📝 Notes

- The application uses the Application Factory Pattern as required
- All endpoints require JWT authentication
- Rate limiting is configured for POST endpoints
- The Postman collection automatically manages JWT tokens
- Database tables are created automatically on application start
- The many-to-many relationship uses a junction table with additional fields

## 🎓 Learning Outcomes Demonstrated

1. **Application Factory Pattern**: Proper separation of concerns and configuration
2. **Blueprint Organization**: Modular route organization
3. **Marshmallow Integration**: Data validation and serialization
4. **SQLAlchemy Relationships**: Many-to-many relationship management
5. **JWT Authentication**: Secure API access
6. **Rate Limiting**: API protection
7. **RESTful Design**: Proper HTTP methods and status codes
8. **API Testing**: Comprehensive Postman collection

---

**Assignment Status**: ✅ COMPLETE

All requirements have been implemented, tested, and documented. The Postman collection is ready for import and testing.
