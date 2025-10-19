# JWT Token Authentication Implementation Guide

## Overview
This document explains the JWT (JSON Web Token) token-based authentication system added to the Mechanic Shop API using Flask-JWT-Extended.

## What is JWT Authentication?

JWT (JSON Web Token) is a compact, URL-safe means of representing claims to be transferred between two parties. In this implementation:
- Users register or login and receive a JWT access token
- This token must be included in the `Authorization` header for protected routes
- Tokens expire after 1 hour (configurable)
- Tokens contain the user's identity (customer_id)

## What Was Implemented

### 1. Flask-JWT-Extended
**Purpose:** Provides JWT token creation, verification, and management for secure API authentication.

**Installation:**
```bash
pip install Flask-JWT-Extended
```

**Configuration in `config.py`:**
```python
# JWT Configuration
JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY') or 'jwt-secret-key-change-in-production'
JWT_ACCESS_TOKEN_EXPIRES = 3600  # 1 hour in seconds
```

**Configuration in `application/extensions.py`:**
```python
from flask_jwt_extended import JWTManager

jwt = JWTManager()
```

**Initialization in `application/__init__.py`:**
```python
from application.extensions import db, ma, limiter, cache, jwt

jwt.init_app(app)
```

### 2. Customer Model Updates
Added password hashing functionality to the Customer model:

```python
from werkzeug.security import generate_password_hash, check_password_hash

class Customer(db.Model):
    # ... existing fields ...
    password_hash: Mapped[str] = mapped_column(db.String(255), nullable=False)
    
    def set_password(self, password):
        """Hash and set the user's password"""
        self.password_hash = generate_password_hash(password)
    
    def check_password(self, password):
        """Check if the provided password matches the hash"""
        return check_password_hash(self.password_hash, password)
```

**Security Features:**
- Passwords are never stored in plain text
- Uses Werkzeug's secure password hashing (pbkdf2:sha256)
- Email field now has unique constraint

### 3. Authentication Blueprint
Created a new `/auth` blueprint with three endpoints:

#### POST /auth/register
Register a new customer account.

**Request Body:**
```json
{
  "first_name": "John",
  "last_name": "Doe",
  "email": "john@example.com",
  "phone": "555-1234",
  "address": "123 Main St",
  "city": "Denver",
  "state": "CO",
  "postal_code": "80201",
  "password": "securepassword123"
}
```

**Response (201 Created):**
```json
{
  "message": "Customer registered successfully",
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "customer": {
    "customer_id": 1,
    "first_name": "John",
    "last_name": "Doe",
    "email": "john@example.com",
    "phone": "555-1234",
    "address": "123 Main St",
    "city": "Denver",
    "state": "CO",
    "postal_code": "80201",
    "created_at": "2025-10-18T14:30:00"
  }
}
```

**Rate Limiting:** 3 registrations per hour per IP
**Why:** Prevents spam account creation and bot attacks

#### POST /auth/login
Login with existing credentials.

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "securepassword123"
}
```

**Response (200 OK):**
```json
{
  "message": "Login successful",
  "access_token": "eyJ0eXAiOiJKV1QiLCJhbGc...",
  "customer": {
    "customer_id": 1,
    "first_name": "John",
    "last_name": "Doe",
    "email": "john@example.com",
    ...
  }
}
```

**Rate Limiting:** 5 login attempts per minute per IP
**Why:** Prevents brute force password attacks

#### GET /auth/me
Get current authenticated user information.

**Request Headers:**
```
Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc...
```

**Response (200 OK):**
```json
{
  "customer_id": 1,
  "first_name": "John",
  "last_name": "Doe",
  "email": "john@example.com",
  ...
}
```

**Authentication Required:** Yes (JWT token)

### 4. Protected Customer Routes
All customer endpoints now require JWT authentication:

| Endpoint | Method | Protected | Authorization |
|----------|--------|-----------|---------------|
| /customers | GET | ✅ Yes | Any authenticated user |
| /customers/:id | GET | ✅ Yes | Any authenticated user |
| /customers/:id | PUT | ✅ Yes | Owner only |
| /customers/:id | DELETE | ✅ Yes | Owner only |
| /customers | POST | ✅ Yes | Any authenticated user (deprecated, use /auth/register) |

**Authorization Logic:**
- Users can only update their own information
- Users can only delete their own account
- Attempts to modify other users return 403 Forbidden

## How to Use JWT Authentication

### 1. Register a New User

```bash
curl -X POST http://127.0.0.1:5000/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "first_name": "John",
    "last_name": "Doe",
    "email": "john@example.com",
    "phone": "555-1234",
    "address": "123 Main St",
    "city": "Denver",
    "state": "CO",
    "postal_code": "80201",
    "password": "securepassword123"
  }'
```

**Save the returned `access_token` for subsequent requests.**

### 2. Login with Existing Account

```bash
curl -X POST http://127.0.0.1:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "securepassword123"
  }'
```

### 3. Access Protected Routes

Use the token in the Authorization header:

```bash
# Get current user info
curl -X GET http://127.0.0.1:5000/auth/me \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Get all customers
curl -X GET http://127.0.0.1:5000/customers \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"

# Update your own information
curl -X PUT http://127.0.0.1:5000/customers/1 \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "first_name": "Jane",
    "last_name": "Doe",
    "phone": "555-9999"
  }'
```

### 4. Using Postman

1. **Register/Login:**
   - Create a POST request to `/auth/register` or `/auth/login`
   - Add your credentials in the Body (raw JSON)
   - Copy the `access_token` from the response

2. **Access Protected Routes:**
   - Go to the Authorization tab
   - Select "Bearer Token" from the Type dropdown
   - Paste your access token in the Token field
   - Send your request

## Error Responses

### 401 Unauthorized
**Cause:** Missing or invalid token
```json
{
  "msg": "Missing Authorization Header"
}
```

**Solution:** Include valid JWT token in Authorization header

### 403 Forbidden
**Cause:** User attempting unauthorized action
```json
{
  "error": "Unauthorized to update this customer"
}
```

**Solution:** Users can only modify their own resources

### 422 Unprocessable Entity
**Cause:** Token expired
```json
{
  "msg": "Token has expired"
}
```

**Solution:** Login again to get a new token

## Security Best Practices

### Development vs Production

**Development (Current Setup):**
```python
JWT_SECRET_KEY = 'jwt-secret-key-change-in-production'
JWT_ACCESS_TOKEN_EXPIRES = 3600  # 1 hour
```

**Production (Recommended):**
```python
# Use strong, random secret key
JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY')  # Set via environment variable

# Consider shorter token lifetime
JWT_ACCESS_TOKEN_EXPIRES = 900  # 15 minutes

# Enable token blacklisting for logout
JWT_BLACKLIST_ENABLED = True
JWT_BLACKLIST_TOKEN_CHECKS = ['access', 'refresh']
```

### Password Requirements
Current implementation requires:
- Minimum 6 characters (enforced in schema validation)

**Recommended for production:**
- Minimum 8-12 characters
- Mix of uppercase, lowercase, numbers, and special characters
- Check against common password lists

### Additional Security Measures
1. **HTTPS Only:** Always use HTTPS in production
2. **Refresh Tokens:** Implement refresh token rotation
3. **Token Blacklist:** Track revoked tokens in Redis
4. **Rate Limiting:** Already implemented (3 reg/hour, 5 login/min)
5. **Account Lockout:** Lock accounts after failed login attempts
6. **Email Verification:** Verify email addresses before activation
7. **2FA:** Implement two-factor authentication for sensitive operations

## Token Lifecycle

```
1. User Registration/Login
   ↓
2. Server creates JWT token with customer_id
   ↓
3. Token sent to client
   ↓
4. Client stores token (localStorage/sessionStorage)
   ↓
5. Client includes token in Authorization header for requests
   ↓
6. Server validates token and extracts customer_id
   ↓
7. Request processed with authenticated user context
   ↓
8. Token expires after 1 hour
   ↓
9. User must login again
```

## Testing the Implementation

### Test Registration
```bash
# Should succeed
curl -X POST http://127.0.0.1:5000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"first_name":"Test","last_name":"User","email":"test@test.com","phone":"555-0000","address":"123 St","city":"Denver","state":"CO","postal_code":"80201","password":"password123"}'

# Should fail (duplicate email)
curl -X POST http://127.0.0.1:5000/auth/register \
  -H "Content-Type: application/json" \
  -d '{"first_name":"Test","last_name":"User","email":"test@test.com","phone":"555-0000","address":"123 St","city":"Denver","state":"CO","postal_code":"80201","password":"password123"}'
```

### Test Login
```bash
# Should succeed
curl -X POST http://127.0.0.1:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"password123"}'

# Should fail (wrong password)
curl -X POST http://127.0.0.1:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@test.com","password":"wrongpassword"}'
```

### Test Protected Routes
```bash
# Without token - Should return 401
curl -X GET http://127.0.0.1:5000/customers

# With token - Should succeed
curl -X GET http://127.0.0.1:5000/customers \
  -H "Authorization: Bearer YOUR_TOKEN_HERE"
```

### Test Authorization
```bash
# User 1 tries to update User 2 - Should return 403
curl -X PUT http://127.0.0.1:5000/customers/2 \
  -H "Authorization: Bearer USER_1_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"phone":"555-9999"}'
```

## Benefits Achieved

1. **Security:** User authentication and authorization
2. **Privacy:** Users can only access/modify their own data
3. **Stateless:** No server-side session storage needed
4. **Scalable:** JWT tokens work across multiple servers
5. **Protection:** Rate limiting prevents brute force attacks
6. **Standards:** Industry-standard JWT implementation

## Database Changes

The following migration is needed for existing databases:

```sql
-- Add password_hash column to customers table
ALTER TABLE customers 
ADD COLUMN password_hash VARCHAR(255) NOT NULL DEFAULT '';

-- Add unique constraint to email (if not exists)
ALTER TABLE customers 
ADD UNIQUE INDEX idx_email (email);
```

**Note:** Existing customers without passwords won't be able to login. They'll need to re-register or have passwords set manually.

## Summary

| Feature | Endpoint | Purpose |
|---------|----------|---------|
| Register | POST /auth/register | Create new account with JWT token |
| Login | POST /auth/login | Authenticate and receive JWT token |
| Get Profile | GET /auth/me | Get current user information |
| Protected Routes | All /customers endpoints | Require valid JWT token |
| Authorization | PUT/DELETE /customers/:id | Users can only modify their own data |

## Additional Resources

- [Flask-JWT-Extended Documentation](https://flask-jwt-extended.readthedocs.io/)
- [JWT.io](https://jwt.io/) - Decode and verify JWT tokens
- [OWASP Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html)
