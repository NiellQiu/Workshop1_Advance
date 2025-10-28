# 🛠️ VISUAL STUDIO 2019 SETUP GUIDE

**Your Configuration:**
- Visual Studio 2019
- MySQL Connector/C++ VS14 (Visual Studio 2015 compatible)
- XAMPP (MySQL Database)
- Windows 64-bit

**Last Updated:** October 27, 2024

---

## ✅ PREREQUISITES CHECKLIST

```
BEFORE YOU START:
════════════════════════════════════════════════════════
☐ Windows 10/11 (64-bit)
☐ XAMPP installed
☐ MySQL Connector/C++ VS14 downloaded
☐ Visual Studio 2019 installed
☐ OpenSSL for Windows installed
☐ Administrator access
```

---

## 📥 STEP 1: INSTALL XAMPP

### **Download & Install**

```
1. Download XAMPP:
   → Go to: https://www.apachefriends.org
   → Choose: XAMPP for Windows (latest version)
   → Download size: ~150 MB

2. Install XAMPP:
   → Run installer as Administrator
   → Install to: C:\xampp (default - IMPORTANT!)
   → Select components: ✓ Apache, ✓ MySQL, ✓ phpMyAdmin
   → Complete installation

3. Start Services:
   → Open XAMPP Control Panel (as Administrator)
   → Click "Start" for Apache
   → Click "Start" for MySQL
   → Both should show green "Running" status

4. Verify MySQL:
   → Open browser: http://localhost/phpmyadmin
   → Should see phpMyAdmin dashboard
   → Left sidebar: Should see "New" button
   → If you see this: ✅ MySQL is working!
```

### **XAMPP Control Panel:**

```
╔════════════════════════════════════════════════════════╗
║ XAMPP Control Panel v3.x                              ║
╠════════════════════════════════════════════════════════╣
║ Module    │ Status   │ Actions                        ║
║───────────┼──────────┼────────────────────────────────║
║ Apache    │ Running  │ [Stop] [Admin] [Config]       ║
║ MySQL     │ Running  │ [Stop] [Admin] [Config]       ║ ← MUST BE RUNNING!
╚════════════════════════════════════════════════════════╝
```

---

## 📥 STEP 2: INSTALL MYSQL CONNECTOR/C++ VS14

### **Download**

```
1. Go to MySQL Website:
   → https://dev.mysql.com/downloads/connector/cpp/

2. Select Version:
   → Product Version: 8.0.x (latest 8.0)
   → Operating System: Microsoft Windows
   → OS Version: Windows (x86, 64-bit)

3. Choose Package:
   → Look for: "Windows (x86, 64-bit), ZIP Archive"
   → File name contains: "winx64" and "vs14"
   → Example: mysql-connector-c++-8.0.33-winx64-vs14.zip
   → Click "Download"
   → Size: ~180 MB

4. No Login Required:
   → Click "No thanks, just start my download"
```

### **Install (Extract)**

```
1. Extract ZIP file:
   → Right-click downloaded ZIP
   → Choose "Extract All..."
   → Extract to: C:\Program Files\MySQL\
   → You should have: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14\

2. Verify Installation:
   → Open folder: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14\
   → Should contain:
     ✓ include\ folder (header files)
     ✓ lib64\ folder (library files)
     ✓ README.txt

3. Note the exact path - you'll need it later!
   → Example: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14
```

---

## 📥 STEP 3: INSTALL OPENSSL

### **Download & Install**

```
1. Download OpenSSL:
   → Go to: https://slproweb.com/products/Win32OpenSSL.html
   → Choose: "Win64 OpenSSL v3.x.x" (NOT Light version)
   → File: Win64OpenSSL-3_x_x.exe
   → Size: ~60 MB

2. Install OpenSSL:
   → Run installer as Administrator
   → Accept license
   → Install to: C:\Program Files\OpenSSL-Win64 (default)
   → Option: "Copy OpenSSL DLLs to:" → Choose "The Windows system directory"
   → Complete installation

3. Verify Installation:
   → Check folder exists: C:\Program Files\OpenSSL-Win64\
   → Should contain:
     ✓ bin\ folder
     ✓ include\ folder
     ✓ lib\ folder
```

---

## 🗄️ STEP 4: SETUP DATABASE

### **Import SQL Files (EXACT ORDER!)**

```
⚠️  CRITICAL: Import in this EXACT order or system won't work!

1. Open phpMyAdmin:
   → Browser: http://localhost/phpmyadmin
   → Click "New" in left sidebar
   → Database name: designer_retail_db
   → Collation: utf8mb4_general_ci
   → Click "Create"

2. Import Files (IN ORDER):
   ────────────────────────────────────────────────────
   
   FILE 1: database_schema.sql
   → Creates: 15 tables, users, categories
   → Click "Import" tab
   → Choose file: database_schema.sql
   → Click "Go"
   → Wait for "Import successful" message
   → ✅ Check: 15 tables appear in left sidebar
   
   FILE 2: ai_dataset_dior.sql
   → Adds: 60 Dior products, 120 customers
   → Click "Import" tab
   → Choose file: ai_dataset_dior.sql
   → Click "Go"
   → Wait for success message
   → ✅ Check: products table has 60 rows
   
   FILE 3: ai_dataset_employees_updated.sql
   → Adds: 11 employees + performance data
   → Click "Import" tab
   → Choose file: ai_dataset_employees_updated.sql
   → Click "Go"
   → Wait for success message
   → ✅ Check: users table has 12 rows (1 superadmin + 11 employees)
   
   FILE 4: ai_transactions_realistic_performance.sql
   → Adds: ~6,240 transactions + 5 AI views
   → Click "Import" tab
   → Choose file: ai_transactions_realistic_performance.sql
   → Click "Go" (This may take 30-60 seconds - BE PATIENT!)
   → Wait for success message
   → ✅ Check: sales table has ~6,240 rows
   
   FILE 5: database_customer_management_update.sql
   → Adds: Trigger + Procedure for auto-segmentation
   → Click "Import" tab
   → Choose file: database_customer_management_update.sql
   → Click "Go"
   → Wait for success message
   → ✅ Check: Triggers (1), Procedures (1) created

3. Final Verification:
   ────────────────────────────────────────────────────
   Left sidebar should show:
   ✓ designer_retail_db
     ✓ activity_logs (table)
     ✓ categories (table)
     ✓ customers (table) ← Should have 120 rows
     ✓ inventory_transactions (table)
     ✓ login_attempts (table)
     ✓ products (table) ← Should have 60 rows
     ✓ sales (table) ← Should have ~6,240 rows
     ✓ sales_items (table)
     ✓ users (table) ← Should have 12 rows
     ... (15 tables total)
   
   Click "More" → "View" → Should see 5 AI views:
   ✓ ai_customer_patterns
   ✓ ai_daily_trends
   ✓ ai_inventory_movement
   ✓ ai_product_affinity
   ✓ ai_product_frequency

4. Test Database:
   ────────────────────────────────────────────────────
   → Click on "users" table
   → Click "Browse" tab
   → You should see:
     • User ID 1: superadmin
     • User ID 2: danil_manager
     • User ID 3: bilqis_sales
     • ... (12 users total)
   
   ✅ If you see this: DATABASE IS READY!
```

---

## 🔧 STEP 5: CONFIGURE VISUAL STUDIO 2019 PROJECT

### **A. Open Project in Visual Studio 2019**

```
1. Extract Your Project:
   → Unzip project to: C:\Projects\DesignerRetailSystem\
   → You should have:
     C:\Projects\DesignerRetailSystem\
       ├── include\
       ├── src\
       ├── CMakeLists.txt
       ├── config.ini
       └── (all SQL files)

2. Open Visual Studio 2019:
   → Launch Visual Studio 2019
   → Choose: "Open a local folder"
   → Navigate to: C:\Projects\DesignerRetailSystem\
   → Click "Select Folder"
   → VS will detect CMakeLists.txt and configure project

3. Wait for CMake Configuration:
   → Output window will show: "CMake generation started..."
   → Wait for: "CMake generation finished."
   → May take 2-3 minutes first time
```

### **B. Configure CMake Settings**

```
1. Open CMake Settings:
   → Menu: Project → CMake Settings for DesignerRetailSystem
   → OR: Right-click CMakeLists.txt → CMake Settings

2. Configuration Type:
   → Configuration name: x64-Release
   → Configuration type: Release
   → Toolset: msvc_x64_x64 (or v142)

3. CMake Variables (CRITICAL!):
   ────────────────────────────────────────────────────
   Click "+" to add variables:
   
   Variable 1: MYSQL_CONNECTOR_ROOT
   ─────────────────────────────────────
   Type: STRING
   Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.33-winx64-vs14
   ⚠️  Use forward slashes (/) not backslashes (\)
   ⚠️  Adjust version number to YOUR downloaded version!
   
   Variable 2: OPENSSL_ROOT_DIR
   ─────────────────────────────────────
   Type: STRING
   Value: C:/Program Files/OpenSSL-Win64
   ⚠️  Use forward slashes (/) not backslashes (\)
   
   Variable 3: MYSQL_INCLUDE_DIR
   ─────────────────────────────────────
   Type: STRING
   Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.33-winx64-vs14/include
   
   Variable 4: MYSQL_LIB_DIR
   ─────────────────────────────────────
   Type: STRING
   Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.33-winx64-vs14/lib64/vs14
   
   Variable 5: OPENSSL_CRYPTO_LIBRARY
   ─────────────────────────────────────
   Type: FILEPATH
   Value: C:/Program Files/OpenSSL-Win64/lib/libcrypto.lib
   
   Variable 6: OPENSSL_SSL_LIBRARY
   ─────────────────────────────────────
   Type: FILEPATH
   Value: C:/Program Files/OpenSSL-Win64/lib/libssl.lib

4. Save Settings:
   → Ctrl + S to save
   → CMake will reconfigure automatically
   → Check Output window for errors
```

### **C. Modify CMakeLists.txt (If Needed)**

**If CMake can't find MySQL Connector, update CMakeLists.txt:**

```cmake
# Find MySQL Connector/C++
set(MYSQL_CONNECTOR_ROOT "C:/Program Files/MySQL/mysql-connector-c++-8.0.33-winx64-vs14")
set(MYSQL_INCLUDE_DIR "${MYSQL_CONNECTOR_ROOT}/include")
set(MYSQL_LIB_DIR "${MYSQL_CONNECTOR_ROOT}/lib64/vs14")

# MySQL Connector libraries
find_library(MYSQL_CONNECTOR_LIB
    NAMES mysqlcppconn mysqlcppconn8
    PATHS "${MYSQL_LIB_DIR}"
    NO_DEFAULT_PATH
)

# OpenSSL
set(OPENSSL_ROOT_DIR "C:/Program Files/OpenSSL-Win64")
find_package(OpenSSL REQUIRED)

# Include directories
include_directories(
    ${CMAKE_SOURCE_DIR}/include
    ${MYSQL_INCLUDE_DIR}
    ${MYSQL_INCLUDE_DIR}/jdbc
    ${OPENSSL_INCLUDE_DIR}
)

# Link directories
link_directories(
    ${MYSQL_LIB_DIR}
    "${OPENSSL_ROOT_DIR}/lib"
)
```

---

## 🔨 STEP 6: BUILD THE PROJECT

### **A. Build in Visual Studio 2019**

```
1. Select Build Configuration:
   → Top toolbar: Change to "x64" and "Release"
   → NOT "x86" - must be 64-bit!

2. Generate CMake Cache (if not auto-generated):
   → Menu: Project → Generate Cache for DesignerRetailSystem
   → Wait for completion in Output window

3. Build Solution:
   → Menu: Build → Build All
   → OR: Press Ctrl + Shift + B
   → OR: Right-click CMakeLists.txt → Build

4. Watch Output Window:
   ────────────────────────────────────────────────────
   Output should show:
   [1/16] Building CXX object CMakeFiles/DesignerRetailSystem.dir/src/main.cpp.obj
   [2/16] Building CXX object CMakeFiles/DesignerRetailSystem.dir/src/Database.cpp.obj
   ...
   [16/16] Linking CXX executable DesignerRetailSystem.exe
   
   Build succeeded.
   ✅ If you see "Build succeeded": YOU'RE DONE!

5. Locate Executable:
   → Build output: out\build\x64-Release\DesignerRetailSystem.exe
   → Full path: C:\Projects\DesignerRetailSystem\out\build\x64-Release\DesignerRetailSystem.exe
```

### **B. Common Build Errors & Fixes**

```
ERROR 1: "Cannot open include file: 'mysql_connection.h'"
─────────────────────────────────────────────────────────
Cause: CMake can't find MySQL Connector headers
Fix:
1. Verify path: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14\include
2. Update CMake variable MYSQL_INCLUDE_DIR
3. Regenerate CMake cache
4. Build again

ERROR 2: "Cannot open file 'mysqlcppconn.lib'"
─────────────────────────────────────────────────────────
Cause: CMake can't find MySQL Connector libraries
Fix:
1. Verify path: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14\lib64\vs14
2. Check files exist:
   • mysqlcppconn.lib
   • mysqlcppconn8-static.lib
3. Update CMake variable MYSQL_LIB_DIR
4. Regenerate CMake cache
5. Build again

ERROR 3: "Cannot open file 'libcrypto.lib'"
─────────────────────────────────────────────────────────
Cause: CMake can't find OpenSSL libraries
Fix:
1. Verify OpenSSL installed: C:\Program Files\OpenSSL-Win64\lib
2. Update CMake variables:
   • OPENSSL_ROOT_DIR
   • OPENSSL_CRYPTO_LIBRARY
   • OPENSSL_SSL_LIBRARY
3. Regenerate CMake cache
4. Build again

ERROR 4: "LNK2019: unresolved external symbol"
─────────────────────────────────────────────────────────
Cause: Wrong library version (x86 vs x64) or VS version mismatch
Fix:
1. Ensure using VS14 connector (not VS15/VS16)
2. Ensure x64 build configuration (not x86)
3. Check CMakeLists.txt links correct libraries
4. Clean solution: Build → Clean All
5. Rebuild: Build → Rebuild All

ERROR 5: "fatal error C1083: Cannot open source file"
─────────────────────────────────────────────────────────
Cause: Missing source files
Fix:
1. Verify all files in src\ folder:
   • main.cpp
   • Database.cpp
   • Config.cpp
   • User.cpp
   • AuthManager.cpp
   • UserManager.cpp
   • CustomerManager.cpp
   • Product.cpp
   • InventoryManager.cpp
   • SalesModule.cpp
   • ReportingModule.cpp
   • AIRecommendations.cpp
   • AIForecasting.cpp
   • AIAnalytics.cpp
   • Utils.cpp
2. Check CMakeLists.txt lists all source files
3. Regenerate CMake cache
```

---

## ⚙️ STEP 7: CONFIGURE config.ini

### **Create/Edit config.ini**

```
1. Location:
   → Same folder as executable
   → C:\Projects\DesignerRetailSystem\out\build\x64-Release\config.ini
   
   OR create in project root and copy to build folder:
   → C:\Projects\DesignerRetailSystem\config.ini

2. Create config.ini with this content:
   ────────────────────────────────────────────────────

[Database]
DB_HOST=localhost
DB_PORT=3306
DB_NAME=designer_retail_db
DB_USER=root
DB_PASSWORD=

[Security]
SESSION_TIMEOUT_SECONDS=120
MAX_LOGIN_ATTEMPTS=5
PASSWORD_MIN_LENGTH=8

[System]
COMPANY_NAME=Designer Retail Store
CURRENCY_SYMBOL=$
DEFAULT_TAX_RATE=8.0
LOW_STOCK_THRESHOLD=10

[UI]
AUTO_LOGOUT_ENABLED=1
CLEAR_SCREEN_ENABLED=1
SHOW_WELCOME_MESSAGE=1

   ────────────────────────────────────────────────────

3. IMPORTANT Database Settings:
   ⚠️  DB_HOST=localhost (don't change)
   ⚠️  DB_PORT=3306 (default XAMPP MySQL port)
   ⚠️  DB_USER=root (default XAMPP user)
   ⚠️  DB_PASSWORD= (EMPTY! XAMPP has no password by default)
   ⚠️  DB_NAME=designer_retail_db (must match database created)

4. Save File:
   → Save as: config.ini (not .txt!)
   → Encoding: ANSI or UTF-8
```

---

## ▶️ STEP 8: RUN THE SYSTEM

### **A. First Run**

```
1. Ensure XAMPP Running:
   → XAMPP Control Panel: MySQL = Running (green)
   → If stopped: Click "Start" for MySQL

2. Run from Visual Studio:
   → Menu: Debug → Start Without Debugging
   → OR: Press Ctrl + F5
   → OR: Right-click CMakeLists.txt → Debug → Start Without Debugging

3. Console Window Opens:
   ────────────────────────────────────────────────────
   ========================================
    DESIGNER RETAIL MANAGEMENT SYSTEM
   ========================================
   
   Connecting to database...
   Database connected successfully to designer_retail_db
   
   ========================================
    DESIGNER RETAIL MANAGEMENT SYSTEM
   ========================================
   1. Login
   2. Exit
   ========================================
   Enter your choice: _

4. Test Login:
   → Enter: 1
   → Username: superadmin
   → Password: Admin@123
   → Should see: "Login successful! Welcome, System Administrator"

✅ If you see this: SYSTEM WORKS!
```

### **B. Run from Command Line (Alternative)**

```
1. Open Command Prompt:
   → Win + R
   → Type: cmd
   → Press Enter

2. Navigate to Build Folder:
   → cd C:\Projects\DesignerRetailSystem\out\build\x64-Release

3. Run:
   → DesignerRetailSystem.exe

4. Test as above!
```

### **C. Copy Required DLLs (If Needed)**

**If you see "VCRUNTIME140.dll missing" or similar:**

```
1. MySQL Connector DLLs:
   → Copy from: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14\lib64\vs14\
   → Copy to: C:\Projects\DesignerRetailSystem\out\build\x64-Release\
   → Files needed:
     • mysqlcppconn-9-vs14.dll (or similar version number)
     • mysqlcppconn8-1-vs14.dll (if present)

2. OpenSSL DLLs:
   → Copy from: C:\Program Files\OpenSSL-Win64\bin\
   → Copy to: C:\Projects\DesignerRetailSystem\out\build\x64-Release\
   → Files needed:
     • libcrypto-3-x64.dll
     • libssl-3-x64.dll

3. Visual C++ Runtime:
   → If still missing DLLs:
   → Download: "Microsoft Visual C++ 2015-2019 Redistributable (x64)"
   → From: https://support.microsoft.com/en-us/help/2977003
   → Install both:
     • vc_redist.x64.exe (64-bit)
     • vc_redist.x86.exe (32-bit - for compatibility)
```

---

## ✅ VERIFICATION CHECKLIST

```
AFTER SETUP, VERIFY ALL WORKING:
════════════════════════════════════════════════════════
☐ XAMPP MySQL running (green in control panel)
☐ Database "designer_retail_db" exists with 15 tables
☐ Database has 12 users (superadmin + 11 employees)
☐ Database has 60 products (Dior items)
☐ Database has 120 customers
☐ Database has ~6,240 sales transactions
☐ Database has 5 AI views
☐ Database has 1 trigger (after_sale_update_customer)
☐ Database has 1 procedure (auto_update_customer_segment)
☐ Visual Studio 2019 project builds successfully (0 errors)
☐ config.ini exists with correct settings
☐ Application runs without DLL errors
☐ Can login as superadmin (Admin@123)
☐ Dashboard appears after login
☐ Can navigate menus without crashes

IF ALL CHECKED: ✅ SETUP COMPLETE!
```

---

## 🔧 TROUBLESHOOTING

### **Problem: MySQL Connection Failed**

```
Error Message:
"Database connection failed: Can't connect to MySQL server"

SOLUTIONS:
────────────────────────────────────────────────────────
1. Check XAMPP:
   → Open XAMPP Control Panel
   → MySQL status = Running? If not, click Start
   → Port 3306 not blocked by firewall

2. Check config.ini:
   → DB_HOST=localhost
   → DB_PORT=3306
   → DB_USER=root
   → DB_PASSWORD= (empty for default XAMPP)
   → DB_NAME=designer_retail_db

3. Test in phpMyAdmin:
   → Browser: http://localhost/phpmyadmin
   → Can you see designer_retail_db?
   → If yes: config.ini problem
   → If no: database not imported

4. Check firewall:
   → Windows Defender Firewall
   → Allow: mysqld.exe
```

### **Problem: Build Errors**

```
Error: CMake can't find MySQL Connector

SOLUTION:
────────────────────────────────────────────────────────
1. Verify installation:
   → Folder exists: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14
   → Contains: include\ and lib64\vs14\ folders

2. Update CMakeLists.txt:
   → Set MYSQL_CONNECTOR_ROOT to your exact path
   → Use forward slashes: C:/Program Files/MySQL/...

3. Clean and rebuild:
   → Build → Clean All
   → Project → Generate Cache
   → Build → Rebuild All
```

### **Problem: Application Crashes on Startup**

```
SOLUTIONS:
────────────────────────────────────────────────────────
1. Missing DLLs:
   → Copy MySQL Connector DLLs to .exe folder
   → Copy OpenSSL DLLs to .exe folder
   → Install VC++ Redistributable

2. Database not running:
   → Start MySQL in XAMPP

3. config.ini missing or wrong:
   → Check file exists in same folder as .exe
   → Verify all settings correct
```

---

## 🎯 QUICK REFERENCE

### **Key Paths (Your Setup)**

```
XAMPP:
• Install: C:\xampp
• MySQL: C:\xampp\mysql
• phpMyAdmin: http://localhost/phpmyadmin

MySQL Connector:
• Install: C:\Program Files\MySQL\mysql-connector-c++-8.0.33-winx64-vs14
• Headers: include\
• Libraries: lib64\vs14\

OpenSSL:
• Install: C:\Program Files\OpenSSL-Win64
• Headers: include\
• Libraries: lib\
• DLLs: bin\

Project:
• Location: C:\Projects\DesignerRetailSystem
• Build: out\build\x64-Release\
• Executable: out\build\x64-Release\DesignerRetailSystem.exe
• Config: out\build\x64-Release\config.ini
```

### **Default Credentials**

```
DATABASE:
• Host: localhost
• Port: 3306
• User: root
• Password: (empty)
• Database: designer_retail_db

SUPERADMIN:
• Username: superadmin
• Password: Admin@123

TOP EMPLOYEE:
• Username: danil_manager
• Password: Admin@123
```

### **Common Commands**

```
Build:
• Ctrl + Shift + B (Build All)
• F7 (Build Solution)

Run:
• Ctrl + F5 (Start Without Debugging)
• F5 (Start with Debugging)

Clean:
• Build → Clean All

Rebuild:
• Build → Rebuild All

CMake:
• Project → Generate Cache
• Project → CMake Settings
```

---

## 📞 NEED HELP?

```
IF SETUP FAILS:
════════════════════════════════════════════════════════
1. Check each step completed in order
2. Verify all paths correct (use YOUR version numbers!)
3. Check XAMPP MySQL running
4. Verify database imported successfully
5. Check Visual Studio 2019 is 64-bit version
6. Ensure MySQL Connector is VS14 (not VS15/VS16)
7. Try Clean → Rebuild
8. Check all DLLs present
9. Review error messages carefully
10. Check troubleshooting section above

COMMON ISSUES:
• Wrong MySQL Connector version (need VS14!)
• x86 instead of x64
• XAMPP MySQL not running
• config.ini wrong or missing
• Database not imported
• DLLs missing
```

---

## ✅ SUCCESS INDICATORS

```
YOU KNOW SETUP WORKED WHEN:
════════════════════════════════════════════════════════
✓ Visual Studio builds with 0 errors
✓ Application runs without DLL errors
✓ Connection message shows "Database connected successfully"
✓ Login works with superadmin / Admin@123
✓ Dashboard displays after login
✓ Can navigate all menus
✓ Can view users (should show 12 users)
✓ Can view products (should show 60 products)
✓ Can view customers (should show 120 customers)
✓ Can view sales (should show ~6,240 transactions)

IF ALL TRUE: 🎉 SETUP COMPLETE! 🎉
```

---

**Setup Guide Status:** ✅ **COMPLETE!**  
**Platform:** Visual Studio 2019 + MySQL Connector VS14  
**Difficulty:** Medium  
**Time Required:** 45-60 minutes  

**YOU CAN DO THIS!** 🚀
