# 🛠️ COMPLETE INSTALLATION GUIDE
## Designer Retail Management System

**Platform:** Visual Studio 2019 + XAMPP + MySQL Connector VS14  
**Target OS:** Windows 10/11 (64-bit)  
**Last Updated:** October 27, 2024

---

## 📋 TABLE OF CONTENTS

1. [System Requirements](#system-requirements)
2. [Prerequisites Download Links](#prerequisites-download-links)
3. [Step 1: Install XAMPP](#step-1-install-xampp)
4. [Step 2: Install MySQL Connector C++ VS14](#step-2-install-mysql-connector-c-vs14)
5. [Step 3: Install OpenSSL](#step-3-install-openssl)
6. [Step 4: Setup Database](#step-4-setup-database)
7. [Step 5: Setup Visual Studio 2019 Project](#step-5-setup-visual-studio-2019-project)
8. [Step 6: Configure CMake](#step-6-configure-cmake)
9. [Step 7: Build the Project](#step-7-build-the-project)
10. [Step 8: Configure Application](#step-8-configure-application)
11. [Step 9: Run the System](#step-9-run-the-system)
12. [Troubleshooting](#troubleshooting)
13. [Verification Checklist](#verification-checklist)

---

## 📌 SYSTEM REQUIREMENTS

### **Minimum Requirements:**
```
Operating System:  Windows 10/11 (64-bit)
Processor:         64-bit processor (Intel i3 or equivalent)
RAM:               4 GB minimum (8 GB recommended)
Storage:           2 GB free space
Internet:          Required for downloads
```

### **Software Requirements:**
```
✓ Visual Studio 2019 (Community/Professional/Enterprise)
✓ XAMPP (Latest version with MySQL)
✓ MySQL Connector/C++ 8.0 (VS14 build)
✓ OpenSSL for Windows (64-bit)
✓ Git (Optional - if cloning from repository)
```

---

## 🔗 PREREQUISITES DOWNLOAD LINKS

### **1. Visual Studio 2019**
```
Official Download:
https://visualstudio.microsoft.com/vs/older-downloads/

What to download:
- Visual Studio 2019 Community (Free)
- Size: ~2-3 GB

Workloads to install:
☑ Desktop development with C++
☑ C++ CMake tools for Windows
```

### **2. XAMPP**
```
Official Download:
https://www.apachefriends.org/download.html

What to download:
- XAMPP for Windows
- Version: 8.2.x or latest
- Size: ~150 MB

Components needed:
☑ Apache
☑ MySQL
☑ phpMyAdmin
```

### **3. MySQL Connector/C++ VS14**
```
Official Download:
https://dev.mysql.com/downloads/connector/cpp/

What to download:
- Product Version: 8.0.x (latest 8.0)
- Operating System: Microsoft Windows
- OS Version: Windows (x86, 64-bit)
- Package: ZIP Archive (winx64-vs14)

Example filename:
mysql-connector-c++-8.0.35-winx64-vs14.zip

⚠️ IMPORTANT: Must be VS14 build!
   (Not VS15, VS16, or VS17)

Size: ~180 MB
```

### **4. OpenSSL for Windows**
```
Official Download:
https://slproweb.com/products/Win32OpenSSL.html

What to download:
- Win64 OpenSSL v3.x.x (NOT Light version)

Example:
Win64OpenSSL-3_1_4.exe

Size: ~60 MB
```

---

## 📥 STEP 1: INSTALL XAMPP

### **1.1 Download XAMPP**
1. Go to: https://www.apachefriends.org
2. Click "Download" for Windows
3. Choose latest version (8.2.x)
4. Save the installer

### **1.2 Run Installer**
1. Right-click installer → "Run as Administrator"
2. Click "Next" on welcome screen
3. Select components:
   ```
   ☑ Apache
   ☑ MySQL
   ☑ phpMyAdmin
   ☐ FileZilla FTP Server (not needed)
   ☐ Mercury Mail (not needed)
   ☐ Tomcat (not needed)
   ```
4. Click "Next"

### **1.3 Choose Installation Folder**
```
⚠️ IMPORTANT: Use default path!

Default path: C:\xampp

DO NOT change this unless necessary!
(Changing path may cause issues)
```
5. Click "Next"
6. Uncheck "Learn more about Bitnami" (optional)
7. Click "Next"
8. Click "Install" and wait (2-5 minutes)
9. Click "Finish"

### **1.4 Start XAMPP Services**
1. Open "XAMPP Control Panel" (as Administrator)
2. Click "Start" for **Apache**
   - Status should turn GREEN
   - Port: 80
3. Click "Start" for **MySQL**
   - Status should turn GREEN
   - Port: 3306

```
✅ Success indicators:
   Module     | PID  | Port(s)     | Status
   ─────────────────────────────────────────
   Apache     | xxxx | 80, 443     | Running
   MySQL      | xxxx | 3306        | Running
```

### **1.5 Test MySQL**
1. Open browser
2. Go to: `http://localhost/phpmyadmin`
3. You should see phpMyAdmin dashboard
4. ✅ If you see it: MySQL is working!

---

## 📥 STEP 2: INSTALL MYSQL CONNECTOR C++ VS14

### **2.1 Download MySQL Connector**
1. Go to: https://dev.mysql.com/downloads/connector/cpp/
2. Select:
   - **Product Version:** 8.0.35 (or latest 8.0)
   - **Operating System:** Microsoft Windows
   - **OS Version:** Windows (x86, 64-bit)
3. Find package with **"vs14"** in filename:
   ```
   Example:
   mysql-connector-c++-8.0.35-winx64-vs14.zip
   
   ⚠️ Make sure it says "vs14"!
   ```
4. Click "Download"
5. Click "No thanks, just start my download"
6. Save the ZIP file

### **2.2 Extract MySQL Connector**
1. Locate downloaded ZIP file
2. Right-click → "Extract All..."
3. Extract to:
   ```
   C:\Program Files\MySQL\
   ```
4. Final path should be:
   ```
   C:\Program Files\MySQL\mysql-connector-c++-8.0.35-winx64-vs14\
   ```

### **2.3 Verify Extraction**
Check that these folders exist:
```
C:\Program Files\MySQL\mysql-connector-c++-8.0.35-winx64-vs14\
├── include\           ← Header files (.h)
│   ├── jdbc\
│   ├── mysql\
│   └── mysqlx\
├── lib64\             ← Library files
│   └── vs14\          ← VS14 libraries here!
│       ├── mysqlcppconn.lib
│       ├── mysqlcppconn8-static.lib
│       └── mysqlcppconn-9-vs14.dll
└── README.txt
```

✅ If all folders exist: Extraction successful!

### **2.4 Note the Path**
**IMPORTANT:** Write down this exact path - you'll need it later:
```
C:\Program Files\MySQL\mysql-connector-c++-8.0.35-winx64-vs14
```
⚠️ Replace "8.0.35" with YOUR downloaded version number!

---

## 📥 STEP 3: INSTALL OPENSSL

### **3.1 Download OpenSSL**
1. Go to: https://slproweb.com/products/Win32OpenSSL.html
2. Scroll to "Download Win64 OpenSSL"
3. Choose: **Win64 OpenSSL v3.x.x** (NOT Light!)
   ```
   Example:
   Win64OpenSSL-3_1_4.exe (~60 MB)
   
   ❌ NOT: Win64OpenSSL-3_1_4_Light.exe
   ✅ YES: Win64OpenSSL-3_1_4.exe
   ```
4. Download and save installer

### **3.2 Run Installer**
1. Right-click installer → "Run as Administrator"
2. Accept license agreement
3. Installation folder:
   ```
   Default: C:\Program Files\OpenSSL-Win64
   
   ✅ Keep this default!
   ```
4. Click "Next"
5. Choose: "Copy OpenSSL DLLs to:"
   ```
   ☑ The Windows system directory
   
   This copies DLLs to C:\Windows\System32
   (Needed for the system to find them!)
   ```
6. Click "Next"
7. Click "Install" and wait
8. Click "Finish"

### **3.3 Verify Installation**
Check these folders exist:
```
C:\Program Files\OpenSSL-Win64\
├── bin\               ← DLL files
│   ├── libcrypto-3-x64.dll
│   └── libssl-3-x64.dll
├── include\           ← Header files
│   └── openssl\
└── lib\               ← Library files
    ├── libcrypto.lib
    └── libssl.lib
```

✅ All folders exist: Installation successful!

---

## 🗄️ STEP 4: SETUP DATABASE

### **4.1 Access phpMyAdmin**
1. Open browser
2. Go to: `http://localhost/phpmyadmin`
3. You should see phpMyAdmin interface

### **4.2 Create Database**
1. Click **"New"** in left sidebar
2. Database name: `designer_retail_db`
3. Collation: `utf8mb4_general_ci`
4. Click **"Create"**
5. ✅ Database "designer_retail_db" should appear in left sidebar

### **4.3 Prepare SQL Files**
Make sure you have these 5 SQL files ready:
```
1. database_schema.sql
2. ai_dataset_dior.sql
3. ai_dataset_employees_updated.sql
4. ai_transactions_realistic_performance.sql
5. database_customer_management_update.sql
```

### **4.4 Import SQL Files (EXACT ORDER!)**

⚠️ **CRITICAL: Import in this EXACT order or system won't work!**

---

#### **IMPORT FILE 1: database_schema.sql**
```
What it does: Creates 15 tables, users, categories
Time: ~10 seconds
```

**Steps:**
1. In phpMyAdmin, click **"designer_retail_db"** in left sidebar
2. Click **"Import"** tab at top
3. Click **"Choose File"**
4. Select: `database_schema.sql`
5. Scroll to bottom
6. Click **"Go"**
7. Wait for: "Import has been successfully finished"

**Verification:**
- Left sidebar should now show 15 tables:
  ```
  ✓ activity_logs
  ✓ categories
  ✓ customers
  ✓ inventory_transactions
  ✓ login_attempts
  ✓ products
  ✓ sales
  ✓ sales_items
  ✓ users
  ... (15 tables total)
  ```

✅ **CHECKPOINT:** You must see all 15 tables before continuing!

---

#### **IMPORT FILE 2: ai_dataset_dior.sql**
```
What it does: Adds 60 Dior products + 120 customers
Time: ~20 seconds
```

**Steps:**
1. Click **"Import"** tab again
2. Click **"Choose File"**
3. Select: `ai_dataset_dior.sql`
4. Click **"Go"**
5. Wait for success message

**Verification:**
1. Click **"products"** table in left sidebar
2. Click **"Browse"** tab
3. Should see 60 rows (Dior products)
4. Click **"customers"** table
5. Should see 120 rows (customers)

✅ **CHECKPOINT:** 60 products + 120 customers!

---

#### **IMPORT FILE 3: ai_dataset_employees_updated.sql**
```
What it does: Adds 11 employees + performance tiers
Time: ~5 seconds
```

**Steps:**
1. Click **"Import"** tab
2. Click **"Choose File"**
3. Select: `ai_dataset_employees_updated.sql`
4. Click **"Go"**
5. Wait for success message

**Verification:**
1. Click **"users"** table
2. Should now see 12 rows:
   ```
   1. superadmin (ID: 1)
   2. danil_manager (ID: 2)
   3. bilqis_sales (ID: 3)
   ... (12 users total)
   ```

✅ **CHECKPOINT:** 12 users (1 superadmin + 11 employees)!

---

#### **IMPORT FILE 4: ai_transactions_realistic_performance.sql**
```
What it does: Adds ~6,240 sales + 5 AI views
Time: ~60 seconds (BE PATIENT!)
⚠️ This one takes longer!
```

**Steps:**
1. Click **"Import"** tab
2. Click **"Choose File"**
3. Select: `ai_transactions_realistic_performance.sql`
4. Scroll down
5. Click **"Go"**
6. **WAIT 30-60 SECONDS** (Don't close browser!)
7. Wait for success message

**Verification:**
1. Click **"sales"** table
2. Should see ~6,240 rows
3. Click **"More" dropdown → "View"** in left sidebar
4. Should see 5 views:
   ```
   ✓ ai_customer_patterns
   ✓ ai_daily_trends
   ✓ ai_inventory_movement
   ✓ ai_product_affinity
   ✓ ai_product_frequency
   ```

✅ **CHECKPOINT:** 6,240+ sales + 5 AI views!

---

#### **IMPORT FILE 5: database_customer_management_update.sql**
```
What it does: Adds trigger + stored procedure for auto-segmentation
Time: ~5 seconds
```

**Steps:**
1. Click **"Import"** tab
2. Click **"Choose File"**
3. Select: `database_customer_management_update.sql`
4. Click **"Go"**
5. Wait for success message

**Verification:**
1. Click **"designer_retail_db"** in left sidebar
2. Look for:
   - **Triggers:** Should see 1 trigger (after_sale_update_customer)
   - **Procedures:** Should see 1 procedure (auto_update_customer_segment)

✅ **CHECKPOINT:** 1 trigger + 1 procedure created!

---

### **4.5 Final Database Verification**

Click **"designer_retail_db"** and verify:

```
Tables (15):
✓ activity_logs
✓ categories  
✓ coupons
✓ customers (120 rows)
✓ inventory_transactions
✓ login_attempts
✓ loyalty_points
✓ products (60 rows)
✓ purchase_orders
✓ returns
✓ sales (~6,240 rows)
✓ sales_items
✓ suppliers
✓ system_settings
✓ users (12 rows)

Views (5):
✓ ai_customer_patterns
✓ ai_daily_trends
✓ ai_inventory_movement
✓ ai_product_affinity
✓ ai_product_frequency

Triggers (1):
✓ after_sale_update_customer

Procedures (1):
✓ auto_update_customer_segment
```

✅ **DATABASE SETUP COMPLETE!**

---

## 💻 STEP 5: SETUP VISUAL STUDIO 2019 PROJECT

### **5.1 Get Project Files**

**Option A: Clone from Git**
```bash
git clone <your-repository-url>
cd DesignerRetailSystem
```

**Option B: Download ZIP**
1. Download project ZIP file
2. Extract to: `C:\Projects\DesignerRetailSystem\`

### **5.2 Verify Project Structure**
```
C:\Projects\DesignerRetailSystem\
├── include\                  ← Header files
│   ├── Database.h
│   ├── User.h
│   ├── SalesModule.h
│   ├── CustomerManager.h
│   └── ... (14 headers)
├── src\                      ← Source files
│   ├── main.cpp
│   ├── Database.cpp
│   ├── SalesModule.cpp
│   ├── CustomerManager.cpp
│   └── ... (15 source files)
├── CMakeLists.txt           ← Build configuration
├── config.ini               ← Configuration file
└── (5 SQL files)            ← Database files
```

✅ Verify all folders exist!

### **5.3 Open Project in Visual Studio 2019**

1. Launch **Visual Studio 2019**
2. Click **"Open a local folder"**
   ```
   File → Open → Folder...
   ```
3. Navigate to: `C:\Projects\DesignerRetailSystem\`
4. Click **"Select Folder"**
5. Visual Studio will detect `CMakeLists.txt`
6. Output window will show:
   ```
   "CMake generation started..."
   ```
7. Wait for:
   ```
   "CMake generation finished."
   ```
   (May take 2-3 minutes first time)

✅ If "CMake generation finished": Project opened!

---

## ⚙️ STEP 6: CONFIGURE CMAKE

### **6.1 Open CMake Settings**

1. In Visual Studio, click:
   ```
   Project → CMake Settings for DesignerRetailSystem
   ```
   OR
2. Right-click `CMakeLists.txt` in Solution Explorer
3. Click **"CMake Settings"**

### **6.2 Configure Build Type**

In CMake Settings:
```
Configuration name: x64-Release
Configuration type: Release
Toolset: msvc_x64_x64 (or v142)
```

### **6.3 Add CMake Variables**

Click the **"+"** button to add each variable:

---

#### **Variable 1: MYSQL_CONNECTOR_ROOT**
```
Name:  MYSQL_CONNECTOR_ROOT
Type:  STRING
Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.35-winx64-vs14

⚠️ IMPORTANT:
   - Use forward slashes (/) not backslashes (\)
   - Replace "8.0.35" with YOUR version!
   - No quotes needed
```

---

#### **Variable 2: OPENSSL_ROOT_DIR**
```
Name:  OPENSSL_ROOT_DIR
Type:  STRING
Value: C:/Program Files/OpenSSL-Win64

⚠️ Use forward slashes (/)
```

---

#### **Variable 3: MYSQL_INCLUDE_DIR**
```
Name:  MYSQL_INCLUDE_DIR
Type:  STRING
Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.35-winx64-vs14/include

⚠️ Replace "8.0.35" with YOUR version!
```

---

#### **Variable 4: MYSQL_LIB_DIR**
```
Name:  MYSQL_LIB_DIR
Type:  STRING
Value: C:/Program Files/MySQL/mysql-connector-c++-8.0.35-winx64-vs14/lib64/vs14

⚠️ CRITICAL: Must end with /lib64/vs14
   Replace "8.0.35" with YOUR version!
```

---

#### **Variable 5: OPENSSL_CRYPTO_LIBRARY**
```
Name:  OPENSSL_CRYPTO_LIBRARY
Type:  FILEPATH
Value: C:/Program Files/OpenSSL-Win64/lib/libcrypto.lib
```

---

#### **Variable 6: OPENSSL_SSL_LIBRARY**
```
Name:  OPENSSL_SSL_LIBRARY
Type:  FILEPATH
Value: C:/Program Files/OpenSSL-Win64/lib/libssl.lib
```

---

### **6.4 Save Settings**

1. Press **Ctrl + S** to save
2. Visual Studio will regenerate CMake cache
3. Output window will show:
   ```
   "CMake generation started..."
   "CMake generation finished."
   ```
4. Check for errors in Output window

✅ If "finished" with no errors: Configuration successful!

### **6.5 Verify CMake Variables**

In Output window, look for:
```
-- MySQL Connector found at: C:/Program Files/MySQL/...
-- OpenSSL found at: C:/Program Files/OpenSSL-Win64
```

✅ Both found: Ready to build!

---

## 🔨 STEP 7: BUILD THE PROJECT

### **7.1 Select Build Configuration**

At the top of Visual Studio:
```
[Dropdown 1]: x64
[Dropdown 2]: Release

⚠️ MUST be x64, NOT x86!
```

### **7.2 Generate CMake Cache** (if needed)

If not auto-generated:
1. Click: **Project → Generate Cache for DesignerRetailSystem**
2. Wait for completion

### **7.3 Build Solution**

**Method 1: Menu**
```
Build → Build All
```

**Method 2: Keyboard**
```
Press: Ctrl + Shift + B
```

**Method 3: Right-click**
```
Right-click CMakeLists.txt → Build
```

### **7.4 Watch Build Output**

Output window will show:
```
[1/16] Building CXX object CMakeFiles/...main.cpp.obj
[2/16] Building CXX object CMakeFiles/...Database.cpp.obj
[3/16] Building CXX object CMakeFiles/...Config.cpp.obj
...
[15/16] Building CXX object CMakeFiles/...Utils.cpp.obj
[16/16] Linking CXX executable DesignerRetailSystem.exe

Build succeeded.
    0 Warning(s)
    0 Error(s)

Time Elapsed 00:00:45
```

✅ **SUCCESS:** "Build succeeded" with 0 errors!

### **7.5 Locate Executable**

Built executable is at:
```
C:\Projects\DesignerRetailSystem\out\build\x64-Release\DesignerRetailSystem.exe
```

✅ Verify file exists (should be 1-2 MB)

---

### **7.6 Common Build Errors & Fixes**

#### **Error: Cannot find mysql_connection.h**
```
Cause: CMake can't find MySQL Connector headers

Fix:
1. Verify path exists:
   C:\Program Files\MySQL\...\include\jdbc\mysql_connection.h
2. Update MYSQL_INCLUDE_DIR in CMake settings
3. Save and regenerate cache
4. Rebuild
```

#### **Error: Cannot open file 'mysqlcppconn.lib'**
```
Cause: CMake can't find MySQL Connector libraries

Fix:
1. Verify path exists:
   C:\Program Files\MySQL\...\lib64\vs14\mysqlcppconn.lib
2. Update MYSQL_LIB_DIR in CMake settings
3. MUST end with: /lib64/vs14
4. Save and regenerate cache
5. Rebuild
```

#### **Error: LNK2019 unresolved external symbol**
```
Cause: Wrong library version (x86 vs x64 or VS version mismatch)

Fix:
1. Ensure MySQL Connector is VS14 build
2. Ensure build configuration is x64 (not x86)
3. Clean solution: Build → Clean All
4. Rebuild: Build → Rebuild All
```

---

## ⚙️ STEP 8: CONFIGURE APPLICATION

### **8.1 Create config.ini**

Navigate to executable folder:
```
C:\Projects\DesignerRetailSystem\out\build\x64-Release\
```

Create file named: **`config.ini`**

### **8.2 Edit config.ini**

**Method 1: Copy from project root**
- Copy `config.ini` from project root to build folder

**Method 2: Create new**
- Right-click in folder → New → Text Document
- Rename to: `config.ini` (delete .txt extension)
- Open in Notepad
- Paste content below:

### **8.3 config.ini Content**

```ini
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
```

### **8.4 Verify Database Settings**

⚠️ **CRITICAL DATABASE SETTINGS:**
```ini
DB_HOST=localhost       ← XAMPP runs on localhost
DB_PORT=3306           ← Default MySQL port
DB_NAME=designer_retail_db  ← Database you created
DB_USER=root           ← Default XAMPP user
DB_PASSWORD=           ← EMPTY! (XAMPP default has no password)
```

**Common mistake:**
```
❌ DB_PASSWORD=password   (Wrong! XAMPP has no password by default)
✅ DB_PASSWORD=           (Correct! Leave empty)
```

### **8.5 Save config.ini**

1. Save file
2. Verify filename is exactly: `config.ini` (not config.ini.txt)
3. Verify location:
   ```
   C:\Projects\DesignerRetailSystem\out\build\x64-Release\config.ini
   ```

✅ config.ini created in same folder as .exe!

---

## ▶️ STEP 9: RUN THE SYSTEM

### **9.1 Start XAMPP MySQL**

**BEFORE running application:**
1. Open **XAMPP Control Panel**
2. Ensure **MySQL** status is GREEN (Running)
3. If not running: Click **"Start"** for MySQL
4. Wait for green status

### **9.2 Run from Visual Studio**

**Method 1: Without Debugging** (Recommended)
```
Debug → Start Without Debugging
OR
Press: Ctrl + F5
```

**Method 2: With Debugging**
```
Debug → Start Debugging
OR
Press: F5
```

### **9.3 Expected Console Output**

```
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
```

✅ **SUCCESS:** If you see this screen!

### **9.4 Test Login**

**Default Credentials:**
```
Username: superadmin
Password: Admin@123
```

**Steps:**
1. Enter: `1` (Login)
2. Username: `superadmin`
3. Password: `Admin@123` (password is hidden)
4. Press Enter

**Expected Result:**
```
Login successful! Welcome, System Administrator
Role: Superadmin

========================================
    SUPERADMIN DASHBOARD
========================================
1. User Management
2. Customer Management
3. Inventory Management
4. Sales Processing
5. Reports
6. Low Stock Alerts
7. 🤖 AI Features
8. 🔑 Change My Password
0. Logout
========================================
```

✅ **SYSTEM WORKING:** If you see the dashboard!

---

### **9.5 Alternative: Run from Command Line**

1. Open **Command Prompt**
2. Navigate to build folder:
   ```cmd
   cd C:\Projects\DesignerRetailSystem\out\build\x64-Release
   ```
3. Run:
   ```cmd
   DesignerRetailSystem.exe
   ```

---

### **9.6 Copy Required DLLs** (If Needed)

**If you see "DLL missing" errors:**

#### **Copy MySQL Connector DLLs:**
```
FROM:
C:\Program Files\MySQL\mysql-connector-c++-8.0.35-winx64-vs14\lib64\vs14\

COPY THESE FILES:
- mysqlcppconn-9-vs14.dll
- mysqlcppconn8-1-vs14.dll (if present)

TO:
C:\Projects\DesignerRetailSystem\out\build\x64-Release\
```

#### **Copy OpenSSL DLLs:**
```
FROM:
C:\Program Files\OpenSSL-Win64\bin\

COPY THESE FILES:
- libcrypto-3-x64.dll
- libssl-3-x64.dll

TO:
C:\Projects\DesignerRetailSystem\out\build\x64-Release\
```

#### **Install Visual C++ Redistributable** (If needed)
```
If still missing DLLs:
1. Download: Microsoft Visual C++ 2015-2019 Redistributable (x64)
2. Link: https://support.microsoft.com/en-us/help/2977003
3. Install: vc_redist.x64.exe
4. Restart computer
5. Try running again
```

---

## 🔧 TROUBLESHOOTING

### **Problem 1: MySQL Connection Failed**

**Error:**
```
Database connection failed: Can't connect to MySQL server
```

**Solutions:**

1. **Check XAMPP MySQL is running**
   ```
   - Open XAMPP Control Panel
   - MySQL status should be GREEN
   - If not: Click "Start"
   ```

2. **Check config.ini settings**
   ```ini
   DB_HOST=localhost     ← Must be localhost
   DB_PORT=3306          ← Default port
   DB_USER=root          ← Default user
   DB_PASSWORD=          ← MUST BE EMPTY for XAMPP
   DB_NAME=designer_retail_db  ← Exact name
   ```

3. **Test in phpMyAdmin**
   ```
   - Open: http://localhost/phpmyadmin
   - Can you see designer_retail_db?
   - If NO: Database not created/imported
   - If YES: config.ini problem
   ```

4. **Check firewall**
   ```
   - Windows Firewall → Allow app
   - Allow: mysqld.exe
   - Allow: httpd.exe
   ```

---

### **Problem 2: Build Errors**

**Error: CMake can't find MySQL Connector**

**Solutions:**

1. **Verify installation**
   ```
   Check folder exists:
   C:\Program Files\MySQL\mysql-connector-c++-8.0.XX-winx64-vs14\
   
   Contains:
   - include\ folder
   - lib64\vs14\ folder
   ```

2. **Update CMakeLists.txt**
   ```cmake
   Add at top of file:
   
   set(MYSQL_CONNECTOR_ROOT "C:/Program Files/MySQL/mysql-connector-c++-8.0.35-winx64-vs14")
   set(MYSQL_INCLUDE_DIR "${MYSQL_CONNECTOR_ROOT}/include")
   set(MYSQL_LIB_DIR "${MYSQL_CONNECTOR_ROOT}/lib64/vs14")
   ```

3. **Clean and rebuild**
   ```
   - Build → Clean All
   - Project → Generate Cache
   - Build → Rebuild All
   ```

---

### **Problem 3: Application Crashes**

**Error: Application crashes on startup**

**Solutions:**

1. **Missing DLLs**
   ```
   Copy required DLLs to .exe folder:
   - MySQL Connector DLLs
   - OpenSSL DLLs
   (See Step 9.6)
   ```

2. **config.ini missing**
   ```
   - Must be in same folder as .exe
   - Verify all settings correct
   ```

3. **MySQL not running**
   ```
   - Start MySQL in XAMPP
   - Status must be GREEN
   ```

4. **Database not imported**
   ```
   - Verify all 5 SQL files imported
   - Check tables exist in phpMyAdmin
   ```

---

### **Problem 4: Wrong Password Error**

**Error: "Invalid credentials" even with correct password**

**Solutions:**

1. **Caps Lock**
   ```
   - Password is case-sensitive
   - Check Caps Lock is OFF
   - Password: Admin@123 (uppercase A)
   ```

2. **Database not imported properly**
   ```
   - Re-import database_schema.sql
   - Verify superadmin user exists
   ```

3. **Check user in database**
   ```
   phpMyAdmin:
   - Click users table
   - Find username = 'superadmin'
   - Should have password_hash (SHA-256)
   ```

---

### **Problem 5: Port Conflicts**

**Error: "Port 3306 already in use"**

**Solutions:**

1. **Another MySQL running**
   ```
   - Open Task Manager
   - End task: mysqld.exe (non-XAMPP)
   - Restart XAMPP MySQL
   ```

2. **Change MySQL port**
   ```
   XAMPP Control Panel:
   - Click "Config" for MySQL
   - Choose "my.ini"
   - Change: port=3306 to port=3307
   - Save and restart MySQL
   
   Update config.ini:
   - DB_PORT=3307
   ```

---

## ✅ VERIFICATION CHECKLIST

### **Installation Complete When ALL Checked:**

```
SOFTWARE INSTALLED:
☐ Visual Studio 2019 installed
☐ XAMPP installed
☐ MySQL Connector VS14 extracted
☐ OpenSSL installed

XAMPP RUNNING:
☐ Apache status: GREEN (Running)
☐ MySQL status: GREEN (Running)
☐ phpMyAdmin accessible: http://localhost/phpmyadmin

DATABASE SETUP:
☐ Database "designer_retail_db" created
☐ 15 tables exist
☐ 60 products imported (check products table)
☐ 120 customers imported (check customers table)
☐ 12 users imported (check users table)
☐ ~6,240 sales imported (check sales table)
☐ 5 AI views created
☐ 1 trigger created (after_sale_update_customer)
☐ 1 procedure created (auto_update_customer_segment)

PROJECT SETUP:
☐ Project opened in Visual Studio 2019
☐ CMake generation successful
☐ All CMake variables configured
☐ Build configuration: x64-Release

BUILD:
☐ Build successful (0 errors)
☐ Executable created: DesignerRetailSystem.exe
☐ config.ini created in .exe folder
☐ Required DLLs copied (if needed)

RUN:
☐ Application starts without crash
☐ "Database connected successfully" message shown
☐ Login screen appears
☐ Can login with superadmin / Admin@123
☐ Dashboard appears after login
☐ Can navigate menus

FUNCTIONALITY:
☐ Can view users (shows 12 users)
☐ Can view customers (shows 120 customers)
☐ Can view products (shows 60 products)
☐ Can process a test sale
☐ Customer totals update after sale
☐ Stock decreases after sale
```

---

## 🎓 QUICK REFERENCE

### **Default Paths**
```
XAMPP:                C:\xampp
MySQL Connector:      C:\Program Files\MySQL\mysql-connector-c++-8.0.XX-winx64-vs14
OpenSSL:              C:\Program Files\OpenSSL-Win64
Project:              C:\Projects\DesignerRetailSystem
Executable:           C:\Projects\DesignerRetailSystem\out\build\x64-Release\
```

### **Default Credentials**
```
DATABASE:
Host:     localhost
Port:     3306
User:     root
Password: (empty)
Database: designer_retail_db

SUPERADMIN:
Username: superadmin
Password: Admin@123

TOP EMPLOYEE:
Username: danil_manager
Password: Admin@123
```

### **Important URLs**
```
phpMyAdmin:  http://localhost/phpmyadmin
XAMPP:       http://localhost
```

### **Common Commands**
```
Build:       Ctrl + Shift + B
Run:         Ctrl + F5
Clean:       Build → Clean All
Rebuild:     Build → Rebuild All
```

---

## 📞 SUPPORT

### **If Installation Fails:**

1. **Check each step completed in order**
2. **Verify all paths correct** (use YOUR version numbers!)
3. **Ensure XAMPP MySQL running**
4. **Verify database imported successfully**
5. **Check Visual Studio is 2019 (not 2017/2022)**
6. **Ensure MySQL Connector is VS14 (not VS15/VS16)**
7. **Try Clean → Rebuild**
8. **Check all DLLs present**
9. **Review error messages carefully**
10. **Check troubleshooting section**

### **Common Issues Summary:**

| Issue | Quick Fix |
|-------|-----------|
| MySQL connection failed | Start MySQL in XAMPP, check config.ini |
| Build errors | Verify CMake paths, use VS14 connector |
| DLL missing | Copy DLLs to .exe folder |
| Login fails | Check database imported, verify password |
| Port conflict | Stop other MySQL instances |

---

## 🎉 INSTALLATION COMPLETE!

**If all checkboxes are checked:**
- ✅ Installation successful!
- ✅ System ready to use!
- ✅ All features working!

**Next Steps:**
1. Read `README.md` for system overview
2. Check `EMPLOYEE_CREDENTIALS.md` for all login credentials
3. Review `SYSTEM_FLOW_GUIDE.md` for usage instructions
4. Explore the system!

---

**Installation Guide Version:** 1.0  
**Platform:** Visual Studio 2019 + XAMPP + MySQL Connector VS14  
**Last Updated:** October 27, 2024  
**Status:** ✅ Complete & Ready to Use!

**ENJOY YOUR DESIGNER RETAIL MANAGEMENT SYSTEM!** 🎊
