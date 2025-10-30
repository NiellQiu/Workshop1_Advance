# 🚀 INSTALLATION GUIDE
## Designer Retail Management System

**Prerequisites:** ✅ You already have:
- Visual Studio 2019 (purple icon)
- XAMPP
- MySQL Connector C++ 8.0

---

## ⚡ QUICK SETUP (3 Steps)

### **STEP 1: Setup Database (5 minutes)**
### **STEP 2: Open Project in Visual Studio**
### **STEP 3: Build & Run**

---

# STEP 1: SETUP DATABASE

## 1.1 Start XAMPP

1. Open **XAMPP Control Panel**
2. Click **Start** for **Apache**
3. Click **Start** for **MySQL**
4. Wait until both show green "Running" status

---

## 1.2 Create Database

1. Open browser → Go to: **http://localhost/phpmyadmin**
2. Click **"New"** in left sidebar
3. Database name: `designer_retail_db`
4. Collation: `utf8mb4_general_ci`
5. Click **"Create"**

✅ You should see `designer_retail_db` in the left sidebar

---

## 1.3 Import SQL Files (EXACT ORDER!)

**⚠️ CRITICAL: Import in this order or system won't work!**

Click on `designer_retail_db` in left sidebar, then:

---

### **File 1: database_schema.sql** ⭐
**Location:** `/workspace/database_schema.sql`

1. Click **"Import"** tab
2. Click **"Choose File"**
3. Select: `database_schema.sql`
4. Scroll down → Click **"Go"**
5. Wait ~10 seconds
6. Success: "Import has been successfully finished"

**Verify:** Click "Structure" tab → Should see 15 tables

---

### **File 2: ai_dataset_dior.sql**
**Location:** `/workspace/ai_dataset_dior.sql`

1. Click **"Import"** tab
2. Choose File: `ai_dataset_dior.sql`
3. Click **"Go"**
4. Wait ~20 seconds
5. Success message

**Verify:** Click "products" → Browse → Should see 60 Dior products

---

### **File 3: ai_dataset_employees_updated.sql**
**Location:** `/workspace/ai_dataset_employees_updated.sql`

1. Import tab → Choose File
2. Select: `ai_dataset_employees_updated.sql`
3. Click "Go"
4. Wait ~5 seconds

**Verify:** Click "users" → Browse → Should see 12 users

---

### **File 4: ai_transactions_realistic_performance.sql** ⏳
**Location:** `/workspace/ai_transactions_realistic_performance.sql`

⚠️ **This takes longer! Be patient!**

1. Import tab → Choose File
2. Select: `ai_transactions_realistic_performance.sql`
3. Click "Go"
4. ⏳ **WAIT 30-90 seconds** (Don't close browser!)
5. Success message (may take up to 2 minutes)

**Verify:** Click "sales" → Should show ~6,240 transactions

---

### **File 5: database_customer_management_update.sql** ⭐
**Location:** `/workspace/database_customer_management_update.sql`

1. Import tab → Choose File
2. Select: `database_customer_management_update.sql`
3. Click "Go"
4. Wait ~5 seconds

**Verify:** 
- Click database name in sidebar
- Look for "Triggers" → Should see: `after_sale_update_customer`
- Look for "Procedures" → Should see: `auto_update_customer_segment`

✅ **Database Setup Complete!**

---

# STEP 2: OPEN PROJECT IN VISUAL STUDIO

## 2.1 Open Visual Studio 2019

1. Launch **Visual Studio 2019** (purple icon)
2. Click **"Open a local folder"** or **"File → Open → Folder"**
3. Navigate to: `/workspace` (your project folder)
4. Click **"Select Folder"**

Visual Studio will load the project with CMakeLists.txt

---

## 2.2 Verify MySQL Connector Path

1. Open: `CMakeLists.txt`
2. Find line ~25-30:
   ```cmake
   set(MYSQL_CONNECTOR_DIR "C:/Program Files/MySQL/MySQL Connector C++ 8.0")
   ```
3. **Check if this path matches YOUR MySQL Connector installation**
4. If different path, update it to your installation directory

**Common paths:**
- `C:/Program Files/MySQL/MySQL Connector C++ 8.0`
- `C:/Program Files (x86)/MySQL/MySQL Connector C++ 8.0`
- `C:/MySQL/MySQL Connector C++ 8.0`

---

## 2.3 Configure Database Connection

1. Open: `config.ini`
2. Verify settings:
   ```ini
   DB_HOST=localhost
   DB_PORT=3306
   DB_USER=root
   DB_PASSWORD=
   DB_NAME=designer_retail_db
   ```
3. **If you set a MySQL password:** Update `DB_PASSWORD=your_password`
4. **Default XAMPP:** Password is empty (leave blank)

---

# STEP 3: BUILD & RUN

## 3.1 Build Project

1. In Visual Studio, select build configuration:
   - **Top toolbar:** Change `Debug` to **`Release`** (recommended)
   - Or keep `Debug` (for development)

2. Build the project:
   - **Menu:** Build → Build All
   - **Or press:** `Ctrl + Shift + B`
   - **Or:** Right-click project → Build

3. Wait for build to complete
4. Check Output window for: **"Build succeeded"**

**If build fails:**
- Check MySQL Connector path in CMakeLists.txt
- Ensure MySQL Connector C++ 8.0 is installed
- Check Output window for specific errors

---

## 3.2 Run Application

1. **Method 1 (Run in VS):**
   - Press **F5** (with debugging)
   - Or press **Ctrl + F5** (without debugging)

2. **Method 2 (Run executable directly):**
   - Navigate to: `/workspace/out/build/x64-Release/` (or `x64-Debug`)
   - Double-click: `DesignerRetailSystem.exe`

3. **Console window will open**

---

## 3.3 First Login

**Console will show:**
```
========================================
  DESIGNER RETAIL MANAGEMENT SYSTEM
========================================

1. 🔐 Login
2. ❌ Exit

Enter your choice:
```

**Type:** `1` → Press Enter

**Login Screen:**
```
Enter Username:
```

**Use default credentials:**
- **Username:** `superadmin`
- **Password:** `Admin@123`

**Press Enter after each**

**Success!** You should see:
```
✅ Login Successful!
Welcome, System Administrator!
Role: Superadmin
```

---

# ✅ INSTALLATION COMPLETE!

You're now ready to use the system!

---

## 📋 EMPLOYEE CREDENTIALS

**Default Login (Full Access):**
- Username: `superadmin`
- Password: `Admin@123`

**Other Accounts:**

**Admins:**
- `faris_admin` / `Admin@123`
- `qusyairi_admin` / `Admin@123`

**Store Managers:**
- `danil_manager` / `Manager@123`
- `john_manager` / `Manager@123`

**Sales Associates:**
- `bilqis_sales` / `Sales@123`
- `jai_sales` / `Sales@123`
- `zahin_sales` / `Sales@123`
- `afif_sales` / `Sales@123`
- `amirul_sales` / `Sales@123`
- `zharif_sales` / `Sales@123`
- `haiqal_sales` / `Sales@123`

**Full credentials list:** See `EMPLOYEE_CREDENTIALS.md`

---

## 🛠️ TROUBLESHOOTING

### **Problem: "Database connection failed"**

**Solutions:**
1. Check XAMPP MySQL is running (green in XAMPP Control Panel)
2. Check `config.ini` settings (DB_HOST, DB_USER, DB_PASSWORD)
3. Verify database exists: http://localhost/phpmyadmin
4. Check MySQL is running on port 3306

**Test connection:**
- Open phpMyAdmin
- If it works, MySQL is running correctly

---

### **Problem: Build fails in Visual Studio**

**Solutions:**
1. Check MySQL Connector path in `CMakeLists.txt`
2. Ensure MySQL Connector C++ 8.0 is installed
3. Rebuild: Build → Rebuild All
4. Check Output window for specific error

**Common issues:**
- Wrong MySQL Connector path
- Missing MySQL Connector installation
- Wrong build configuration (x64 vs x86)

---

### **Problem: "Could not find config.ini"**

**Solution:**
- Copy `config.ini` to the same folder as the .exe file
- Default location: `/workspace/out/build/x64-Release/config.ini`

---

### **Problem: Application crashes on startup**

**Solutions:**
1. Verify all 5 SQL files imported successfully
2. Check database has 15 tables
3. Check trigger and procedure exist
4. Run in Debug mode (F5) to see error details

---

### **Problem: No sales data showing**

**Cause:** `ai_transactions_realistic_performance.sql` didn't import

**Solution:**
1. Go to phpMyAdmin
2. Click `designer_retail_db`
3. Click "sales" table
4. Check row count (should be ~6,240)
5. If 0 rows: Re-import `ai_transactions_realistic_performance.sql`

---

## 📊 DATABASE VERIFICATION

**Quick check all imports worked:**

1. Open phpMyAdmin → `designer_retail_db`
2. Verify counts:
   - **Tables:** 15 ✅
   - **users:** 12 rows ✅
   - **customers:** 120 rows ✅
   - **products:** 60 rows ✅
   - **sales:** ~6,240 rows ✅
   - **Triggers:** 1 (after_sale_update_customer) ✅
   - **Procedures:** 1 (auto_update_customer_segment) ✅

**If any missing:** Re-import the corresponding SQL file

---

## 🎯 NEXT STEPS

1. ✅ **Test the system:** Login with different roles
2. ✅ **Try sales processing:** Process a test sale with 4 customer types
3. ✅ **Check reports:** View sales reports and analytics
4. ✅ **Test AI features:** Try product recommendations

**Enjoy your Designer Retail Management System!** 🎉

---

## 📚 DOCUMENTATION

**For academic documentation, see:**
- `documentation/` folder - Complete system documentation
- `DEEPSEEK_BUSINESS_RULES.md` - Business rules prompt
- `DEEPSEEK_DATA_MODEL.md` - ERD prompt
- `DEEPSEEK_DATA_DICTIONARY.md` - Data dictionary prompt
- `DEEPSEEK_INPUT_OUTPUT_DESIGN.md` - I/O design prompt
- `ERASER_AI_PROMPT_SIMPLIFIED.md` - Flowchart prompt (Eraser.io)
- `DEEPSEEK_AI_PROMPT_SIMPLIFIED.md` - Flowchart prompt (DeepSeek)

**Quick references:**
- `DATABASE_IMPORT_ORDER.md` - SQL import sequence
- `EMPLOYEE_CREDENTIALS.md` - All login credentials

---

**Need help?** Check the documentation folder or troubleshooting section above.
