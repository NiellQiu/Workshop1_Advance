# ✅ MANUAL TEST CHECKLIST
## Designer Retail Management System - User Testing Guide

**Use this checklist to manually test the system after installation**

---

## 🎯 HOW TO USE THIS CHECKLIST

1. ✅ Complete installation (follow INSTALLATION_GUIDE.md)
2. ✅ Start the application
3. ✅ Follow tests below in order
4. ✅ Check off each test as you complete it
5. ✅ Report any issues found

---

## TEST SECTION 1: AUTHENTICATION & SECURITY

### ☐ Test 1.1: Successful Login (Superadmin)
1. Launch application
2. Select: `1. Login`
3. Username: `superadmin`
4. Password: `Admin@123`
5. **Expected:** ✅ Login successful, see Superadmin Dashboard
6. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 1.2: Failed Login (Wrong Password)
1. Logout if logged in
2. Select: `1. Login`
3. Username: `superadmin`
4. Password: `wrongpassword`
5. **Expected:** ❌ "Invalid username or password", show remaining attempts
6. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 1.3: Account Lockout (5 Failed Attempts)
1. Logout
2. Try login with wrong password **5 times**
3. **Expected:** After 5th attempt, account locked
4. **Expected Message:** "❌ Account locked due to too many failed attempts"
5. **Result:** ☐ PASS / ☐ FAIL
6. **Recovery:** Login as another admin → Unlock the account

---

### ☐ Test 1.4: Password Change
1. Login as `superadmin`
2. Select: `8. Change Password`
3. Current password: `Admin@123`
4. New password: `NewPass@123`
5. Confirm: `NewPass@123`
6. **Expected:** ✅ "Password changed successfully"
7. Logout and login with new password
8. **Expected:** ✅ Login works with new password
9. **Result:** ☐ PASS / ☐ FAIL
10. **Important:** Change back to `Admin@123` for other tests!

---

## TEST SECTION 2: USER MANAGEMENT

### ☐ Test 2.1: Create New User
1. Login as `superadmin`
2. Select: `1. User Management`
3. Select: `2. Add New User`
4. Username: `test_user`
5. Full Name: `Test User`
6. Email: `testuser@test.com`
7. Role: `3. Sales Associate`
8. Password: `Test@123`
9. Confirm: `Test@123`
10. **Expected:** ✅ "User created successfully" with new user_id
11. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 2.2: View All Users
1. In User Management menu
2. Select: `1. View All Users`
3. **Expected:** See list of all 12+ users including new test_user
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 2.3: Delete User (Soft Delete)
1. In User Management menu
2. Select: `4. Delete User`
3. Enter user_id of test_user (from previous test)
4. Confirm: `yes`
5. **Expected:** ✅ "User deleted successfully"
6. View all users → test_user should not appear
7. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 3: CUSTOMER MANAGEMENT

### ☐ Test 3.1: Add New Customer
1. Select: `2. Customer Management`
2. Select: `3. Add New Customer`
3. Name: `Test Customer`
4. Email: `testcustomer@email.com`
5. Phone: `1234567890`
6. Address: `Test Address`
7. **Expected:** ✅ Customer created with ID, segment='New', points=0
8. **Result:** ☐ PASS / ☐ FAIL
9. **Remember customer_id for next tests**

---

### ☐ Test 3.2: Search Customer
1. In Customer Management
2. Select: `4. Search Customers`
3. Search: `Test Customer`
4. **Expected:** Find the customer you just created
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 3.3: View Customer Segments
1. In Customer Management
2. Select: `7. Customer Segments Report`
3. **Expected:** See breakdown by VIP/Premium/Regular/New segments
4. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 4: INVENTORY MANAGEMENT

### ☐ Test 4.1: View Products
1. Select: `3. Inventory Management`
2. Select: `1. View All Products`
3. **Expected:** See 60 Dior products
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 4.2: Search Product
1. In Inventory Management
2. Select: `5. Search Products`
3. Search: `Dior Lady`
4. **Expected:** Find "Dior Lady Dior Bag"
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 4.3: Low Stock Alert
1. In Inventory Management
2. Select: `7. Low Stock Items`
3. **Expected:** See products where stock ≤ reorder_level
4. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 5: SALES PROCESSING - 4 CUSTOMER TYPES ⭐ CRITICAL!

### ☐ Test 5.1: Sale with Existing Customer
1. Select: `4. Sales Processing`
2. Add items to cart:
   - Select: `1. Add Item to Cart`
   - Product ID: `1` (Dior Lady Dior Bag)
   - Quantity: `1`
   - **Expected:** ✅ "Added to cart"
3. Select: `4. Checkout`
4. Customer option: `1. Existing Customer`
5. Search: `Test Customer` (from Test 3.1)
6. Select the customer
7. **Expected:** See customer info with current points
8. Payment method: `1. Cash`
9. Payment: `5500` (enough to cover total)
10. **Expected:** 
    - ✅ Sale completed
    - Receipt shows loyalty points earned
    - Customer total_purchases updated
    - Customer loyalty_points updated
11. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 5.2: Sale with New Customer
1. Start new sale
2. Add item to cart (any product)
3. Select: `4. Checkout`
4. Customer option: `2. New Customer`
5. Name: `Quick Customer`
6. Email: `quickcustomer@test.com`
7. Phone: `9876543210`
8. **Expected:** ✅ "Customer created successfully" with ID
9. Complete payment
10. **Expected:** 
    - ✅ Sale completed
    - New customer earned points
    - Points accumulated in customer record
11. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 5.3: Sale with Walk-in Member ⭐ NEW FEATURE
1. Start new sale
2. Add item to cart
3. Select: `4. Checkout`
4. Customer option: `3. Walk-in Member`
5. Name: `Walk-in Test`
6. Phone: `5551234567`
7. Email: (press Enter to skip)
8. **Expected:** 
   - ✅ Auto-generated email: `walkin_[timestamp]@guest.com`
   - ✅ "Walk-in member registered successfully!"
   - ✅ Shows customer ID
   - ✅ "Customer will earn loyalty points"
9. Complete payment
10. **Expected:**
    - ✅ Sale completed
    - ✅ Receipt shows points earned
    - ✅ Customer record created with points accumulated
11. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 5.4: Sale with Walk-in Guest ⭐ NEW FEATURE
1. Start new sale
2. Add item to cart
3. Select: `4. Checkout`
4. Customer option: `4. Walk-in Guest`
5. **Expected:** 
   - ✅ "Proceeding without customer record"
   - ⚠️ "No loyalty points will be accumulated"
6. Complete payment
7. **Expected:**
    - ✅ Sale completed
    - ✅ Receipt shows "Walk-in Guest"
    - ✅ Receipt shows points calculated
    - ⚠️ Receipt shows "(Not accumulated - no customer record)"
    - ✅ No customer record created
8. **Verify in phpMyAdmin:**
   - Check latest sale → customer_id should be **NULL** ✅
9. **Result:** ☐ PASS / ☐ FAIL

**This is the MOST CRITICAL test! Verify NULL handling works correctly.**

---

## TEST SECTION 6: LOYALTY POINTS VERIFICATION

### ☐ Test 6.1: Points Calculation
1. Complete a sale with total = $264.56
2. **Expected:** loyalty_points_earned = 264 (FLOOR function)
3. **Verify:** Receipt shows 264 points, not 265
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 6.2: Points Accumulation (Registered Customer)
1. Check customer points before sale (e.g., Test Customer)
2. Complete a sale for that customer (total = $100)
3. Check customer points after sale
4. **Expected:** Points increased by 100
5. **Verify in Customer Management → Search → View customer**
6. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 6.3: Points NOT Accumulated (Walk-in Guest)
1. Complete sale with Walk-in Guest (option 4)
2. **Expected:** Points shown on receipt but not stored
3. **Verify in phpMyAdmin:**
   - sales table: loyalty_points_earned has value ✅
   - sales table: customer_id is NULL ✅
   - No customer record updated ✅
4. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 7: CUSTOMER SEGMENTATION

### ☐ Test 7.1: View Segments Report
1. Select: `2. Customer Management`
2. Select: `7. Customer Segments Report`
3. **Expected:** See breakdown of VIP/Premium/Regular/New customers
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 7.2: VIP Customer Verification
1. In Customer Management
2. Select: `5. View VIP Customers`
3. **Expected:** See customers with total_purchases ≥ $20,000
4. **Verify:** Check if any customer shown has less than $20,000
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 7.3: Loyalty Points Leaderboard
1. In Customer Management
2. Select: `6. View Loyalty Points Leaderboard`
3. **Expected:** See top 20 customers sorted by loyalty_points (descending)
4. **Verify:** Top customer has highest points
5. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 8: REPORTS & ANALYTICS

### ☐ Test 8.1: Today's Sales Report
1. Select: `5. Reports & Analytics`
2. Select: `1. Sales Reports → 1. Today's Sales`
3. **Expected:** See today's sales summary (may be 0 if no sales today)
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 8.2: Customer Analytics
1. In Reports & Analytics
2. Select appropriate option for customer analytics
3. **Expected:** See customer segment distribution, revenue by segment
4. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 9: AI FEATURES

### ☐ Test 9.1: Product Recommendations
1. Select: `7. AI Features`
2. Select: `1. Product Recommendations`
3. Enter customer ID (use any existing customer)
4. **Expected:** See top 10 recommended products with scores
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 9.2: Cross-Sell Suggestions
1. In AI Features
2. Select: `5. Cross-Sell Suggestions`
3. Enter product ID: `1` (Dior Lady Dior Bag)
4. **Expected:** See products frequently bought together
5. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 10: ROLE-BASED PERMISSIONS

### ☐ Test 10.1: Admin Login
1. Logout from superadmin
2. Login as: `faris_admin` / `Admin@123`
3. **Expected:** See Admin dashboard (8 options)
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 10.2: Store Manager Login
1. Logout
2. Login as: `danil_manager` / `Manager@123`
3. **Expected:** See Store Manager dashboard (7 options, NO User Management)
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 10.3: Sales Associate Login
1. Logout
2. Login as: `bilqis_sales` / `Sales@123`
3. **Expected:** See Sales Associate dashboard (5 options)
4. **Expected:** Only Customer Management (view only), Sales Processing, Low Stock (view only), AI Recommendations, Change Password
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 10.4: Sales Associate Restrictions
1. Login as Sales Associate
2. Try to access User Management (should not exist in menu)
3. In Customer Management → Should be VIEW ONLY
4. **Expected:** Cannot add/edit/delete customers (except Walk-in Member during sale)
5. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 11: ERROR HANDLING

### ☐ Test 11.1: Empty Cart Checkout
1. Login and go to Sales Processing
2. Select: `4. Checkout` (without adding items)
3. **Expected:** ❌ "Cannot checkout with empty cart"
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 11.2: Insufficient Stock
1. Add item to cart
2. Product ID: `1`, Quantity: `999999`
3. **Expected:** ❌ "Insufficient stock! Available: [X] units"
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 11.3: Insufficient Payment
1. Add item to cart (total ~$100)
2. Proceed to checkout
3. Enter payment: `50` (less than total)
4. **Expected:** ❌ "Insufficient payment amount. Short by: $[amount]"
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 11.4: Duplicate Email (Customer)
1. In Customer Management
2. Select: `3. Add New Customer`
3. Use email that already exists (e.g., `testcustomer@email.com`)
4. **Expected:** ❌ "Email already registered"
5. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 12: WALK-IN CUSTOMER COMPREHENSIVE TEST

### ☐ Test 12.1: Walk-in Member with Email
1. Start new sale → Add item
2. Checkout → Option `3. Walk-in Member`
3. Name: `Member With Email`
4. Phone: `1112223333`
5. Email: `member@test.com`
6. Complete sale
7. **Expected:**
   - ✅ Customer created with provided email
   - ✅ Points earned and accumulated
   - ✅ Customer can be searched later
8. **Verify:** Search for customer by email
9. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 12.2: Walk-in Member without Email
1. Start new sale → Add item
2. Checkout → Option `3. Walk-in Member`
3. Name: `Member No Email`
4. Phone: `4445556666`
5. Email: (press Enter, leave empty)
6. **Expected:** 
   - ✅ Auto-generated email shown: `walkin_[timestamp]@guest.com`
   - ✅ Customer created
7. Complete sale
8. **Verify:** Search customer by phone → Should find with auto-email
9. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 12.3: Walk-in Guest (NULL customer_id)
1. Start new sale → Add item (e.g., $120 perfume)
2. Checkout → Option `4. Walk-in Guest`
3. **Expected:** "No loyalty points will be accumulated"
4. Complete payment
5. **Expected:** Receipt shows:
   - "Walk-in Guest"
   - "Points calculated: 120"
   - "(Not accumulated - no customer record)"
6. **CRITICAL VERIFICATION in phpMyAdmin:**
   - Open sales table
   - Find the latest sale
   - Check customer_id column → Should be **NULL** ✅
   - Check loyalty_points_earned → Should have value (120) ✅
7. **Result:** ☐ PASS / ☐ FAIL

**⚠️ THIS IS THE MOST CRITICAL TEST! Verify NULL is stored correctly!**

---

## TEST SECTION 13: DATABASE TRIGGER VERIFICATION

### ☐ Test 13.1: Trigger Updates Customer (Registered)
1. Check customer points BEFORE sale (e.g., Test Customer = 0 points)
2. Complete sale with that customer (total = $500)
3. Check customer points AFTER sale
4. **Expected:** 
   - total_purchases increased by $500
   - loyalty_points increased by 500
   - last_purchase_date updated to today
5. **Verify in phpMyAdmin:**
   - customers table → find customer → check fields updated
6. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 13.2: Trigger Skips Walk-in Guest
1. Complete sale with Walk-in Guest (option 4)
2. **Expected:** No customer record modified (customer_id is NULL)
3. **Verify in phpMyAdmin:**
   - sales table → customer_id = NULL ✅
   - No error in MySQL logs ✅
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 13.3: Customer Segment Auto-Upgrade
1. Use Test Customer (current total_purchases = $500)
2. Complete another sale for $100
3. **Expected:** 
   - total_purchases = $600
   - customer_segment still 'Regular' (threshold is $500)
4. Complete more sales to reach $5,000
5. **Expected:** customer_segment auto-upgrades to 'Premium'
6. **Verify:** Check customer record → segment changed
7. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 14: STOCK MANAGEMENT

### ☐ Test 14.1: Stock Reduces After Sale
1. Check product stock BEFORE sale (e.g., product_id 1)
2. Complete sale with 2 units of that product
3. Check product stock AFTER sale
4. **Expected:** stock_quantity reduced by 2
5. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 14.2: Low Stock Alert Triggers
1. Find a product with low stock (stock ≤ reorder_level)
2. Select: `6. Low Stock Alerts` from main menu
3. **Expected:** See that product in the alert list
4. **Result:** ☐ PASS / ☐ FAIL

---

## TEST SECTION 15: SESSION & NAVIGATION

### ☐ Test 15.1: Back Navigation
1. Navigate into any module (e.g., Customer Management)
2. Select: `0. Back to Main Menu`
3. **Expected:** Return to role-based dashboard
4. **Result:** ☐ PASS / ☐ FAIL

---

### ☐ Test 15.2: Logout
1. From dashboard, select: `0. Logout`
2. Confirm: `yes`
3. **Expected:** 
   - ✅ "Logged out successfully"
   - Session cleared
   - Return to main menu
4. **Result:** ☐ PASS / ☐ FAIL

---

## 📊 FINAL TEST MATRIX

**After completing all tests, fill this out:**

| Test Section | Total Tests | Passed | Failed |
|--------------|-------------|--------|--------|
| 1. Authentication | 4 | ☐ | ☐ |
| 2. User Management | 3 | ☐ | ☐ |
| 3. Customer Management | 3 | ☐ | ☐ |
| 4. Inventory | 3 | ☐ | ☐ |
| 5. Sales (4 Customer Types) | 4 | ☐ | ☐ |
| 6. Loyalty Points | 3 | ☐ | ☐ |
| 7. Trigger Verification | 3 | ☐ | ☐ |
| 8. Stock Management | 2 | ☐ | ☐ |
| 9. Session | 2 | ☐ | ☐ |
| **TOTAL** | **27** | ☐ | ☐ |

**Success Rate:** _____%

---

## ✅ SIGN-OFF

**If all tests pass:**

✅ System is **PRODUCTION READY**
✅ Safe for **ACADEMIC SUBMISSION**
✅ Ready for **LIVE DEPLOYMENT**

**If any test fails:**

❌ Review the failed test
❌ Check error messages
❌ Verify database import was successful
❌ Contact support if issue persists

---

**Test Completed By:** _______________  
**Date:** _______________  
**Signature:** _______________

---

## 📝 NOTES / ISSUES FOUND

_Write any issues or observations here:_

---

**Manual testing ensures real-world functionality beyond automated tests!** 🎯
