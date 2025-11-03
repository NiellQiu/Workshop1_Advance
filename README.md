# Designer Retail Management System

A comprehensive C++ retail management system with AI-powered analytics, forecasting, and customer recommendations.

## Features
- User authentication with role-based access control
- Inventory management with stock alerts
- Sales processing with customer loyalty points
- Customer segmentation (VIP, Premium, Regular, New, At-Risk)
- Advanced reporting and analytics
- AI-powered forecasting and recommendations
- Activity logging

## Prerequisites
- Visual Studio 2019 or later
- XAMPP (for MySQL server)
- MySQL Connector C++ 8.0

## Quick Setup

### 1. Database Setup
1. Start XAMPP and run MySQL
2. Open phpMyAdmin (http://localhost/phpmyadmin)
3. Import `00_COMPLETE_DATABASE_SETUP.sql`
   - This creates the complete database with test data
   - 15 products, 10 customers (all segments)
   - 25 sales transactions (Sept-Oct 2025)

### 2. Configuration
1. Copy `config.ini.example` to `config.ini`
2. Update database credentials (default: root with no password)

### 3. Build
1. Open `Workshop1_Danil.sln` in Visual Studio
2. Set to **Release** mode (not Debug)
3. Build Solution (F7)

### 4. Run
1. Copy XAMPP MySQL DLLs to your Release folder:
   - Copy all DLL files from `C:\xampp\mysql\bin\` to your project's `x64\Release\` folder
   - Or add `C:\xampp\mysql\bin` to your system PATH

2. Run the application from Visual Studio or use the .exe in `x64\Release\`

## Login Credentials
- **Username**: superadmin
- **Password**: Admin@123

## System Requirements
- Windows 10 or later
- 4GB RAM minimum
- 500MB disk space

## Test Data Summary
- **Users**: 3 (1 superadmin, 2 staff)
- **Products**: 15 luxury items with realistic stock levels
- **Customers**: 10 (2 VIP, 2 Premium, 2 Regular, 2 New, 2 At-Risk)
- **Sales**: 25 transactions spanning 2 months (Sept 1 - Oct 31, 2025)
- **Low Stock Alerts**: Available for best-selling products

## Support
For issues or questions, check the database connection settings in `config.ini` and ensure all XAMPP MySQL DLLs are accessible.
