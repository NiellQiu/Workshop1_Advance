# 🔧 Visual Studio 2019 Setup Guide
## Designer Retail Management System

**Last Updated:** October 31, 2024  
**Status:** ✅ **Complete Step-by-Step Guide**

---

## 📋 TABLE OF CONTENTS

1. [Prerequisites](#prerequisites)
2. [Install Visual Studio 2019](#install-visual-studio-2019)
3. [Install MySQL C++ Connector](#install-mysql-c-connector)
4. [Setup MySQL/XAMPP](#setup-mysqlxampp)
5. [Open Project in VS 2019](#open-project-in-vs-2019)
6. [Configure Project Settings](#configure-project-settings)
7. [Build the Project](#build-the-project)
8. [Run the Application](#run-the-application)
9. [Troubleshooting](#troubleshooting)

---

## 📦 PREREQUISITES

Before starting, ensure you have:

- ✅ **Windows 10/11** (64-bit recommended)
- ✅ **At least 10 GB free disk space**
- ✅ **Internet connection** (for downloads)
- ✅ **Administrator access** (for installations)
- ✅ **Database imported** (follow START_HERE.md first!)

---

## 1️⃣ INSTALL VISUAL STUDIO 2019

### Step 1: Download Visual Studio 2019

**Option A: Community Edition (FREE)**
1. Visit: https://visualstudio.microsoft.com/vs/older-downloads/
2. Expand **"Visual Studio 2019"**
3. Download **"Community 2019"** (free for students)

**Option B: If you have a license**
- Download Professional or Enterprise edition

### Step 2: Run the Installer

1. **Run** the downloaded file: `vs_community.exe`
2. Wait for the Visual Studio Installer to load
3. You'll see the workload selection screen

### Step 3: Select Workloads

**REQUIRED: Select these workloads:**

#### ✅ Desktop development with C++
This is **MANDATORY** for your project!

**What it includes:**
- C++ compiler (MSVC)
- C++ debugging tools
- Windows SDK
- CMake tools

#### ⚠️ IMPORTANT: In the right sidebar, ensure these are checked:
- ✅ **C++ CMake tools for Windows**
- ✅ **C++ core features**
- ✅ **MSVC v142 - VS 2019 C++ x64/x86 build tools**
- ✅ **Windows 10 SDK** (latest version)

### Step 4: Installation Locations

- **Installation location:** `C:\Program Files (x86)\Microsoft Visual Studio\2019\Community`
- **Download cache:** (you can change this, ~6 GB needed)
- **Shared components:** (default is fine)

### Step 5: Install

1. Click **"Install"** button (bottom right)
2. Wait 20-40 minutes (depends on internet speed)
3. ☕ **Take a break!** This takes a while!

### Step 6: Launch VS 2019

1. After installation, click **"Launch"**
2. **Sign in** with Microsoft account (optional, but recommended)
3. Choose your theme:
   - Blue (default)
   - Dark (recommended for coding!)
   - Light
4. Click **"Start Visual Studio"**

---

## 2️⃣ INSTALL MYSQL C++ CONNECTOR

Your project needs MySQL C++ Connector to connect to the database.

### Step 1: Download MySQL Connector/C++

1. Visit: https://dev.mysql.com/downloads/connector/cpp/
2. **Select version:** 8.0.x (latest stable)
3. **Select OS:** Microsoft Windows
4. **Download:** 
   - For 64-bit: `mysql-connector-c++-8.0.xx-winx64.zip`
   - OR installer: `mysql-connector-c++-8.0.xx-winx64.msi`

**Recommended: Use the ZIP file (more control)**

### Step 2: Extract Connector

1. **Extract** the ZIP file to: `C:\mysql-connector-cpp\`
2. Your folder structure should look like:
   ```
   C:\mysql-connector-cpp\
   ├── include\
   │   ├── mysql\
   │   ├── mysqlx\
   │   └── jdbc\
   ├── lib64\
   │   ├── vs14\
   │   │   ├── mysqlcppconn.lib
   │   │   ├── mysqlcppconn.dll
   │   │   └── ...
   │   └── ...
   └── ...
   ```

### Step 3: Add to System PATH (Important!)

1. Press **Windows Key + X**
2. Select **"System"**
3. Click **"Advanced system settings"** (right side)
4. Click **"Environment Variables..."** button
5. Under **"System variables"** (bottom section):
   - Find **"Path"**
   - Click **"Edit..."**
   - Click **"New"**
   - Add: `C:\mysql-connector-cpp\lib64\vs14`
6. Click **"OK"** on all windows
7. **RESTART YOUR COMPUTER** (required for PATH to take effect!)

---

## 3️⃣ SETUP MYSQL/XAMPP

### Step 1: Install XAMPP (if not already installed)

1. Download XAMPP: https://www.apachefriends.org/
2. Install with **MySQL** checked
3. Install to: `C:\xampp\` (default)

### Step 2: Start MySQL

1. Open **XAMPP Control Panel**
2. Click **"Start"** next to MySQL
3. Verify it's running (green background)

### Step 3: Import Database

**⚠️ IMPORTANT: Do this BEFORE building C++ project!**

1. Open browser: http://localhost/phpmyadmin
2. Create database: `designer_retail_db`
3. Import SQL files in order:
   - `01_database_schema.sql`
   - `02_products_and_categories.sql`
   - `03_employee_users.sql`
   - `04_loyalty_points_trigger.sql`
   - `05_sales_transactions.sql`
   - `07_suppliers_and_purchase_orders.sql`
   - `08_coupons.sql`
   - `09_login_attempts.sql`
   - `10_activity_logs.sql`
   - `11_inventory_transactions.sql`
4. Run verification: `12_VERIFICATION_QUERIES.sql`

**See START_HERE.md for detailed import instructions!**

---

## 4️⃣ OPEN PROJECT IN VS 2019

### Method 1: Open Folder (Recommended for CMake projects)

1. **Launch Visual Studio 2019**
2. Click **"Open a local folder"**
3. Navigate to your project folder (contains `CMakeLists.txt`)
4. Click **"Select Folder"**
5. VS 2019 will **automatically detect CMakeLists.txt**
6. Wait for CMake to configure (check Output window)

### Method 2: Open CMakeLists.txt directly

1. **Launch Visual Studio 2019**
2. Click **"File"** → **"Open"** → **"CMake..."**
3. Navigate to your project folder
4. Select **`CMakeLists.txt`**
5. Click **"Open"**

### What You Should See:

- **Solution Explorer** (right side): Shows your project structure
- **Output Window** (bottom): Shows CMake configuration messages
- **Error List** (bottom): Should be empty (no errors!)

---

## 5️⃣ CONFIGURE PROJECT SETTINGS

### Step 1: Check CMake Configuration

1. Wait for CMake cache generation to complete
2. Check **Output** window for messages
3. Look for: `CMake generation finished.`

### Step 2: Edit CMakeLists.txt (if needed)

Your `CMakeLists.txt` should already be configured, but verify these paths:

```cmake
# MySQL Connector paths
set(MYSQL_CONNECTOR_INCLUDE "C:/mysql-connector-cpp/include")
set(MYSQL_CONNECTOR_LIB "C:/mysql-connector-cpp/lib64/vs14")

# Link MySQL library
target_link_libraries(DesignerRetailSystem 
    ${MYSQL_CONNECTOR_LIB}/mysqlcppconn.lib
)
```

**If paths are different, update them to match your installation!**

### Step 3: Verify config.ini

Your `config.ini` should be in the project root:

```ini
[Database]
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=
DB_NAME=designer_retail_db
DB_PORT=3306

[Security]
SESSION_TIMEOUT=1800
MAX_LOGIN_ATTEMPTS=5
PASSWORD_MIN_LENGTH=8

[System]
LOG_LEVEL=INFO
ENABLE_ANALYTICS=1
BACKUP_ENABLED=1
```

**Verify DB credentials match your XAMPP setup!**

---

## 6️⃣ BUILD THE PROJECT

### Step 1: Select Build Configuration

1. At the top toolbar, you'll see a dropdown
2. Select **"x64-Debug"** (for development/testing)
3. OR select **"x64-Release"** (for production/faster)

### Step 2: Build the Solution

**Option A: Using Menu**
1. Click **"Build"** menu
2. Select **"Build All"**

**Option B: Using Keyboard**
- Press **`Ctrl + Shift + B`**

**Option C: Using Toolbar**
- Click the **"Build"** button (looks like a hammer)

### Step 3: Watch the Build Process

**Check the Output window:**
```
1>------ Build started: Project: DesignerRetailSystem, Configuration: Debug x64 ------
1>main.cpp
1>AuthManager.cpp
1>CustomerManager.cpp
...
1>DesignerRetailSystem.vcxproj -> C:\...\out\build\x64-Debug\DesignerRetailSystem.exe
========== Build: 1 succeeded, 0 failed, 0 up-to-date, 0 skipped ==========
```

### Step 4: Build Output Location

Your compiled `.exe` file will be at:
- **Debug:** `out\build\x64-Debug\DesignerRetailSystem.exe`
- **Release:** `out\build\x64-Release\DesignerRetailSystem.exe`

### ✅ SUCCESS INDICATORS:

- Output shows: `Build: 1 succeeded, 0 failed`
- Error List shows: **0 Errors, 0 Warnings**
- Status bar: **"Build succeeded"**

---

## 7️⃣ RUN THE APPLICATION

### Step 1: Run from Visual Studio

**Option A: Using Menu**
1. Click **"Debug"** menu
2. Select **"Start Without Debugging"** (Ctrl+F5)

**Option B: Using Keyboard**
- Press **`Ctrl + F5`** (recommended!)
- OR **`F5`** (with debugger)

**Option C: Using Toolbar**
- Click the **green play button** ▶️ at the top

### Step 2: Application Starts

You should see a console window with:

```
========================================
   DESIGNER RETAIL MANAGEMENT SYSTEM
========================================

1. Login
2. Exit

Enter choice: _
```

### Step 3: Login

**Use these credentials:**

| Username | Password | Role |
|----------|----------|------|
| superadmin | Admin@123 | Superadmin |
| danil_manager | Admin@123 | Store Manager |
| faris_admin | Admin@123 | Admin |
| bilqis_sales | Admin@123 | Sales Associate |

### Step 4: Test the System

After login, you should see the main menu:
```
========================================
   MAIN MENU (Logged in as: superadmin)
========================================

1. Customer Management
2. Sales Module
3. Inventory Management
4. Reporting
5. AI Analytics
6. User Management
7. Logout

Enter choice: _
```

**Try these features:**
- View customers (Option 1 → 1)
- View products (Option 3 → 1)
- Generate sales report (Option 4 → 1)

---

## 🚨 TROUBLESHOOTING

### ❌ Error: "Cannot open source file mysql/mysql.h"

**Problem:** MySQL Connector not found

**Solution:**
1. Verify MySQL Connector is installed at `C:\mysql-connector-cpp\`
2. Edit `CMakeLists.txt` and update the path:
   ```cmake
   set(MYSQL_CONNECTOR_INCLUDE "C:/mysql-connector-cpp/include")
   ```
3. Right-click project → **"Delete Cache and Reconfigure"**

---

### ❌ Error: "LNK1104: cannot open file 'mysqlcppconn.lib'"

**Problem:** MySQL library path not configured

**Solution:**
1. Check library exists: `C:\mysql-connector-cpp\lib64\vs14\mysqlcppconn.lib`
2. Edit `CMakeLists.txt`:
   ```cmake
   set(MYSQL_CONNECTOR_LIB "C:/mysql-connector-cpp/lib64/vs14")
   ```
3. Rebuild: **Ctrl + Shift + B**

---

### ❌ Error: "The code execution cannot proceed because mysqlcppconn.dll was not found"

**Problem:** DLL not in PATH or executable directory

**Solution 1 (Quick Fix):**
1. Copy `mysqlcppconn.dll` from `C:\mysql-connector-cpp\lib64\vs14\`
2. Paste it next to your `.exe` file: `out\build\x64-Debug\`

**Solution 2 (Permanent Fix):**
1. Add to System PATH (see Step 2, Section 3)
2. Restart computer
3. Rebuild project

---

### ❌ Error: "Can't connect to MySQL server on 'localhost'"

**Problem:** MySQL not running or wrong credentials

**Solution:**
1. Open XAMPP Control Panel
2. Ensure MySQL is **running** (green)
3. Check `config.ini` has correct credentials:
   ```ini
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=
   DB_PORT=3306
   ```
4. Test connection in phpMyAdmin first

---

### ❌ Error: "Table 'designer_retail_db.users' doesn't exist"

**Problem:** Database not imported

**Solution:**
1. Open phpMyAdmin: http://localhost/phpmyadmin
2. Check if database `designer_retail_db` exists
3. If not, import all SQL files (see Step 3)
4. Run verification queries (`12_VERIFICATION_QUERIES.sql`)

---

### ❌ CMake Error: "CMake was unable to find a build program"

**Problem:** CMake tools not installed properly

**Solution:**
1. Open **Visual Studio Installer**
2. Click **"Modify"** on VS 2019
3. Ensure **"C++ CMake tools for Windows"** is checked
4. Click **"Modify"** to install
5. Restart Visual Studio

---

### ❌ Error: "C1083: Cannot open include file: 'cppconn/driver.h'"

**Problem:** MySQL Connector include path not set

**Solution:**
1. Verify folder exists: `C:\mysql-connector-cpp\include\`
2. Check it contains folders: `mysql\`, `mysqlx\`, `jdbc\`
3. Edit `CMakeLists.txt`:
   ```cmake
   include_directories(${MYSQL_CONNECTOR_INCLUDE})
   include_directories(${MYSQL_CONNECTOR_INCLUDE}/jdbc)
   ```
4. Reconfigure CMake

---

### ⚠️ Warning: "MSB8065: Custom build for item succeeded, but specified output has not been created"

**Problem:** Usually a CMake caching issue

**Solution:**
1. Right-click on `CMakeLists.txt` in Solution Explorer
2. Select **"Delete Cache and Reconfigure"**
3. Wait for reconfiguration
4. Build again: **Ctrl + Shift + B**

---

### ❌ Application crashes on startup

**Problem:** Missing DLL or config file

**Solution:**
1. Ensure `config.ini` is in the **same folder** as the `.exe`
2. Copy `config.ini` to: `out\build\x64-Debug\`
3. Ensure all MySQL DLLs are accessible (PATH or same folder)
4. Run with debugger (**F5**) to see exact crash point

---

### ❌ Chinese/Unicode characters not displaying correctly

**Problem:** Console encoding issue

**Solution:**
1. Right-click console window title bar
2. Properties → Font → Select "Consolas" or "MS Gothic"
3. OR add to your `main.cpp`:
   ```cpp
   #include <windows.h>
   SetConsoleOutputCP(CP_UTF8);
   ```

---

## 🔄 RECONFIGURING CMAKE

If you make changes to `CMakeLists.txt`:

1. **Right-click** on `CMakeLists.txt` in Solution Explorer
2. Select **"Delete Cache and Reconfigure"**
3. Wait for CMake to finish (watch Output window)
4. Build again: **Ctrl + Shift + B**

---

## 🎯 BUILD CONFIGURATIONS

### Debug Configuration (Recommended for development)
- Includes debugging symbols
- No optimization
- Easier to debug
- Slower performance
- Larger .exe file

**Use when:** Developing, testing, fixing bugs

### Release Configuration (For production)
- Optimized code
- Smaller .exe file
- Faster performance
- Harder to debug
- No debugging symbols

**Use when:** Final build, submission, deployment

**To switch:** Use the dropdown at the top toolbar

---

## 📁 PROJECT FOLDER STRUCTURE

```
YourProjectFolder/
├── CMakeLists.txt           ← CMake configuration
├── config.ini               ← Database credentials
├── config.ini.example       ← Config template
├── README.md                ← Project overview
├── START_HERE.md            ← Database import guide
│
├── include/                 ← Header files (.h)
│   ├── AuthManager.h
│   ├── CustomerManager.h
│   ├── SalesModule.h
│   └── ...
│
├── src/                     ← Source files (.cpp)
│   ├── main.cpp
│   ├── AuthManager.cpp
│   ├── CustomerManager.cpp
│   └── ...
│
├── out/                     ← Build output (auto-generated)
│   └── build/
│       ├── x64-Debug/
│       │   └── DesignerRetailSystem.exe
│       └── x64-Release/
│           └── DesignerRetailSystem.exe
│
└── *.sql                    ← Database files (01-12)
```

---

## ✅ VERIFICATION CHECKLIST

Before submitting/running, verify:

- [✅] Visual Studio 2019 installed with C++ workload
- [✅] MySQL Connector C++ installed at `C:\mysql-connector-cpp\`
- [✅] System PATH includes MySQL lib64 folder
- [✅] XAMPP MySQL is running
- [✅] Database `designer_retail_db` imported (all 11 files)
- [✅] `config.ini` exists and has correct DB credentials
- [✅] Project builds without errors (Ctrl+Shift+B)
- [✅] Application runs and shows login screen (Ctrl+F5)
- [✅] Can login with: `superadmin` / `Admin@123`
- [✅] All menu options are working

---

## 🎓 FINAL STEPS FOR SUBMISSION

### 1. Build Release Version
```
1. Select "x64-Release" configuration
2. Build → Rebuild All
3. Verify it runs: Ctrl+F5
```

### 2. Copy Required Files
```
Your submission should include:
- out/build/x64-Release/DesignerRetailSystem.exe
- config.ini
- All SQL files (01-12)
- README.md
- This guide (VS2019_SETUP_GUIDE.md)
```

### 3. Create ZIP File
```
DesignerRetailSystem_Submission.zip
├── DesignerRetailSystem.exe
├── config.ini
├── mysqlcppconn.dll (copy from MySQL Connector)
├── *.sql (all 12 files)
├── README.md
└── VS2019_SETUP_GUIDE.md
```

### 4. Test Your ZIP
1. Extract to a new folder
2. Ensure MySQL is running
3. Database is imported
4. Run the .exe
5. Verify it works!

---

## 🆘 STILL HAVING ISSUES?

### Check These:

1. **Is MySQL running?**
   - Open XAMPP, start MySQL

2. **Is database imported?**
   - Open phpMyAdmin, check tables exist

3. **Are paths correct in CMakeLists.txt?**
   - Match your MySQL Connector installation path

4. **Is config.ini in the same folder as .exe?**
   - Copy it to `out/build/x64-Debug/`

5. **Are DLLs accessible?**
   - Copy `mysqlcppconn.dll` next to your .exe

6. **Did you restart after PATH changes?**
   - Restart computer after editing PATH

---

## 🎉 SUCCESS!

If you can:
- ✅ Build without errors
- ✅ Run the application
- ✅ Login successfully
- ✅ See the main menu
- ✅ Access all features

**YOU'RE DONE! YOUR PROJECT IS READY!** 🚀

---

## 📞 QUICK REFERENCE

| Task | Shortcut |
|------|----------|
| Build | Ctrl + Shift + B |
| Run (no debug) | Ctrl + F5 |
| Run (with debug) | F5 |
| Stop debugging | Shift + F5 |
| Rebuild all | Ctrl + Alt + F7 |
| Clean solution | - |
| View Output | Ctrl + Alt + O |
| View Error List | Ctrl + \\, E |

---

**Good luck with your project!** 🎓✨

**Need help? Check the troubleshooting section above!**

---

*Created: October 31, 2024*  
*For: Designer Retail Management System*  
*Visual Studio: 2019 Community/Professional/Enterprise*
