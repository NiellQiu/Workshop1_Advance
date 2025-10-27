# 📖 Complete System Flow Guide with Examples

**Designer Retail Management System**  
**Interactive User Guide with Step-by-Step Examples**

---

## 🎯 Table of Contents

1. [System Login Flow](#1-system-login-flow)
2. [Sales Associate Workflow](#2-sales-associate-workflow)
3. [Store Manager Workflow](#3-store-manager-workflow)
4. [Admin Workflow](#4-admin-workflow)
5. [Superadmin Workflow](#5-superadmin-workflow)
6. [AI Features Usage](#6-ai-features-usage)
7. [Error Handling Examples](#7-error-handling-examples)
8. [Common Tasks Quick Reference](#8-common-tasks-quick-reference)

---

## 1. System Login Flow

### **Step 1: Start the Application**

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

**📝 User Input Guide:**
- **Valid Input:** Numbers 1-2 only
- **Example:** Type `1` and press Enter
- **What happens if you enter wrong input:**
  ```
  ⚠️  Please enter a valid number between 1 and 2
  💡 Example: 1 or 2
  ```

---

### **Step 2: Enter Login Credentials**

```
Username: superadmin
Password: ********** (characters hidden for security)

Login successful! Welcome, System Administrator
Role: Superadmin

Press Enter to continue...
```

**📝 Login Input Guide:**

**Username:**
- **Format:** Letters, numbers, underscore only
- **Length:** 3-50 characters
- **Examples:** `superadmin`, `emma_sales`, `admin01`
- **Invalid Examples:** `ab`, `user@name`, `this-is-way-too-long-username`

**Password:**
- **Security:** Characters are hidden as you type
- **Requirements:** 
  - Minimum 8 characters
  - Must have: uppercase, lowercase, digit, special character
- **Example:** `Admin@123`, `MyPass123!`

**❌ Common Login Errors:**

```
Error: Invalid username or password
⚠️  Account is locked due to multiple failed login attempts
   → Please contact administrator or wait 30 minutes

Error: Username and password cannot be empty
⚠️  Please enter both username and password

Error: Invalid username format
💡 Username must be 3-50 alphanumeric characters or underscore
```

---

## 2. Sales Associate Workflow

### **Complete Sales Transaction Example**

#### **Step 1: Access Sales Menu**

```
========================================
   SALES ASSOCIATE DASHBOARD
========================================
1. Process Sales
2. View Products
0. Logout
========================================
Enter your choice: 1
```

**📝 Input:** `1` (Number only)

---

#### **Step 2: Sales Processing Menu**

```
========== SALES PROCESSING ==========
1. Add Item to Cart (by Barcode)
2. Add Item to Cart (by ID)
3. View Cart
4. Remove Item from Cart
5. Update Item Quantity
6. Apply Percentage Discount
7. Apply Fixed Discount
8. Apply Coupon
9. Checkout
10. Clear Cart
0. Back to Main Menu
=======================================
Enter your choice: 1
```

**📝 Input:** `1` (Add by barcode)

---

#### **Step 3: Scan Product Barcode**

```
Scan/Enter Barcode: DIOR-PERF-001
Quantity: 2

Product added to cart successfully!
```

**📝 Barcode Input Guide:**
- **Format:** Letters, numbers, hyphens
- **Length:** 8-50 characters
- **Examples:** 
  - ✅ `DIOR-PERF-001` (Miss Dior Perfume)
  - ✅ `DIOR-BAG-005` (Saddle Bag)
  - ✅ `8901234567890` (Numeric barcode)

**❌ Invalid Barcode Examples:**
```
Barcode: abc
⚠️  Invalid barcode format
💡 Barcode must be 8-50 alphanumeric characters or hyphens
💡 Examples: DIOR-PERF-001, 8901234567890

Barcode: DIOR-XXX-999
⚠️  Error: Product not found with barcode: DIOR-XXX-999
💡 Please check the barcode and try again
```

**📝 Quantity Input Guide:**
- **Valid Range:** 1 to 10,000
- **Format:** Whole numbers only
- **Examples:** `1`, `5`, `10`

**❌ Invalid Quantity Examples:**
```
Quantity: abc
⚠️  Invalid input! Please enter NUMBERS ONLY.
💡 Example: 5

Quantity: -5
⚠️  Please enter a valid number between 1 and 10000
💡 Example: 1 or 10000

Quantity: 100
⚠️  Error: Insufficient stock. Available: 45
```

---

#### **Step 4: View Shopping Cart**

```
Enter your choice: 3

========== SHOPPING CART ==========
+----+--------------------------------+------------+-------+--------------+------------+--------------+
| #  | Product                        | Price      | Qty   | Subtotal     | Tax        | Total        |
+----+--------------------------------+------------+-------+--------------+------------+--------------+
| 1  | Miss Dior Eau de Parfum 100ml  | $135.00    | 2     | $270.00      | $21.60     | $291.60      |
+----+--------------------------------+------------+-------+--------------+------------+--------------+
                                                             Subtotal: $270.00
                                                             Tax: $21.60
                                                             TOTAL: $291.60
====================================
```

---

#### **Step 5: Apply Discount (Optional)**

```
Enter your choice: 8

Coupon Code: WELCOME10

Coupon applied successfully: WELCOME10 (-$27.00)

========== SHOPPING CART ==========
+----+--------------------------------+------------+-------+--------------+------------+--------------+
| #  | Product                        | Price      | Qty   | Subtotal     | Tax        | Total        |
+----+--------------------------------+------------+-------+--------------+------------+--------------+
| 1  | Miss Dior Eau de Parfum 100ml  | $135.00    | 2     | $270.00      | $21.60     | $291.60      |
+----+--------------------------------+------------+-------+--------------+------------+--------------+
                                                             Subtotal: $270.00
                                                             Discount: -$27.00
                                                             Tax: $21.60
                                                             TOTAL: $264.60
====================================
```

**📝 Coupon Input Guide:**
- **Format:** Uppercase letters and numbers
- **Examples:** 
  - ✅ `WELCOME10` (10% off over $100)
  - ✅ `SAVE50` ($50 off over $200)
  - ✅ `VIP20` (20% off over $500)

**❌ Invalid Coupon Examples:**
```
Coupon: EXPIRED123
⚠️  Error: Coupon is not valid for current date
💡 Please check the coupon validity period

Coupon: LOWVALUE
⚠️  Error: Minimum purchase amount not met. Required: $200.00
💡 Current cart total: $150.00

Coupon: MAXUSED
⚠️  Error: Coupon usage limit exceeded
```

---

#### **Step 6: Checkout and Payment**

```
Enter your choice: 9

========== SHOPPING CART ==========
[Cart display showing total: $264.60]

Payment Method:
1. Cash
2. Card
3. Mobile
4. Check
Select: 2

Payment Amount: 264.60
```

**📝 Payment Input Guide:**
- **Format:** Decimal number
- **Valid Examples:**
  - ✅ `264.60` (exact amount)
  - ✅ `270.00` (more than total)
  - ✅ `300` (will calculate change)

**❌ Invalid Payment Examples:**
```
Payment Amount: 200
⚠️  Error: Insufficient payment.
   Required: $264.60
   Provided: $200.00
💡 Please enter at least $264.60

Payment Amount: abc
⚠️  Invalid input! Please enter a DECIMAL NUMBER.
💡 Examples: 10.50, 100.00, 2500.99

Payment Amount: -50
⚠️  Amount must be between $0.00 and $999999.99
💡 Example: 100.50 or 1500.75
```

---

#### **Step 7: Receipt Generated**

```
✓ SALE COMPLETED SUCCESSFULLY!
Sale Number: SALE20241027143021
Change: $5.40
Loyalty Points Earned: 264

========================================
      Designer Retail Store
           SALES RECEIPT
========================================
Sale Number: SALE20241027143021
Date: 2024-10-27 14:30:21
Cashier: Emma Johnson
========================================
Miss Dior Eau de Parfum 100ml
  2 x $135.00 = $291.60
========================================
Subtotal:                    $270.00
Discount:                    -$27.00
Tax:                          $21.60
========================================
TOTAL:                       $264.60
Payment:                     $270.00
Change:                        $5.40
========================================
Loyalty Points Earned: 264
========================================
     Thank you for shopping with us!
========================================
```

---

## 3. Store Manager Workflow

### **Inventory Management Example**

#### **Step 1: Check Low Stock Alerts**

```
========================================
    STORE MANAGER DASHBOARD
========================================
1. Inventory Management
2. View Sales
3. Reports
4. Low Stock Alerts
0. Logout
========================================
Enter your choice: 4

⚠ LOW STOCK ALERTS ⚠
===================
+------+-----------------+--------------------------------+-----------------+-------+---------+----------------------+
| ID   | Barcode         | Product                        | Category        | Stock | Reorder | Supplier             |
+------+-----------------+--------------------------------+-----------------+-------+---------+----------------------+
| 12   | DIOR-BAG-012    | Lady Dior Mini Bag - Red       | Handbags        | 4     | 2       | Dior Boutique Paris  |
| 27   | DIOR-PERF-011   | Joy by Dior Eau de Parfum      | Fragrances      | 8     | 10      | Parfums Christian    |
+------+-----------------+--------------------------------+-----------------+-------+---------+----------------------+
⚠ Total Low Stock Items: 2
```

---

#### **Step 2: Restock Product**

```
Enter your choice: 1 (Inventory Management)
Then: 5 (Restock Product)

Enter Product ID: 27
Quantity to add: 50
Notes: Monthly restock - October

Stock updated successfully!

Product: Joy by Dior Eau de Parfum
Previous Stock: 8
Added: 50
New Stock: 58
```

**📝 Restock Input Guide:**

**Product ID:**
- **Format:** Positive integer
- **Examples:** `1`, `27`, `45`
- **❌ Invalid:** `abc`, `-5`, `999999`

**Quantity:**
- **Range:** 1 to 10,000
- **Examples:** `10`, `50`, `100`

**Notes:**
- **Optional** but recommended
- **Examples:**
  - "Monthly restock"
  - "Urgent reorder due to high demand"
  - "Inventory audit adjustment"

---

## 4. Admin Workflow

### **User Management Example**

#### **Step 1: Create New User**

```
========================================
      ADMIN DASHBOARD
========================================
1. User Management
2. Inventory Management
3. Sales Processing
4. Reports
5. Low Stock Alerts
0. Logout
========================================
Enter your choice: 1

========== USER MANAGEMENT ==========
1. View All Users
2. Create New User
3. Update User
4. Delete User
5. Reset User Password
0. Back to Main Menu
=====================================
Enter your choice: 2
```

---

#### **Step 2: Enter New User Details**

```
Username: sophia_sales
Password: ********** (hidden)
Email: sophia@diorstore.com
Full Name: Sophia Williams

Select Role:
1. Superadmin
2. Admin
3. Sales Associate
4. Store Manager
Role: 3

User created successfully!
```

**📝 User Creation Input Guide:**

**Username:**
- **Format:** 3-50 alphanumeric or underscore
- **✅ Valid:** `sophia_sales`, `john123`, `store_mgr01`
- **❌ Invalid:** `ab`, `user@name`, `has space`

```
Username: ab
⚠️  Error: Invalid username format (3-50 alphanumeric characters)
💡 Examples: john_doe, sales01, manager_smith
```

**Email:**
- **Format:** Valid email address
- **✅ Valid:** `sophia@diorstore.com`, `admin@company.com`
- **❌ Invalid:** `notanemail`, `missing@`, `@nodomain.com`

```
Email: notanemail
⚠️  Error: Invalid email format
💡 Example: user@domain.com
```

**Password:**
- **Requirements:**
  - Minimum 8 characters
  - At least 1 uppercase letter
  - At least 1 lowercase letter
  - At least 1 digit
  - At least 1 special character

```
Password: weak
⚠️  Password must be at least 8 characters long

Password: password123
⚠️  Password must contain at least one uppercase letter

Password: Password123
⚠️  Password must contain at least one special character

Password: Pass@123
✓ Password meets all requirements
```

---

## 5. Superadmin Workflow

### **Complete System Management**

```
========================================
    SUPERADMIN DASHBOARD
========================================
1. User Management (All Roles)
2. Inventory Management (Full Access)
3. Sales Processing
4. Reports (All Reports)
5. Low Stock Alerts
0. Logout
========================================
```

**Superadmin can:**
- ✅ Create/manage ALL user types (including other Superadmins)
- ✅ Access ALL system functions
- ✅ View ALL data
- ✅ Modify system settings
- ✅ Reset any user password
- ✅ Activate/deactivate users

---

## 6. AI Features Usage

### **AI Feature 1: Smart Product Recommendations**

```
========== AI SMART RECOMMENDATIONS ==========

For Customer: Sophia Anderson (VIP)
Based on purchase history and similar customers:

+------+--------------------------------+-------+----------------------------------+
| Rank | Product                        | Score | Reason                           |
+------+--------------------------------+-------+----------------------------------+
| 1    | Dior Addict Lipstick 999       | 9.2   | Often bought with handbags       |
| 2    | DiorSoStellaire1 Sunglasses    | 8.7   | Similar VIP customers purchased  |
| 3    | Miss Dior Perfume 100ml        | 8.3   | Trending in your segment         |
| 4    | Dior Silk Scarf                | 7.9   | Complements recent purchases     |
| 5    | J'Dior Slingback Pumps         | 7.5   | Frequently viewed together       |
+------+--------------------------------+-------+----------------------------------+

💡 Add these to cart for cross-selling opportunities!
```

---

### **AI Feature 2: Inventory Forecasting**

```
========== AI INVENTORY FORECAST ==========

Product: Sauvage Eau de Toilette 100ml

Current Stock: 55 units
📊 7-Day Forecast: 12 units
📊 30-Day Forecast: 52 units
📊 90-Day Forecast: 158 units

Recommendation: ORDER 50 UNITS
Urgency: MEDIUM ⚠️
Confidence: 87%
Predicted Stockout: 45 days

Optimal Order Quantity: 50 units
Reorder Point: When stock reaches 20 units

💡 Place order by: November 5, 2024
```

---

### **AI Feature 3: Sales Trend Analysis**

```
========== SALES TREND ANALYSIS ==========

Period: September 2024

Average Daily Sales: $8,450
Growth Rate: +12.5% vs August 📈
Trend: INCREASING ⬆️
Volatility: LOW (Stable)
Next Month Prediction: $285,000

📊 Peak Shopping Times:
   Saturday 2-4 PM: 35% of weekly sales
   Friday 11 AM-1 PM: 22% of weekly sales
   Thursday 3-5 PM: 18% of weekly sales

👥 Customer Segments Performance:
   VIP: 15% of customers → 45% of revenue
   Premium: 25% of customers → 35% of revenue
   Regular: 40% of customers → 18% of revenue
   New: 20% of customers → 2% of revenue

🎯 Top Performing Products:
   1. Lady Dior Medium Bag: 45 units, $247,500
   2. Sauvage EDT 100ml: 178 units, $21,360
   3. Miss Dior EDP 100ml: 156 units, $21,060

💡 Recommendations:
   ✓ Increase VIP customer engagement
   ✓ Schedule more staff on weekend afternoons
   ✓ Stock up on top 3 products
```

---

## 7. Error Handling Examples

### **Input Validation Examples**

#### **Example 1: Empty Input**
```
Enter your choice: [press Enter without typing]

⚠️  Input cannot be empty. Please try again.
Enter your choice: _
```

#### **Example 2: Wrong Data Type**
```
Quantity: abc

⚠️  Invalid input! Please enter NUMBERS ONLY.
💡 Example: 5
Quantity: _
```

#### **Example 3: Out of Range**
```
Enter your choice: 99

⚠️  Please enter a valid number between 1 and 5
💡 Example: 1 or 5
Enter your choice: _
```

#### **Example 4: Special Characters**
```
Barcode: @#$%

⚠️  Invalid barcode format
💡 Barcode must be 8-50 alphanumeric characters or hyphens
💡 Examples: DIOR-PERF-001, 8901234567890
Barcode: _
```

---

### **Database Error Handling**

```
⚠️  Error: Database not connected
💡 Please ensure XAMPP MySQL is running
💡 Check connection settings in config.ini

⚠️  Error: Cannot connect to database
💡 Verify MySQL is started in XAMPP
💡 Check database credentials
```

---

### **Business Logic Errors**

```
⚠️  Error: Insufficient stock. Current: 5, Requested: 10
💡 Please reduce quantity or check inventory

⚠️  Error: Cannot delete your own account
💡 Please ask another administrator

⚠️  Session expired due to inactivity. Please login again.
💡 Auto-logout after 2 minutes for security
```

---

## 8. Common Tasks Quick Reference

### **Quick Task 1: Process a Simple Sale**
```
1. Login → Enter credentials
2. Choose "1. Process Sales"
3. Choose "1. Add Item (Barcode)"
4. Enter barcode: DIOR-PERF-001
5. Enter quantity: 1
6. Choose "3. View Cart" (verify)
7. Choose "9. Checkout"
8. Select payment method: 2 (Card)
9. Enter amount: [total shown]
10. Receipt printed! ✓
```

**⏱️ Time:** 2-3 minutes

---

### **Quick Task 2: Check and Restock Low Items**
```
1. Login as Store Manager/Admin
2. Choose "4. Low Stock Alerts" or "5. Low Stock Alerts"
3. Note products that need restocking
4. Choose "1. Inventory Management"
5. Choose "5. Restock Product"
6. Enter Product ID
7. Enter quantity to add
8. Enter notes (optional)
9. Restocked! ✓
```

**⏱️ Time:** 1-2 minutes per product

---

### **Quick Task 3: Create New Employee**
```
1. Login as Admin/Superadmin
2. Choose "1. User Management"
3. Choose "2. Create New User"
4. Enter username (e.g., john_sales)
5. Enter strong password
6. Enter email
7. Enter full name
8. Select role (usually 3 for Sales Associate)
9. User created! ✓
```

**⏱️ Time:** 2-3 minutes

---

### **Quick Task 4: Generate Sales Report**
```
1. Login (any role with report access)
2. Choose "4. Reports"
3. Choose report type:
   - "1. Sales Summary" for revenue analysis
   - "5. Daily Sales" for specific date
   - "7. Product Performance" for best sellers
4. Enter date range (if required)
   Format: YYYY-MM-DD
   Example: 2024-10-01
5. Report displayed! ✓
```

**⏱️ Time:** 1 minute

---

## 🎯 HCI (Human-Computer Interaction) Features

### **Clear Visual Indicators**
- ✅ `✓` - Success
- ⚠️ `⚠️` - Warning/Attention needed
- ❌ `❌` - Error
- 💡 `💡` - Helpful hint/example
- 📊 `📊` - Data/Statistics
- 🎯 `🎯` - Goal/Target
- 📈 `📈` - Increasing trend
- 📉 `📉` - Decreasing trend

### **Input Prompts Always Show:**
1. **What to enter** - Clear label
2. **Format expected** - Example shown on error
3. **Valid range** - Min and max values
4. **Error explanation** - What went wrong
5. **How to fix** - Example of correct input

### **User-Friendly Features:**
- ✅ Auto-trimming of whitespace
- ✅ Case-insensitive where appropriate
- ✅ Helpful error messages
- ✅ Example inputs on every error
- ✅ Clear success confirmations
- ✅ Progress indicators
- ✅ Formatted currency ($)
- ✅ Formatted dates (YYYY-MM-DD)
- ✅ Table views for easy reading

---

## 📚 System Behavior Reference

### **Session Management**
- ⏰ **Auto-logout:** 2 minutes of inactivity
- 🔒 **Account lock:** 5 failed login attempts
- 🔐 **Password hidden:** Asterisks while typing
- 📝 **Activity logged:** All actions tracked

### **Data Entry Rules**
- **Numbers:** Whole numbers or decimals as appropriate
- **Text:** Letters, numbers, spaces allowed
- **Barcodes:** Alphanumeric + hyphens
- **Emails:** Must have @ and domain
- **Dates:** YYYY-MM-DD format only
- **Currency:** Decimal format (e.g., 100.50)

### **System Limits**
- **Max cart items:** 100
- **Max quantity per item:** 10,000
- **Min password length:** 8 characters
- **Max username length:** 50 characters
- **Session timeout:** 120 seconds
- **Login attempts:** 5 max

---

## 🎓 Tips for Best User Experience

### **For Sales Associates:**
1. Keep barcodes handy and clean
2. Double-check quantities before checkout
3. Verify customer information for discounts
4. Print receipt for every transaction
5. Clear cart between customers

### **For Store Managers:**
1. Check low stock alerts daily
2. Review inventory reports weekly
3. Schedule restocking during off-peak hours
4. Monitor sales trends for staffing
5. Verify physical stock matches system

### **For Admins:**
1. Create users with strong passwords
2. Review activity logs regularly
3. Deactivate unused accounts
4. Update product information promptly
5. Train new users on system

### **For Everyone:**
1. Logout when leaving workstation
2. Don't share login credentials
3. Report errors immediately
4. Keep system updated
5. Follow security guidelines

---

**📞 Need Help?**
- Check error messages - they contain solutions!
- Look for 💡 hints after errors
- Review this guide for examples
- Contact system administrator
- Check QUICK_START.md for quick reference

---

**Status:** ✅ **Complete System Flow Guide Ready**  
**Last Updated:** 2025-10-27  
**Version:** 2.0 (Enhanced HCI)
