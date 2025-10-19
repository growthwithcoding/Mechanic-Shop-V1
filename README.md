# Mechanic Shop Management API

![Python](https://img.shields.io/badge/python-3.11+-blue.svg)
![Flask](https://img.shields.io/badge/flask-3.0+-green.svg)
![SQLAlchemy](https://img.shields.io/badge/sqlalchemy-2.0+-red.svg)
![License](https://img.shields.io/badge/license-MIT-yellow.svg)

A comprehensive RESTful API for managing automotive repair shop operations, built with Flask and SQLAlchemy using the Application Factory Pattern. This system handles customer management, vehicle tracking, service tickets, mechanic assignments, parts inventory, and more.

## 🎯 Overview

This API provides a complete backend solution for mechanic shop management with features including:

- **Customer Management** - Customer accounts with authentication
- **Vehicle Tracking** - Vehicle registration and history
- **Service Tickets** - Work order management and tracking
- **Mechanic Management** - Staff assignments and specializations
- **Parts Inventory** - Parts tracking with warranty management
- **Service Packages** - Bundled service offerings
- **JWT Authentication** - Secure token-based access control
- **Rate Limiting** - API protection against abuse
- **Comprehensive API** - Full CRUD operations for all resources

## 👨‍💻 Author

**Austin Carlson**

*#growthwithcoding*

- 🔗 GitHub: [https://github.com/growthwithcoding](https://github.com/growthwithcoding)
- 💼 LinkedIn: [https://www.linkedin.com/in/austin-carlson-720b65375/](https://www.linkedin.com/in/austin-carlson-720b65375/)

## 📋 Table of Contents

- [Features](#-features)
- [Architecture](#-architecture)
- [Core Components](#-core-components)
- [Installation](#-installation)
- [Configuration](#-configuration)
- [API Endpoints](#-api-endpoints)
- [Database Migrations](#️-database-migrations)
- [Database Schema](#-database-schema)
- [Authentication](#-authentication)
- [Testing](#-testing)
- [Documentation](#-documentation)
- [Contributing](#-contributing)
- [License](#-license)
- [Support](#-support)

## ✨ Features

### Authentication & Security
- **JWT Token Authentication** - Secure access token system with 1-hour expiration
- **Password Hashing** - Werkzeug-based secure password storage
- **Rate Limiting** - Configurable rate limits to prevent API abuse
- **Role-Based Access** - Users can only modify their own data

### Customer Management
- User registration and authentication
- Profile management (CRUD operations)
- Vehicle ownership tracking
- Service history access
- Paginated customer lists

### Vehicle Management
- Vehicle registration with VIN tracking
- Make, model, year, and color information
- Customer association
- Service history per vehicle

### Service Ticket System
- Create and track service tickets
- Multi-status workflow (open, in_progress, completed, cancelled)
- Priority levels (1-5)
- Problem descriptions and odometer tracking
- Mechanic assignments (many-to-many)
- Line item management
- Parts usage tracking

### Mechanic Management
- Mechanic profiles with contact information
- Salary tracking and active status
- Specialization certifications
- Work assignments across multiple tickets
- Activity-based sorting

### Parts Inventory
- Parts catalog with SKU tracking
- Quantity management
- Reorder level alerts
- Cost tracking with markup calculations
- Warranty management
- Installation history

### Service Management
- Service catalog
- Labor time estimates
- Base pricing
- Service prerequisites and dependencies
- Service packages with discounts

## 🏗 Architecture

This application follows the **Application Factory Pattern**, a best practice in Flask development that provides:

- **Modularity** - Blueprints organize code by feature
- **Testability** - Easy to create app instances with different configurations
- **Scalability** - Clean separation of concerns
- **Flexibility** - Support for multiple environments (dev, test, production)

### Directory Structure

```
Mechanic-Shop-V1/
├── application/                    # Main application package
│   ├── __init__.py                # Application factory
│   ├── extensions.py              # Flask extension initialization
│   ├── models.py                  # SQLAlchemy models
│   └── blueprints/                # Feature modules
│       ├── auth/                  # Authentication endpoints
│       │   ├── __init__.py
│       │   ├── routes.py
│       │   └── authSchemas.py
│       ├── customer/              # Customer management
│       │   ├── __init__.py
│       │   ├── routes.py
│       │   └── customerSchemas.py
│       ├── mechanic/              # Mechanic management
│       │   ├── __init__.py
│       │   ├── routes.py
│       │   └── mechanicSchemas.py
│       └── service_ticket/        # Service ticket system
│           ├── __init__.py
│           ├── routes.py
│           └── serviceTicketSchemas.py
├── migrations/                    # Database migrations
│   ├── versions/                  # Migration scripts
│   └── alembic.ini               # Alembic configuration
├── docs/                          # Documentation files
├── Postman/                       # Postman collection & environment
├── app.py                         # Application entry point
├── config.py                      # Configuration settings
├── requirements.txt               # Python dependencies
└── README.md                      # This file
```

## 🔧 Core Components

### 1. Application Factory (`application/__init__.py`)

The heart of the application, responsible for:
- Creating Flask app instances
- Loading configurations
- Initializing extensions (database, JWT, rate limiter, etc.)
- Registering blueprints
- Creating database tables

**Key Function:**
```python
def create_app(config_name='default'):
    app = Flask(__name__)
    app.config.from_object(config[config_name])
    
    # Initialize extensions
    db.init_app(app)
    jwt.init_app(app)
    limiter.init_app(app)
    
    # Register blueprints
    app.register_blueprint(auth_bp)
    app.register_blueprint(customer_bp)
    app.register_blueprint(mechanic_bp)
    app.register_blueprint(service_ticket_bp)
    
    return app
```

### 2. Database Models (`application/models.py`)

Defines the data structure using SQLAlchemy ORM with 11 interconnected models:

**Primary Models:**
- `Customer` - User accounts with authentication
- `Vehicle` - Customer vehicles
- `Mechanic` - Staff members
- `Service` - Service catalog
- `ServiceTicket` - Work orders
- `Part` - Parts inventory

**Junction Tables (Many-to-Many Relationships):**
- `TicketMechanic` - Assigns mechanics to tickets with role and hours
- `TicketLineItem` - Links services to tickets
- `TicketPart` - Tracks parts used in tickets
- `MechanicSpecialization` - Mechanic certifications
- `ServicePrerequisite` - Service dependencies
- `ServicePackageItem` - Bundled services

### 3. Authentication System (`application/blueprints/auth/`)

Provides secure user authentication with JWT tokens:

**Endpoints:**
- `POST /auth/register` - Create new customer account
- `POST /auth/login` - Authenticate and receive JWT token
- `GET /auth/me` - Get current user information

**Security Features:**
- Password hashing with Werkzeug
- JWT tokens with 1-hour expiration
- Rate limiting on registration (3/hour) and login (5/minute)

### 4. Customer Management (`application/blueprints/customer/`)

Handles customer profiles and data:

**Endpoints:**
- `GET /customers` - List all customers (paginated)
- `GET /customers/<id>` - Get customer details
- `PUT /customers/<id>` - Update customer (own account only)
- `DELETE /customers/<id>` - Delete customer (own account only)

### 5. Mechanic Management (`application/blueprints/mechanic/`)

Manages mechanic profiles and assignments:

**Endpoints:**
- `POST /mechanics` - Create mechanic
- `GET /mechanics` - List all mechanics
- `GET /mechanics/<id>` - Get mechanic details
- `GET /mechanics/by-activity` - Sort by ticket count
- `PUT /mechanics/<id>` - Update mechanic
- `DELETE /mechanics/<id>` - Delete mechanic

### 6. Service Ticket System (`application/blueprints/service_ticket/`)

The core work order management system with full CRUD operations and mechanic assignment capabilities.

## 📦 Installation

### Prerequisites

- Python 3.11 or higher
- MySQL 8.0 or higher
- pip (Python package manager)

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone https://github.com/growthwithcoding/Mechanic-Shop-V1.git
   cd Mechanic-Shop-V1
   ```

2. **Create virtual environment**
   ```bash
   # Windows
   python -m venv venv
   venv\Scripts\activate
   
   # Mac/Linux
   python3 -m venv venv
   source venv/bin/activate
   ```

3. **Install dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Create MySQL database**
   ```sql
   CREATE DATABASE mechanic_shop_v1;
   ```

5. **Configure database connection**
   
   Update `config.py` or set environment variables:
   ```python
   # Using environment variables (recommended for production)
   export DEV_DATABASE_URL='mysql+mysqlconnector://root:your_password@127.0.0.1/mechanic_shop_v1'
   export SECRET_KEY='your-secret-key-here'
   export JWT_SECRET_KEY='your-jwt-secret-key-here'
   ```
   
   Or edit `config.py` directly (for development):
   ```python
   SQLALCHEMY_DATABASE_URI = 'mysql+mysqlconnector://root:your_password@127.0.0.1/mechanic_shop_v1'
   ```

6. **Run database migrations**
   
   The project uses Flask-Migrate (Alembic) for database migrations:
   
   ```bash
   # Windows
   set FLASK_APP=app.py
   venv\Scripts\flask db upgrade
   
   # Mac/Linux
   export FLASK_APP=app.py
   flask db upgrade
   ```
   
   This will create all necessary database tables based on the models.

7. **Run the application**
   ```bash
   python app.py
   ```
   
   The server will start at `http://127.0.0.1:5000`

## ⚙️ Configuration

The application supports multiple environments through `config.py`:

### Development
```python
config_name = 'development'
DEBUG = True
SQLALCHEMY_DATABASE_URI = 'mysql+mysqlconnector://root:password@127.0.0.1/mechanic_shop_v1'
```

### Testing
```python
config_name = 'testing'
TESTING = True
SQLALCHEMY_DATABASE_URI = 'mysql+mysqlconnector://root:password@127.0.0.1/mechanic_shop_v1_test'
```

### Production
```python
config_name = 'production'
# Uses environment variables for sensitive data
SQLALCHEMY_DATABASE_URI = os.environ.get('DATABASE_URL')
SECRET_KEY = os.environ.get('SECRET_KEY')
JWT_SECRET_KEY = os.environ.get('JWT_SECRET_KEY')
```

Set the environment:
```bash
export FLASK_CONFIG=production
```

## 🔌 API Endpoints

### Authentication Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/auth/register` | Register new customer | No |
| POST | `/auth/login` | Login and get JWT token | No |
| GET | `/auth/me` | Get current user info | Yes |

### Customer Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/customers` | List customers (paginated) | Yes |
| GET | `/customers/<id>` | Get customer details | Yes |
| PUT | `/customers/<id>` | Update customer | Yes (own only) |
| DELETE | `/customers/<id>` | Delete customer | Yes (own only) |

### Mechanic Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/mechanics` | Create mechanic | Yes |
| GET | `/mechanics` | List all mechanics | Yes |
| GET | `/mechanics/<id>` | Get mechanic details | Yes |
| GET | `/mechanics/by-activity` | Sort by activity | Yes |
| PUT | `/mechanics/<id>` | Update mechanic | Yes |
| DELETE | `/mechanics/<id>` | Delete mechanic | Yes |

### Service Ticket Endpoints

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/service-tickets` | Create ticket | Yes |
| GET | `/service-tickets` | List all tickets | Yes |
| GET | `/service-tickets/<id>` | Get ticket details | Yes |
| PUT | `/service-tickets/<id>` | Update ticket | Yes |
| PUT | `/service-tickets/<id>/assign-mechanic/<mechanic_id>` | Assign mechanic | Yes |
| PUT | `/service-tickets/<id>/remove-mechanic/<mechanic_id>` | Remove mechanic | Yes |
| PUT | `/service-tickets/<id>/edit` | Bulk mechanic edit | Yes |
| DELETE | `/service-tickets/<id>` | Delete ticket | Yes |

### Example Requests

**Register User:**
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
    "password": "securepass123"
  }'
```

**Login:**
```bash
curl -X POST http://127.0.0.1:5000/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "securepass123"
  }'
```

**Create Service Ticket:**
```bash
curl -X POST http://127.0.0.1:5000/service-tickets \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "vehicle_id": 1,
    "customer_id": 1,
    "status": "open",
    "problem_description": "Engine making strange noise",
    "odometer_miles": 45000,
    "priority": 3
  }'
```

## 🗄️ Database Migrations

This project uses **Flask-Migrate** (Alembic) for database version control and schema management.

### Migration Commands

**Initialize migrations** (already done):
```bash
# Windows
set FLASK_APP=app.py
venv\Scripts\flask db init

# Mac/Linux
export FLASK_APP=app.py
flask db init
```

**Create a new migration** (after modifying models):
```bash
# Windows
set FLASK_APP=app.py
venv\Scripts\flask db migrate -m "Description of changes"

# Mac/Linux
export FLASK_APP=app.py
flask db migrate -m "Description of changes"
```

**Apply migrations** (update database to latest):
```bash
# Windows
set FLASK_APP=app.py
venv\Scripts\flask db upgrade

# Mac/Linux
export FLASK_APP=app.py
flask db upgrade
```

**Rollback migrations**:
```bash
# Windows
set FLASK_APP=app.py
venv\Scripts\flask db downgrade

# Mac/Linux
export FLASK_APP=app.py
flask db downgrade
```

**View migration history**:
```bash
# Windows
set FLASK_APP=app.py
venv\Scripts\flask db history

# Mac/Linux
export FLASK_APP=app.py
flask db history
```

### Migration Workflow

1. **Modify models** in `application/models.py`
2. **Create migration**: `flask db migrate -m "Add new field to Customer"`
3. **Review migration** in `migrations/versions/` directory
4. **Apply migration**: `flask db upgrade`
5. **Commit migration** to version control

### Best Practices

- Always review generated migrations before applying
- Test migrations on development database first
- Keep migrations small and focused
- Write descriptive migration messages
- Never edit applied migrations
- Commit migrations to version control

## 🗃 Database Schema

### Entity Relationship Diagram

The database consists of 11 tables with the following key relationships:

```
Customer (1) ────────< (M) Vehicle
    │
    └─────────────────< (M) ServiceTicket (M) >────────────┐
                              │                             │
                              │                             │
                         (M) < │ > (M)                 (M) < │ > (M)
                              │                             │
                        TicketLineItem              TicketMechanic
                              │                             │
                         (M) >│                        (M) >│
                              │                             │
                            Service                      Mechanic
                                                            │
                                                       (M) <│> (M)
                                                            │
                                                  MechanicSpecialization
                                                            │
                                                       (M) >│
                                                            │
                                                     Specialization
```

### Key Tables

**Customers** - User accounts
- customer_id (PK)
- first_name, last_name, email, phone
- address, city, state, postal_code
- password_hash, created_at

**Vehicles** - Customer vehicles
- vehicle_id (PK)
- customer_id (FK)
- vin, make, model, year, color

**ServiceTickets** - Work orders
- ticket_id (PK)
- vehicle_id (FK), customer_id (FK)
- status, opened_at, closed_at
- problem_description, odometer_miles, priority

**Mechanics** - Staff members
- mechanic_id (PK)
- full_name, email, phone
- salary, is_active

**TicketMechanic** - Junction table
- ticket_id (PK, FK), mechanic_id (PK, FK)
- role, minutes_worked

For complete schema details, see `docs/ERD/`

## 🔐 Authentication

### JWT Token Flow

1. **Register/Login** → Receive JWT token
2. **Store token** → Client-side storage
3. **Include token** → All authenticated requests
4. **Token validation** → Server validates on each request

### Using JWT Tokens

Include the token in the Authorization header:

```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

### Token Expiration

- Access tokens expire after 1 hour
- Re-authenticate to get a new token
- Configurable in `config.py`: `JWT_ACCESS_TOKEN_EXPIRES`

### Security Best Practices

- Never commit secrets to version control
- Use environment variables for production
- Rotate JWT secrets regularly
- Implement token refresh mechanism for production use
- Use HTTPS in production

## 🧪 Testing

### Postman Collection & Environment

A comprehensive Postman collection and environment are included in the `/Postman` directory:
- **Collection:** `Mechanic_Shop_API.postman_collection.json`
- **Environment:** `Mechanic_Shop_API.postman_environment.json`

**Import Instructions:**
1. Open Postman
2. Click "Import"
3. Select both JSON files from the `/Postman` directory
4. Select the imported environment "Mechanic Shop V1 - Local" from the environment dropdown

**Collection Contents:**
- **Authentication** - Register and login endpoints with automatic JWT token handling
- **Mechanics - CRUD Operations** - Full create, read, update, delete operations
- **Service Tickets - CRUD & Mechanic Assignment** - Complete ticket management

**Testing Workflow:**
1. Ensure the "Mechanic Shop V1 - Local" environment is selected
2. Run "Register Customer" to create a test account
3. Run "Login Customer" (JWT token automatically saved)
4. Test other endpoints (token automatically included)
5. Use "Create Vehicle" before creating service tickets
6. Test mechanic assignment endpoints

**Environment Variables:**
- `base_url` - API base URL (default: http://localhost:5000)
- `token` - JWT authentication token
- `customer_id`, `mechanic_id`, `vehicle_id`, `service_ticket_id` - ID storage for testing

### Manual Testing

Run the application:
```bash
python app.py
```

Test endpoints with curl or Postman using the examples above.

## 📚 Documentation

Additional documentation is available in the `/docs` folder:

- **DATABASE_MIGRATIONS_GUIDE.md** - Complete guide to database migrations with Flask-Migrate
- **API_ENDPOINTS_SUMMARY.md** - Complete API reference
- **APPLICATION_FACTORY_GUIDE.md** - Architecture deep-dive
- **JWT_AUTHENTICATION_GUIDE.md** - Authentication details
- **ADVANCED_SQLALCHEMY_GUIDE.md** - Database patterns
- **JUNCTION_TABLES_GUIDE.md** - Many-to-many relationships
- **RATE_LIMITING_CACHING_GUIDE.md** - Performance optimization
- **POSTMAN_SETUP_GUIDE.md** - Postman testing guide
- **ERD/** - Entity relationship diagrams

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- Flask documentation and community
- SQLAlchemy for excellent ORM capabilities
- The Coding Temple instructors and curriculum

## 📞 Support

For questions, issues, or suggestions:

- Open an issue on GitHub: [https://github.com/growthwithcoding/Mechanic-Shop-V1/issues](https://github.com/growthwithcoding/Mechanic-Shop-V1/issues)
- Contact via LinkedIn: [Austin Carlson](https://www.linkedin.com/in/austin-carlson-720b65375/)

---

**Built with ❤️ by Austin Carlson** | *#growthwithcoding*
