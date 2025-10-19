# API Endpoints Summary - Advanced SQLAlchemy Features

## New Endpoints Added

### 1. Service Ticket Endpoints

#### Base CRUD Operations
- `POST /service_tickets` - Create a new service ticket
- `GET /service_tickets` - Get all service tickets
- `GET /service_tickets/<ticket_id>` - Get a specific service ticket
- `PUT /service_tickets/<ticket_id>` - Update a service ticket
- `DELETE /service_tickets/<ticket_id>` - Delete a service ticket

#### Advanced Endpoint
- **`PUT /service_tickets/<ticket_id>/edit`** - Add/Remove mechanics from a service ticket
  - **Request Body**:
    ```json
    {
      "add_ids": [1, 2, 3],
      "remove_ids": [4, 5],
      "role": "Technician",
      "minutes_worked": 0
    }
    ```
  - **Features**: 
    - Demonstrates many-to-many relationship manipulation
    - Validates mechanic existence before adding
    - Prevents duplicate assignments
    - Provides detailed response with success/error information

### 2. Mechanic Endpoints

#### Base CRUD Operations
- `POST /mechanics` - Create a new mechanic
- `GET /mechanics` - Get all mechanics
- `GET /mechanics/<mechanic_id>` - Get a specific mechanic (includes ticket count)
- `PUT /mechanics/<mechanic_id>` - Update a mechanic
- `DELETE /mechanics/<mechanic_id>` - Delete a mechanic

#### Advanced Endpoint
- **`GET /mechanics/by-activity`** - Get mechanics sorted by ticket activity
  - **Query Parameters**:
    - `order`: 'desc' (default) or 'asc'
    - `active_only`: 'true' or 'false' (default)
  - **Features**:
    - Custom sorting using lambda functions
    - Counts related tickets through relationships
    - Includes ticket_count in response
    - Demonstrates business intelligence queries

### 3. Enhanced Customer Endpoints

#### Modified Endpoint
- **`GET /customers`** - Get paginated list of customers
  - **Query Parameters**:
    - `page`: Page number (default: 1)
    - `per_page`: Results per page (default: 10, max: 100)
  - **Response includes**:
    - Array of customers
    - Pagination metadata (page, per_page, total_customers, total_pages, has_next, has_prev)
  - **Features**:
    - Efficient data retrieval with limit/offset
    - Prevents overwhelming responses
    - Provides navigation metadata

## Testing Examples

### Test 1: Add Mechanics to a Service Ticket
```bash
curl -X PUT http://localhost:5000/service_tickets/1/edit \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "add_ids": [1, 2],
    "role": "Lead Technician",
    "minutes_worked": 120
  }'
```

### Test 2: Get Most Active Mechanics
```bash
curl -X GET http://localhost:5000/mechanics/by-activity \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### Test 3: Get Paginated Customers
```bash
curl -X GET "http://localhost:5000/customers?page=1&per_page=20" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

## Key Features Implemented

### 1. Many-to-Many Relationship Management
- ✅ Add mechanics to service tickets
- ✅ Remove mechanics from service tickets
- ✅ Validation and error handling
- ✅ Junction table management

### 2. Custom Sorting with Lambda Functions
- ✅ Sort mechanics by ticket count
- ✅ Ascending/descending order control
- ✅ Filter by active status
- ✅ Include computed fields in response

### 3. Query Parameters
- ✅ Filtering (active_only)
- ✅ Sorting (order)
- ✅ Pagination (page, per_page)
- ✅ Validation of parameters

### 4. Pagination
- ✅ Limit and offset implementation
- ✅ Pagination metadata
- ✅ Input validation
- ✅ Navigation information

## Files Created/Modified

### New Files Created:
1. `application/blueprints/service_ticket/__init__.py`
2. `application/blueprints/service_ticket/serviceTicketSchemas.py`
3. `application/blueprints/service_ticket/routes.py`
4. `application/blueprints/mechanic/__init__.py`
5. `application/blueprints/mechanic/mechanicSchemas.py`
6. `application/blueprints/mechanic/routes.py`
7. `ADVANCED_SQLALCHEMY_GUIDE.md` - Comprehensive documentation
8. `API_ENDPOINTS_SUMMARY.md` - This file

### Modified Files:
1. `application/__init__.py` - Registered new blueprints
2. `application/blueprints/customer/routes.py` - Added pagination to GET /customers

## Learning Objectives Achieved

✅ **Recap SQLAlchemy Relationships**: Demonstrated one-to-many and many-to-many relationships

✅ **Access Related Data**: Used relationship attributes as Python lists

✅ **Modify Many-to-Many**: Implemented adding/removing items from relationship lists

✅ **Custom Sorting**: Used .sort() with lambda functions for insightful queries

✅ **Query Parameters**: Incorporated filtering, searching, and sorting in API endpoints

✅ **Pagination**: Applied limit/offset for efficient data retrieval

## Next Steps

1. **Test All Endpoints**: Use the curl commands provided or a tool like Postman
2. **Add More Features**: Consider adding:
   - Search functionality for customers
   - Filtering service tickets by status
   - Date range filtering
3. **Optimize Queries**: Consider adding database indexes for frequently queried fields
4. **Add Documentation**: Use Flask-RESTX or similar for interactive API documentation

## Server Status

The application is currently running on: **http://127.0.0.1:5000**

All endpoints require JWT authentication (except `/auth/register` and `/auth/login`).
