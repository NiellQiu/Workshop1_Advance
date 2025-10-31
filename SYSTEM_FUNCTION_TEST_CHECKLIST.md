# 🧪 SYSTEM FUNCTION TEST CHECKLIST
## Designer Retail Management System - Complete Testing Guide

**Date:** October 31, 2024  
**Database:** All 6 SQL files imported  
**Purpose:** Verify ALL functions work with new realistic database

---

## ✅ PRE-FLIGHT CHECK (Do This FIRST!)

### **Step 1: Database Import Verification**

```sql
-- Run in phpMyAdmin to verify all imports succeeded:

-- Check all tables exist
SELECT COUNT(*) as table_count 
FROM information_schema.tables 
WHERE table_schema = 'designer_retail_db';
-- Expected: 15 tables

-- Check critical data counts
SELECT 'users' as tbl, COUNT(*) as cnt FROM users
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sales', COUNT(*) FROM sales
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'purchase_orders', COUNT(*) FROM purchase_orders
UNION ALL SELECT 'coupons', COUNT(*) FROM coupons
UNION ALL SELECT 'login_attempts', COUNT(*) FROM login_attempts
UNION ALL SELECT 'activity_logs', COUNT(*) FROM activity_logs
UNION ALL SELECT 'inventory_transactions', COUNT(*) FROM inventory_transactions
UNION ALL SELECT 'loyalty_points', COUNT(*) FROM loyalty_points;

-- Expected results:
-- users: 12
-- customers: 120
-- products: 60
-- sales: ~6,240
-- suppliers: 7
-- purchase_orders: 21
-- coupons: 10
-- login_attempts: ~450
-- activity_logs: ~800
-- inventory_transactions: ~200
-- loyalty_points: ~6,240
```

**✅ If all counts are correct → proceed to Step 2**

---

### **Step 2: Config File Check**

```bash
# Verify config.ini exists in project root
ls -la config.ini

# Verify settings:
cat config.ini | grep -A 5 "\[Database\]"

# Should show:
# DB_HOST=localhost
# DB_USER=root
# DB_PASSWORD=
# DB_NAME=designer_retail_db
# DB_PORT=3306
```

**✅ If config.ini exists with correct settings → proceed to Step 3**

---

### **Step 3: Build System Check**

**For Visual Studio (Windows):**
```
1. Open project in Visual Studio 2019
2. Build → Rebuild Solution
3. Wait for compilation (should complete with 0 errors)
4. Check Output window: "Build succeeded"
```

**For CMake (Linux/Mac):**
```bash
mkdir build
cd build
cmake ..
make

# Should complete with no errors
# Output: DesignerRetailSystem executable created
```

**✅ If build succeeds with 0 errors → proceed to testing**

---

## 🧪 FUNCTIONAL TESTING (Complete Test Suite)

### **TEST CATEGORY 1: Authentication & Security** 🔐

#### Test 1.1: Valid Login ✅
```
Action: Login with valid credentials
Steps:
1. Run system
2. Enter username: superadmin
3. Enter password: Admin@123

Expected Result:
✅ "Login successful!"
✅ Main menu displays
✅ Welcome message shows
✅ User role displayed

Pass/Fail: [ ]
Notes: ___________________________
```

#### Test 1.2: Invalid Login ❌
```
Action: Login with wrong password
Steps:
1. Enter username: superadmin
2. Enter password: wrongpass123

Expected Result:
❌ "Invalid credentials"
✅ Login screen remains
✅ Can try again
✅ No system crash

Pass/Fail: [ ]
Notes: ___________________________
```

#### Test 1.3: Account Lockout 🔒
```
Action: 5 failed login attempts
Steps:
1. Enter wrong password 5 times

Expected Result:
✅ After 5 attempts: Account locked
✅ Message: "Account locked for 30 minutes"
✅ Cannot login until timeout
✅ Login_attempts table records failures

Verify in DB:
SELECT * FROM login_attempts 
WHERE username = 'superadmin' 
AND success = FALSE 
ORDER BY attempt_time DESC 
LIMIT 5;

Pass/Fail: [ ]
Notes: ___________________________
```

#### Test 1.4: Session Timeout ⏰
```
Action: Idle for 2 minutes
Steps:
1. Login successfully
2. Wait 2 minutes without action

Expected Result:
✅ Automatic logout
✅ "Session timeout" message
✅ Returns to login screen
✅ No data loss

Pass/Fail: [ ]
Notes: ___________________________
```

---

### **TEST CATEGORY 2: Customer Management** 👥

#### Test 2.1: View Customer Details ✅
```
Action: View customer information
Steps:
1. Navigate to Customer Management
2. Select "View Customer"
3. Enter customer ID: 1

Expected Result:
✅ Customer name displayed
✅ Email, phone shown
✅ Customer segment shown (VIP/Premium/Regular/New)
✅ Total purchases displayed
✅ Loyalty points shown ⭐
✅ Last purchase date shown
✅ Auto-generated remarks shown

Pass/Fail: [ ]
Customer Segment Shown: ___________
Loyalty Points: ___________
Notes: ___________________________
```

#### Test 2.2: View Loyalty Points History 🆕
```
Action: View detailed loyalty points history
Steps:
1. Customer Management → Loyalty Points History
2. Enter customer ID: 5

Expected Result:
✅ Customer name & details shown
✅ Current total points displayed
✅ Complete transaction history shown
✅ Each transaction shows:
   - Date
   - Type (EARNED)
   - Points amount
   - Sale number
   - Notes
✅ Summary at bottom
✅ Data from loyalty_points table

Verify in DB:
SELECT COUNT(*) FROM loyalty_points WHERE customer_id = 5;

Pass/Fail: [ ]
Points History Records: ___________
Notes: ___________________________
```

#### Test 2.3: Customer Segmentation ✅
```
Action: Verify customer segments are varied
Steps:
1. View multiple customers (ID 1-20)
2. Note their segments

Expected Result:
✅ Mix of segments:
   - VIP: Some customers
   - Premium: Some customers
   - Regular: Some customers
   - New: Some customers
❌ NOT all VIP!

Verify in DB:
SELECT customer_segment, COUNT(*) 
FROM customers 
GROUP BY customer_segment;

Pass/Fail: [ ]
VIP Count: _____ (should be 15-25)
Premium Count: _____ (should be 30-40)
Regular Count: _____ (should be 35-45)
New Count: _____ (should be 15-25)
Notes: ___________________________
```

---

### **TEST CATEGORY 3: Sales Processing** 💰

#### Test 3.1: Complete Sale with Customer ✅
```
Action: Process a complete sale
Steps:
1. Sales Processing → New Sale
2. Select "Existing Customer"
3. Enter customer ID: 10
4. Add product (ID: 1) quantity: 1
5. Review cart
6. Select payment: CARD
7. Complete sale

Expected Result:
✅ Sale processed successfully
✅ Receipt printed showing:
   - Sale number
   - Customer name
   - Product details
   - Subtotal, tax, total
   - Payment method
   - Loyalty points earned: X
   - Total loyalty points: Y ⭐ (NEW!)
✅ Stock reduced automatically
✅ Customer loyalty points updated
✅ loyalty_points table has new record

Verify in DB:
SELECT * FROM sales ORDER BY created_at DESC LIMIT 1;
SELECT * FROM loyalty_points ORDER BY created_at DESC LIMIT 1;

Pass/Fail: [ ]
Sale Number: ___________
Points Earned: ___________
Total Points Shown: ___________
Notes: ___________________________
```

#### Test 3.2: Sale with Walk-in Guest 🆕
```
Action: Process sale without customer
Steps:
1. Sales Processing → New Sale
2. Select "Walk-in Guest"
3. Add products
4. Complete sale

Expected Result:
✅ Sale completed
✅ Receipt shows "Walk-in Guest"
✅ Points calculated but NOT saved
✅ customer_id = NULL in database
✅ NO loyalty_points record created

Verify in DB:
SELECT * FROM sales 
WHERE customer_id IS NULL 
ORDER BY created_at DESC 
LIMIT 1;

Pass/Fail: [ ]
Customer ID in DB: NULL? [ ]
Notes: ___________________________
```

#### Test 3.3: Apply Coupon 🎫
```
Action: Use promotional coupon
Steps:
1. Start new sale
2. Add products (total > $100)
3. Apply coupon: WELCOME10

Expected Result:
✅ Coupon found in database
✅ 10% discount applied
✅ Discount shown on receipt
✅ Coupon usage count incremented
✅ Total recalculated correctly

Verify in DB:
SELECT coupon_code, times_used 
FROM coupons 
WHERE coupon_code = 'WELCOME10';

Pass/Fail: [ ]
Discount Applied: $ ___________
Times Used After: ___________
Notes: ___________________________
```

#### Test 3.4: Payment Method Variety 💳
```
Action: Verify payment methods are varied
Steps:
1. Check last 20 sales in database

Expected Result:
✅ Multiple payment methods:
   - CARD: ~50%
   - CASH: ~30%
   - MOBILE: ~15%
   - BANK_TRANSFER: ~5%
❌ NOT all CARD or CASH!

Verify in DB:
SELECT payment_method, COUNT(*) as cnt,
       ROUND(COUNT(*) * 100.0 / 
       (SELECT COUNT(*) FROM sales), 1) as pct
FROM sales
GROUP BY payment_method;

Pass/Fail: [ ]
CARD: _____ %
CASH: _____ %
MOBILE: _____ %
BANK_TRANSFER: _____ %
Notes: ___________________________
```

---

### **TEST CATEGORY 4: Inventory Management** 📦

#### Test 4.1: View All Products ✅
```
Action: Display product inventory
Steps:
1. Inventory Management → View All Products

Expected Result:
✅ All 60 products listed
✅ Shows: ID, Name, Price, Stock, Category
✅ Formatted table display
✅ No missing data

Pass/Fail: [ ]
Products Shown: ___________
Notes: ___________________________
```

#### Test 4.2: Low Stock Alert ⚠️
```
Action: Check low stock products
Steps:
1. Inventory → Low Stock Report

Expected Result:
✅ Shows products with stock < reorder level
✅ Highlights critical items
✅ Suggests reorder quantities

Pass/Fail: [ ]
Low Stock Items: ___________
Notes: ___________________________
```

#### Test 4.3: Inventory Transactions 🆕
```
Action: Verify inventory movements are tracked
Steps:
1. Check inventory_transactions table

Expected Result:
✅ ~200 transaction records
✅ Types: SALE, RESTOCK, ADJUSTMENT
✅ All have notes/descriptions
✅ User IDs recorded
✅ Dates match sales period (Aug-Oct)

Verify in DB:
SELECT transaction_type, COUNT(*) 
FROM inventory_transactions 
GROUP BY transaction_type;

Pass/Fail: [ ]
SALE records: _____ (~80 expected)
RESTOCK records: _____ (~21 expected)
ADJUSTMENT records: _____ (~5 expected)
Notes: ___________________________
```

---

### **TEST CATEGORY 5: Reporting Module** 📊

#### Test 5.1: Sales Summary Report ✅
```
Action: Generate sales summary
Steps:
1. Reports → Sales Summary Report
2. Start date: 2024-08-01
3. End date: 2024-08-31

Expected Result:
✅ Report generated
✅ Shows daily breakdown
✅ Total sales count
✅ Total revenue
✅ Average sale value
✅ No errors

Pass/Fail: [ ]
Total Revenue (Aug): $ ___________
Total Sales (Aug): ___________
Notes: ___________________________
```

#### Test 5.2: Employee Performance Report 🏆⭐
```
Action: View best performing staff
Steps:
1. Reports → Employee Performance Report
2. Start date: 2024-08-01
3. End date: 2024-10-31

Expected Result:
✅ Report generated
✅ All employees listed
✅ Shows: Sales count, Revenue, Avg sale
✅ Ranked by performance (highest first)
✅ Top performer: Muhammad Danil Ikhwan
✅ Data matches sales table

Verify in DB:
SELECT u.full_name, COUNT(s.sale_id) as sales,
       SUM(s.total_amount) as revenue
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY u.full_name
ORDER BY revenue DESC
LIMIT 3;

Pass/Fail: [ ]
Top Performer: ___________
Top Revenue: $ ___________
2nd Place: ___________
3rd Place: ___________
Notes: ___________________________
```

#### Test 5.3: Daily Sales Report ✅
```
Action: View specific day's sales
Steps:
1. Reports → Daily Sales Report
2. Date: 2024-09-15

Expected Result:
✅ Report generated
✅ Shows all sales for that date
✅ Daily total revenue
✅ Transaction count

Pass/Fail: [ ]
Sales Count: ___________
Revenue: $ ___________
Notes: ___________________________
```

#### Test 5.4: Monthly Sales Report ✅
```
Action: View monthly overview
Steps:
1. Reports → Monthly Sales Report
2. Month: 9 (September)
3. Year: 2024

Expected Result:
✅ Complete month report
✅ Total monthly revenue
✅ Growth trends
✅ Top products

Pass/Fail: [ ]
Monthly Revenue: $ ___________
Notes: ___________________________
```

---

### **TEST CATEGORY 6: AI Features** 🤖

#### Test 6.1: Product Recommendations ✅
```
Action: Get personalized recommendations
Steps:
1. AI Features → Product Recommendations
2. Enter customer ID: 5

Expected Result:
✅ Shows recommended products
✅ Based on purchase history
✅ Excludes already purchased
✅ Shows scores/rankings

Pass/Fail: [ ]
Recommendations Shown: ___________
Notes: ___________________________
```

#### Test 6.2: Trending Products 📈
```
Action: View popular items
Steps:
1. AI Features → Trending Products
2. Time period: 30 days

Expected Result:
✅ Shows most sold products
✅ Rankings by sales count
✅ Revenue per product

Pass/Fail: [ ]
Top Product: ___________
Notes: ___________________________
```

---

### **TEST CATEGORY 7: System Utilities** 🛠️

#### Test 7.1: Activity Logging 🆕
```
Action: Verify user actions are logged
Steps:
1. Perform various actions (login, sale, view report)
2. Check activity_logs table

Expected Result:
✅ ~800 activity logs exist
✅ Your actions are recorded
✅ Shows: user_id, activity_type, description
✅ Timestamps recorded

Verify in DB:
SELECT * FROM activity_logs 
ORDER BY created_at DESC 
LIMIT 10;

Pass/Fail: [ ]
Recent Activities Logged: [ ]
Your Actions Visible: [ ]
Notes: ___________________________
```

#### Test 7.2: Login Attempts History 🆕
```
Action: Verify login history is tracked
Steps:
1. Check login_attempts table after your login

Expected Result:
✅ ~450 login records exist
✅ Your login is recorded
✅ Shows: username, IP, success, time
✅ Failed attempts marked

Verify in DB:
SELECT * FROM login_attempts 
WHERE username = 'superadmin'
ORDER BY attempt_time DESC 
LIMIT 10;

Pass/Fail: [ ]
Your Login Recorded: [ ]
IP Address Shown: ___________
Notes: ___________________________
```

#### Test 7.3: Purchase Orders 🆕
```
Action: Verify supplier/PO data exists
Steps:
1. Check purchase_orders table

Expected Result:
✅ 21 purchase orders exist
✅ Aug: 6 orders
✅ Sep: 7 orders
✅ Oct: 8 orders
✅ All have supplier_id, amounts, dates

Verify in DB:
SELECT DATE_FORMAT(order_date, '%Y-%m') as month,
       COUNT(*) as orders,
       SUM(total_amount) as total
FROM purchase_orders
GROUP BY month;

Pass/Fail: [ ]
Aug Orders: _____ (expect 6)
Sep Orders: _____ (expect 7)
Oct Orders: _____ (expect 8)
Notes: ___________________________
```

---

## 📊 DATABASE INTEGRITY CHECKS

### **Check 1: All Tables Populated ✅**
```sql
-- Run this to verify NO empty tables:
SELECT 
    table_name,
    table_rows
FROM information_schema.tables
WHERE table_schema = 'designer_retail_db'
AND table_type = 'BASE TABLE'
AND table_rows = 0;

-- Expected: 0 results (all tables have data!)
```

**Pass/Fail: [ ]**

---

### **Check 2: Data Consistency ✅**
```sql
-- Check sales have corresponding sale_items:
SELECT COUNT(*) as orphan_sales
FROM sales s
LEFT JOIN sale_items si ON s.sale_id = si.sale_id
WHERE si.item_id IS NULL;

-- Expected: 0 (no orphan sales)

-- Check loyalty_points match sales:
SELECT 
    (SELECT COUNT(*) FROM sales WHERE customer_id IS NOT NULL) as sales_with_customer,
    (SELECT COUNT(DISTINCT sale_id) FROM loyalty_points) as loyalty_point_sales;

-- Both should be similar (~6,240)
```

**Pass/Fail: [ ]**

---

### **Check 3: Trigger Functioning ✅**
```sql
-- Check if loyalty_points trigger created records:
SELECT COUNT(*) FROM loyalty_points;

-- Expected: ~6,240 (matching sales)

-- Check if auto_update_customer_segment worked:
SELECT customer_segment, COUNT(*)
FROM customers
GROUP BY customer_segment;

-- Expected: Mix of VIP/Premium/Regular/New
```

**Pass/Fail: [ ]**

---

## 🏆 FINAL SYSTEM RATING

### **Functionality Checklist:**

| Module | Tests | Passed | Failed | Score |
|--------|-------|--------|--------|-------|
| **Authentication** | 4 | ___ | ___ | ___/4 |
| **Customer Mgmt** | 3 | ___ | ___ | ___/3 |
| **Sales Processing** | 4 | ___ | ___ | ___/4 |
| **Inventory Mgmt** | 3 | ___ | ___ | ___/3 |
| **Reporting** | 4 | ___ | ___ | ___/4 |
| **AI Features** | 2 | ___ | ___ | ___/2 |
| **System Utilities** | 3 | ___ | ___ | ___/3 |
| **DB Integrity** | 3 | ___ | ___ | ___/3 |

**TOTAL SCORE: ___ / 30**

---

## ✅ CERTIFICATION

```
╔═══════════════════════════════════════════════╗
║     SYSTEM FUNCTION TEST CERTIFICATION         ║
║                                                ║
║  System: Designer Retail Management            ║
║  Database: All 6 SQL files (with realistic data)║
║                                                ║
║  Tests Passed: ___ / 30                        ║
║  Pass Rate: ____%                              ║
║                                                ║
║  Status: [ ] PASS [ ] FAIL [ ] NEEDS REVIEW    ║
║                                                ║
║  Tested By: _________________                  ║
║  Date: _________________                       ║
║  Signature: _________________                  ║
╚═══════════════════════════════════════════════╝
```

---

## 🐛 ISSUES FOUND (If Any)

| # | Issue | Severity | Module | Notes |
|---|-------|----------|--------|-------|
| 1 | ____________ | [ ] Critical [ ] Major [ ] Minor | ________ | ____________ |
| 2 | ____________ | [ ] Critical [ ] Major [ ] Minor | ________ | ____________ |
| 3 | ____________ | [ ] Critical [ ] Major [ ] Minor | ________ | ____________ |

---

## 📝 TESTER NOTES

**Environment:**
- OS: ___________________
- MySQL Version: ___________________
- Compiler: ___________________
- Build Type: ___________________

**Overall Impression:**
```
____________________________________________________________________
____________________________________________________________________
____________________________________________________________________
```

**Recommendations:**
```
____________________________________________________________________
____________________________________________________________________
____________________________________________________________________
```

---

**END OF TEST CHECKLIST**

**Status:** Ready for testing!  
**Expected Result:** ALL tests should PASS with new realistic database! ✅
