# ??? Designer Retail Management System

A comprehensive retail management system built with C++ and MySQL, featuring AI-powered analytics, inventory forecasting, and customer segmentation.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![C++](https://img.shields.io/badge/C++-17-00599C.svg?logo=c%2B%2B)
![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1.svg?logo=mysql)
![Status](https://img.shields.io/badge/status-Production%20Ready-success.svg)

---

## ?? Table of Contents

- [Features](#-features)
- [System Requirements](#-system-requirements)
- [Installation](#-installation)
- [Database Setup](#-database-setup)
- [Building the Project](#-building-the-project)
- [Running the Application](#-running-the-application)
- [User Guide](#-user-guide)
- [AI Features](#-ai-features)
- [Project Structure](#-project-structure)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## ? Features

### ?? Authentication & Security
- ? Role-based access control (Superadmin, Admin, Store Manager, Sales Associate)
- ? SHA-256 password hashing with OpenSSL
- ? Account lockout after failed login attempts
- ? Session timeout management
- ? Activity logging for all operations

### ?? User Management
- ? Create, read, update, delete users
- ? Role assignment and permission management
- ? Account activation/deactivation
- ? Password change functionality
- ? Login history tracking

### ?? Customer Management
- ? Complete customer CRUD operations
- ? **Automatic customer segmentation** (VIP, Premium, Regular, New, At-Risk)
- ? Purchase history tracking
- ? Loyalty points system
- ? Customer remarks and notes
- ? Advanced search and filtering

### ?? Inventory Management
- ? Product CRUD with barcode support
- ? Stock quantity tracking with constraints (no negative stock)
- ? Category management
- ? Low stock alerts and reorder notifications
- ? Price and cost tracking
- ? Supplier management
- ? Inventory transaction history

### ?? Sales Processing
- ? Point of Sale (POS) system with cart management
- ? **Persistent cart** across menu navigation
- ? Multiple payment methods (Cash, Card, Mobile, Bank Transfer)
- ? Discount support (Percentage, Fixed, Coupon)
- ? Tax calculation (6% default)
- ? Loyalty points earning
- ? Customer linking (walk-in guest, quick registration, existing customer)
- ? Receipt generation
- ? Sales history and analytics

### ?? Reporting Module
- ? Sales Summary Report
- ? Inventory Report
- ? Low Stock Report
- ? Employee Performance Report
- ? Daily/Monthly Sales Reports
- ? Product Performance Report
- ? Custom date range filtering

### ?? AI-Powered Features

#### ?? Product Recommendations
- ? **Personalized recommendations** using collaborative filtering
- ? **Frequently bought together** using product affinity analysis
- ? **Trending products** based on recent sales velocity
- ? **Similar products** by category and price range

#### ?? Inventory Forecasting
- ? **Demand prediction** using moving averages and exponential smoothing
- ? **Reorder recommendations** with optimal order quantities
- ? **Critical stock alerts** with urgency levels (CRITICAL, HIGH, MEDIUM, LOW)
- ? **Stockout date prediction** based on sales trends

#### ?? Sales Analytics
- ? **Sales trend analysis** with pattern detection
- ? **Customer segment analysis** with revenue breakdown
- ? **Top/underperforming products** identification
- ? **Business health score** calculation
- ? **Category performance** metrics

---

## ??? Database Optimization

### Unified Activity Logging

The system uses an **optimized database schema** with **10 tables** (reduced from 11):

#### ✅ Merged Tables
- **`login_attempts`** → **`activity_logs`** (Unified logging table)
  - Single source of truth for all system events
  - Tracks both successful and failed login attempts
  - Maintains complete audit trail with username tracking
  - Includes fields: `user_id`, `username`, `activity_type`, `description`, `ip_address`, `success`

#### ? Tables Kept (Important)
- **`loyalty_points`** - Transaction history table (KEPT for audit trail)
  - Tracks all point earning and redemption history
  - Required for showing customers their complete loyalty point history
  - Essential for dispute resolution and customer transparency
  - Works alongside `customers.loyalty_points` (current balance)

#### ? Benefits
- ✅ **Simplified queries** - All activity in one place
- ✅ **Better audit trail** - Complete user activity timeline  
- ✅ **Reduced complexity** - Fewer tables to maintain (11 → 10)
- ✅ **Easier reporting** - Single table for all logs
- ✅ **Complete loyalty history** - Maintained for customer satisfaction

#### ? Activity Types
- `LOGIN_SUCCESS` - Successful login
- `LOGIN_FAILED` - Failed login attempt
- `CREATE_SALE` - Sale transaction
- `UPDATE_INVENTORY` - Stock changes
- `CREATE_USER` - User management
- And more...

---

## ?? System Requirements

### Software Requirements
- **Operating System:** Windows 10/11 (64-bit)
- **IDE:** Visual Studio 2019/2022 (Community/Professional/Enterprise)
- **Database:** MySQL 8.0+ via XAMPP
- **C++ Standard:** C++17 or higher

### Hardware Requirements
- **Processor:** Intel Core i3 or equivalent (i5+ recommended)
- **RAM:** 4GB minimum (8GB+ recommended)
- **Storage:** 500MB free space
- **Display:** 1280x720 minimum resolution

### Dependencies
- **MySQL Connector/C++ 8.0** (mysqlcppconn)
- **OpenSSL 3.x** (for password hashing)
- **Visual C++ Runtime** (included with Visual Studio)

---

## ?? Installation

### Step 1: Install XAMPP

1. **Download XAMPP:**
   - Go to: https://www.apachefriends.org/
   - Download XAMPP for Windows (with MySQL 8.0+)

2. **Install to:** `C:\xampp\`

3. **Start MySQL:**
   - Open XAMPP Control Panel
   - Click "Start" for MySQL
   - MySQL should run on port **3306**

### Step 2: Install MySQL Connector/C++

1. **Download MySQL Connector/C++ 8.0:**
   - Go to: https://dev.mysql.com/downloads/connector/cpp/
   - Choose: Windows (x86, 64-bit), ZIP Archive

2. **Extract to:** `C:\mysql-connector-cpp\`

3. **Verify folder structure:**
   ```
   C:\mysql-connector-cpp\
   ??? include\
   ??? lib64\
   ?   ??? *.dll
   ?   ??? plugin\
   ?       ??? mysql_native_password.dll
   ??? lib64\vs14\
       ??? *.lib
   ```

### Step 3: Clone Repository

```bash
git clone https://github.com/YourUsername/Workshop1_B032410668.git
cd Workshop1_B032410668
```

### Step 4: Copy Required DLLs

**Copy MySQL DLLs to project folders:**

```batch
# Copy to Release folder
xcopy /Y "C:\mysql-connector-cpp\lib64\*.dll" "x64\Release\"
xcopy /Y /I "C:\mysql-connector-cpp\lib64\plugin\*.dll" "x64\Release\plugin\"

# Copy to Debug folder (if using Debug mode)
xcopy /Y "C:\mysql-connector-cpp\lib64\*.dll" "x64\Debug\"
xcopy /Y /I "C:\mysql-connector-cpp\lib64\plugin\*.dll" "x64\Debug\plugin\"

# Copy to project root (for Visual Studio)
xcopy /Y "C:\mysql-connector-cpp\lib64\*.dll" ".\"
xcopy /Y /I "C:\mysql-connector-cpp\lib64\plugin\*.dll" "plugin\"
```

**Your folder structure should be:**
```
Workshop1_B032410668\
??? config.ini
??? libmysql.dll
??? mysqlcppconn-*.dll
??? plugin\
?   ??? mysql_native_password.dll
??? src\
??? include\
??? x64\
    ??? Debug\
    ?   ??? Workshop1_B032410668.exe
    ?   ??? config.ini
    ?   ??? libmysql.dll
    ?   ??? plugin\
    ?       ??? mysql_native_password.dll
    ??? Release\
        ??? Workshop1_B032410668.exe
        ??? config.ini
        ??? libmysql.dll
        ??? plugin\
            ??? mysql_native_password.dll
```

---

## ??? Database Setup

### Step 1: Create Database

1. **Open phpMyAdmin:**
   - Go to: http://localhost/phpmyadmin
   - Username: `root`
   - Password: (leave empty)

2. **Run Complete Setup:**
   - Click "Import" tab
   - Choose file: `00_COMPLETE_DATABASE_SETUP.sql`
   - Click "Go"

   **This will:**
   - ✅ Drop existing `designer_retail_db` (if exists)
   - ✅ Create fresh database with all tables
   - ✅ Insert test data (10 customers, 15 products, 45 sales)
   - ✅ Create all necessary views (3 standard reporting views)
   - ⚠️ Note: AI product recommendations not implemented (future feature)

### Step 2: Verify Database Setup

**Check that these tables exist:**
- ? users
- ? customers
- ? products
- ? categories
- ? sales
- ? sale_items
- ? loyalty_points
- ? inventory_transactions
- ? activity_logs (now includes login tracking)
- ? coupons
- ? suppliers
- ? purchase_orders
- ? system_settings

**Check that these views exist:**
- ? low_stock_products
- ? product_performance
- ? employee_performance
- ? ai_customer_patterns
- ? ai_product_affinity
- ? ai_product_frequency

### Step 3: Configure Connection

**Edit `config.ini`:**

```ini
[Database]
host=localhost
port=3306
database=designer_retail_db
username=root
password=

[System]
session_timeout=1800
max_login_attempts=3
```

**Note:** Default XAMPP MySQL has username `root` with **no password**.

---

## ?? Building the Project

### Using Visual Studio

1. **Open Solution:**
   - Double-click `Workshop1_B032410668.sln`

2. **Set Configuration:**
   - Top toolbar: Select **Release** and **x64**
   ```
   [Release ?]  [x64 ?]
   ```

3. **Configure Include Directories:**
   - Right-click Project ? Properties
   - **C/C++ ? General ? Additional Include Directories:**
     ```
     C:\mysql-connector-cpp\include
     ```

4. **Configure Library Directories:**
   - **Linker ? General ? Additional Library Directories:**
     ```
     C:\mysql-connector-cpp\lib64\vs14
     ```

5. **Configure Additional Dependencies:**
   - **Linker ? Input ? Additional Dependencies:**
     ```
     mysqlcppconn.lib
     libcrypto.lib
     libssl.lib
     ```

6. **Build Solution:**
   - Press **Ctrl+Shift+B** or go to **Build ? Build Solution**

7. **Verify Output:**
   - Check: `x64\Release\Workshop1_B032410668.exe`

---

## ?? Running the Application

### Method 1: From Visual Studio

1. **Ensure MySQL is running** (XAMPP Control Panel ? MySQL ? Start)
2. **Press F5** or click "Start Debugging"
3. Console window will open with the application

### Method 2: Standalone Executable

1. **Navigate to:** `x64\Release\`
2. **Double-click:** `Workshop1_B032410668.exe`

### Method 3: Command Line

```batch
cd x64\Release
Workshop1_B032410668.exe
```

---

## ?? User Guide

### Default Login Credentials

| Username | Password | Role | Description |
|----------|----------|------|-------------|
| `superadmin` | `Admin@123` | Superadmin | Full system access |
| `danil_manager` | `Admin@123` | Store Manager | Customer, inventory, sales, reports |
| `sales_staff` | `Admin@123` | Sales Associate | Sales processing, customer lookup |

**?? IMPORTANT:** Change these passwords after first login for security!

### Main Menu by Role

#### ?? Superadmin / Admin
1. User Management
2. Customer Management
3. Inventory Management
4. Sales Processing
5. Reporting Module
6. AI Features
7. System Settings
0. Logout

#### ?? Store Manager
1. Customer Management
2. Inventory Management
3. Sales Processing
4. Reporting Module
5. Low Stock Alerts
6. AI Features
0. Logout

#### ??? Sales Associate
1. Sales Processing
2. View Products
3. Check Customer Info
4. AI Features
5. Change Password
0. Logout

### Key Features Guide

#### ?? Processing a Sale

1. **Main Menu ? Sales Processing**
2. **Add Item to Cart:**
   - Option 2: Add by ID (shows product list first)
   - Select product and enter quantity
   - Cart persists across menu selections
3. **Apply Discounts (optional):**
   - Percentage discount
   - Fixed amount discount
   - Coupon code
4. **Checkout:**
   - Option 9: Checkout
   - Choose customer type:
     - **Existing Customer** (earns loyalty points)
     - **New Customer** (quick registration)
     - **Walk-in Member** (capture basic info)
     - **Walk-in Guest** (anonymous, no points)
   - Select payment method (Cash, Card, Mobile, Bank Transfer)
   - Enter payment amount
   - Receipt generated

#### ?? Managing Customers

1. **View all customers** with segment badges
2. **Search by name/email/phone**
3. **Add new customer** (auto-segments as "New")
4. **Update customer details**
5. **View purchase history**
6. **Add customer remarks/notes**
7. **Filter by segment** (VIP, Premium, Regular, New, At-Risk)
8. **Auto-update all segments** (recalculates based on purchase totals)

**Customer Segments:**
- ?? **VIP:** $20,000+ total purchases
- ? **Premium:** $5,000+ total purchases
- ?? **Regular:** $500+ total purchases
- ?? **New:** First-time customers
- ?? **At-Risk:** No purchase in 90+ days

#### ?? Inventory Management

1. **View all products** with stock status
2. **Add new product** with barcode
3. **Update product details**
4. **Search by name or barcode**
5. **Restock product** (increase stock)
6. **Adjust stock** (manual corrections)
7. **View low stock products** (below reorder level)

**Stock Status:**
- `[OUT]` - Out of stock (0 units)
- `[LOW]` - Below reorder level
- `[OK]` - Sufficient stock

---

## ?? AI Features

### ?? Product Recommendations

#### 1. Personalized for Customer
- Uses **collaborative filtering**
- Analyzes purchase patterns from `ai_customer_patterns` view
- Recommends products NOT yet purchased by customer
- Based on what similar customers bought

**Use case:** "Show me products this customer might like based on their profile"

#### 2. Frequently Bought Together
- Uses **product affinity analysis**
- Queries `ai_product_affinity` view
- Shows products often purchased together
- Displays co-purchase count

**Use case:** "What items are commonly bought with this product?"

#### 3. Trending Products
- Analyzes **recent sales velocity**
- Configurable time window (7-90 days)
- Sorts by sales count and revenue

**Use case:** "What are the hot items right now?"

#### 4. Similar Products
- Matches by **category and price range**
- Price difference sorting
- Helps with upselling/cross-selling

**Use case:** "Show alternatives to this product"

### ?? Inventory Forecasting

#### 1. Forecast Single Product
- **Moving Average (MA)** for trend detection
- **Exponential Smoothing (EMA)** for recent emphasis
- Predicts demand for 7 days and 30 days
- Calculates confidence score based on historical data

**Outputs:**
- Current stock
- Predicted demand (7-day, 30-day)
- Recommended order quantity
- Urgency level (CRITICAL, HIGH, MEDIUM, LOW)
- Confidence percentage

#### 2. Reorder Recommendations
- Scans **all active products**
- Identifies products needing restock
- Prioritizes by urgency and quantity needed
- Calculates safety stock (50% of lead time demand)

**Use case:** "What do I need to order this week?"

#### 3. Critical Stock Alerts
- Filters reorder recommendations
- Shows only CRITICAL and HIGH urgency items
- Immediate action required

**Use case:** "What's about to run out?"

### ?? Analytics Dashboard

#### Business Health Score
Composite metric (0-100) based on:
- Sales growth rate
- Customer retention
- Inventory turnover
- Profit margins

**Ratings:**
- 80-100: EXCELLENT
- 60-79: GOOD
- 40-59: AVERAGE
- 20-39: POOR
- 0-19: CRITICAL

#### Top Products
- Revenue-based ranking
- Includes profit margin analysis
- Configurable limit (top N products)

#### Customer Segment Distribution
- Shows customer count per segment
- Revenue contribution by segment
- Average purchase value

#### Sales Trends
- Pattern detection (GROWTH, STABLE, DECLINE)
- Linear regression analysis
- Daily/weekly/monthly aggregation

---

## ?? Project Structure

```
Workshop1_B032410668/
??? 00_COMPLETE_DATABASE_SETUP.sql    # Complete database setup
??? README.md                          # This file
??? AI_FEATURES_FIX_REPORT.md         # AI debugging documentation
??? DATABASE_VERIFICATION.md          # Database schema verification
??? config.ini                         # Database configuration
??? Workshop1_B032410668.sln          # Visual Studio solution
??? Workshop1_B032410668.vcxproj      # Project file
?
??? include/                           # Header files
?   ??? ActivityLogger.h
?   ??? AIAnalytics.h
?   ??? AIForecasting.h
?   ??? AIRecommendations.h
?   ??? AuthManager.h
?   ??? Config.h
?   ??? CustomerManager.h
?   ??? Database.h
?   ??? InventoryManager.h
?   ??? Logger.h
?   ??? MenuHandlers.h
?   ??? Product.h
?   ??? ReportingModule.h
?   ??? SalesModule.h
?   ??? User.h
?   ??? UserManager.h
?   ??? Utils.h
?
??? src/                               # Source files
?   ??? ActivityLogger.cpp
?   ??? AIAnalytics.cpp
?   ??? AIForecasting.cpp
?   ??? AIRecommendations.cpp
?   ??? AuthManager.cpp
?   ??? Config.cpp
?   ??? CustomerManager.cpp
?   ??? Database.cpp
?   ??? InventoryManager.cpp
?   ??? Logger.cpp
?   ??? MenuHandlers.cpp
?   ??? Product.cpp
?   ??? ReportingModule.cpp
?   ??? SalesModule.cpp
?   ??? User.cpp
?   ??? UserManager.cpp
?   ??? Utils.cpp
?   ??? main.cpp
?
??? x64/                               # Build output
    ??? Debug/                         # Debug build
    ??? Release/                       # Release build
        ??? Workshop1_B032410668.exe
        ??? config.ini
        ??? libmysql.dll
        ??? plugin/
            ??? mysql_native_password.dll
```

---

## ?? Troubleshooting

### Database Connection Errors

#### Error: "Authentication plugin 'mysql_native_password' cannot be loaded"

**Solution:**
1. Copy `mysql_native_password.dll` to `plugin\` subfolder (NOT main folder!)
   ```
   From: C:\mysql-connector-cpp\lib64\plugin\mysql_native_password.dll
   To: x64\Release\plugin\mysql_native_password.dll
   ```

2. Ensure folder structure:
   ```
   x64\Release\
   ??? Workshop1_B032410668.exe
   ??? plugin\              ? Must be a subfolder!
       ??? mysql_native_password.dll
   ```

#### Error: "Can't connect to MySQL server on 'localhost'"

**Solution:**
1. Start MySQL in XAMPP Control Panel
2. Verify MySQL is running on port 3306
3. Check `config.ini` has correct host and port

#### Error: "Unknown database 'designer_retail_db'"

**Solution:**
1. Run `00_COMPLETE_DATABASE_SETUP.sql` in phpMyAdmin
2. Refresh database list to verify it was created

### Build Errors

#### Error: "Cannot open include file: 'mysql_driver.h'"

**Solution:**
1. Project Properties ? C/C++ ? General ? Additional Include Directories
2. Add: `C:\mysql-connector-cpp\include`

#### Error: "Cannot open file 'mysqlcppconn.lib'"

**Solution:**
1. Project Properties ? Linker ? General ? Additional Library Directories
2. Add: `C:\mysql-connector-cpp\lib64\vs14`

#### Error: LNK2019 unresolved external symbols (Debug mode)

**Solution:**
1. Use **Release** mode instead (recommended)
2. OR change Debug settings:
   - Project Properties ? C/C++ ? Code Generation
   - Runtime Library ? Change to `/MD` (Multi-threaded DLL)

### Runtime Errors

#### Program works as .exe but not in Visual Studio

**Solution:**
1. Copy DLLs to project root folder:
   ```
   C:\Users\User\source\repos\Workshop1_B032410668\
   ??? libmysql.dll
   ??? mysqlcppconn-*.dll
   ??? plugin\
       ??? mysql_native_password.dll
   ```

2. OR set Working Directory:
   - Project Properties ? Debugging ? Working Directory
   - Set to: `$(OutDir)`

#### AI Features crash immediately

**Cause:** Database views missing or column name mismatches

**Solution:**
1. Re-run `00_COMPLETE_DATABASE_SETUP.sql` to create AI views
2. Rebuild application (all AI fixes already applied)

### UI Display Issues

#### Special characters/emojis show as garbage in Visual Studio console

**Status:** ? **FIXED** - All emojis removed and replaced with ASCII

**If still seeing issues:**
1. Rebuild solution (Clean ? Rebuild)
2. All special characters have been replaced with:
   - `[OK]` - Success
   - `[X]` - Error
   - `[!]` - Warning
   - `[*]` - Info
   - `[AI]` - AI features

---

## ?? Test Data Summary

The `00_COMPLETE_DATABASE_SETUP.sql` includes realistic test data:

### Users (3)
- `superadmin` (Superadmin)
- `danil_manager` (Store Manager)
- `sales_staff` (Sales Associate)

All passwords: `Admin@123`

### Customers (10)
- 2 VIP customers
- 2 Premium customers
- 2 Regular customers
- 2 New customers
- 2 At-Risk customers

### Products (10)
Luxury designer items:
- Handbags (5 products)
- Accessories (3 products)
- Footwear (2 products)

### Sales (25 transactions)
- Time period: **September 1 - October 31, 2025** (2 months)
- Distributed across all customer segments
- Realistic quantities and totals
- Mix of payment methods

### Key Metrics
- Total Revenue: ~$62,000
- Best Sellers: Lady Dior Medium, Dior Book Tote (low stock!)
- Loyalty Points Earned: Various per customer
- Customer Segments: All 5 segments represented

---

## ?? Security Considerations

### Current Implementation
- ? SHA-256 password hashing (OpenSSL)
- ? Account lockout after 3 failed attempts
- ? Session timeout (30 minutes)
- ? Activity logging for audit trails
- ? SQL injection prevention (prepared statements)
- ? Input sanitization

### Recommendations for Production
- ?? Use HTTPS for web deployment
- ?? Implement password complexity requirements
- ?? Add TOTP 2FA (currently disabled)
- ?? Regular security audits
- ?? Database backup automation
- ?? Use environment variables for sensitive config

---

## ?? Contributing

### Development Setup
1. Fork the repository
2. Create feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open Pull Request

### Coding Standards
- C++17 standard
- Follow existing code style
- Comment complex logic
- Update documentation

---

## ?? Known Issues & Limitations

### Current Limitations
- ?? Single-database support (no multi-tenancy)
- ?? Console-based UI (no GUI)
- ?? Windows-only (uses Windows API for console formatting)
- ?? English language only
- ?? No barcode scanner integration (manual input only)

### Planned Features
- ?? Web-based interface
- ?? Multi-language support
- ?? Advanced reporting (charts/graphs)
- ?? Email notifications
- ?? Barcode scanner integration
- ?? Cloud deployment support

---

## ?? License

This project is licensed for **educational purposes**.

**Copyright ? 2025 - Designer Retail Management System**

---

## ?? Support

### Documentation
- ?? [Database Verification Report](DATABASE_VERIFICATION.md)
- ?? [AI Features Fix Report](AI_FEATURES_FIX_REPORT.md)

### Issues
If you encounter any problems:
1. Check [Troubleshooting](#-troubleshooting) section
2. Review error messages carefully
3. Verify all DLLs are in correct locations
4. Ensure MySQL is running
5. Check database setup is complete

---

## ?? Academic Information

**Course:** Workshop 1  
**Student ID:** B032410668  
**Project:** Retail Management System with AI Features  
**Technology Stack:** C++17, MySQL 8.0, MySQL Connector/C++, OpenSSL

---

## ?? Acknowledgments

- **MySQL** for database management
- **Oracle** for MySQL Connector/C++
- **OpenSSL** for cryptographic functions
- **XAMPP** for local development environment
- **Visual Studio** for IDE support

---

## ? Quick Start Summary

```bash
# 1. Install XAMPP ? Start MySQL
# 2. Extract MySQL Connector/C++ to C:\mysql-connector-cpp\
# 3. Clone repository
git clone https://github.com/YourUsername/Workshop1_B032410668.git

# 4. Copy DLLs
xcopy /Y "C:\mysql-connector-cpp\lib64\*.dll" "x64\Release\"
xcopy /Y /I "C:\mysql-connector-cpp\lib64\plugin\*.dll" "x64\Release\plugin\"

# 5. Import database (phpMyAdmin)
# ? Import 00_COMPLETE_DATABASE_SETUP.sql

# 6. Build in Visual Studio (Release, x64)
# ? Press Ctrl+Shift+B

# 7. Run
# ? Press F5

# 8. Login
# Username: superadmin
# Password: Admin@123
```

**?? You're ready to go!**

---

**Built with ?? for retail management excellence**
