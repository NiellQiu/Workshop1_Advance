# 🔐 **COMPLETE LOGIN TESTING GUIDE**

## ✅ **PASSWORD HASH INFORMATION**

### **Correct Password:** `Admin@123`

### **Correct SHA-256 Hash:**
```
e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7
```

**This hash is case-sensitive and must match EXACTLY!**

---

## 🎯 **STEP-BY-STEP TESTING**

### **STEP 1: Verify Database Password Hash**

Run this SQL in phpMyAdmin:

```sql
USE designer_retail_db;

SELECT 
    username,
    password_hash,
    CASE 
        WHEN password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7' 
        THEN '✅ CORRECT' 
        ELSE '❌ WRONG - RUN FIX!' 
    END as status
FROM users
WHERE username = 'danil_manager';
```

**Expected Result:** ✅ CORRECT

**If shows ❌ WRONG:** Run `RESET_ALL_PASSWORDS.sql`

---

### **STEP 2: Unlock Account** (if locked)

```sql
UPDATE users 
SET failed_login_attempts = 0, account_locked_until = NULL
WHERE username = 'danil_manager';
```

---

### **STEP 3: Test Login**

1. **Build project in VS2019:**
   - Open `Workshop1_Danil.sln`
   - Build → Rebuild Solution
   - Wait for "Build succeeded"

2. **Copy DLLs to project root:**
   - Run `COPY_DLLS_TO_ROOT.bat`
   - Verify all DLLs copied successfully

3. **Run program:**
   - Press **Ctrl+F5** in VS2019
   - Or run `.exe` directly

4. **Login:**
   ```
   Username: danil_manager
   Password: Admin@123
   ```
   *(Remember: Capital A, @ symbol, case-sensitive!)*

---

## 🔍 **TROUBLESHOOTING GUIDE**

### **Problem 1: "Invalid username or password"**

**Symptoms:**
```
╔═══════════════════════════════════════════════════════════╗
║  ❌ LOGIN FAILED - INCORRECT PASSWORD                   ║
╚═══════════════════════════════════════════════════════════╝
```

**Debug Info Shown:**
```
📋 Debug Information:
   Input hash:  e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7
   Stored hash: 6ca13d52ca70c883e0f0bb101e425a89e8624de51db2d2392593af6a84118090
   Match: NO
```

**Solution:**

If **Stored hash ≠ Correct hash**, then database has wrong password!

Run this SQL in phpMyAdmin:

```sql
USE designer_retail_db;

UPDATE users 
SET password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7';

SELECT '✅ All passwords reset to: Admin@123' as result;
```

Then try login again!

---

### **Problem 2: "Account is locked"**

**Symptoms:**
```
╔═══════════════════════════════════════════════════════════╗
║  ⚠️  ACCOUNT LOCKED                                      ║
╚═══════════════════════════════════════════════════════════╝
```

**Solution:**

```sql
UPDATE users 
SET failed_login_attempts = 0, account_locked_until = NULL;
```

---

### **Problem 3: "Database not connected"**

**Solution:**

1. **Check XAMPP MySQL is running:**
   - Open XAMPP Control Panel
   - MySQL should show "Running" (green)
   - If not, click "Start"

2. **Check config.ini exists:**
   - Should be in project root
   - Host: 127.0.0.1
   - Port: 3306
   - Username: root
   - Password: (empty)
   - Database: designer_retail_db

3. **Check DLLs are in correct location:**
   - Run `CHECK_SETUP.bat`
   - All should show [OK]

---

### **Problem 4: DLL errors**

**Symptoms:**
```
Error 2059: Authentication plugin cannot be loaded
```

**Solution:**

1. Run `COPY_DLLS_TO_ROOT.bat` (for VS2019)
2. Run `FIX_ERROR_2059.bat` (for .exe)
3. Required DLLs:
   - mysqlcppconn-9-vs14.dll
   - libssl-3-x64.dll
   - libcrypto-3-x64.dll
   - vcruntime140.dll
   - msvcp140.dll

---

## ✅ **EXPECTED SUCCESS OUTPUT**

When login works correctly, you should see:

```
╔═══════════════════════════════════════════════════════════╗
║  ✅ LOGIN SUCCESSFUL                                     ║
╚═══════════════════════════════════════════════════════════╝

👤 Welcome, Muhammad Danil Ikhwan Abdullah!
📧 Email: mddaniel03@gmail.com
👔 Role: Store Manager
⏰ Login time: 2024-10-31 14:30:45
```

---

## 📋 **TEST ALL USERS**

After fixing the password issue, test with all accounts:

| # | Username | Password | Expected Role |
|---|----------|----------|---------------|
| 1 | `danil_manager` | `Admin@123` | Store Manager |
| 2 | `bilqis_sales` | `Admin@123` | Sales Associate |
| 3 | `faris_admin` | `Admin@123` | Admin |
| 4 | `zahin_sales` | `Admin@123` | Sales Associate |
| 5 | `john_manager` | `Admin@123` | Store Manager |

**All should login successfully!** ✅

---

## 🔐 **PASSWORD HASH VERIFICATION TABLE**

| Password | SHA-256 Hash |
|----------|--------------|
| `Admin@123` | `e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7` |
| `admin@123` | `25f43b1486ad95a1398e3eeb3d83bc4010015fcc9bee.` (different!) |
| `Admin@12` | (different hash - wrong password!) |

**Remember: Case-sensitive!**

---

## 🎯 **QUICK FIX CHECKLIST**

Before testing login, ensure:

- ✅ XAMPP MySQL is running
- ✅ Database `designer_retail_db` exists
- ✅ All 5 SQL files imported successfully
- ✅ Password hash in database is correct (run VERIFY_PASSWORD_HASH.sql)
- ✅ DLLs copied to project root (run COPY_DLLS_TO_ROOT.bat)
- ✅ VS2019 project rebuilt (Build → Rebuild Solution)
- ✅ No accounts are locked (run UNLOCK_ACCOUNT.sql if needed)

---

## 💡 **FINAL VERIFICATION SQL**

Run this complete check:

```sql
USE designer_retail_db;

-- Check password hashes
SELECT 
    '=== PASSWORD HASH CHECK ===' as check_type,
    username,
    CASE 
        WHEN password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7' 
        THEN '✅ CORRECT (Admin@123)' 
        ELSE '❌ WRONG - NEEDS FIX' 
    END as hash_status,
    failed_login_attempts,
    CASE 
        WHEN account_locked_until IS NULL THEN '✅ UNLOCKED'
        ELSE '⚠️ LOCKED'
    END as lock_status
FROM users
WHERE username IN ('danil_manager', 'bilqis_sales', 'faris_admin')
ORDER BY username;

-- If any show WRONG or LOCKED, run this:
-- UPDATE users 
-- SET password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7',
--     failed_login_attempts = 0,
--     account_locked_until = NULL;
```

---

## ✅ **SUCCESS CRITERIA**

Login testing is SUCCESSFUL when:

1. ✅ Password hash matches in database
2. ✅ No accounts are locked
3. ✅ Login with `danil_manager` / `Admin@123` works
4. ✅ Welcome message displays with correct name and role
5. ✅ Can access main menu
6. ✅ All test users can login

---

## 📞 **STILL NOT WORKING?**

If login still fails after all fixes:

1. **Check the debug output** - It shows exact hashes being compared
2. **Run** `VERIFY_PASSWORD_HASH.sql` - Shows which users have wrong hash
3. **Run** `RESET_ALL_PASSWORDS.sql` - Resets everyone to Admin@123
4. **Check** `LOGIN_CREDENTIALS.txt` - Complete list of all accounts
5. **Try different user** - Maybe specific account has issue

---

**NOW TEST THE LOGIN! IT SHOULD WORK! 🎉**
