# 🎨 ERASER.IO AI - COMPLETE SYSTEM FLOWCHARTS
## Designer Retail Management System - Comprehensive Flowchart Prompt

**Tool:** https://www.eraser.io/ai  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Purpose:** System Analysis & Design Documentation

---

## 📋 HOW TO USE THIS PROMPT

1. **Copy the entire prompt below** (from "PROMPT STARTS HERE" to "PROMPT ENDS HERE")
2. **Open Eraser.io AI**: https://www.eraser.io/ai
3. **Paste the prompt** into the text box
4. **Click "Generate"**
5. **Eraser AI will create beautiful, professional flowcharts**

**Note:** You can generate all flowcharts at once, or paste them one at a time for better control.

---

## 🚀 PROMPT STARTS HERE

---

Create comprehensive, professional flowcharts for a Designer Retail Management System. This system manages luxury retail operations with 7 core modules, 118+ functions, AI features, and handles customer loyalty, inventory, sales, and employee management.

Generate detailed flowcharts for ALL the following processes. Use proper flowchart symbols: rectangles for processes, diamonds for decisions, parallelograms for input/output, cylinders for databases, and arrows for flow direction.

---

# FLOWCHART 1: COMPLETE SYSTEM ARCHITECTURE & MAIN FLOW

**Title:** "Designer Retail Management System - Main System Architecture"

Show the complete system flow from startup to shutdown:

**START**: Application Launch

↓

Initialize Database Connection Pool (MySQL 8.0)
- Read config.ini file
- Parse database credentials (host, port, user, password, db_name)
- Establish connection using MySQL Connector/C++

↓

**DECISION**: Database connection successful?
- **NO**: 
  - Display error: "❌ Database connection failed: [error message]"
  - Show tips: "Check XAMPP MySQL is running, Verify config.ini settings"
  - **DECISION**: Retry connection?
    - YES: Loop back to connection attempt
    - NO: Exit application (END)
- **YES**: Continue

↓

Display success message: "✅ Database connected to: designer_retail_db"

↓

Clear console screen

↓

Display main welcome screen:
```
========================================
  DESIGNER RETAIL MANAGEMENT SYSTEM
========================================
```

↓

Display main menu:
1. 🔐 Login
2. ❌ Exit

↓

Get user input (1-2)

↓

**DECISION**: User choice?
- **Choice 1**: Proceed to USER AUTHENTICATION FLOW (see Flowchart 2)
- **Choice 2**: 
  - Close database connection
  - Display "👋 Thank you for using DRMS. Goodbye!"
  - END

↓

[After successful login from Flowchart 2]

↓

**DECISION**: User role?
- **Superadmin**: Display Superadmin Dashboard (8 menu options)
  1. User Management
  2. Customer Management  
  3. Inventory Management
  4. Sales Processing
  5. Reports & Analytics
  6. Low Stock Alerts
  7. 🤖 AI Features
  8. 🔑 Change Password
  0. Logout
  
- **Admin**: Display Admin Dashboard (8 menu options)
  1. User Management
  2. Customer Management
  3. Inventory Management
  4. Sales Processing
  5. Reports & Analytics
  6. Low Stock Alerts
  7. 🤖 AI Features
  8. 🔑 Change Password
  0. Logout

- **Store Manager**: Display Store Manager Dashboard (7 options)
  1. Customer Management
  2. Inventory Management
  3. Sales Processing
  4. Reports & Analytics
  5. Low Stock Alerts
  6. 🤖 AI Features
  7. 🔑 Change Password
  0. Logout

- **Sales Associate**: Display Sales Associate Dashboard (5 options)
  1. Customer Management (View only)
  2. Sales Processing
  3. Low Stock Alerts (View only)
  4. 🤖 Product Recommendations
  5. 🔑 Change Password
  0. Logout

↓

Get user menu choice

↓

**DECISION**: Route to module based on choice
- **1**: User Management Module (Flowchart 3)
- **2**: Customer Management Module (Flowchart 4)
- **3**: Inventory Management Module (Flowchart 5)
- **4**: Sales Processing Module (Flowchart 6)
- **5**: Reports & Analytics Module (Flowchart 7)
- **6**: Low Stock Alerts (Flowchart 8)
- **7**: AI Features Module (Flowchart 9)
- **8**: Change Password (Flowchart 10)
- **0**: Logout (Flowchart 11)

↓

[User performs actions in selected module]

↓

Return to role-based dashboard (loop)

↓

**DECISION**: Session timeout (120 seconds idle)?
- **YES**: 
  - Display "⏰ Session expired due to inactivity"
  - Log activity: INSERT INTO activity_logs (user_id, activity_type='SESSION_TIMEOUT')
  - Clear session
  - Return to main welcome screen
- **NO**: Continue

---

# FLOWCHART 2: USER AUTHENTICATION & LOGIN PROCESS

**Title:** "User Authentication Flow - SHA-256 Secured Login"

**START**: User selects "Login" from main menu

↓

Clear screen

↓

Display login header:
```
========================================
           🔐 USER LOGIN
========================================
```

↓

Prompt: "Enter Username: "

↓

Get username input (store in variable: entered_username)

↓

**DECISION**: Username is empty?
- **YES**: 
  - Display error: "❌ Username cannot be empty"
  - Loop back to username prompt
- **NO**: Continue

↓

Prompt: "Enter Password: " (hide characters as user types)

↓

Get password input (store in variable: entered_password)

↓

**DECISION**: Password is empty?
- **YES**:
  - Display error: "❌ Password cannot be empty"
  - Loop back to password prompt
- **NO**: Continue

↓

Hash entered password using SHA-256 algorithm:
```
hashed_password = SHA2(entered_password, 256)
```

↓

Execute SQL query:
```sql
SELECT 
  user_id,
  username,
  password_hash,
  full_name,
  email,
  role,
  is_active,
  failed_login_attempts,
  last_login
FROM users
WHERE username = ? AND is_active = TRUE
```

↓

**DECISION**: User found in database?
- **NO**:
  - Log failed attempt:
    ```sql
    INSERT INTO login_attempts 
    (username, ip_address, success, attempt_time)
    VALUES (?, ?, FALSE, NOW())
    ```
  - Display error: "❌ Invalid username or password"
  - Pause 2 seconds (prevent brute force)
  - **DECISION**: Retry login?
    - YES: Loop back to username prompt
    - NO: Return to main menu
- **YES**: Continue

↓

**DECISION**: Is account active (is_active = TRUE)?
- **NO**:
  - Display error: "❌ Your account has been deactivated. Please contact your administrator."
  - Log attempt:
    ```sql
    INSERT INTO login_attempts 
    (username, ip_address, success, attempt_time)
    VALUES (?, ?, FALSE, NOW())
    ```
  - Pause 2 seconds
  - Return to main menu (END this flow)
- **YES**: Continue

↓

**DECISION**: Password hash matches stored password_hash?
- **NO**:
  - Increment failed login attempts:
    ```sql
    UPDATE users 
    SET failed_login_attempts = failed_login_attempts + 1
    WHERE user_id = ?
    ```
  - Log failed attempt:
    ```sql
    INSERT INTO login_attempts 
    (user_id, username, ip_address, success)
    VALUES (?, ?, ?, FALSE)
    ```
  - **DECISION**: failed_login_attempts >= 5?
    - **YES**:
      - Lock account:
        ```sql
        UPDATE users 
        SET is_active = FALSE
        WHERE user_id = ?
        ```
      - Display error: "❌ Account locked due to too many failed login attempts. Contact your administrator."
      - END this flow
    - **NO**:
      - Display error: "❌ Invalid username or password"
      - Display warning: "⚠️ Attempts remaining: {5 - failed_login_attempts}"
      - Pause 2 seconds
      - Loop back to username prompt
- **YES**: Continue

↓

Reset failed login attempts:
```sql
UPDATE users 
SET failed_login_attempts = 0,
    last_login = NOW()
WHERE user_id = ?
```

↓

Log successful login:
```sql
INSERT INTO activity_logs 
(user_id, activity_type, description, ip_address)
VALUES (?, 'LOGIN_SUCCESS', 'User logged in successfully', ?)
```

↓

Log successful login attempt:
```sql
INSERT INTO login_attempts 
(user_id, username, ip_address, success)
VALUES (?, ?, ?, TRUE)
```

↓

Create user session object:
- session.user_id = user_id
- session.username = username
- session.full_name = full_name
- session.email = email
- session.role = role
- session.login_time = NOW()
- session.last_activity = NOW()

↓

Clear screen

↓

Display success message:
```
✅ Login Successful!
Welcome, {full_name}!
Role: {role}
```

↓

Pause 2 seconds (show welcome message)

↓

**DECISION**: Route to dashboard based on role
- **Superadmin**: Navigate to Superadmin Dashboard
- **Admin**: Navigate to Admin Dashboard
- **Store Manager**: Navigate to Store Manager Dashboard
- **Sales Associate**: Navigate to Sales Associate Dashboard

↓

**END** (return to main system flow)

---

# FLOWCHART 3: USER MANAGEMENT MODULE

**Title:** "User Management - CRUD Operations & Security"

**START**: User selects "User Management" from main dashboard

↓

**DECISION**: User has permission (role = Superadmin OR Admin)?
- **NO**:
  - Display error: "❌ Access Denied. You do not have permission to access User Management."
  - Log unauthorized attempt:
    ```sql
    INSERT INTO activity_logs 
    (user_id, activity_type, description)
    VALUES (?, 'ACCESS_DENIED', 'Unauthorized User Management access attempt')
    ```
  - Return to dashboard (END)
- **YES**: Continue

↓

Clear screen

↓

Display User Management Menu:
```
========================================
       👥 USER MANAGEMENT
========================================
💡 TIP: Manage system users and permissions

1. 👁️  View All Users
2. ➕ Add New User
3. ✏️  Update User
4. 🗑️  Delete User (Soft Delete)
5. 🔓 Unlock User Account
6. 📊 View Login History
7. 🔍 Search Users
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice (1-7, 0)

↓

**DECISION**: User choice?

**CHOICE 1: View All Users**

↓

Execute query:
```sql
SELECT 
  user_id,
  username,
  full_name,
  email,
  role,
  is_active,
  failed_login_attempts,
  last_login,
  created_at
FROM users
WHERE is_active = TRUE
ORDER BY role, full_name
```

↓

Display results in formatted table:
```
ID  | Username       | Full Name              | Role           | Active | Last Login
----|----------------|------------------------|----------------|--------|-------------------
1   | superadmin     | System Administrator   | Superadmin     | ✅     | 2024-10-27 10:30
2   | danil_manager  | Muhammad Danil Ikhwan  | Store Manager  | ✅     | 2024-10-27 09:15
...
```

↓

Display total: "Total users: {count}"

↓

Pause (wait for user to press Enter)

↓

Return to User Management Menu (loop)

---

**CHOICE 2: Add New User**

↓

Display "Add New User" form

↓

Prompt: "Enter Username: "

↓

Get username input

↓

**DECISION**: Username is empty OR contains spaces?
- **YES**: Display error "❌ Username required (no spaces allowed)", loop back
- **NO**: Continue

↓

Check if username already exists:
```sql
SELECT COUNT(*) FROM users WHERE username = ?
```

↓

**DECISION**: Username already exists?
- **YES**: Display error "❌ Username already taken", loop back to username
- **NO**: Continue

↓

Prompt: "Enter Full Name: "

↓

Get full name

↓

**DECISION**: Full name empty?
- **YES**: Display error "❌ Full name required", loop back
- **NO**: Continue

↓

Prompt: "Enter Email: "

↓

Get email

↓

**DECISION**: Email format valid (contains @ and .)?
- **NO**: Display error "❌ Invalid email format", loop back
- **YES**: Continue

↓

Check if email exists:
```sql
SELECT COUNT(*) FROM users WHERE email = ?
```

↓

**DECISION**: Email already exists?
- **YES**: Display error "❌ Email already registered", loop back
- **NO**: Continue

↓

Display role options:
```
Select Role:
1. Admin
2. Store Manager
3. Sales Associate
```

↓

Get role choice

↓

**DECISION**: Valid role choice (1-3)?
- **NO**: Display error "❌ Invalid choice", loop back
- **YES**: Map choice to role string

↓

Prompt: "Enter Password (min 8 characters): "

↓

Get password (hidden input)

↓

**DECISION**: Password length >= 8?
- **NO**: Display error "❌ Password must be at least 8 characters", loop back
- **YES**: Continue

↓

Prompt: "Confirm Password: "

↓

Get password confirmation

↓

**DECISION**: Passwords match?
- **NO**: Display error "❌ Passwords do not match", loop back to password
- **YES**: Continue

↓

Hash password using SHA-256:
```
password_hash = SHA2(password, 256)
```

↓

Execute INSERT query:
```sql
INSERT INTO users 
(username, password_hash, full_name, email, role, is_active, created_at)
VALUES (?, ?, ?, ?, ?, TRUE, NOW())
```

↓

**DECISION**: Insert successful?
- **NO**: Display error "❌ Failed to create user: {error}", return to menu
- **YES**: Continue

↓

Get newly created user_id:
```sql
SELECT LAST_INSERT_ID()
```

↓

Log activity:
```sql
INSERT INTO activity_logs 
(user_id, activity_type, description)
VALUES (?, 'USER_CREATED', CONCAT('New user created: ', username))
```

↓

Display success:
```
✅ User created successfully!
User ID: {new_user_id}
Username: {username}
Role: {role}
```

↓

Return to User Management Menu (loop)

---

**CHOICE 3: Update User**

↓

Prompt: "Enter User ID to update: "

↓

Get user_id

↓

Execute query:
```sql
SELECT * FROM users WHERE user_id = ?
```

↓

**DECISION**: User exists?
- **NO**: Display error "❌ User not found", return to menu
- **YES**: Continue

↓

Display current user details:
```
Current Details:
Username: {username}
Full Name: {full_name}
Email: {email}
Role: {role}
Status: {is_active ? 'Active' : 'Inactive'}
```

↓

Display update menu:
```
What would you like to update?
1. Full Name
2. Email
3. Role
4. Password
5. Activate/Deactivate
0. Cancel
```

↓

Get update choice

↓

**DECISION**: Update choice?
- **1**: Update full name → Get new name → Validate → UPDATE users SET full_name = ? WHERE user_id = ?
- **2**: Update email → Get new email → Validate → Check uniqueness → UPDATE users SET email = ? WHERE user_id = ?
- **3**: Update role → Show role menu → Get choice → UPDATE users SET role = ? WHERE user_id = ?
- **4**: Update password → Get new password → Validate → Hash → UPDATE users SET password_hash = ? WHERE user_id = ?
- **5**: Toggle status → UPDATE users SET is_active = NOT is_active WHERE user_id = ?
- **0**: Cancel → Return to menu

↓

Execute UPDATE query

↓

Log activity:
```sql
INSERT INTO activity_logs 
(user_id, activity_type, description)
VALUES (?, 'USER_UPDATED', CONCAT('User ', user_id, ' updated'))
```

↓

Display success: "✅ User updated successfully!"

↓

Return to User Management Menu (loop)

---

**CHOICE 4: Delete User (Soft Delete)**

↓

Prompt: "Enter User ID to delete: "

↓

Get user_id

↓

**DECISION**: Trying to delete self?
- **YES**: Display error "❌ You cannot delete your own account", return to menu
- **NO**: Continue

↓

Execute query:
```sql
SELECT username, full_name, role FROM users WHERE user_id = ?
```

↓

**DECISION**: User exists?
- **NO**: Display error "❌ User not found", return to menu
- **YES**: Continue

↓

Display confirmation:
```
⚠️  WARNING: Delete User?
Username: {username}
Full Name: {full_name}
Role: {role}

This will SOFT DELETE the user (can be recovered by Superadmin)

Confirm deletion? (yes/no):
```

↓

Get confirmation

↓

**DECISION**: User confirmed (typed "yes")?
- **NO**: Display "❌ Deletion cancelled", return to menu
- **YES**: Continue

↓

Execute soft delete:
```sql
UPDATE users 
SET is_active = FALSE,
    updated_at = NOW()
WHERE user_id = ?
```

↓

Log activity:
```sql
INSERT INTO activity_logs 
(user_id, activity_type, description)
VALUES (?, 'USER_DELETED', CONCAT('User ', user_id, ' soft deleted'))
```

↓

Display success:
```
✅ User deleted successfully!
Note: User account is deactivated but data is preserved.
```

↓

Return to User Management Menu (loop)

---

**CHOICE 5: Unlock User Account**

↓

Display locked users:
```sql
SELECT user_id, username, full_name, failed_login_attempts
FROM users
WHERE is_active = FALSE AND failed_login_attempts >= 5
```

↓

**DECISION**: Any locked accounts?
- **NO**: Display "ℹ️ No locked accounts found", return to menu
- **YES**: Display list

↓

Prompt: "Enter User ID to unlock: "

↓

Get user_id

↓

Execute unlock:
```sql
UPDATE users
SET is_active = TRUE,
    failed_login_attempts = 0,
    updated_at = NOW()
WHERE user_id = ?
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'ACCOUNT_UNLOCKED', CONCAT('Account unlocked for user ', user_id))
```

↓

Display success: "✅ Account unlocked successfully!"

↓

Return to User Management Menu (loop)

---

**CHOICE 6: View Login History**

↓

Display filter options:
```
View login history for:
1. All Users
2. Specific User
3. Date Range
4. Failed Attempts Only
```

↓

Get filter choice

↓

Execute appropriate query based on choice

↓

Display results in table format

↓

Return to User Management Menu (loop)

---

**CHOICE 7: Search Users**

↓

Prompt: "Enter search term (username, name, email): "

↓

Get search term

↓

Execute search:
```sql
SELECT user_id, username, full_name, email, role, is_active
FROM users
WHERE username LIKE ? 
   OR full_name LIKE ? 
   OR email LIKE ?
```

↓

Display results

↓

Return to User Management Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

Return to dashboard (END)

---

# FLOWCHART 4: CUSTOMER MANAGEMENT MODULE

**Title:** "Customer Management - Loyalty & Segmentation"

**START**: User selects "Customer Management"

↓

Clear screen

↓

Display Customer Management Menu:
```
========================================
      👥 CUSTOMER MANAGEMENT
========================================
💡 TIP: Track customers, loyalty points & segments

1. 👁️  View All Customers
2. ➕ Add New Customer
3. ✏️  Update Customer
4. 🔍 Search Customers
5. 🏆 View VIP Customers
6. 💎 View Loyalty Points Leaderboard
7. 📊 Customer Segments Report
8. 📈 Customer Purchase History
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice (1-8, 0)

↓

**DECISION**: User choice?

**CHOICE 1: View All Customers**

↓

Execute query:
```sql
SELECT 
  customer_id,
  name,
  email,
  phone,
  customer_segment,
  total_purchases,
  loyalty_points,
  last_purchase_date,
  created_at
FROM customers
ORDER BY total_purchases DESC
LIMIT 100
```

↓

Display in formatted table:
```
ID  | Name              | Segment | Total Purchases | Points | Last Purchase
----|-------------------|---------|-----------------|--------|---------------
1   | Sophia Anderson   | VIP     | $25,450.00      | 25,450 | 2024-10-25
2   | Michael Chen      | Premium | $8,200.00       | 8,200  | 2024-10-26
...
```

↓

Display summary:
```
Total Customers: {count}
VIP: {vip_count}
Premium: {premium_count}
Regular: {regular_count}
New: {new_count}
```

↓

Return to Customer Management Menu (loop)

---

**CHOICE 2: Add New Customer**

↓

Display "Add New Customer" form

↓

Prompt: "Customer Name: "

↓

Get name

↓

**DECISION**: Name is empty?
- **YES**: Display error "❌ Name required", loop back
- **NO**: Continue

↓

Prompt: "Email: "

↓

Get email

↓

**DECISION**: Email format valid?
- **NO**: Display error "❌ Invalid email", loop back
- **YES**: Continue

↓

Check if email exists:
```sql
SELECT COUNT(*) FROM customers WHERE email = ?
```

↓

**DECISION**: Email already exists?
- **YES**: Display error "❌ Email already registered", show existing customer, return to menu
- **NO**: Continue

↓

Prompt: "Phone: "

↓

Get phone

↓

Prompt: "Address (optional): "

↓

Get address

↓

Execute INSERT:
```sql
INSERT INTO customers 
(name, email, phone, address, customer_segment, total_purchases, loyalty_points, created_at)
VALUES (?, ?, ?, ?, 'New', 0.00, 0, NOW())
```

↓

Get new customer_id:
```sql
SELECT LAST_INSERT_ID()
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'CUSTOMER_CREATED', CONCAT('New customer: ', name))
```

↓

Display success:
```
✅ Customer created successfully!
Customer ID: {new_customer_id}
Name: {name}
Email: {email}
Initial Segment: New
Initial Points: 0
```

↓

Return to Customer Management Menu (loop)

---

**CHOICE 3: Update Customer**

↓

Prompt: "Enter Customer ID: "

↓

Get customer_id

↓

Execute query:
```sql
SELECT * FROM customers WHERE customer_id = ?
```

↓

**DECISION**: Customer exists?
- **NO**: Display error "❌ Customer not found", return to menu
- **YES**: Continue

↓

Display current details

↓

Display update menu:
```
Update Options:
1. Name
2. Email
3. Phone
4. Address
0. Cancel
```

↓

Get choice → Execute UPDATE → Log activity → Display success

↓

Return to Customer Management Menu (loop)

---

**CHOICE 4: Search Customers**

↓

Prompt: "Search (name, email, phone): "

↓

Get search term

↓

Execute query:
```sql
SELECT customer_id, name, email, phone, customer_segment, loyalty_points, total_purchases
FROM customers
WHERE name LIKE ? OR email LIKE ? OR phone LIKE ?
ORDER BY total_purchases DESC
```

↓

Display results

↓

**DECISION**: Results found?
- **NO**: Display "No customers found"
- **YES**: Show list

↓

Return to Customer Management Menu (loop)

---

**CHOICE 5: View VIP Customers**

↓

Execute query:
```sql
SELECT 
  customer_id,
  name,
  email,
  total_purchases,
  loyalty_points,
  last_purchase_date,
  remarks
FROM customers
WHERE customer_segment = 'VIP'
ORDER BY total_purchases DESC
```

↓

Display VIP customers with special formatting:
```
⭐⭐⭐ VIP CUSTOMERS ⭐⭐⭐

1. Sophia Anderson
   Total Purchases: $45,230.00
   Loyalty Points: 45,230
   Last Purchase: 2024-10-26
   Remarks: ⭐ VIP Customer - Priority service and exclusive access
   
...
```

↓

Display summary: "Total VIP Customers: {count}"

↓

Return to Customer Management Menu (loop)

---

**CHOICE 6: Loyalty Points Leaderboard**

↓

Execute query:
```sql
SELECT 
  customer_id,
  name,
  loyalty_points,
  customer_segment,
  total_purchases
FROM customers
ORDER BY loyalty_points DESC
LIMIT 20
```

↓

Display leaderboard:
```
🏆 LOYALTY POINTS LEADERBOARD 🏆

Rank | Customer Name      | Points  | Segment | Total Purchases
-----|--------------------|---------|---------|-----------------
🥇 1 | Sophia Anderson    | 45,230  | VIP     | $45,230.00
🥈 2 | Michael Chen       | 38,950  | VIP     | $38,950.00
🥉 3 | Emma Williams      | 28,100  | VIP     | $28,100.00
 4   | James Rodriguez    | 15,600  | Premium | $15,600.00
...
```

↓

Return to Customer Management Menu (loop)

---

**CHOICE 7: Customer Segments Report**

↓

Execute aggregation query:
```sql
SELECT 
  customer_segment,
  COUNT(*) as customer_count,
  SUM(total_purchases) as total_revenue,
  AVG(total_purchases) as avg_purchase,
  SUM(loyalty_points) as total_points
FROM customers
GROUP BY customer_segment
ORDER BY 
  FIELD(customer_segment, 'VIP', 'Premium', 'Regular', 'New', 'At-Risk')
```

↓

Display report:
```
📊 CUSTOMER SEGMENTS REPORT

Segment  | Customers | Total Revenue | Avg/Customer | Total Points
---------|-----------|---------------|--------------|-------------
VIP      | 15        | $542,300.00   | $36,153.33   | 542,300
Premium  | 28        | $298,400.00   | $10,657.14   | 298,400
Regular  | 45        | $89,750.00    | $1,994.44    | 89,750
New      | 32        | $5,280.00     | $165.00      | 5,280
At-Risk  | 0         | $0.00         | $0.00        | 0

TOTAL:   | 120       | $935,730.00   | $7,797.75    | 935,730
```

↓

Return to Customer Management Menu (loop)

---

**CHOICE 8: Customer Purchase History**

↓

Prompt: "Enter Customer ID: "

↓

Get customer_id

↓

Execute queries:
```sql
-- Customer info
SELECT name, email, customer_segment, total_purchases, loyalty_points
FROM customers WHERE customer_id = ?

-- Purchase history
SELECT 
  s.sale_id,
  s.sale_number,
  s.total_amount,
  s.loyalty_points_earned,
  s.payment_method,
  s.created_at,
  u.full_name as processed_by
FROM sales s
JOIN users u ON s.user_id = u.user_id
WHERE s.customer_id = ?
ORDER BY s.created_at DESC
LIMIT 50
```

↓

Display customer summary + purchase history table

↓

Return to Customer Management Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

Return to dashboard (END)

---

# FLOWCHART 5: INVENTORY MANAGEMENT MODULE

**Title:** "Inventory Management - Stock Control & Tracking"

**START**: User selects "Inventory Management"

↓

Display Inventory Management Menu:
```
========================================
     📦 INVENTORY MANAGEMENT
========================================
💡 TIP: Manage products and stock levels

1. 👁️  View All Products
2. ➕ Add New Product
3. ✏️  Update Product
4. 🔄 Update Stock Quantity
5. 🔍 Search Products
6. 📊 Stock Report
7. ⚠️  Low Stock Items
8. 📈 Stock Movement History
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice

↓

**DECISION**: User choice?

**CHOICE 1: View All Products**

↓

Execute query:
```sql
SELECT 
  p.product_id,
  p.product_name,
  p.barcode,
  c.category_name,
  p.price,
  p.cost,
  p.stock_quantity,
  p.reorder_level,
  p.is_active
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.is_active = TRUE
ORDER BY p.stock_quantity ASC
```

↓

Display products table:
```
ID  | Product Name          | Category    | Price      | Stock | Reorder | Status
----|-----------------------|-------------|------------|-------|---------|--------
1   | Dior Lady Dior Bag    | Bags        | $5,000.00  | 8     | 5       | ⚠️ Low
2   | Dior Book Tote        | Bags        | $3,500.00  | 15    | 10      | ✅ OK
...
```

↓

Display summary:
```
Total Products: {count}
Total Stock Value: ${total_value}
Low Stock Items: {low_stock_count}
```

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 2: Add New Product**

↓

Display categories:
```sql
SELECT category_id, category_name FROM categories ORDER BY category_name
```

↓

Prompt: "Select Category ID: "

↓

Get category_id

↓

Prompt: "Product Name: "

↓

Get product_name

↓

Prompt: "Barcode (optional): "

↓

Get barcode

↓

**DECISION**: Barcode provided AND already exists?
- **YES**: Display error "❌ Barcode already in use", loop back
- **NO**: Continue

↓

Prompt: "Price: $"

↓

Get price

↓

**DECISION**: Price valid (> 0)?
- **NO**: Display error "❌ Invalid price", loop back
- **YES**: Continue

↓

Prompt: "Cost: $"

↓

Get cost

↓

Prompt: "Initial Stock Quantity: "

↓

Get stock_quantity

↓

Prompt: "Reorder Level: "

↓

Get reorder_level

↓

Prompt: "Description (optional): "

↓

Get description

↓

Execute INSERT:
```sql
INSERT INTO products 
(category_id, product_name, barcode, description, price, cost, stock_quantity, reorder_level, is_active, created_at)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, TRUE, NOW())
```

↓

Get new product_id

↓

Log inventory transaction:
```sql
INSERT INTO inventory_transactions
(product_id, transaction_type, quantity, reason, performed_by)
VALUES (?, 'STOCK_IN', ?, 'Initial stock', ?)
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'PRODUCT_CREATED', CONCAT('New product: ', product_name))
```

↓

Display success:
```
✅ Product added successfully!
Product ID: {new_product_id}
Name: {product_name}
Price: ${price}
Initial Stock: {stock_quantity}
```

↓

**DECISION**: Stock below reorder level?
- **YES**: Display warning "⚠️ Stock is below reorder level!"
- **NO**: Continue

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 3: Update Product**

↓

Prompt: "Enter Product ID: "

↓

Get product_id

↓

Execute query:
```sql
SELECT * FROM products WHERE product_id = ?
```

↓

**DECISION**: Product exists?
- **NO**: Display error "❌ Product not found", return to menu
- **YES**: Continue

↓

Display current details

↓

Display update menu:
```
Update Options:
1. Product Name
2. Price
3. Cost
4. Barcode
5. Description
6. Category
7. Reorder Level
8. Activate/Deactivate
0. Cancel
```

↓

Get choice → Execute UPDATE → Log activity → Display success

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 4: Update Stock Quantity**

↓

Prompt: "Enter Product ID: "

↓

Get product_id

↓

Execute query:
```sql
SELECT product_id, product_name, stock_quantity, reorder_level
FROM products WHERE product_id = ?
```

↓

**DECISION**: Product exists?
- **NO**: Display error "❌ Product not found", return to menu
- **YES**: Continue

↓

Display current stock:
```
Product: {product_name}
Current Stock: {stock_quantity}
Reorder Level: {reorder_level}
```

↓

Display transaction type menu:
```
Select Transaction Type:
1. ➕ Stock In (Add stock)
2. ➖ Stock Out (Remove stock)
3. 🔄 Stock Adjustment (Set exact quantity)
```

↓

Get transaction type

↓

Prompt: "Enter Quantity: "

↓

Get quantity

↓

**DECISION**: Transaction type?

**Type 1: Stock In**

↓

New stock = current stock + quantity

↓

Execute UPDATE:
```sql
UPDATE products 
SET stock_quantity = stock_quantity + ?
WHERE product_id = ?
```

↓

Log transaction:
```sql
INSERT INTO inventory_transactions
(product_id, transaction_type, quantity, reason, performed_by, transaction_date)
VALUES (?, 'STOCK_IN', ?, 'Stock replenishment', ?, NOW())
```

---

**Type 2: Stock Out**

↓

**DECISION**: Quantity > current stock?
- **YES**: Display error "❌ Cannot remove more than available stock", return to menu
- **NO**: Continue

↓

New stock = current stock - quantity

↓

Execute UPDATE:
```sql
UPDATE products 
SET stock_quantity = stock_quantity - ?
WHERE product_id = ?
```

↓

Log transaction:
```sql
INSERT INTO inventory_transactions
(product_id, transaction_type, quantity, reason, performed_by, transaction_date)
VALUES (?, 'STOCK_OUT', ?, 'Stock removal', ?, NOW())
```

---

**Type 3: Stock Adjustment**

↓

New stock = quantity

↓

Execute UPDATE:
```sql
UPDATE products 
SET stock_quantity = ?
WHERE product_id = ?
```

↓

Log transaction:
```sql
INSERT INTO inventory_transactions
(product_id, transaction_type, quantity, reason, performed_by, transaction_date)
VALUES (?, 'ADJUSTMENT', ?, 'Stock adjustment', ?, NOW())
```

---

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'STOCK_UPDATED', CONCAT('Stock updated for product ', product_id))
```

↓

Display success:
```
✅ Stock updated successfully!
Previous Stock: {old_stock}
New Stock: {new_stock}
```

↓

**DECISION**: New stock <= reorder level?
- **YES**: Display alert "⚠️ WARNING: Stock is at or below reorder level! Consider restocking."
- **NO**: Continue

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 5: Search Products**

↓

Prompt: "Search (name, barcode, category): "

↓

Get search term

↓

Execute query:
```sql
SELECT 
  p.product_id,
  p.product_name,
  p.barcode,
  c.category_name,
  p.price,
  p.stock_quantity
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.product_name LIKE ? 
   OR p.barcode LIKE ? 
   OR c.category_name LIKE ?
```

↓

Display search results

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 6: Stock Report**

↓

Execute query:
```sql
SELECT 
  c.category_name,
  COUNT(p.product_id) as product_count,
  SUM(p.stock_quantity) as total_units,
  SUM(p.stock_quantity * p.cost) as stock_value,
  SUM(CASE WHEN p.stock_quantity <= p.reorder_level THEN 1 ELSE 0 END) as low_stock_count
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.is_active = TRUE
GROUP BY c.category_name
```

↓

Display stock report:
```
📊 STOCK REPORT BY CATEGORY

Category     | Products | Total Units | Stock Value  | Low Stock
-------------|----------|-------------|--------------|----------
Bags         | 15       | 245         | $125,400.00  | 3
Women        | 20       | 380         | $85,200.00   | 5
Men          | 12       | 290         | $68,500.00   | 2
Accessories  | 8        | 456         | $15,800.00   | 1
Shoes        | 5        | 178         | $32,100.00   | 2

TOTAL:       | 60       | 1,549       | $327,000.00  | 13
```

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 7: Low Stock Items**

↓

Execute query:
```sql
SELECT 
  p.product_id,
  p.product_name,
  p.stock_quantity,
  p.reorder_level,
  p.price,
  c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_quantity <= p.reorder_level
  AND p.is_active = TRUE
ORDER BY (p.reorder_level - p.stock_quantity) DESC
```

↓

**DECISION**: Any low stock items?
- **NO**: Display "✅ All products have adequate stock!", return to menu
- **YES**: Continue

↓

Display low stock alert:
```
⚠️  LOW STOCK ALERT ⚠️

ID  | Product Name          | Stock | Reorder | Deficit | Category
----|-----------------------|-------|---------|---------|----------
5   | Dior Sauvage Perfume  | 2     | 10      | -8      | Men
12  | Dior Lady Bag Small   | 4     | 8       | -4      | Bags
...

Total Low Stock Items: {count}
```

↓

Prompt: "Generate restock order report? (yes/no): "

↓

**DECISION**: User confirms?
- **YES**: Generate and display restock order list
- **NO**: Continue

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 8: Stock Movement History**

↓

Display filter options:
```
View stock history for:
1. All Products (Last 50 transactions)
2. Specific Product
3. Date Range
4. Transaction Type
```

↓

Get filter choice

↓

Execute appropriate query based on selection

↓

Display transaction history table

↓

Return to Inventory Management Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

Return to dashboard (END)

---

# FLOWCHART 6: SALES PROCESSING MODULE - COMPLETE CHECKOUT FLOW

**Title:** "Sales Processing - Point of Sale with 4 Customer Options"

**START**: User selects "Sales Processing"

↓

Initialize empty shopping cart:
```
cart = []
cart_total = 0.00
```

↓

Display Sales Processing Menu:
```
========================================
      💰 SALES PROCESSING
========================================
💡 TIP: Process customer purchases

1. 🛒 Add Item to Cart
2. 👁️  View Cart
3. ✏️  Remove Item from Cart
4. 💳 Checkout
5. 🗑️  Clear Cart
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice

↓

**DECISION**: User choice?

**CHOICE 1: Add Item to Cart**

↓

Prompt: "Enter Product ID or Barcode: "

↓

Get product_identifier

↓

Execute query:
```sql
SELECT 
  product_id,
  product_name,
  price,
  stock_quantity,
  is_active
FROM products
WHERE (product_id = ? OR barcode = ?)
  AND is_active = TRUE
```

↓

**DECISION**: Product found?
- **NO**: Display error "❌ Product not found or inactive", return to Sales menu
- **YES**: Continue

↓

Display product details:
```
Product: {product_name}
Price: ${price}
Available Stock: {stock_quantity}
```

↓

Prompt: "Enter Quantity: "

↓

Get quantity

↓

**DECISION**: Quantity valid (> 0)?
- **NO**: Display error "❌ Invalid quantity", loop back
- **YES**: Continue

↓

**DECISION**: Quantity <= stock_quantity?
- **NO**: Display error "❌ Insufficient stock! Available: {stock_quantity}", loop back
- **YES**: Continue

↓

**DECISION**: Product already in cart?
- **YES**: 
  - Update existing cart item: quantity += new_quantity
  - **DECISION**: Total quantity > stock?
    - **YES**: Display error "❌ Total quantity exceeds stock", revert
    - **NO**: Update cart
- **NO**: Add new item to cart

↓

Calculate line total: line_total = price × quantity

↓

Add to cart:
```
cart.push({
  product_id: product_id,
  product_name: product_name,
  price: price,
  quantity: quantity,
  line_total: line_total
})
```

↓

Update cart total: cart_total += line_total

↓

Display success:
```
✅ Added to cart:
{quantity}x {product_name} @ ${price} = ${line_total}
Cart Total: ${cart_total}
```

↓

Return to Sales Processing Menu (loop)

---

**CHOICE 2: View Cart**

↓

**DECISION**: Cart is empty?
- **YES**: Display "🛒 Cart is empty", return to menu
- **NO**: Continue

↓

Display cart contents:
```
========================================
         🛒 SHOPPING CART
========================================

Item | Product Name          | Price      | Qty | Total
-----|----------------------|------------|-----|----------
1    | Dior Lady Dior Bag   | $5,000.00  | 1   | $5,000.00
2    | Dior J'adore Perfume | $120.00    | 2   | $240.00
3    | Dior Book Tote       | $3,500.00  | 1   | $3,500.00

----------------------------------------
Subtotal:                               $8,740.00
Items in cart: 3
========================================
```

↓

Pause (wait for Enter)

↓

Return to Sales Processing Menu (loop)

---

**CHOICE 3: Remove Item from Cart**

↓

**DECISION**: Cart is empty?
- **YES**: Display "🛒 Cart is empty", return to menu
- **NO**: Continue

↓

Display cart (same as View Cart)

↓

Prompt: "Enter item number to remove (or 0 to cancel): "

↓

Get item_number

↓

**DECISION**: item_number = 0?
- **YES**: Cancel, return to menu
- **NO**: Continue

↓

**DECISION**: Valid item number (1 to cart.size)?
- **NO**: Display error "❌ Invalid item number", return to menu
- **YES**: Continue

↓

Get item to remove from cart[item_number - 1]

↓

Display confirmation:
```
Remove from cart?
{quantity}x {product_name} - ${line_total}
Confirm? (yes/no):
```

↓

Get confirmation

↓

**DECISION**: User confirms?
- **NO**: Cancel, return to menu
- **YES**: Continue

↓

Update cart_total: cart_total -= line_total

↓

Remove item from cart: cart.erase(item_number - 1)

↓

Display success: "✅ Item removed from cart"

↓

Return to Sales Processing Menu (loop)

---

**CHOICE 4: CHECKOUT (MOST IMPORTANT FLOW!)**

↓

**DECISION**: Cart is empty?
- **YES**: Display error "❌ Cannot checkout with empty cart", return to menu
- **NO**: Continue

↓

Display cart summary:
```
========================================
         💳 CHECKOUT
========================================
Items in cart: {count}
Subtotal: ${subtotal}
========================================
```

↓

**CRITICAL STEP: CUSTOMER SELECTION (4 OPTIONS)**

↓

Display customer selection menu:
```
========== SELECT CUSTOMER ==========
💡 TIP: Link customers to track loyalty points!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. 🔍 Existing Customer (Search/Select)
   → Earn loyalty points
   → Track purchase history

2. ➕ New Customer (Quick Add)
   → Create customer account
   → Start earning points immediately

3. 👤 Walk-in Member (Quick Register) ⭐
   → Customer wants loyalty points tracked
   → Capture basic info (name, phone, email)
   → Earn points from this purchase

4. 👥 Walk-in Guest (Anonymous)
   → No customer record needed
   → No points earned
   → Faster checkout

Select option (1-4):
=====================================
```

↓

Get customer_choice (1-4)

↓

**DECISION**: Customer choice?

**OPTION 1: Existing Customer**

↓

Prompt: "Search customer (name, email, phone): "

↓

Get search_term

↓

Execute query:
```sql
SELECT 
  customer_id,
  name,
  email,
  phone,
  customer_segment,
  loyalty_points,
  total_purchases
FROM customers
WHERE name LIKE ? 
   OR email LIKE ? 
   OR phone LIKE ?
LIMIT 20
```

↓

**DECISION**: Results found?
- **NO**: 
  - Display "No customers found"
  - **DECISION**: Add as new customer?
    - YES: Jump to NEW CUSTOMER flow
    - NO: Return to customer selection
- **YES**: Display results list

↓

Display customer list:
```
Found Customers:
1. Sophia Anderson (sophia@email.com) - VIP - 45,230 points
2. Michael Chen (michael@email.com) - Premium - 8,200 points
...
```

↓

Prompt: "Select customer number (or 0 to search again): "

↓

Get customer_number

↓

**DECISION**: Valid selection?
- **NO**: Loop back to search
- **YES**: Set selected_customer_id = customer_id

↓

Display selected customer:
```
✅ Selected Customer:
Name: {name}
Segment: {customer_segment}
Current Points: {loyalty_points}
Total Purchases: ${total_purchases}
```

↓

Set: customer_id = selected_customer_id

↓

Continue to PAYMENT PROCESSING

---

**OPTION 2: New Customer**

↓

Display "Quick Add Customer" form

↓

Prompt: "Customer Name: "

↓

Get name

↓

**DECISION**: Name empty?
- **YES**: Display error, loop back
- **NO**: Continue

↓

Prompt: "Email: "

↓

Get email

↓

**DECISION**: Email valid format?
- **NO**: Display error, loop back
- **YES**: Continue

↓

Check if email exists:
```sql
SELECT customer_id, name FROM customers WHERE email = ?
```

↓

**DECISION**: Email already exists?
- **YES**:
  - Display "Email already registered for: {existing_name}"
  - **DECISION**: Use existing customer?
    - YES: Set customer_id = existing_customer_id, continue
    - NO: Loop back to email
- **NO**: Continue

↓

Prompt: "Phone: "

↓

Get phone

↓

Prompt: "Address (optional, press Enter to skip): "

↓

Get address

↓

Execute INSERT:
```sql
INSERT INTO customers 
(name, email, phone, address, customer_segment, total_purchases, loyalty_points, created_at)
VALUES (?, ?, ?, ?, 'New', 0.00, 0, NOW())
```

↓

Get new_customer_id:
```sql
SELECT LAST_INSERT_ID()
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'CUSTOMER_CREATED', CONCAT('Quick add: ', name))
```

↓

Display success:
```
✅ Customer created successfully!
ID: {new_customer_id}
Name: {name}
✓ Customer will earn loyalty points from this purchase!
```

↓

Set: customer_id = new_customer_id

↓

Continue to PAYMENT PROCESSING

---

**OPTION 3: Walk-in Member (Quick Register) - NEW!**

↓

Display Walk-in Member Registration:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
   👤 WALK-IN MEMBER REGISTRATION
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💡 Capture customer info to track loyalty points
```

↓

Prompt: "Customer Name: "

↓

Get name

↓

**DECISION**: Name is empty?
- **YES**:
  - Display error: "✗ Name is required for walk-in members"
  - Display: "Proceeding as walk-in guest instead"
  - Set customer_id = 0 (NULL)
  - Continue to PAYMENT PROCESSING
- **NO**: Continue

↓

Prompt: "Phone Number: "

↓

Get phone

↓

Prompt: "Email (optional, press Enter to skip): "

↓

Get email

↓

**DECISION**: Email provided?
- **NO**:
  - Generate unique email:
    ```
    timestamp = current_unix_timestamp()
    email = "walkin_" + timestamp + "@guest.com"
    ```
  - Display: "✓ Auto-generated email: {email}"
- **YES**: Use provided email

↓

Execute INSERT:
```sql
INSERT INTO customers
(name, email, phone, address, customer_segment, total_purchases, loyalty_points, remarks, created_at)
VALUES (?, ?, ?, 'Walk-in member', 'New', 0.00, 0, 'Walk-in member registration', NOW())
```

↓

Get new_customer_id:
```sql
SELECT LAST_INSERT_ID()
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'WALKIN_MEMBER_CREATED', CONCAT('Walk-in member: ', name))
```

↓

Display success:
```
✅ Walk-in member registered successfully!

Customer ID: {new_customer_id}
Name: {name}
Phone: {phone}
Email: {email}

✓ Customer will earn loyalty points from this purchase!
✓ They can return and provide ID: {new_customer_id} for future purchases
💡 Remind customer to keep their Customer ID for future visits
```

↓

Set: customer_id = new_customer_id

↓

Continue to PAYMENT PROCESSING

---

**OPTION 4: Walk-in Guest (Anonymous)**

↓

Display Walk-in Guest Info:
```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
   👥 WALK-IN GUEST (ANONYMOUS)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

↓

Set: customer_id = 0 (will be NULL in database)

↓

Display confirmation:
```
✓ Proceeding without customer record
⚠️  Note: No loyalty points will be accumulated
⚠️  Purchase will be anonymous
```

↓

Continue to PAYMENT PROCESSING

---

**PAYMENT PROCESSING (All customer options converge here)**

↓

Calculate order totals:
```
subtotal = sum of all cart line_totals
discount_amount = 0.00 (can be added if discounts applied)
tax_rate = 8.0% (from config)
tax_amount = (subtotal - discount_amount) × 0.08
total_amount = subtotal - discount_amount + tax_amount
```

↓

Calculate loyalty points:
```
loyalty_points_earned = FLOOR(total_amount)
```

↓

Display order summary:
```
========================================
         ORDER SUMMARY
========================================
Subtotal:                     ${subtotal}
Discount:                   - ${discount_amount}
Tax (8%):                   + ${tax_amount}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL:                        ${total_amount}

Loyalty Points to Earn:       {loyalty_points_earned}
========================================
```

↓

**DECISION**: customer_id = 0 (Walk-in Guest)?
- **YES**: Display note: "⚠️ Points shown but won't be stored (anonymous sale)"
- **NO**: Display note: "✅ Customer will earn {loyalty_points_earned} points"

↓

Display payment methods:
```
Select Payment Method:
1. 💵 Cash
2. 💳 Card
3. 📱 Mobile Payment
4. ✅ Check
```

↓

Get payment_method_choice

↓

**DECISION**: Payment method choice?
- **1**: payment_method = "CASH"
- **2**: payment_method = "CARD"
- **3**: payment_method = "MOBILE"
- **4**: payment_method = "CHECK"

↓

Prompt: "Enter payment amount: $"

↓

Get payment_amount

↓

**DECISION**: payment_amount >= total_amount?
- **NO**: Display error "❌ Insufficient payment amount", loop back
- **YES**: Continue

↓

Calculate change:
```
change_amount = payment_amount - total_amount
```

↓

**DECISION**: payment_method = "CASH"?
- **YES**: Display "Change: ${change_amount}"
- **NO**: change_amount = 0.00

↓

Generate unique sale number:
```
sale_number = "SALE-" + YYYYMMDD + "-" + random(1000-9999)
```

↓

**BEGIN TRANSACTION**

↓

Execute INSERT into sales:
```sql
INSERT INTO sales 
(customer_id, sale_number, user_id, subtotal, discount_amount, 
 tax_amount, total_amount, payment_method, payment_amount, 
 change_amount, loyalty_points_earned, sale_status, created_at)
VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'COMPLETED', NOW())
```

**Note:** If customer_id = 0, use setNull() to store NULL in database

↓

Get new_sale_id:
```sql
SELECT LAST_INSERT_ID()
```

↓

For each item in cart:

↓

Execute INSERT into sale_items:
```sql
INSERT INTO sale_items 
(sale_id, product_id, product_name, quantity, unit_price, line_total)
VALUES (?, ?, ?, ?, ?, ?)
```

↓

Execute UPDATE products (reduce stock):
```sql
UPDATE products 
SET stock_quantity = stock_quantity - ?
WHERE product_id = ?
```

↓

Log inventory transaction:
```sql
INSERT INTO inventory_transactions
(product_id, transaction_type, quantity, reason, reference_id, performed_by, transaction_date)
VALUES (?, 'SALE', ?, CONCAT('Sale #', sale_number), ?, ?, NOW())
```

↓

[End of loop - all cart items processed]

↓

**CRITICAL: Database Trigger Fires Automatically**

```sql
-- Trigger: after_sale_update_customer fires AFTER INSERT on sales

IF customer_id IS NOT NULL THEN
  -- Update customer totals
  UPDATE customers SET
    total_purchases = (SELECT SUM(total_amount) FROM sales 
                      WHERE customer_id = ? AND sale_status = 'COMPLETED'),
    loyalty_points = (SELECT SUM(loyalty_points_earned) FROM sales 
                     WHERE customer_id = ? AND sale_status = 'COMPLETED'),
    last_purchase_date = NOW()
  WHERE customer_id = ?
  
  -- Call stored procedure to update segment
  CALL auto_update_customer_segment(customer_id)
END IF

-- If customer_id IS NULL (walk-in guest): Trigger skips all updates ✅
```

↓

**COMMIT TRANSACTION**

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'SALE_COMPLETED', CONCAT('Sale completed: ', sale_number))
```

↓

**DECISION**: customer_id != 0?
- **YES**:
  - Fetch updated customer data:
    ```sql
    SELECT name, customer_segment, loyalty_points, total_purchases
    FROM customers WHERE customer_id = ?
    ```
  - Store for receipt display
- **NO**: Skip (walk-in guest)

↓

Display receipt:
```
========================================
         SALES RECEIPT
========================================
Sale Number: {sale_number}
Date: {current_date_time}
Cashier: {current_user_full_name}

Customer: {customer_name OR "Walk-in Guest"}
Segment: {customer_segment OR "N/A"}
----------------------------------------

ITEMS PURCHASED:

Qty | Product Name          | Price      | Total
----|----------------------|------------|----------
1   | Dior Lady Dior Bag   | $5,000.00  | $5,000.00
2   | Dior J'adore Perfume | $120.00    | $240.00
1   | Dior Book Tote       | $3,500.00  | $3,500.00

----------------------------------------
Subtotal:                     $8,740.00
Discount:                     $0.00
Tax (8%):                     $699.20
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL:                        $9,439.20

Payment Method: {payment_method}
Amount Paid:                  ${payment_amount}
Change:                       ${change_amount}

🎁 LOYALTY POINTS EARNED: {loyalty_points_earned}
```

↓

**DECISION**: customer_id != 0?
- **YES**: Display additional customer info:
  ```
  ----------------------------------------
  CUSTOMER INFORMATION
  ----------------------------------------
  Total Lifetime Points: {loyalty_points}
  Lifetime Purchases: ${total_purchases}
  Current Tier: {customer_segment}
  
  💡 You've earned {loyalty_points_earned} points from this purchase!
  ```
- **NO**: Display:
  ```
  ----------------------------------------
  ⚠️ ANONYMOUS PURCHASE
  Points calculated: {loyalty_points_earned}
  (Not accumulated - no customer record)
  ```

↓

Display closing message:
```
========================================
Thank you for shopping with us!
Designer Retail Store
www.designerretail.com
========================================
```

↓

Clear shopping cart:
```
cart = []
cart_total = 0.00
```

↓

Display success message:
```
✅ Sale completed successfully!
Sale ID: {new_sale_id}
Sale Number: {sale_number}
Total: ${total_amount}
```

↓

**DECISION**: customer_id != 0 AND new customer_segment changed?
- **YES**: Display special message:
  ```
  🎉 CONGRATULATIONS!
  Customer {name} has been upgraded to {new_segment}!
  ```
- **NO**: Continue

↓

Pause (wait for Enter to continue)

↓

Return to Sales Processing Menu (loop)

---

**CHOICE 5: Clear Cart**

↓

**DECISION**: Cart is empty?
- **YES**: Display "Cart is already empty", return to menu
- **NO**: Continue

↓

Display confirmation:
```
⚠️  Clear entire cart?
Items in cart: {count}
Total: ${cart_total}

This cannot be undone.
Confirm? (yes/no):
```

↓

Get confirmation

↓

**DECISION**: User confirms?
- **NO**: Display "❌ Cancelled", return to menu
- **YES**: Continue

↓

Clear cart:
```
cart = []
cart_total = 0.00
```

↓

Display success: "✅ Cart cleared"

↓

Return to Sales Processing Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

**DECISION**: Cart has items?
- **YES**:
  - Display warning: "⚠️ Cart has items! Are you sure? (yes/no)"
  - **DECISION**: User confirms exit?
    - NO: Return to Sales menu
    - YES: Clear cart and return to dashboard
- **NO**: Return to dashboard (END)

---

# FLOWCHART 7: REPORTS & ANALYTICS MODULE

**Title:** "Reports & Analytics - Business Intelligence"

**START**: User selects "Reports & Analytics"

↓

Display Reports Menu:
```
========================================
      📊 REPORTS & ANALYTICS
========================================
💡 TIP: View business insights and trends

1. 📈 Sales Reports
2. 💰 Revenue Analysis
3. 📦 Inventory Reports
4. 👥 Customer Analytics
5. 👤 Employee Performance
6. 📅 Date Range Reports
7. 📥 Export to CSV
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice

↓

**DECISION**: User choice?

**CHOICE 1: Sales Reports**

↓

Display sales report options:
```
Select Sales Report:
1. Today's Sales
2. This Week
3. This Month
4. This Year
5. Custom Date Range
```

↓

Get report_choice

↓

Execute appropriate query based on selection:
```sql
-- Example: Today's Sales
SELECT 
  COUNT(*) as total_transactions,
  SUM(total_amount) as total_revenue,
  AVG(total_amount) as avg_transaction,
  MIN(total_amount) as min_sale,
  MAX(total_amount) as max_sale,
  SUM(loyalty_points_earned) as points_distributed
FROM sales
WHERE DATE(created_at) = CURDATE()
  AND sale_status = 'COMPLETED'
```

↓

Display report:
```
📈 SALES REPORT - TODAY

Total Transactions: 45
Total Revenue: $28,340.50
Average Transaction: $629.79
Smallest Sale: $85.00
Largest Sale: $5,250.00
Loyalty Points Distributed: 28,340

Top Selling Products:
1. Dior Lady Dior Bag - 12 units - $60,000
2. Dior Book Tote - 8 units - $28,000
...
```

↓

Return to Reports Menu (loop)

---

**CHOICE 2: Revenue Analysis**

↓

Execute revenue queries:
```sql
-- Daily revenue trend
SELECT DATE(created_at) as sale_date,
       COUNT(*) as transactions,
       SUM(total_amount) as revenue
FROM sales
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
GROUP BY DATE(created_at)
ORDER BY sale_date DESC

-- Revenue by payment method
SELECT payment_method,
       COUNT(*) as count,
       SUM(total_amount) as revenue
FROM sales
WHERE sale_status = 'COMPLETED'
GROUP BY payment_method
```

↓

Display revenue analysis with charts (ASCII)

↓

Return to Reports Menu (loop)

---

**CHOICE 3: Inventory Reports**

↓

Execute inventory queries:
```sql
-- Stock value by category
SELECT c.category_name,
       COUNT(p.product_id) as products,
       SUM(p.stock_quantity) as units,
       SUM(p.stock_quantity * p.cost) as stock_value
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.is_active = TRUE
GROUP BY c.category_name
```

↓

Display inventory report

↓

Return to Reports Menu (loop)

---

**CHOICE 4: Customer Analytics**

↓

Execute customer analytics:
```sql
-- Customer segmentation distribution
SELECT customer_segment,
       COUNT(*) as customers,
       SUM(total_purchases) as revenue,
       AVG(total_purchases) as avg_per_customer,
       SUM(loyalty_points) as total_points
FROM customers
GROUP BY customer_segment
ORDER BY FIELD(customer_segment, 'VIP', 'Premium', 'Regular', 'New', 'At-Risk')
```

↓

Display customer analytics

↓

Return to Reports Menu (loop)

---

**CHOICE 5: Employee Performance**

↓

Execute performance query:
```sql
SELECT 
  u.full_name,
  u.role,
  COUNT(s.sale_id) as total_sales,
  SUM(s.total_amount) as total_revenue,
  AVG(s.total_amount) as avg_sale
FROM sales s
JOIN users u ON s.user_id = u.user_id
WHERE s.sale_status = 'COMPLETED'
  AND MONTH(s.created_at) = MONTH(CURDATE())
GROUP BY u.user_id
ORDER BY total_revenue DESC
```

↓

Display employee performance leaderboard

↓

Return to Reports Menu (loop)

---

**CHOICE 6: Date Range Reports**

↓

Prompt: "Enter start date (YYYY-MM-DD): "

↓

Get start_date

↓

Prompt: "Enter end date (YYYY-MM-DD): "

↓

Get end_date

↓

Execute comprehensive report for date range

↓

Display multi-section report

↓

Return to Reports Menu (loop)

---

**CHOICE 7: Export to CSV**

↓

Display export options

↓

Get export choice

↓

Execute query → Generate CSV file → Save to disk

↓

Display success: "✅ Report exported to: {filename}.csv"

↓

Return to Reports Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

Return to dashboard (END)

---

# FLOWCHART 8: LOW STOCK ALERTS

**Title:** "Low Stock Alert System"

**START**: User selects "Low Stock Alerts"

↓

Execute query:
```sql
SELECT 
  p.product_id,
  p.product_name,
  p.stock_quantity,
  p.reorder_level,
  (p.reorder_level - p.stock_quantity) as deficit,
  c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_quantity <= p.reorder_level
  AND p.is_active = TRUE
ORDER BY deficit DESC
```

↓

**DECISION**: Any low stock items?
- **NO**:
  - Display:
    ```
    ✅ ALL PRODUCTS HAVE ADEQUATE STOCK!
    No action required at this time.
    ```
  - Pause
  - Return to dashboard (END)
- **YES**: Continue

↓

Display low stock alert:
```
⚠️⚠️⚠️  LOW STOCK ALERT  ⚠️⚠️⚠️

ID  | Product              | Stock | Reorder | Deficit | Category
----|---------------------|-------|---------|---------|----------
45  | Dior Sauvage 100ml  | 2     | 15      | -13     | Men
12  | Lady Dior Small     | 5     | 12      | -7      | Bags
...

Total Items Requiring Restock: {count}
Estimated Restock Cost: ${total_cost}

⚠️ URGENT: Items with stock < 5 units
⚠️ WARNING: Items below reorder level
```

↓

Pause (wait for Enter)

↓

Return to dashboard (END)

---

# FLOWCHART 9: AI FEATURES MODULE

**Title:** "AI-Powered Features - Recommendations & Forecasting"

**START**: User selects "AI Features"

↓

Display AI Features Menu:
```
========================================
         🤖 AI FEATURES
========================================
💡 TIP: AI-powered insights and predictions

1. 🎯 Product Recommendations
2. 📈 Sales Forecasting
3. 📊 Customer Behavior Analysis
4. 🔮 Demand Prediction
5. 💡 Cross-Sell Suggestions
0. 🔙 Back to Main Menu
========================================
```

↓

Get user choice

↓

**DECISION**: User choice?

**CHOICE 1: Product Recommendations**

↓

Prompt: "Enter Customer ID (or 0 for general): "

↓

Get customer_id

↓

**DECISION**: customer_id > 0?
- **YES**: Execute personalized recommendations based on purchase history
- **NO**: Execute general trending recommendations

↓

Execute AI query using database views:
```sql
-- Use pre-calculated AI view
SELECT 
  product_id,
  product_name,
  recommendation_score,
  recommendation_reason
FROM ai_product_recommendations
WHERE customer_id = ?
ORDER BY recommendation_score DESC
LIMIT 10
```

↓

Display recommendations:
```
🎯 AI PRODUCT RECOMMENDATIONS

For Customer: {name}

1. Dior Book Tote (Score: 95%)
   ✓ Frequently bought with items in your history
   ✓ Popular among VIP customers like you
   ✓ Trending this month

2. Dior J'adore Perfume (Score: 87%)
   ✓ Complements your previous purchases
   ✓ Top seller in your segment
...
```

↓

Return to AI Features Menu (loop)

---

**CHOICE 2: Sales Forecasting**

↓

Display forecast options:
```
Forecast Period:
1. Next Week
2. Next Month
3. Next Quarter
```

↓

Get period choice

↓

Execute forecasting algorithm:
```sql
-- Use historical data and trends
SELECT 
  predicted_date,
  predicted_revenue,
  confidence_level
FROM ai_sales_forecast
WHERE forecast_period = ?
ORDER BY predicted_date
```

↓

Display forecast:
```
📈 SALES FORECAST - NEXT MONTH

Week 1: $125,400 (Confidence: 89%)
Week 2: $132,100 (Confidence: 87%)
Week 3: $118,900 (Confidence: 85%)
Week 4: $145,200 (Confidence: 82%)

Monthly Total: $521,600
Growth vs Last Month: +12.5%

Key Insights:
✓ Peak expected in Week 4 (holiday season)
⚠️ Week 3 shows slight dip - plan promotions
✓ Overall upward trend continues
```

↓

Return to AI Features Menu (loop)

---

**CHOICE 3: Customer Behavior Analysis**

↓

Execute behavioral analysis:
```sql
-- Use AI analytics view
SELECT * FROM ai_customer_patterns
ORDER BY pattern_strength DESC
```

↓

Display analysis:
```
📊 CUSTOMER BEHAVIOR PATTERNS

Pattern 1: VIP Cross-Category Shopping
- Frequency: High (78% of VIP customers)
- Pattern: Purchase from 3+ categories per visit
- Recommendation: Bundle products from different categories

Pattern 2: Weekend Premium Shoppers
- Frequency: Medium (45% of weekend sales)
- Pattern: Higher average transaction on Sat-Sun
- Recommendation: Schedule premium product launches on weekends

...
```

↓

Return to AI Features Menu (loop)

---

**CHOICE 4: Demand Prediction**

↓

Prompt: "Enter Product ID: "

↓

Get product_id

↓

Execute demand prediction:
```sql
SELECT 
  p.product_name,
  current_stock,
  predicted_demand_7d,
  predicted_demand_30d,
  recommended_restock_quantity
FROM ai_demand_prediction dp
JOIN products p ON dp.product_id = p.product_id
WHERE dp.product_id = ?
```

↓

Display prediction:
```
🔮 DEMAND PREDICTION

Product: Dior Lady Dior Bag
Current Stock: 8 units

Predicted Demand:
- Next 7 days: 5 units
- Next 30 days: 18 units

Recommendation:
⚠️ Restock needed: Order 15 units
✓ Optimal restock timing: Within 5 days
✓ Expected stockout date: 12 days (if no restock)
```

↓

Return to AI Features Menu (loop)

---

**CHOICE 5: Cross-Sell Suggestions**

↓

Prompt: "Enter Product ID (customer is buying): "

↓

Get product_id

↓

Execute cross-sell algorithm:
```sql
-- Products frequently bought together
SELECT 
  p2.product_id,
  p2.product_name,
  p2.price,
  affinity_score,
  times_bought_together
FROM ai_product_affinity pa
JOIN products p2 ON pa.product_b_id = p2.product_id
WHERE pa.product_a_id = ?
ORDER BY affinity_score DESC
LIMIT 5
```

↓

Display cross-sell suggestions:
```
💡 CROSS-SELL SUGGESTIONS

Customer is buying: Dior Lady Dior Bag

Frequently bought together:

1. Dior Book Tote - $3,500.00
   78% of customers who bought Lady Dior also bought this
   
2. Dior J'adore Perfume - $120.00
   65% affinity - Popular combination
   
3. Dior Sunglasses - $450.00
   52% affinity - Complete the luxury look

💬 Suggested pitch:
"Customers who love the Lady Dior often complete their collection with..."
```

↓

Return to AI Features Menu (loop)

---

**CHOICE 0: Back to Main Menu**

↓

Return to dashboard (END)

---

# FLOWCHART 10: CHANGE PASSWORD

**Title:** "User Password Change - Secure Update"

**START**: User selects "Change Password"

↓

Clear screen

↓

Display header:
```
========================================
       🔑 CHANGE PASSWORD
========================================
💡 TIP: Password must be at least 8 characters
```

↓

Prompt: "Enter current password: " (hidden input)

↓

Get current_password

↓

Hash entered password:
```
entered_hash = SHA2(current_password, 256)
```

↓

Execute query:
```sql
SELECT password_hash 
FROM users 
WHERE user_id = ?
```

↓

**DECISION**: entered_hash matches stored password_hash?
- **NO**:
  - Display error: "❌ Current password is incorrect"
  - Log failed attempt:
    ```sql
    INSERT INTO activity_logs
    (user_id, activity_type, description)
    VALUES (?, 'PASSWORD_CHANGE_FAILED', 'Incorrect current password')
    ```
  - Return to dashboard (END)
- **YES**: Continue

↓

Prompt: "Enter new password (min 8 characters): " (hidden)

↓

Get new_password

↓

**DECISION**: new_password length >= 8?
- **NO**: Display error "❌ Password must be at least 8 characters", loop back
- **YES**: Continue

↓

**DECISION**: new_password same as current_password?
- **YES**: Display error "❌ New password must be different", loop back
- **NO**: Continue

↓

Prompt: "Confirm new password: " (hidden)

↓

Get confirm_password

↓

**DECISION**: new_password matches confirm_password?
- **NO**: Display error "❌ Passwords do not match", loop back to new password
- **YES**: Continue

↓

Hash new password:
```
new_hash = SHA2(new_password, 256)
```

↓

Execute UPDATE:
```sql
UPDATE users
SET password_hash = ?,
    updated_at = NOW()
WHERE user_id = ?
```

↓

Log activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description)
VALUES (?, 'PASSWORD_CHANGED', 'User changed their password')
```

↓

Display success:
```
✅ PASSWORD CHANGED SUCCESSFULLY!

Your password has been updated.
Please use the new password for your next login.
```

↓

Pause (2 seconds)

↓

Return to dashboard (END)

---

# FLOWCHART 11: LOGOUT PROCESS

**Title:** "User Logout - Session Termination"

**START**: User selects "Logout" (Option 0)

↓

Display confirmation:
```
⚠️  LOGOUT CONFIRMATION

Are you sure you want to logout?

Any unsaved work will be lost.
(yes/no):
```

↓

Get confirmation

↓

**DECISION**: User confirms (typed "yes")?
- **NO**: Display "Logout cancelled", return to dashboard
- **YES**: Continue

↓

Log logout activity:
```sql
INSERT INTO activity_logs
(user_id, activity_type, description, ip_address)
VALUES (?, 'LOGOUT', 'User logged out', ?)
```

↓

Clear user session:
```
session.user_id = NULL
session.username = NULL
session.full_name = NULL
session.role = NULL
session.login_time = NULL
```

↓

Clear screen

↓

Display goodbye message:
```
========================================
  LOGGED OUT SUCCESSFULLY
========================================

Thank you, {full_name}!

Session Duration: {duration}
Activities Performed: {activity_count}

👋 Goodbye!
========================================
```

↓

Pause (2 seconds)

↓

Clear screen

↓

Return to main welcome screen (START of system)

↓

**END** (back to main loop - user can login again or exit)

---

# FLOWCHART 12: DATABASE TRIGGER - AUTOMATIC CUSTOMER UPDATE

**Title:** "Database Trigger - after_sale_update_customer"

**TRIGGER EVENT**: AFTER INSERT ON sales table

↓

Get NEW.customer_id from inserted sale record

↓

**CRITICAL DECISION**: NEW.customer_id IS NOT NULL?

**Branch 1: customer_id IS NULL (Walk-in Guest)**

↓

Skip all customer updates

↓

Log: "Walk-in guest sale - no customer update"

↓

END trigger (no further action)

---

**Branch 2: customer_id IS NOT NULL (Registered Customer)**

↓

Calculate new total_purchases:
```sql
SET @new_total = (
  SELECT COALESCE(SUM(total_amount), 0)
  FROM sales
  WHERE customer_id = NEW.customer_id
    AND sale_status = 'COMPLETED'
)
```

↓

Calculate new loyalty_points total:
```sql
SET @new_points = (
  SELECT COALESCE(SUM(loyalty_points_earned), 0)
  FROM sales
  WHERE customer_id = NEW.customer_id
    AND sale_status = 'COMPLETED'
)
```

↓

Execute UPDATE customers:
```sql
UPDATE customers
SET total_purchases = @new_total,
    loyalty_points = @new_points,
    last_purchase_date = NOW()
WHERE customer_id = NEW.customer_id
```

↓

Call stored procedure:
```sql
CALL auto_update_customer_segment(NEW.customer_id)
```

↓

END trigger

---

# FLOWCHART 13: STORED PROCEDURE - CUSTOMER SEGMENTATION

**Title:** "Stored Procedure - auto_update_customer_segment"

**PROCEDURE CALL**: CALL auto_update_customer_segment(customer_id)

↓

**INPUT PARAMETER**: customer_id (INT)

↓

Get customer's total_purchases:
```sql
SELECT total_purchases INTO @total
FROM customers
WHERE customer_id = customer_id
```

↓

**DECISION**: @total >= 20000?
- **YES**:
  - SET segment = 'VIP'
  - SET remark = CONCAT('⭐ VIP Customer - Lifetime value: $', FORMAT(@total, 2), '. Priority service and exclusive access to limited editions.')
  - GOTO UPDATE
- **NO**: Continue

↓

**DECISION**: @total >= 5000?
- **YES**:
  - SET segment = 'Premium'
  - SET remark = CONCAT('💎 Premium Customer - Lifetime value: $', FORMAT(@total, 2), '. Exclusive previews and priority customer service.')
  - GOTO UPDATE
- **NO**: Continue

↓

**DECISION**: @total >= 500?
- **YES**:
  - SET segment = 'Regular'
  - SET remark = CONCAT('✅ Regular Customer - Lifetime value: $', FORMAT(@total, 2), '. Valued member of loyalty program.')
  - GOTO UPDATE
- **NO**: Continue

↓

SET segment = 'New'
SET remark = CONCAT('🆕 New Customer - ', COALESCE(purchase_count, 0), ' purchases. Welcome to our loyalty program!')

↓

**UPDATE CUSTOMER:**

↓

Execute UPDATE:
```sql
UPDATE customers
SET customer_segment = segment,
    remarks = remark,
    updated_at = NOW()
WHERE customer_id = customer_id
```

↓

**DECISION**: Segment changed from previous value?
- **YES**: Log segment change in activity_logs
- **NO**: No additional logging

↓

RETURN (end procedure)

---

# FLOWCHART 14: ERROR HANDLING & RECOVERY

**Title:** "Global Error Handling - System Resilience"

**ERROR OCCURS** in any module

↓

Catch exception

↓

**DECISION**: Error type?

**Database Connection Error:**

↓

Display error:
```
❌ DATABASE ERROR
Connection lost to database.

Attempting to reconnect...
```

↓

Attempt reconnection (3 retries with 2s delay)

↓

**DECISION**: Reconnection successful?
- **YES**: Display "✅ Reconnected", continue operation
- **NO**: Display "❌ Could not reconnect. Please restart application", exit

---

**SQL Execution Error:**

↓

Log error details:
```sql
INSERT INTO error_logs
(user_id, error_type, error_message, query, timestamp)
VALUES (?, 'SQL_ERROR', ?, ?, NOW())
```

↓

Display user-friendly error:
```
❌ An error occurred while processing your request.
Error Code: {error_code}

💡 TIP: Please try again or contact support
```

↓

Rollback any pending transactions

↓

Return to previous menu

---

**Input Validation Error:**

↓

Display specific error message

↓

Highlight invalid input field

↓

Allow user to correct and retry

↓

Return to input prompt (loop)

---

**File I/O Error:**

↓

Display error with file path

↓

Suggest fixes (check permissions, disk space)

↓

Offer retry or cancel option

---

**Unexpected Error:**

↓

Log full error details

↓

Display generic error message

↓

Offer to return to main menu or exit

↓

**DECISION**: Critical system error?
- **YES**: Force logout and exit
- **NO**: Return to safe state (main menu)

---

## END OF ALL FLOWCHARTS

---

**SUMMARY OF FLOWCHARTS CREATED:**

1. ✅ Complete System Architecture & Main Flow
2. ✅ User Authentication & Login Process  
3. ✅ User Management Module
4. ✅ Customer Management Module
5. ✅ Inventory Management Module
6. ✅ Sales Processing Module (with 4 customer options)
7. ✅ Reports & Analytics Module
8. ✅ Low Stock Alerts
9. ✅ AI Features Module
10. ✅ Change Password
11. ✅ Logout Process
12. ✅ Database Trigger - Automatic Customer Update
13. ✅ Stored Procedure - Customer Segmentation
14. ✅ Error Handling & Recovery

**Total:** 14 comprehensive flowcharts covering 100% of system functionality

---

**SPECIAL FEATURES HIGHLIGHTED:**

✅ **4 Customer Options in Sales:**
1. Existing Customer (search & select)
2. New Customer (quick add)
3. Walk-in Member (register for points) ⭐ NEW!
4. Walk-in Guest (anonymous, no points) ⭐ NEW!

✅ **Automatic Database Updates:**
- Trigger fires after each sale
- Updates customer totals and loyalty points
- Auto-updates customer segment (VIP/Premium/Regular/New)
- NULL-safe for walk-in guests

✅ **Security Features:**
- SHA-256 password hashing
- Account lockout after 5 failed attempts
- Session timeout
- Activity logging

✅ **AI-Powered Features:**
- Product recommendations
- Sales forecasting
- Customer behavior analysis
- Demand prediction

---

## 🚀 PROMPT ENDS HERE

---

Copy everything from "PROMPT STARTS HERE" to "PROMPT ENDS HERE" and paste into Eraser.io AI!
