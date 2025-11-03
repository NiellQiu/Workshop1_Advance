# COMPLETE SYSTEM SETUP - START HERE

## ?? CRITICAL: Follow EVERY Step in Order

This is a COMPLETE rebuild. Do NOT skip any steps!

---

## ?? STEP 1: Delete Old Database (30 seconds)

```sql
-- In phpMyAdmin, SQL tab, run this:
DROP DATABASE IF EXISTS designer_retail_db;
```

**Result:** Old database with negative stock is GONE.

---

## ?? STEP 2: Create Fresh Database (1 minute)

```sql
-- In phpMyAdmin, SQL tab, copy/paste ENTIRE COMPLETE_SYSTEM_REBUILD.sql
-- Then click "Go"
```

**Result:** 
- Fresh database created
- 38 products (ALL with positive stock: 6-70 units)
- 5 customers
- 3 user accounts
- All passwords: Admin@123

---

## ?? STEP 3: Verify Database (30 seconds)

```sql
-- Run this to verify:
SELECT COUNT(*) as total_products, 
       MIN(stock_quantity) as min_stock, 
       MAX(stock_quantity) as max_stock,
       SUM(CASE WHEN stock_quantity < 0 THEN 1 ELSE 0 END) as negative_count
FROM products;
```

**Expected result:**
- total_products: 38
- min_stock: 6 (or higher)
- max_stock: 70 (or lower)
- negative_count: 0 ?

If negative_count > 0, you did NOT run COMPLETE_SYSTEM_REBUILD.sql correctly!

---

## ?? STEP 4: Update Visual Studio Project (3 minutes)

1. **Download ZIP from GitHub**
2. **Extract to temporary folder**
3. **Close Visual Studio** (important!)
4. **Replace these folders in your project:**
   - Delete your `src/` folder ? Replace with new `src/`
   - Delete your `include/` folder ? Replace with new `include/`
5. **Verify new files exist:**
   - `include/ActivityLogger.h` (NEW)
   - `src/ActivityLogger.cpp` (NEW)

---

## ?? STEP 5: Rebuild Project (2 minutes)

1. Open Visual Studio
2. **Build ? Clean Solution**
3. Select **"Release"** configuration (NOT Debug!)
4. **Build ? Rebuild Solution**
5. Wait for "Build succeeded"

**If you get errors:**
- Make sure ActivityLogger.h and ActivityLogger.cpp are in the project
- Make sure you're in Release mode
- Make sure you replaced ALL files

---

## ?? STEP 6: Copy XAMPP DLLs (If not done before)

Only if you haven't done this yet:

1. Go to: `C:\xampp\mysql\bin\`
2. Copy ALL .dll files (45+ files)
3. Paste to: `YourProject\x64\Release\`

---

## ?? STEP 7: Run & Test (2 minutes)

1. Run the program (F5 or Ctrl+F5)
2. Login: `superadmin` / `Admin@123`
3. Go to Inventory Report
4. **Verify:** ALL stock values are POSITIVE

---

## ? SUCCESS CHECKLIST

After setup, verify these:

- [ ] Login works with superadmin/Admin@123
- [ ] No garbled characters (no `??????`)
- [ ] No emojis (uses `[OK]` `[X]` `[*]` instead)
- [ ] Inventory Report shows ALL positive stock
- [ ] Total Inventory Value is POSITIVE
- [ ] Sales reports show 2 decimal places (not 6-8)
- [ ] Adding product to cart shows product list first
- [ ] Selecting customer shows customer list first
- [ ] No negative stock anywhere

---

## ?? WHAT'S INCLUDED IN NEW DATABASE

### Products (38 items):
```
Category          | Quantity | Stock Range
------------------|----------|-------------
Handbags          | 10 items | 12-25 units
Fragrances        | 10 items | 45-70 units
Ready-to-Wear     | 10 items | 6-35 units
Accessories       | 8 items  | 18-40 units
```

### Customers (5 people):
```
ID | Name              | Segment
---|-------------------|----------
1  | Sarah Johnson     | VIP
2  | Michael Chen      | Premium
3  | Emma Wilson       | Regular
4  | James Brown       | Regular
5  | Lisa Anderson     | New
```

### User Accounts (3 logins):
```
Username       | Password   | Role
---------------|------------|---------------
superadmin     | Admin@123  | Superadmin
danil_manager  | Admin@123  | Store Manager
sales_staff    | Admin@123  | Sales Associate
```

---

## ?? COMMON MISTAKES

### ? Mistake 1: Not Running COMPLETE_SYSTEM_REBUILD.sql
**Symptom:** Still see negative stock
**Fix:** Delete database and run the SQL file

### ? Mistake 2: Using Debug Mode
**Symptom:** Compilation errors or crashes
**Fix:** Switch to Release mode in Visual Studio

### ? Mistake 3: Not Replacing All Files
**Symptom:** Old emojis still showing, missing features
**Fix:** Delete src/ and include/ folders, replace with new ones

### ? Mistake 4: Missing XAMPP DLLs
**Symptom:** "Cannot find libmysql.dll" or similar
**Fix:** Copy ALL DLLs from C:\xampp\mysql\bin\

---

## ?? EXPECTED INVENTORY REPORT

After setup, your Inventory Report should look like:

```
ID | Product                    | Stock | Value        | Status
---|----------------------------|-------|--------------|--------
1  | Lady Dior Medium Bag       | 20    | $110000.00   | [OK]
2  | Lady Dior Medium Bag - Red | 18    | $99000.00    | [OK]
3  | Dior Book Tote - Navy      | 25    | $80000.00    | [OK]
4  | Miss Dior Perfume          | 50    | $6750.00     | [OK]

Total Products: 38
Total Inventory Value: $350,000+ (POSITIVE!)
```

**NO negative values!**
**NO $-188800.00!**
**ALL positive!**

---

## ?? TROUBLESHOOTING

### Problem: Still see negative stock
**Solution:** 
1. You didn't drop the old database
2. Run: `DROP DATABASE designer_retail_db;`
3. Then run COMPLETE_SYSTEM_REBUILD.sql again

### Problem: Login fails with Admin@123
**Solution:**
1. Check database users table
2. Password hash should be: e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7
3. If different, run COMPLETE_SYSTEM_REBUILD.sql again

### Problem: Compilation errors
**Solution:**
1. Make sure ActivityLogger.h and ActivityLogger.cpp are in the project
2. Make sure you're in Release mode (NOT Debug)
3. Clean and rebuild

### Problem: DLL not found errors
**Solution:**
1. Copy ALL DLLs from C:\xampp\mysql\bin\
2. To your x64\Release\ folder
3. Should be 45+ DLL files

---

## ?? TIME ESTIMATE

- Step 1: 30 seconds
- Step 2: 1 minute
- Step 3: 30 seconds
- Step 4: 3 minutes
- Step 5: 2 minutes
- Step 6: 1 minute (if needed)
- Step 7: 2 minutes

**TOTAL: ~10 minutes**

---

## ?? WHEN DONE CORRECTLY

You will see:
- ? Clean UI with no garbled characters
- ? ALL stock values positive (6-70 units)
- ? Total inventory value: $350,000+
- ? Reports with 2 decimal places
- ? Staff-friendly UX (product/customer lists)
- ? Activity logs in database
- ? Professional interface

---

## ?? FINAL NOTE

This is a COMPLETE rebuild. If you skip ANY step, the system won't work properly.

Follow EVERY step in order.
Do NOT skip the database rebuild.
Do NOT use the old database.

**START FRESH. DELETE OLD. CREATE NEW.**

---

?? **Ready? Start with Step 1!**
