# Postman Collection Setup Guide

## Issue Resolution: JWT Bearer Token

### Problems Identified

#### Problem 1: Environment Variable Mismatch
The Postman collection was experiencing authentication errors after customer login due to a variable name mismatch:
- The Login request was saving the JWT token to `jwt_token` variable
- The environment file had a variable named `token` (incorrect)
- All authenticated requests referenced `{{jwt_token}}` in Authorization headers

#### Problem 2: "Subject must be a string" Error
After fixing the environment variable, requests were failing with the error `{"msg": "Subject must be a string"}`. This was because:
- JWT requires the `identity` (subject) parameter to be a string
- The application was passing integer `customer_id` values directly to `create_access_token()`
- When retrieving the identity with `get_jwt_identity()`, it returned a string that needed to be converted back to an integer for database queries

### Solutions Applied

#### Solution 1: Environment File
Updated the environment file (`Postman/Mechanic_Shop_API.postman_environment.json`) to use the correct variable name `jwt_token` instead of `token`.

#### Solution 2: JWT Identity Type Casting
Updated all authentication-related routes to properly handle JWT identity as strings:
- **`application/blueprints/auth/routes.py`**: 
  - Convert `customer_id` to string when creating JWT tokens: `create_access_token(identity=str(customer_id))`
  - Convert string back to int when retrieving: `int(get_jwt_identity())`
- **`application/blueprints/customer/routes.py`**:
  - Convert JWT identity to int for authorization checks in update and delete operations

## How to Use the Postman Collection

### 1. Import Files into Postman
1. Open Postman
2. Click **Import** button
3. Import both files:
   - `Postman/Mechanic_Shop_API.postman_collection.json`
   - `Postman/Mechanic_Shop_API.postman_environment.json`

### 2. Select Environment
1. In the top-right corner of Postman, select the environment dropdown
2. Choose **"Mechanic Shop V1 - Local"**

### 3. Authentication Flow

#### Step 1: Register a Customer
1. Navigate to **Authentication → Register Customer**
2. Click **Send**
3. The response will include an `access_token`
4. This token is **automatically saved** to the `jwt_token` environment variable via the test script

#### Step 2: Login (Alternative)
1. Navigate to **Authentication → Login Customer**
2. Ensure the email and password match a registered customer
3. Click **Send**
4. The `access_token` is **automatically saved** to `jwt_token` variable

### 4. Making Authenticated Requests
All requests after Authentication automatically include the JWT token in the Authorization header:
```
Authorization: Bearer {{jwt_token}}
```

No manual action needed - the token is automatically used!

### 5. Testing the Collection

#### Recommended Testing Order:
1. **Register Customer** - Creates account and gets JWT token
2. **Create Mechanic** - Tests JWT auth works
3. **Create Second Mechanic** - Additional mechanic for assignments
4. **Create Vehicle** - Required for service tickets
5. **Create Service Ticket** - Tests ticket creation
6. **Assign Mechanic to Ticket** - Tests junction table functionality
7. **Get Service Ticket with Mechanics** - Verify relationships

### Environment Variables

The environment includes the following variables:
- `base_url`: API base URL (http://localhost:5000)
- `jwt_token`: JWT access token (automatically set after login/register)
- `customer_id`: For tracking customer IDs
- `mechanic_id`: For tracking mechanic IDs
- `vehicle_id`: For tracking vehicle IDs
- `service_ticket_id`: For tracking service ticket IDs

### Troubleshooting

#### Problem: Getting 401 Unauthorized errors
**Solution**: 
1. Run the Login request again to get a fresh JWT token
2. Verify the environment is selected in Postman
3. Check that `jwt_token` variable has a value in the environment

#### Problem: Token expired
**Solution**: 
- JWT tokens expire after a certain time (default: 1 hour)
- Simply run the Login request again to get a new token

#### Problem: Variables not being set
**Solution**:
1. Ensure the correct environment is selected
2. Check that test scripts are enabled in Postman settings
3. Verify the Login request has the test script in the **Tests** tab

## API Endpoints Summary

### Authentication (No JWT Required)
- `POST /auth/register` - Register new customer
- `POST /auth/login` - Login existing customer

### Customer Management (JWT Required)
- `GET /auth/me` - Get current user info

### Mechanics (JWT Required)
- `POST /mechanics` - Create mechanic
- `GET /mechanics` - Get all mechanics
- `GET /mechanics/{id}` - Get single mechanic
- `PUT /mechanics/{id}` - Update mechanic
- `DELETE /mechanics/{id}` - Delete mechanic

### Service Tickets (JWT Required)
- `POST /service-tickets` - Create service ticket
- `GET /service-tickets` - Get all service tickets
- `GET /service-tickets/{id}` - Get single ticket with mechanics
- `PUT /service-tickets/{id}/assign-mechanic/{mechanic_id}` - Assign mechanic
- `PUT /service-tickets/{id}/remove-mechanic/{mechanic_id}` - Remove mechanic

### Vehicles (JWT Required)
- `POST /customers/{id}/vehicles` - Create vehicle for customer

## Notes
- All authenticated endpoints require the `Authorization: Bearer {{jwt_token}}` header
- Rate limiting is enforced on registration (3/hour) and login (5/minute) endpoints
- The JWT token is automatically included in all requests after login
