# Installation Guide - Designer Retail Management System

## Quick Start Guide for Windows 64-bit with XAMPP

### Prerequisites Checklist
- [ ] Windows 10/11 64-bit operating system
- [ ] At least 4 GB RAM
- [ ] 500 MB free disk space
- [ ] Administrator access

---

## Step-by-Step Installation

### 1. Install XAMPP (for MySQL Database)

1. **Download XAMPP**
   - Visit: https://www.apachefriends.org/download.html
   - Download the latest Windows version (64-bit)

2. **Install XAMPP**
   ```
   - Run the installer as Administrator
   - Install to: C:\xampp (default)
   - Select components: Apache, MySQL, PHP, phpMyAdmin
   - Complete the installation
   ```

3. **Start XAMPP**
   ```
   - Open XAMPP Control Panel
   - Click "Start" for Apache
   - Click "Start" for MySQL
   - Both should show green "Running" status
   ```

4. **Verify MySQL is Running**
   - Open browser: http://localhost/phpmyadmin
   - You should see the phpMyAdmin interface

---

### 2. Install MySQL Connector/C++ 8.0

1. **Download MySQL Connector**
   - Visit: https://dev.mysql.com/downloads/connector/cpp/
   - Select: "Windows (x86, 64-bit), ZIP Archive"
   - Click "Download" (No login required - click "No thanks, just start my download")

2. **Extract and Install**
   ```
   - Extract the downloaded ZIP file
   - Copy the entire folder to: C:\Program Files\MySQL\MySQL Connector C++ 8.0\
   - The path should look like: C:\Program Files\MySQL\MySQL Connector C++ 8.0\include
                                 C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64
   ```

3. **Add to System PATH**
   ```
   - Right-click "This PC" → Properties
   - Click "Advanced system settings"
   - Click "Environment Variables"
   - Under "System variables", find "Path"
   - Click "Edit" → "New"
   - Add: C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14
   - Click "OK" on all windows
   ```

---

### 3. Install OpenSSL

1. **Download OpenSSL**
   - Visit: https://slproweb.com/products/Win32OpenSSL.html
   - Download: "Win64 OpenSSL v3.x.x" (NOT the Light version)

2. **Install OpenSSL**
   ```
   - Run the installer as Administrator
   - Install to: C:\Program Files\OpenSSL-Win64 (default)
   - Select: "Copy OpenSSL DLLs to: The Windows system directory"
   - Complete the installation
   ```

3. **Add to System PATH**
   ```
   - Follow same steps as MySQL Connector PATH setup
   - Add: C:\Program Files\OpenSSL-Win64\bin
   - Click "OK" on all windows
   ```

---

### 4. Install CMake

1. **Download CMake**
   - Visit: https://cmake.org/download/
   - Download: "Windows x64 Installer"

2. **Install CMake**
   ```
   - Run the installer
   - IMPORTANT: Select "Add CMake to system PATH for all users"
   - Complete installation
   ```

3. **Verify Installation**
   ```cmd
   - Open Command Prompt
   - Type: cmake --version
   - Should display version 3.x or higher
   ```

---

### 5. Install C++ Compiler (Visual Studio)

1. **Download Visual Studio**
   - Visit: https://visualstudio.microsoft.com/downloads/
   - Download: "Community 2022" (Free)

2. **Install Visual Studio**
   ```
   - Run installer
   - Select: "Desktop development with C++"
   - Click "Install"
   - This will take 15-30 minutes
   ```

---

### 6. Setup Database

1. **Open phpMyAdmin**
   - Open browser: http://localhost/phpmyadmin

2. **Import Database Schema**
   ```
   - Click "Import" tab at the top
   - Click "Choose File"
   - Navigate to your project folder
   - Select: database_schema.sql
   - Click "Go" at the bottom
   - Wait for "Import has been successfully finished"
   ```

3. **Verify Database**
   ```
   - You should see "designer_retail_db" in the left sidebar
   - Click on it
   - You should see tables: users, products, sales, etc.
   ```

4. **Verify Sample Data**
   ```
   - Click on "users" table
   - Click "Browse"
   - You should see the superadmin user
   ```

---

### 7. Build the Project

1. **Open Developer Command Prompt**
   ```
   - Search for "Developer Command Prompt for VS 2022"
   - Run as Administrator
   ```

2. **Navigate to Project**
   ```cmd
   cd C:\path\to\your\project
   ```
   Replace with actual path where you saved the project

3. **Create Build Directory**
   ```cmd
   mkdir build
   cd build
   ```

4. **Generate Build Files**
   ```cmd
   cmake .. -G "Visual Studio 17 2022" -A x64
   ```
   
   If you see errors about MySQL Connector not found:
   ```cmd
   cmake .. -G "Visual Studio 17 2022" -A x64 ^
   -DMYSQL_CONNECTOR_INCLUDE_DIR="C:/Program Files/MySQL/MySQL Connector C++ 8.0/include" ^
   -DMYSQL_CONNECTOR_LIB_DIR="C:/Program Files/MySQL/MySQL Connector C++ 8.0/lib64/vs14"
   ```

5. **Build the Project**
   ```cmd
   cmake --build . --config Release
   ```
   
   This will take a few minutes. You should see:
   ```
   Build succeeded.
   ```

---

### 8. Run the Application

1. **Copy Required DLLs**
   ```cmd
   - Copy from: C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14\mysqlcppconn-*.dll
   - To: build\Release\
   ```

2. **Run the Application**
   ```cmd
   cd Release
   DesignerRetailSystem.exe
   ```

3. **First Login**
   ```
   Username: superadmin
   Password: Admin@123
   ```

4. **IMPORTANT: Change Password**
   - After first login, immediately change the default password!

---

## Troubleshooting

### Error: "MySQL Connector not found"
**Solution:**
```cmd
- Verify MySQL Connector is in: C:\Program Files\MySQL\MySQL Connector C++ 8.0\
- Check folder contains: include, lib64 directories
- Re-run cmake with explicit paths (see Build step 4)
```

### Error: "Cannot connect to database"
**Solution:**
```
- Open XAMPP Control Panel
- Ensure MySQL shows "Running" status
- Try stopping and starting MySQL
- Check config.ini has correct settings:
  DB_HOST=localhost
  DB_USER=root
  DB_PASSWORD=
  DB_NAME=designer_retail_db
  DB_PORT=3306
```

### Error: "OpenSSL not found"
**Solution:**
```
- Reinstall OpenSSL
- Ensure you selected "Add to System PATH" during installation
- Restart Command Prompt after installation
```

### Error: "CMake not recognized"
**Solution:**
```
- Reinstall CMake with "Add to PATH" option
- Or manually add: C:\Program Files\CMake\bin to PATH
- Restart Command Prompt
```

### Error: "Missing DLL when running"
**Solution:**
```
Copy these DLLs to build\Release\:
- mysqlcppconn-9-vs14.dll (from MySQL Connector lib64\vs14)
- libcrypto-3-x64.dll (from OpenSSL bin)
- libssl-3-x64.dll (from OpenSSL bin)
```

### Build Fails with "heap space" error
**Solution:**
```
- Close other applications
- Restart Visual Studio
- Build with: cmake --build . --config Release -- /m:1
  (This uses single-threaded build)
```

---

## Verification Checklist

After installation, verify:
- [ ] XAMPP MySQL is running (green in control panel)
- [ ] phpMyAdmin opens at http://localhost/phpmyadmin
- [ ] Database "designer_retail_db" exists with tables
- [ ] Application runs without errors
- [ ] Can login with superadmin/Admin@123
- [ ] Can view dashboard after login

---

## Post-Installation Setup

1. **Change Default Password**
   ```
   - Login as superadmin
   - Go to User Management
   - Update password to strong password
   ```

2. **Create Additional Users**
   ```
   - Create Admin accounts
   - Create Store Manager accounts
   - Create Sales Associate accounts
   ```

3. **Add Your Products**
   ```
   - Go to Inventory Management
   - Add categories
   - Add products with barcodes
   ```

4. **Configure Settings**
   ```
   - Edit config.ini
   - Set COMPANY_NAME
   - Set CURRENCY_SYMBOL
   - Set DEFAULT_TAX_RATE
   ```

---

## System Paths Reference

```
XAMPP:
Installation: C:\xampp
MySQL Data: C:\xampp\mysql\data
phpMyAdmin: http://localhost/phpmyadmin

MySQL Connector:
Install: C:\Program Files\MySQL\MySQL Connector C++ 8.0
Include: C:\Program Files\MySQL\MySQL Connector C++ 8.0\include
Lib: C:\Program Files\MySQL\MySQL Connector C++ 8.0\lib64\vs14

OpenSSL:
Install: C:\Program Files\OpenSSL-Win64
Bin: C:\Program Files\OpenSSL-Win64\bin

CMake:
Install: C:\Program Files\CMake
Bin: C:\Program Files\CMake\bin

Project:
Source: C:\path\to\DesignerRetailSystem
Build: C:\path\to\DesignerRetailSystem\build
Executable: C:\path\to\DesignerRetailSystem\build\Release\DesignerRetailSystem.exe
```

---

## Getting Help

If you encounter issues:

1. Check error messages carefully
2. Review this guide's Troubleshooting section
3. Verify all PATH variables are set
4. Ensure all software is 64-bit version
5. Try restarting your computer
6. Check XAMPP MySQL is running

---

## Next Steps

After successful installation:
1. Read the README.md for usage instructions
2. Test sales processing workflow
3. Test inventory management
4. Generate sample reports
5. Create backup of database

---

**Installation Complete!** 🎉

You now have a fully functional Designer Retail Management System.

**Default Login:**
- Username: superadmin
- Password: Admin@123

**Remember to change the default password immediately!**
