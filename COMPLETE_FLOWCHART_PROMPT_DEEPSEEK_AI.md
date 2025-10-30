# 🤖 DEEPSEEK AI - COMPLETE SYSTEM FLOWCHARTS
## Designer Retail Management System - Comprehensive Flowchart Generation

**Tool:** https://chat.deepseek.com  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Purpose:** System Analysis & Design Documentation - Academic Review

---

## 📋 HOW TO USE THIS PROMPT

1. **Open DeepSeek AI**: https://chat.deepseek.com
2. **Copy the entire prompt below** (from "PROMPT STARTS HERE" to "PROMPT ENDS HERE")
3. **Paste it into the DeepSeek chat interface**
4. **Submit the prompt**
5. **DeepSeek will generate detailed flowcharts in Mermaid diagram syntax**
6. **Copy the Mermaid code and render it** using:
   - https://mermaid.live (online editor)
   - VS Code with Mermaid extension
   - GitHub Markdown (supports Mermaid)

---

## 🚀 PROMPT STARTS HERE

---

I need you to create comprehensive, detailed flowcharts for my **Designer Retail Management System** that I'm submitting for academic review. This is a complete C++ retail management system with MySQL database, 7 core modules, 118+ functions, and AI-powered features.

**IMPORTANT CONTEXT FOR ACADEMIC DOCUMENTATION:**

This system is used for:
- **Academic Project**: System Analysis and Design course
- **Target Users**: Luxury retail store (Designer brand products - Dior, etc.)
- **Technology Stack**: 
  - Backend: C++ (MySQL Connector/C++)
  - Database: MySQL 8.0
  - Architecture: Modular, object-oriented design
  - Security: SHA-256 password hashing, SQL injection prevention (prepared statements)
  - Features: Loyalty points, customer segmentation, AI recommendations

**CRITICAL SYSTEM FEATURES TO HIGHLIGHT IN FLOWCHARTS:**

1. **4 Customer Types in Sales Processing** (VERY IMPORTANT - NEW FEATURE):
   - Option 1: Existing Customer (search & select)
   - Option 2: New Customer (quick add & register)
   - Option 3: **Walk-in Member** (quick registration, earns loyalty points, gets customer ID)
   - Option 4: **Walk-in Guest** (anonymous, customer_id = NULL, no points stored)

2. **Automatic Database Updates** (Trigger-based):
   - Trigger: `after_sale_update_customer` fires AFTER INSERT on sales
   - **NULL-safe**: `IF customer_id IS NOT NULL` then update customer
   - Updates: total_purchases, loyalty_points, last_purchase_date
   - Calls stored procedure: `auto_update_customer_segment`

3. **Customer Segmentation** (Automatic):
   - VIP: >= $20,000 total purchases
   - Premium: >= $5,000
   - Regular: >= $500
   - New: < $500
   - At-Risk: No purchase in 90+ days

4. **Loyalty Points System**:
   - Calculation: 1 point per $1 spent (FLOOR function)
   - Storage: `sales.loyalty_points_earned` (per transaction)
   - Accumulation: `customers.loyalty_points` (lifetime total, updated by trigger)
   - Walk-in guests: Points calculated but NOT stored (customer_id = NULL)

5. **Security Features**:
   - Password hashing: SHA-256 (64-character hash)
   - Account lockout: After 5 failed login attempts
   - Prepared statements: All SQL queries use parameter binding (no SQL injection)
   - Session timeout: 120 seconds of inactivity
   - Activity logging: All critical actions logged

---

## TASK: Generate Flowcharts Using Mermaid Syntax

Please create **14 detailed flowcharts** in **Mermaid diagram syntax** for the following processes. Use proper flowchart shapes:
- `[Rectangle]` for processes
- `{Diamond}` for decisions
- `[(Database)]` for database operations
- `[/Input-Output/]` for I/O operations

---

### FLOWCHART 1: COMPLETE SYSTEM ARCHITECTURE & MAIN FLOW

Create a flowchart showing the complete system from startup to shutdown, including:

- Application launch
- Database connection initialization (MySQL Connector/C++)
- Read `config.ini` file (DB_HOST, DB_PORT, DB_USER, DB_PASSWORD, DB_NAME)
- Connection error handling (retry option, display helpful error messages)
- Main welcome screen display
- Main menu (Login, Exit)
- User chooses login → Route to Flowchart 2 (Authentication)
- After successful login → Route to role-based dashboard:
  - **Superadmin Dashboard**: 8 menu options (User Mgmt, Customer Mgmt, Inventory, Sales, Reports, Low Stock, AI Features, Change Password, Logout)
  - **Admin Dashboard**: 8 options (same as Superadmin)
  - **Store Manager Dashboard**: 7 options (no User Management)
  - **Sales Associate Dashboard**: 5 options (Sales, Customer View-only, Low Stock View, AI Recommendations, Change Password, Logout)
- Menu selection loops back to dashboard
- Session timeout check (120 seconds idle → auto-logout)
- User selects Logout → Clear session → Return to main screen
- User selects Exit → Close database connection → Display goodbye → END

**Include error handling:**
- Database connection failures
- Config file missing
- Invalid menu choices

---

### FLOWCHART 2: USER AUTHENTICATION & LOGIN (SECURITY FOCUS)

Create a detailed flowchart showing the complete login process with security features:

**Process Steps:**

1. Display login screen (username + password fields)
2. Get username input → Validate not empty
3. Get password input (hidden characters) → Validate not empty
4. **Hash password using SHA-256**: `password_hash = SHA2(entered_password, 256)`
5. Execute SQL query:
   ```sql
   SELECT user_id, username, password_hash, full_name, email, role, 
          is_active, failed_login_attempts, last_login
   FROM users
   WHERE username = ? AND is_active = TRUE
   ```
   (Use prepared statement with parameter binding)

6. **Decision: User found?**
   - NO → Log failed attempt to `login_attempts` table → Display "Invalid credentials" → Retry or return
   - YES → Continue

7. **Decision: Account active (is_active = TRUE)?**
   - NO → Display "Account deactivated" → Log attempt → END
   - YES → Continue

8. **Decision: Password hash matches?**
   - NO → 
     - Increment `failed_login_attempts` counter
     - **Decision: failed_login_attempts >= 5?**
       - YES → Lock account (SET is_active = FALSE) → Display "Account locked" → END
       - NO → Display error + remaining attempts → Retry
   - YES → Continue

9. Reset failed_login_attempts to 0
10. Update last_login = NOW()
11. Log successful login to `activity_logs` and `login_attempts`
12. Create session object (user_id, username, full_name, role, login_time)
13. Display "Welcome {full_name}! Role: {role}"
14. Route to role-based dashboard

**Highlight:**
- SHA-256 password hashing (never store plain text)
- Account lockout mechanism (5 failed attempts)
- Activity logging (audit trail)
- Prepared statements (SQL injection prevention)

---

### FLOWCHART 3: USER MANAGEMENT MODULE (CRUD OPERATIONS)

Create a flowchart for user management with these subprocesses:

**Main Menu:**
1. View All Users
2. Add New User
3. Update User
4. Delete User (Soft Delete)
5. Unlock User Account
6. View Login History
7. Search Users
0. Back

**Focus on "Add New User" subprocess:**

1. Check permission (only Superadmin/Admin)
2. Get username → Validate (no spaces, not empty)
3. Check uniqueness:
   ```sql
   SELECT COUNT(*) FROM users WHERE username = ?
   ```
4. **Decision: Username exists?** → YES: Error, retry | NO: Continue
5. Get full name → Validate not empty
6. Get email → Validate format (contains @ and .)
7. Check email uniqueness
8. Get role selection (Admin, Store Manager, Sales Associate)
9. Get password → Validate length >= 8
10. Get password confirmation → Validate matches
11. **Hash password: SHA2(password, 256)**
12. INSERT into users table with prepared statement
13. Log activity: `INSERT INTO activity_logs (user_id, activity_type, description)`
14. Display success with new user_id
15. Return to menu

**Highlight:**
- Password strength validation
- Email format validation
- Unique constraint checking
- SHA-256 hashing before storage
- Activity logging

---

### FLOWCHART 4: CUSTOMER MANAGEMENT MODULE

Create a flowchart focusing on customer operations:

**Main Menu:**
1. View All Customers (with segment, loyalty points, total purchases)
2. Add New Customer
3. Update Customer
4. Search Customers
5. View VIP Customers
6. Loyalty Points Leaderboard
7. Customer Segments Report
8. Customer Purchase History

**Focus on "Add New Customer" subprocess:**

1. Get name → Validate not empty
2. Get email → Validate format
3. Check email uniqueness:
   ```sql
   SELECT COUNT(*) FROM customers WHERE email = ?
   ```
4. **Decision: Email exists?** → YES: Show existing customer, return | NO: Continue
5. Get phone number
6. Get address (optional)
7. Execute INSERT:
   ```sql
   INSERT INTO customers 
   (name, email, phone, address, customer_segment, total_purchases, loyalty_points, created_at)
   VALUES (?, ?, ?, ?, 'New', 0.00, 0, NOW())
   ```
8. Get new customer_id (LAST_INSERT_ID)
9. Log activity
10. Display success:
    ```
    Customer ID: {id}
    Initial Segment: New
    Initial Points: 0
    ```

**Show "View Loyalty Points Leaderboard" subprocess:**

1. Execute query:
   ```sql
   SELECT customer_id, name, loyalty_points, customer_segment, total_purchases
   FROM customers
   ORDER BY loyalty_points DESC
   LIMIT 20
   ```
2. Display formatted leaderboard:
   ```
   Rank | Name              | Points  | Segment | Purchases
   🥇 1 | Sophia Anderson   | 45,230  | VIP     | $45,230.00
   🥈 2 | Michael Chen      | 38,950  | VIP     | $38,950.00
   ...
   ```

---

### FLOWCHART 5: INVENTORY MANAGEMENT MODULE

Create a flowchart for inventory operations:

**Main Menu:**
1. View All Products
2. Add New Product
3. Update Product
4. Update Stock Quantity
5. Search Products
6. Stock Report
7. Low Stock Items
8. Stock Movement History

**Focus on "Update Stock Quantity" subprocess:**

1. Get product_id
2. Query product:
   ```sql
   SELECT product_id, product_name, stock_quantity, reorder_level
   FROM products WHERE product_id = ?
   ```
3. **Decision: Product exists?** → NO: Error, return | YES: Continue
4. Display current stock details
5. Show transaction type menu:
   - 1. Stock In (add)
   - 2. Stock Out (remove)
   - 3. Stock Adjustment (set exact)
6. Get transaction type
7. Get quantity
8. **Decision: Transaction type?**
   - **Stock In**: new_stock = current + quantity
   - **Stock Out**: 
     - **Decision: quantity > current_stock?** → YES: Error | NO: new_stock = current - quantity
   - **Stock Adjustment**: new_stock = quantity
9. Execute UPDATE:
   ```sql
   UPDATE products SET stock_quantity = ? WHERE product_id = ?
   ```
10. Log transaction:
    ```sql
    INSERT INTO inventory_transactions
    (product_id, transaction_type, quantity, reason, performed_by, transaction_date)
    VALUES (?, ?, ?, ?, ?, NOW())
    ```
11. **Decision: new_stock <= reorder_level?** → YES: Display alert | NO: Continue
12. Log activity
13. Display success

**Show "Low Stock Items" subprocess:**

1. Query low stock:
   ```sql
   SELECT product_id, product_name, stock_quantity, reorder_level,
          (reorder_level - stock_quantity) as deficit
   FROM products
   WHERE stock_quantity <= reorder_level AND is_active = TRUE
   ORDER BY deficit DESC
   ```
2. **Decision: Any results?** → NO: "All stock adequate" | YES: Display alert table
3. Show restock recommendations

---

### FLOWCHART 6: SALES PROCESSING MODULE - COMPLETE CHECKOUT (MOST IMPORTANT!)

This is the **MOST CRITICAL FLOWCHART** - show the complete checkout flow with all 4 customer options:

**Main Menu:**
1. Add Item to Cart
2. View Cart
3. Remove Item from Cart
4. **Checkout** ⭐ (focus here)
5. Clear Cart

**DETAILED CHECKOUT FLOW:**

**PART A: Shopping Cart**

1. Initialize empty cart: `cart = [], cart_total = 0.00`
2. User selects "Add Item to Cart"
3. Get product_id or barcode
4. Query product:
   ```sql
   SELECT product_id, product_name, price, stock_quantity, is_active
   FROM products
   WHERE (product_id = ? OR barcode = ?) AND is_active = TRUE
   ```
5. **Decision: Product found?** → NO: Error | YES: Continue
6. Get quantity
7. **Decision: quantity <= stock_quantity?** → NO: "Insufficient stock" | YES: Continue
8. Add to cart, update cart_total
9. Display "Added to cart"
10. Loop back to Sales menu

**PART B: CHECKOUT - CUSTOMER SELECTION (CRITICAL SECTION!)**

User selects "Checkout"

11. **Decision: Cart empty?** → YES: Error, return | NO: Continue
12. Display cart summary (items, subtotal)
13. **CRITICAL: Display 4 customer options:**
    ```
    ========== SELECT CUSTOMER ==========
    💡 TIP: Link customers to track loyalty points!

    1. 🔍 Existing Customer (Search/Select)
       → Earn loyalty points
       → Track purchase history

    2. ➕ New Customer (Quick Add)
       → Create customer account
       → Start earning points immediately

    3. 👤 Walk-in Member (Quick Register) ⭐ NEW!
       → Customer wants loyalty points tracked
       → Capture basic info (name, phone, email)
       → Earn points from this purchase
       → Get customer ID for future visits

    4. 👥 Walk-in Guest (Anonymous)
       → No customer record needed
       → No points earned
       → Faster checkout
    =====================================
    ```

14. Get customer_choice (1-4)

**OPTION 1: Existing Customer**

15a. Prompt search term
16a. Query:
     ```sql
     SELECT customer_id, name, email, phone, customer_segment, loyalty_points
     FROM customers
     WHERE name LIKE ? OR email LIKE ? OR phone LIKE ?
     ```
17a. Display results
18a. User selects customer
19a. Set `customer_id = selected_id`
20a. Display selected customer info
21a. **→ JUMP TO PAYMENT PROCESSING**

**OPTION 2: New Customer**

15b. Get name, email, phone, address
16b. Validate inputs
17b. Check email uniqueness
18b. INSERT into customers:
     ```sql
     INSERT INTO customers (name, email, phone, address, customer_segment, total_purchases, loyalty_points)
     VALUES (?, ?, ?, ?, 'New', 0.00, 0, NOW())
     ```
19b. Get new customer_id
20b. Log activity
21b. Display "Customer created! ID: {id}"
22b. Set `customer_id = new_id`
23b. **→ JUMP TO PAYMENT PROCESSING**

**OPTION 3: Walk-in Member (NEW!) ⭐**

15c. Display "Walk-in Member Registration"
16c. Prompt: "Customer Name: "
17c. Get name
18c. **Decision: Name empty?**
      - YES → Display "Name required. Proceeding as walk-in guest" → Set `customer_id = 0` → JUMP TO PAYMENT
      - NO → Continue
19c. Prompt: "Phone Number: "
20c. Get phone
21c. Prompt: "Email (optional): "
22c. Get email
23c. **Decision: Email provided?**
      - NO → Generate auto-email: `"walkin_" + timestamp + "@guest.com"`
      - YES → Use provided email
24c. INSERT into customers:
     ```sql
     INSERT INTO customers (name, email, phone, address, customer_segment, total_purchases, loyalty_points, remarks)
     VALUES (?, ?, ?, 'Walk-in member', 'New', 0.00, 0, 'Walk-in member registration', NOW())
     ```
25c. Get new customer_id
26c. Display success:
     ```
     ✅ Walk-in member registered!
     Customer ID: {id}
     Name: {name}
     ✓ Customer will earn loyalty points!
     ✓ Provide this ID for future visits: {id}
     ```
27c. Set `customer_id = new_id`
28c. **→ JUMP TO PAYMENT PROCESSING**

**OPTION 4: Walk-in Guest (Anonymous)**

15d. Display "Walk-in Guest (Anonymous)"
16d. Set `customer_id = 0` (will be NULL in database)
17d. Display confirmation:
     ```
     ✓ Proceeding without customer record
     ⚠️  No loyalty points will be accumulated
     ⚠️  Purchase will be anonymous
     ```
18d. **→ JUMP TO PAYMENT PROCESSING**

**PART C: PAYMENT PROCESSING (All 4 options converge here)**

19. Calculate totals:
    ```
    subtotal = sum of cart items
    discount_amount = 0.00
    tax_rate = 8.0%
    tax_amount = (subtotal - discount) × 0.08
    total_amount = subtotal - discount + tax
    loyalty_points_earned = FLOOR(total_amount)
    ```

20. Display order summary
21. **Decision: customer_id = 0?**
    - YES → Display "⚠️ Points shown but won't be stored (anonymous)"
    - NO → Display "✅ Customer will earn {points} points"

22. Select payment method (Cash, Card, Mobile, Check)
23. Get payment_amount
24. **Decision: payment_amount >= total_amount?** → NO: Error | YES: Continue
25. Calculate change (if Cash)

26. **BEGIN DATABASE TRANSACTION**

27. Generate unique sale_number: `"SALE-" + YYYYMMDD + "-" + random(4 digits)`

28. **CRITICAL INSERT into sales:**
    ```sql
    INSERT INTO sales 
    (customer_id, sale_number, user_id, subtotal, discount_amount, tax_amount,
     total_amount, payment_method, payment_amount, change_amount, 
     loyalty_points_earned, sale_status, created_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'COMPLETED', NOW())
    ```
    **IMPORTANT:** 
    - If `customer_id = 0`: Use `setNull()` to store NULL
    - If `customer_id > 0`: Store the actual ID

29. Get new sale_id (LAST_INSERT_ID)

30. **FOR EACH item in cart:**
    ```sql
    INSERT INTO sale_items (sale_id, product_id, product_name, quantity, unit_price, line_total)
    VALUES (?, ?, ?, ?, ?, ?)
    
    UPDATE products SET stock_quantity = stock_quantity - ? WHERE product_id = ?
    
    INSERT INTO inventory_transactions
    (product_id, transaction_type, quantity, reason, reference_id, performed_by)
    VALUES (?, 'SALE', ?, CONCAT('Sale #', sale_number), ?, ?, NOW())
    ```

31. **AUTOMATIC TRIGGER FIRES: `after_sale_update_customer`**
    ```sql
    -- Trigger logic (executed automatically by MySQL):
    IF NEW.customer_id IS NOT NULL THEN
      -- Update customer totals
      UPDATE customers SET
        total_purchases = (SELECT SUM(total_amount) FROM sales 
                          WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'),
        loyalty_points = (SELECT SUM(loyalty_points_earned) FROM sales 
                         WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'),
        last_purchase_date = NOW()
      WHERE customer_id = NEW.customer_id;
      
      -- Call stored procedure
      CALL auto_update_customer_segment(NEW.customer_id);
    ELSE
      -- customer_id IS NULL (walk-in guest): Skip all updates ✅
      -- No customer record modified
    END IF;
    ```

32. **COMMIT TRANSACTION**

33. Log activity:
    ```sql
    INSERT INTO activity_logs (user_id, activity_type, description)
    VALUES (?, 'SALE_COMPLETED', CONCAT('Sale: ', sale_number))
    ```

34. **Decision: customer_id != 0?**
    - YES → Fetch updated customer data:
      ```sql
      SELECT name, customer_segment, loyalty_points, total_purchases
      FROM customers WHERE customer_id = ?
      ```
    - NO → Skip

35. **Display Receipt:**
    ```
    ========================================
             SALES RECEIPT
    ========================================
    Sale Number: {sale_number}
    Date: {date_time}
    Cashier: {cashier_name}
    
    Customer: {name OR "Walk-in Guest"}
    Segment: {segment OR "N/A"}
    ----------------------------------------
    ITEMS:
    {cart items list}
    ----------------------------------------
    Subtotal:               ${subtotal}
    Discount:               ${discount}
    Tax (8%):               ${tax}
    ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    TOTAL:                  ${total}
    
    Payment: {method}
    Paid:                   ${payment_amount}
    Change:                 ${change}
    
    🎁 LOYALTY POINTS EARNED: {points}
    ```

36. **Decision: customer_id != 0?**
    - YES → Display customer summary:
      ```
      ----------------------------------------
      CUSTOMER INFORMATION
      ----------------------------------------
      Total Lifetime Points: {loyalty_points}
      Lifetime Purchases: ${total_purchases}
      Current Tier: {customer_segment}
      
      💡 You earned {points_earned} points!
      ```
    - NO → Display:
      ```
      ----------------------------------------
      ⚠️ ANONYMOUS PURCHASE
      Points calculated: {points_earned}
      (Not accumulated - no customer record)
      ```

37. Display thank you message
38. Clear cart
39. **Decision: Customer segment changed?**
    - YES → Display "🎉 Upgraded to {new_segment}!"
    - NO → Continue
40. Return to Sales menu

**KEY HIGHLIGHTS FOR THIS FLOWCHART:**
- ✅ 4 distinct customer options (emphasize Walk-in Member vs Guest)
- ✅ NULL handling (customer_id = 0 → setNull() → database stores NULL)
- ✅ Automatic trigger fires after INSERT
- ✅ Trigger is NULL-safe (IF customer_id IS NOT NULL check)
- ✅ Loyalty points: calculated for all, stored only for registered customers
- ✅ Transaction safety (BEGIN, COMMIT)
- ✅ Stock reduction automatic
- ✅ Receipt shows different messages for registered vs anonymous

---

### FLOWCHART 7: REPORTS & ANALYTICS MODULE

Create a flowchart for reporting:

**Main Menu:**
1. Sales Reports (Today, Week, Month, Year, Custom)
2. Revenue Analysis
3. Inventory Reports
4. Customer Analytics
5. Employee Performance
6. Date Range Reports
7. Export to CSV

**Focus on "Sales Reports - Today" subprocess:**

1. Execute query:
   ```sql
   SELECT 
     COUNT(*) as total_transactions,
     SUM(total_amount) as total_revenue,
     AVG(total_amount) as avg_transaction,
     MIN(total_amount) as min_sale,
     MAX(total_amount) as max_sale,
     SUM(loyalty_points_earned) as points_distributed
   FROM sales
   WHERE DATE(created_at) = CURDATE() AND sale_status = 'COMPLETED'
   ```
2. Query top products:
   ```sql
   SELECT p.product_name, COUNT(*) as units_sold, SUM(si.line_total) as revenue
   FROM sale_items si
   JOIN sales s ON si.sale_id = s.sale_id
   JOIN products p ON si.product_id = p.product_id
   WHERE DATE(s.created_at) = CURDATE()
   GROUP BY p.product_id
   ORDER BY units_sold DESC
   LIMIT 10
   ```
3. Display formatted report with statistics
4. Return to menu

**Show "Customer Analytics" subprocess:**

1. Execute query:
   ```sql
   SELECT 
     customer_segment,
     COUNT(*) as customer_count,
     SUM(total_purchases) as total_revenue,
     AVG(total_purchases) as avg_per_customer,
     SUM(loyalty_points) as total_points
   FROM customers
   GROUP BY customer_segment
   ORDER BY FIELD(customer_segment, 'VIP', 'Premium', 'Regular', 'New', 'At-Risk')
   ```
2. Display segment distribution table
3. Return to menu

---

### FLOWCHART 8: LOW STOCK ALERTS

Create a simple flowchart:

1. Query low stock products:
   ```sql
   SELECT product_id, product_name, stock_quantity, reorder_level,
          (reorder_level - stock_quantity) as deficit
   FROM products
   WHERE stock_quantity <= reorder_level AND is_active = TRUE
   ORDER BY deficit DESC
   ```
2. **Decision: Any results?**
   - NO → Display "✅ All stock adequate" → END
   - YES → Continue
3. Display alert table:
   ```
   ⚠️  LOW STOCK ALERT
   
   Product              | Stock | Reorder | Deficit
   Dior Sauvage 100ml   | 2     | 15      | -13
   ...
   ```
4. Show summary statistics
5. Prompt: "Generate restock order?"
6. **Decision: User confirms?**
   - YES → Generate restock list → Display
   - NO → Skip
7. Return to dashboard

---

### FLOWCHART 9: AI FEATURES MODULE

Create a flowchart for AI features:

**Main Menu:**
1. 🎯 Product Recommendations
2. 📈 Sales Forecasting
3. 📊 Customer Behavior Analysis
4. 🔮 Demand Prediction
5. 💡 Cross-Sell Suggestions

**Focus on "Product Recommendations" subprocess:**

1. Prompt: "Enter Customer ID (or 0 for general): "
2. Get customer_id
3. **Decision: customer_id > 0?**
   - YES → Execute personalized recommendations:
     ```sql
     SELECT product_id, product_name, recommendation_score, recommendation_reason
     FROM ai_product_recommendations
     WHERE customer_id = ?
     ORDER BY recommendation_score DESC
     LIMIT 10
     ```
   - NO → Execute trending products:
     ```sql
     SELECT product_id, product_name, sales_count, trending_score
     FROM ai_trending_products
     ORDER BY trending_score DESC
     LIMIT 10
     ```
4. Display recommendations with scores and reasons
5. Return to AI menu

**Show "Cross-Sell Suggestions" subprocess:**

1. Prompt: "Product ID customer is buying: "
2. Get product_id
3. Execute query:
   ```sql
   SELECT p2.product_id, p2.product_name, p2.price,
          pa.affinity_score, pa.times_bought_together
   FROM ai_product_affinity pa
   JOIN products p2 ON pa.product_b_id = p2.product_id
   WHERE pa.product_a_id = ?
   ORDER BY affinity_score DESC
   LIMIT 5
   ```
4. Display cross-sell suggestions:
   ```
   💡 CROSS-SELL SUGGESTIONS
   
   Customer is buying: Dior Lady Dior Bag
   
   Frequently bought together:
   1. Dior Book Tote - $3,500.00
      78% of customers who bought Lady Dior also bought this
   ...
   ```
5. Return to AI menu

---

### FLOWCHART 10: CHANGE PASSWORD (SECURITY)

Create a flowchart for password change:

1. Display "Change Password" screen
2. Prompt: "Current Password: " (hidden)
3. Get current_password
4. Hash entered password: `entered_hash = SHA2(current_password, 256)`
5. Query:
   ```sql
   SELECT password_hash FROM users WHERE user_id = ?
   ```
6. **Decision: entered_hash = stored_hash?**
   - NO → Display "❌ Incorrect current password" → Log failed attempt → END
   - YES → Continue
7. Prompt: "New Password (min 8 chars): " (hidden)
8. Get new_password
9. **Decision: length >= 8?** → NO: Error, retry | YES: Continue
10. **Decision: new_password = current_password?** → YES: Error "Must be different" | NO: Continue
11. Prompt: "Confirm New Password: " (hidden)
12. Get confirm_password
13. **Decision: new_password = confirm_password?** → NO: Error, retry | YES: Continue
14. Hash new password: `new_hash = SHA2(new_password, 256)`
15. UPDATE:
    ```sql
    UPDATE users SET password_hash = ?, updated_at = NOW()
    WHERE user_id = ?
    ```
16. Log activity:
    ```sql
    INSERT INTO activity_logs (user_id, activity_type, description)
    VALUES (?, 'PASSWORD_CHANGED', 'User changed password')
    ```
17. Display "✅ Password changed successfully!"
18. Return to dashboard

**Highlight:**
- Current password verification
- New password strength validation
- SHA-256 hashing
- Confirmation matching
- Activity logging

---

### FLOWCHART 11: LOGOUT PROCESS

Create a simple logout flowchart:

1. Display confirmation: "⚠️ Logout? (yes/no)"
2. Get confirmation
3. **Decision: User confirms?**
   - NO → "Logout cancelled" → Return to dashboard
   - YES → Continue
4. Log logout:
   ```sql
   INSERT INTO activity_logs (user_id, activity_type, description)
   VALUES (?, 'LOGOUT', 'User logged out')
   ```
5. Clear session:
   ```
   session.user_id = NULL
   session.username = NULL
   session.full_name = NULL
   session.role = NULL
   ```
6. Display goodbye message:
   ```
   ========================================
     LOGGED OUT SUCCESSFULLY
   ========================================
   Thank you, {full_name}!
   Session Duration: {duration}
   👋 Goodbye!
   ========================================
   ```
7. Clear screen
8. Return to main welcome screen (loop back to system start)

---

### FLOWCHART 12: DATABASE TRIGGER - AUTOMATIC CUSTOMER UPDATE (CRITICAL!)

Create a flowchart showing the trigger logic:

**TRIGGER:** `after_sale_update_customer`  
**EVENT:** AFTER INSERT ON sales  
**FOR EACH ROW:**

1. **TRIGGER FIRES** (automatically after INSERT into sales)
2. Get NEW.customer_id from inserted sale record
3. Get NEW.total_amount
4. Get NEW.loyalty_points_earned
5. **CRITICAL DECISION: NEW.customer_id IS NOT NULL?**

**Branch A: customer_id IS NULL (Walk-in Guest)**

6a. Log: "Walk-in guest sale detected - skipping customer updates"
7a. **DO NOTHING** (skip all customer updates)
8a. END trigger ✅

**Branch B: customer_id IS NOT NULL (Registered Customer)**

6b. Calculate new total_purchases:
    ```sql
    SET @new_total = (
      SELECT COALESCE(SUM(total_amount), 0)
      FROM sales
      WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'
    )
    ```
7b. Calculate new loyalty_points:
    ```sql
    SET @new_points = (
      SELECT COALESCE(SUM(loyalty_points_earned), 0)
      FROM sales
      WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'
    )
    ```
8b. UPDATE customers table:
    ```sql
    UPDATE customers
    SET total_purchases = @new_total,
        loyalty_points = @new_points,
        last_purchase_date = NOW()
    WHERE customer_id = NEW.customer_id
    ```
9b. Call stored procedure:
    ```sql
    CALL auto_update_customer_segment(NEW.customer_id)
    ```
10b. END trigger ✅

**KEY HIGHLIGHTS:**
- ✅ NULL-safe design (IF customer_id IS NOT NULL check)
- ✅ Walk-in guests (NULL) → No customer updates
- ✅ Registered customers → Automatic totals + points accumulation
- ✅ Calls segmentation procedure
- ✅ Updates last_purchase_date

---

### FLOWCHART 13: STORED PROCEDURE - CUSTOMER SEGMENTATION

Create a flowchart for the stored procedure:

**PROCEDURE:** `auto_update_customer_segment(p_customer_id INT)`

1. **PROCEDURE CALLED** (from trigger or manual)
2. INPUT: p_customer_id (INT)
3. Get customer's total_purchases:
   ```sql
   SELECT total_purchases INTO @total
   FROM customers
   WHERE customer_id = p_customer_id
   ```
4. **Decision: @total >= 20000?**
   - YES → 
     - SET segment = 'VIP'
     - SET remark = CONCAT('⭐ VIP Customer - Lifetime: $', FORMAT(@total, 2), '. Priority service.')
     - GOTO UPDATE_CUSTOMER
   - NO → Continue

5. **Decision: @total >= 5000?**
   - YES →
     - SET segment = 'Premium'
     - SET remark = CONCAT('💎 Premium Customer - Lifetime: $', FORMAT(@total, 2), '. Exclusive previews.')
     - GOTO UPDATE_CUSTOMER
   - NO → Continue

6. **Decision: @total >= 500?**
   - YES →
     - SET segment = 'Regular'
     - SET remark = CONCAT('✅ Regular Customer - Lifetime: $', FORMAT(@total, 2), '. Valued member.')
     - GOTO UPDATE_CUSTOMER
   - NO → Continue

7. SET segment = 'New'
8. SET remark = CONCAT('🆕 New Customer - Welcome to our loyalty program!')

**UPDATE_CUSTOMER:**

9. Execute UPDATE:
   ```sql
   UPDATE customers
   SET customer_segment = segment,
       remarks = remark,
       updated_at = NOW()
   WHERE customer_id = p_customer_id
   ```

10. **Decision: Segment changed from previous?**
    - YES → Log segment change:
      ```sql
      INSERT INTO activity_logs (user_id, activity_type, description)
      VALUES (NULL, 'SEGMENT_UPDATED', 
              CONCAT('Customer ', p_customer_id, ' upgraded to ', segment))
      ```
    - NO → Skip logging

11. RETURN (end procedure)

**Segmentation Thresholds:**
- ✅ VIP: >= $20,000
- ✅ Premium: >= $5,000
- ✅ Regular: >= $500
- ✅ New: < $500

---

### FLOWCHART 14: ERROR HANDLING & RECOVERY

Create a flowchart for error handling:

**ERROR OCCURS** in any module

1. Catch exception
2. **Decision: Error type?**

**Database Connection Error:**

3a. Display "❌ Database connection lost"
4a. Display "Attempting to reconnect..."
5a. FOR i = 1 TO 3 (3 retry attempts):
    - Wait 2 seconds
    - Attempt reconnection
    - **Decision: Reconnected?**
      - YES → Display "✅ Reconnected" → Continue operation
      - NO → Continue loop
6a. **Decision: All retries failed?**
    - YES → Display "❌ Could not reconnect. Please restart." → Force exit
    - NO → (already reconnected in loop)

**SQL Execution Error:**

3b. Log error:
    ```sql
    INSERT INTO error_logs (user_id, error_type, error_message, query, timestamp)
    VALUES (?, 'SQL_ERROR', ?, ?, NOW())
    ```
4b. Display user-friendly error:
    ```
    ❌ An error occurred while processing your request.
    Error Code: {code}
    💡 TIP: Please try again or contact support
    ```
5b. Rollback any pending transactions:
    ```sql
    ROLLBACK;
    ```
6b. Return to previous menu

**Input Validation Error:**

3c. Display specific error message
4c. Highlight invalid field
5c. Prompt user to correct
6c. Loop back to input prompt

**File I/O Error:**

3d. Display error with file path
3d. Suggest fixes (check permissions, disk space)
4d. Offer retry or cancel
5d. **Decision: User chooses?**
    - Retry → Loop back to file operation
    - Cancel → Return to menu

**Unexpected Error:**

3e. Log full error details (stack trace)
4e. Display generic error: "An unexpected error occurred"
5e. Offer: "Return to main menu or exit?"
6e. **Decision: Critical error?**
    - YES → Force logout → Exit application
    - NO → Return to main menu (safe state)

**KEY HIGHLIGHTS:**
- ✅ Graceful error handling
- ✅ Connection retry mechanism
- ✅ Transaction rollback on errors
- ✅ User-friendly error messages
- ✅ Error logging for debugging

---

## ADDITIONAL REQUIREMENTS FOR MERMAID DIAGRAMS:

Please generate the flowcharts using **Mermaid flowchart syntax** with these specifications:

1. **Use proper Mermaid shapes:**
   ```
   [Rectangle] - Process/action
   {Diamond} - Decision point
   [(Database)] - Database operation
   [/Parallelogram/] - Input/Output
   ((Circle)) - Start/End points
   ```

2. **Include annotations** for critical points:
   - Security features (SHA-256, prepared statements)
   - NULL safety (customer_id checks)
   - Automatic triggers
   - Transaction boundaries

3. **Use descriptive labels** on decision branches (YES/NO, TRUE/FALSE)

4. **Color coding** (if possible):
   - Green for successful paths
   - Red for error paths
   - Blue for database operations
   - Orange for decisions

5. **Include SQL snippets** in process boxes where relevant (use backticks or code blocks)

---

## FINAL DELIVERABLE:

Please generate all **14 flowcharts** in **Mermaid diagram syntax**, formatted so I can:
1. Copy-paste each diagram into https://mermaid.live to render
2. Include in my system documentation
3. Use for academic project review and analysis

**Focus especially on:**
- Flowchart 6 (Sales Processing) - MOST IMPORTANT with 4 customer options
- Flowchart 12 (Database Trigger) - Show NULL-safe logic
- Flowchart 2 (Authentication) - Show security features

These flowcharts will be used for **academic review** in my System Analysis and Design course, so please make them:
- **Comprehensive** - covering all steps
- **Professional** - suitable for academic submission
- **Clear** - easy to understand for professors and reviewers
- **Technically accurate** - matching the actual implementation

Thank you! Please start generating the Mermaid flowchart code for all 14 flowcharts.

---

## 🚀 PROMPT ENDS HERE

---

**After submitting this prompt to DeepSeek AI, you will receive Mermaid diagram code that you can:**

1. Copy and paste into https://mermaid.live
2. Export as SVG/PNG images
3. Include in your documentation
4. Present in your academic review

**DeepSeek will generate professional, detailed flowcharts perfect for system analysis and design documentation!** 🎓
