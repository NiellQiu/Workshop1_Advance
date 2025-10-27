# Designer Retail Management System

A comprehensive C++ point-of-sale and retail management system with role-based access control, inventory management, sales processing, and reporting capabilities.

## Features

### Core Modules

1. **Sales Module**
   - Checkout process with cart management
   - Multiple discount types (percentage, fixed, coupon)
   - Automatic tax calculations
   - Receipt generation
   - Loyalty points system
   - Multiple payment methods (Cash, Card, Mobile, Check)

2. **Inventory Management Module**
   - Product CRUD operations
   - Barcode scanning support
   - Stock tracking and updates
   - Low stock alerts
   - Reorder level management
   - Inventory auditing
   - Transaction history logging

3. **Reporting Module**
   - Sales summary reports
   - Inventory status reports
   - Employee performance tracking
   - Daily/Monthly sales reports
   - Product performance analysis
   - CSV export capability

4. **User Management Module**
   - Role-based access control (Superadmin, Admin, Sales Associate, Store Manager)
   - User CRUD operations
   - Password management with strength validation
   - Activity logging
   - Two-factor authentication support
   - Account activation/deactivation

5. **Authentication & Security**
   - Secure login with SHA-256 password hashing
   - Auto-logout after 2 minutes of inactivity
   - Failed login attempt tracking
   - Account lockout protection
   - SQL injection prevention
   - Input validation and sanitization

## System Requirements

### Software Requirements
- **Operating System**: Windows 10/11 (64-bit) or Linux (64-bit)
- **XAMPP**: Latest version (for MySQL database)
- **MySQL Connector/C++**: Version 8.0 or higher
- **OpenSSL**: For password hashing
- **CMake**: Version 3.10 or higher
- **C++ Compiler**: 
  - Windows: Visual Studio 2019/2022 or MinGW-w64
  - Linux: GCC 7.0+ or Clang 5.0+

### Hardware Requirements
- **Processor**: 64-bit processor
- **RAM**: Minimum 4 GB
- **Storage**: 500 MB free space

## Installation

### Step 1: Install XAMPP

1. Download XAMPP from [https://www.apachefriends.org](https://www.apachefriends.org)
2. Install XAMPP to default location (C:\xampp on Windows)
3. Start the XAMPP Control Panel
4. Start **Apache** and **MySQL** services

### Step 2: Create Database

1. Open your web browser and navigate to: `http://localhost/phpmyadmin`
2. Click on "Import" tab
3. Choose the `database_schema.sql` file from the project root
4. Click "Go" to import the database schema
5. The database `designer_retail_db` will be created with sample data
6. Default login credentials:
   - Username: `superadmin`
   - Password: `Admin@123`

### Step 3: Install MySQL Connector/C++

#### Windows:
1. Download MySQL Connector/C++ from [MySQL Downloads](https://dev.mysql.com/downloads/connector/cpp/)
2. Choose "Windows (x86, 64-bit), ZIP Archive"
3. Extract to `C:\Program Files\MySQL\MySQL Connector C++ 8.0\`
4. Add the `lib64` directory to your system PATH

#### Linux:
```bash
# Ubuntu/Debian
sudo apt-get update
sudo apt-get install libmysqlcppconn-dev

# Fedora/RHEL
sudo dnf install mysql-connector-c++-devel
```

### Step 4: Install OpenSSL

#### Windows:
1. Download OpenSSL from [https://slproweb.com/products/Win32OpenSSL.html](https://slproweb.com/products/Win32OpenSSL.html)
2. Install the Win64 OpenSSL version
3. Add OpenSSL bin directory to system PATH

#### Linux:
```bash
# Ubuntu/Debian
sudo apt-get install libssl-dev

# Fedora/RHEL
sudo dnf install openssl-devel
```

### Step 5: Build the Project

#### Windows (Visual Studio):
```bash
mkdir build
cd build
cmake .. -G "Visual Studio 17 2022" -A x64
cmake --build . --config Release
```

#### Windows (MinGW):
```bash
mkdir build
cd build
cmake .. -G "MinGW Makefiles"
cmake --build .
```

#### Linux:
```bash
mkdir build
cd build
cmake ..
make
```

## Configuration

### Database Configuration

Edit the `config.ini` file (will be created on first run):

```ini
# Database Settings
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=designer_retail_db
DB_PORT=3306

# Security Settings
SESSION_TIMEOUT_SECONDS=120
MAX_LOGIN_ATTEMPTS=5

# System Settings
COMPANY_NAME=Designer Retail Store
CURRENCY_SYMBOL=$
DEFAULT_TAX_RATE=8.0
```

## Running the Application

### Windows:
```bash
cd build
.\DesignerRetailSystem.exe
```

### Linux:
```bash
cd build
./DesignerRetailSystem
```

## User Roles and Permissions

### Superadmin
- Full system access
- Create/manage all user types
- Access all modules
- System configuration

### Admin
- Manage Sales Associates and Store Managers
- Inventory management
- Sales processing
- Generate reports
- Product listings

### Store Manager
- Inventory oversight
- Stock management
- Generate reports
- Monitor sales

### Sales Associate
- Process sales transactions
- View products
- Generate receipts
- Limited module access

## Usage Guide

### First Time Login

1. Start the application
2. Enter default credentials:
   - Username: `superadmin`
   - Password: `Admin@123`
3. **IMPORTANT**: Change the default password immediately!

### Processing a Sale

1. Login as Sales Associate or higher role
2. Select "Sales Processing" from menu
3. Add items to cart by barcode or product ID
4. Apply discounts/coupons if applicable
5. Select payment method
6. Enter payment amount
7. Receipt will be generated automatically

### Managing Inventory

1. Login as Admin or Store Manager
2. Select "Inventory Management"
3. Add, update, or search products
4. Monitor stock levels
5. Restock items when needed
6. View low stock alerts

### Generating Reports

1. Login as Admin, Store Manager, or Superadmin
2. Select "Reports" from menu
3. Choose report type
4. Enter date range if required
5. View on-screen or export to CSV

## Error Handling

The system includes comprehensive error handling:

- **Input Validation**: All user inputs are validated
- **SQL Injection Prevention**: Parameterized queries used throughout
- **Memory Management**: Smart pointers prevent memory leaks
- **Transaction Safety**: Database transactions with rollback on errors
- **Session Management**: Automatic timeout and secure logout
- **Bad Allocation Prevention**: Exception handling for memory errors

## Troubleshooting

### Database Connection Failed
- Ensure XAMPP MySQL is running
- Verify database credentials in config.ini
- Check if database exists in phpMyAdmin

### Build Errors
- Verify all dependencies are installed
- Check CMake configuration paths
- Ensure using 64-bit compiler

### Login Issues
- Check caps lock for password
- Use default credentials first time
- Check account is not locked (5 failed attempts)

### Memory Errors
- Close other applications
- Restart the system
- Check available RAM

## Sample Data

The database schema includes sample data:

- **Users**: 1 Superadmin account
- **Categories**: 5 product categories
- **Products**: 5 sample products
- **Coupons**: 3 sample discount coupons

## File Structure

```
DesignerRetailSystem/
├── include/              # Header files
│   ├── Database.h
│   ├── Config.h
│   ├── User.h
│   ├── AuthManager.h
│   ├── UserManager.h
│   ├── Product.h
│   ├── InventoryManager.h
│   ├── SalesModule.h
│   ├── ReportingModule.h
│   └── Utils.h
├── src/                  # Source files
│   ├── main.cpp
│   ├── Database.cpp
│   ├── Config.cpp
│   ├── User.cpp
│   ├── AuthManager.cpp
│   ├── UserManager.cpp
│   ├── Product.cpp
│   ├── InventoryManager.cpp
│   ├── SalesModule.cpp
│   ├── ReportingModule.cpp
│   └── Utils.cpp
├── database_schema.sql   # Database schema
├── CMakeLists.txt       # Build configuration
└── README.md            # Documentation
```

## Security Best Practices

1. **Change default password** immediately after first login
2. **Use strong passwords** with uppercase, lowercase, digits, and special characters
3. **Enable 2FA** for admin accounts
4. **Regular backups** of the database
5. **Monitor activity logs** for suspicious behavior
6. **Update passwords** regularly
7. **Deactivate unused accounts**

## Database Backup

### Manual Backup via phpMyAdmin:
1. Open `http://localhost/phpmyadmin`
2. Select `designer_retail_db` database
3. Click "Export" tab
4. Choose "Quick" export method
5. Click "Go" to download SQL file

### Restore Backup:
1. Open phpMyAdmin
2. Select database
3. Click "Import" tab
4. Choose backup SQL file
5. Click "Go"

## Performance Optimization

- Database uses indexes on frequently queried columns
- Smart pointers prevent memory leaks
- Prepared statements for database queries
- Connection pooling for database efficiency
- Limited result sets to prevent memory overflow

## Known Limitations

1. Single database connection (not connection pooled yet)
2. 2FA implementation is simplified (use TOTP in production)
3. Receipt printing to file only (no direct printer support)
4. CSV export only (no Excel/PDF direct export yet)

## Future Enhancements

- [ ] Multi-store support
- [ ] Customer management module
- [ ] Advanced reporting with charts
- [ ] Email notification system
- [ ] Barcode printer integration
- [ ] Receipt printer support
- [ ] Mobile app integration
- [ ] Cloud backup support

## Support

For issues or questions:
1. Check the Troubleshooting section
2. Review error messages carefully
3. Check database connection in phpMyAdmin
4. Verify all dependencies are installed correctly

## License

This project is provided as-is for educational and commercial use.

## Version History

### Version 1.0.0 (Current)
- Initial release
- Complete POS functionality
- Role-based access control
- Comprehensive error handling
- Database integration with MySQL
- Report generation
- Inventory management
- Sales processing

---

**Built with C++17 | MySQL | OpenSSL**

**Platform**: Windows/Linux 64-bit

**Last Updated**: 2025-10-27
