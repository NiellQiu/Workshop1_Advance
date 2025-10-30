# ERASER.IO PROMPT - COMPLETE SYSTEM FLOWCHARTS
## Designer Retail Management System - ALL PROCESSES

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create comprehensive flowcharts for a Designer Retail Management System covering ALL major processes and workflows. Generate separate flowcharts for each process below:

---

# FLOWCHART 1: USER AUTHENTICATION & LOGIN

Create a detailed flowchart showing:

**START**: User launches application

↓

Display login screen with username and password fields

↓

User enters credentials

↓

**DECISION**: Check if fields are empty?
- **YES**: Display error "❌ Username and password required", loop back to input
- **NO**: Continue

↓

Hash entered password using SHA-256 algorithm

↓

Query database: `SELECT user_id, password_hash, full_name, role, is_active, failed_login_attempts FROM users WHERE username = ?`

↓

**DECISION**: User exists in database?
- **NO**: 
  - INSERT INTO login_attempts (username, success=FALSE, ip_address, attempt_time)
  - Display error "❌ Invalid username or password"
  - Log failed attempt
  - Loop back to login
- **YES**: Continue

↓

**DECISION**: Password hash matches stored hash?
- **NO**:
  - INCREMENT failed_login_attempts counter
  - INSERT INTO login_attempts (username, success=FALSE)
  - **DECISION**: failed_login_attempts >= 5?
    - **YES**: 
      - UPDATE users SET is_active = FALSE
      - Display "❌ Account locked due to too many failed attempts"
      - END
    - **NO**: Display "❌ Invalid username or password", loop back
- **YES**: Continue

↓

**DECISION**: Account is_active = TRUE?
- **NO**: Display "❌ Account is inactive. Contact administrator", END
- **YES**: Continue

↓

Create user session object with:
- user_id
- username
- full_name
- role
- Login timestamp

↓

INSERT INTO activity_logs (user_id, activity_type='LOGIN_SUCCESS', description='User logged in', ip_address)

↓

UPDATE users SET last_login = NOW(), failed_login_attempts = 0 WHERE user_id = ?

↓

Display success message: "✅ Welcome, {full_name}!"

↓

**DECISION**: User role?
- **Superadmin**: Navigate to Superadmin Main Menu (8 options)
- **Admin**: Navigate to Admin Main Menu (8 options)  
- **Store Manager**: Navigate to Store Manager Main Menu (7 options)
- **Sales Associate**: Navigate to Sales Associate Main Menu (5 options)

↓

**END**

---

# FLOWCHART 2: COMPLETE SALES TRANSACTION (WITH NEW WALK-IN TYPES)

Create a detailed flowchart showing:

**START**: User selects "Sales Processing" from main menu

↓

Initialize empty shopping cart []

↓

Display sales menu with 10 options:
1. Add Item by Barcode
2. Add Item by Product ID
3. View Cart
4. Remove Item
5. Update Quantity
6. Apply Discount
7. Clear Cart
8. Link Customer
9. **CHECKOUT**
10. Back to Main Menu

↓

**LOOP**: Add items to cart (REPEAT until user selects checkout)

**Add Item Process**:

User enters barcode or product ID

↓

Query database: `SELECT product_id, barcode, product_name, price, stock_quantity, tax_rate, is_active FROM products WHERE barcode = ? OR product_id = ?`

↓

**DECISION**: Product found?
- **NO**: Display error "❌ Product not found", loop back
- **YES**: Continue

↓

**DECISION**: Product is_active = TRUE?
- **NO**: Display error "❌ Product is inactive", loop back
- **YES**: Continue

↓

User enters quantity

↓

**DECISION**: Quantity > 0 AND Quantity <= 10,000?
- **NO**: Display error "❌ Invalid quantity (must be 1-10,000)", loop back
- **YES**: Continue

↓

**DECISION**: Quantity <= stock_quantity?
- **NO**: Display error "❌ Insufficient stock. Available: {stock_quantity} units", loop back
- **YES**: Continue

↓

Calculate item totals:
- subtotal = price × quantity
- tax_amount = subtotal × (tax_rate / 100)
- item_total = subtotal + tax_amount

↓

**DECISION**: Item already in cart?
- **YES**: Update quantity, recalculate totals
- **NO**: Add new item to cart

↓

Display updated cart with:
- Item name, quantity, unit price, subtotal
- Cart subtotal
- Cart total items count

↓

**DECISION**: User wants to add more items?
- **YES**: Loop back to add items
- **NO**: Continue to checkout

---

**CHECKOUT PROCESS**:

↓

**DECISION**: Cart empty?
- **YES**: Display error "❌ Cart is empty", return to sales menu
- **NO**: Continue

↓

Display cart summary with:
- All items
- Subtotal
- Current discount (if any)
- Tax
- Total amount

↓

**OPTIONAL: Apply Discount**

**DECISION**: User wants to apply discount?
- **NO**: Skip to customer selection
- **YES**: Continue discount flow

**Discount Options**:
1. Percentage Discount
2. Fixed Amount Discount
3. Coupon Code

User selects discount type

↓

**IF Percentage Discount**:
- User enters percentage (0-100)
- **DECISION**: Valid percentage?
  - **NO**: Display error, loop back
  - **YES**: Calculate discount_amount = subtotal × (percentage / 100)

**IF Fixed Discount**:
- User enters fixed amount
- **DECISION**: Amount <= subtotal?
  - **NO**: Display error "❌ Discount exceeds subtotal", loop back
  - **YES**: Set discount_amount = entered amount

**IF Coupon Code**:
- User enters coupon code
- Query: `SELECT * FROM coupons WHERE coupon_code = ? AND is_active = TRUE`
- **DECISION**: Coupon valid?
  - **NO**: Display error "❌ Invalid coupon code", loop back
  - **YES**: Continue
- Check valid_from and valid_until dates
- Check minimum purchase amount
- Check usage_limit
- Calculate discount based on coupon type
- UPDATE coupons SET times_used = times_used + 1

↓

Recalculate totals:
- total = (subtotal - discount) + tax

↓

Display updated totals

---

**CUSTOMER SELECTION** (NEW - 4 OPTIONS):

↓

Display customer selection menu:

```
========== SELECT CUSTOMER ==========
💡 TIP: Link customers to track loyalty points!
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. 🔍 Existing Customer (Search/Select)
   → Earn loyalty points
   → Track purchase history

2. ➕ New Customer (Quick Add)
   → Create customer account
   → Start earning points immediately

3. 👤 Walk-in Member (Quick Register)
   → Customer wants loyalty points tracked
   → Capture basic info (name, phone, email)
   → Earn points from this purchase

4. 👥 Walk-in Guest (Anonymous)
   → No customer record needed
   → No points earned
   → Faster checkout
=====================================
```

↓

User selects option (1-4)

↓

**IF Option 1: Existing Customer**
- Display search options:
  1. By Customer ID
  2. By Name (partial match)
  3. View All Customers
- User selects search method
- Query database based on selection
- Display matching customers with:
  - Customer ID, Name, Phone, Email
  - Customer Segment, Total Spent, Loyalty Points
- User selects customer by ID
- **DECISION**: Customer found?
  - **YES**: Set customer_id = selected ID
  - **NO**: Display error, default to option 4 (walk-in guest)

**IF Option 2: New Customer (Quick Add)**
- Display quick add form
- User enters:
  - Name (required)
  - Phone (optional)
  - Email (optional)
- **DECISION**: Name not empty?
  - **NO**: Display error, default to option 4
  - **YES**: Continue
- **DECISION**: Email provided AND email already exists?
  - **YES**: Display error "❌ Email already exists", retry or skip
  - **NO**: Continue
- Generate unique email if not provided: "no-email@unknown.com"
- INSERT INTO customers (name, email, phone, customer_segment='New', total_purchases=0, loyalty_points=0)
- Get auto-generated customer_id
- **DECISION**: Insert successful?
  - **YES**: 
    - Set customer_id = new ID
    - Display "✅ Customer added! ID: {customer_id}"
    - Display "✅ Customer will earn loyalty points"
  - **NO**: Display error, default to option 4

**IF Option 3: Walk-in Member (Quick Register)**
- Display walk-in member registration form
- User enters:
  - Name (required)
  - Phone (optional)
  - Email (optional)
- **DECISION**: Name not empty?
  - **NO**: Display error "❌ Name required", default to option 4
  - **YES**: Continue
- **DECISION**: Email provided?
  - **NO**: Generate unique email: "walkin_{timestamp}@guest.com"
  - **YES**: Use provided email
- INSERT INTO customers (name, email, phone, customer_segment='New', remarks='Walk-in member')
- Get auto-generated customer_id
- **DECISION**: Insert successful?
  - **YES**:
    - Set customer_id = new ID
    - Display "✅ Walk-in member registered! ID: {customer_id}"
    - Display "✅ Will earn loyalty points from this purchase!"
    - Display "✅ Customer can return with ID: {customer_id}"
  - **NO**: Display error, default to option 4

**IF Option 4: Walk-in Guest (Anonymous)**
- Set customer_id = NULL
- Display "✅ Proceeding without customer record"
- Display "⚠️  Note: No loyalty points will be accumulated"

---

**PAYMENT PROCESSING**:

↓

Display payment options:
1. 💵 Cash
2. 💳 Card
3. 📱 Mobile (Apple Pay, Google Pay)
4. 💰 Check

↓

User selects payment method

↓

**DECISION**: Payment method?
- **CASH**: 
  - User enters payment amount
  - **DECISION**: payment_amount >= total_amount?
    - **NO**: Display error "❌ Insufficient payment", loop back
    - **YES**: 
      - Calculate change = payment_amount - total_amount
      - Continue
- **CARD/MOBILE/CHECK**:
  - Set payment_amount = total_amount (exact)
  - Set change = 0
  - Continue

↓

Generate unique sale_number: "SALE[YYYYMMDDHHMMSS]"

↓

Calculate loyalty_points_earned = FLOOR(total_amount)

↓

**BEGIN DATABASE TRANSACTION**:

↓

INSERT INTO sales:
```sql
INSERT INTO sales (
  customer_id,        -- NULL for walk-in guests, ID for others
  sale_number,
  user_id,
  subtotal,
  discount_amount,
  discount_type,
  discount_value,
  tax_amount,
  total_amount,
  payment_method,
  payment_amount,
  change_amount,
  loyalty_points_earned
) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
```

↓

Get auto-generated sale_id

↓

**FOR EACH item in cart**:
- INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
- UPDATE products SET stock_quantity = stock_quantity - quantity WHERE product_id = ?
- **DECISION**: Update successful?
  - **NO**: ROLLBACK transaction, display error, END
  - **YES**: Continue to next item

↓

**DECISION**: Discount type = COUPON?
- **YES**: UPDATE coupons SET times_used = times_used + 1 WHERE coupon_code = ?
- **NO**: Skip

↓

**COMMIT TRANSACTION**

↓

**TRIGGER EXECUTES**: after_sale_update_customer

**DECISION**: customer_id IS NOT NULL?
- **YES**:
  - Calculate total_purchases = SUM(all completed sales for customer)
  - Calculate loyalty_points = SUM(all loyalty_points_earned for customer)
  - UPDATE customers SET:
    - total_purchases = calculated total
    - loyalty_points = calculated points
    - last_purchase_date = NOW()
  - CALL auto_update_customer_segment(customer_id)
    - **DECISION**: total_purchases >= $20,000?
      - **YES**: segment = 'VIP', remarks = "VIP Customer - Priority service"
    - **ELSE DECISION**: total_purchases >= $5,000?
      - **YES**: segment = 'Premium', remarks = "Premium Customer - Exclusive previews"
    - **ELSE DECISION**: total_purchases >= $500?
      - **YES**: segment = 'Regular', remarks = "Regular Customer - Loyalty member"
    - **ELSE**: segment = 'New', remarks = "New Customer - Welcome bonus eligible"
    - UPDATE customers SET customer_segment = segment, remarks = remarks
- **NO**: Skip customer update (walk-in guest)

↓

Display success message:
- "✅ SALE COMPLETED SUCCESSFULLY!"
- "Sale Number: {sale_number}"
- "Change: {change_amount}" (if cash)
- "Loyalty Points Earned: {loyalty_points}"

↓

**Print Receipt**:

Display/print receipt with:
- Store name and logo
- Sale number
- Date and time
- Cashier name and role
- **Customer info** (if customer_id NOT NULL):
  - Customer name
  - Customer email
  - Customer segment (VIP/Premium/Regular/New)
- **"WALK-IN GUEST"** (if customer_id IS NULL)
- Line items:
  - Product name
  - Quantity × Unit price = Subtotal
- Cart subtotal
- Discount (if any)
- Tax (8%)
- **TOTAL**
- Payment method
- Payment amount
- Change (if cash)
- **Loyalty Points Section**:
  - **IF customer_id NOT NULL**:
    - Points earned this purchase: {loyalty_points_earned}
    - Previous balance: {previous_loyalty_points}
    - **New balance: {total_loyalty_points}**
  - **IF customer_id IS NULL**:
    - "No loyalty points (Walk-in guest)"
- Thank you message

↓

Save receipt to file: "receipts/receipt_{sale_number}.txt"

↓

INSERT INTO activity_logs (user_id, activity_type='SALE_COMPLETED', description='Sale {sale_number} completed')

↓

Clear shopping cart

↓

**DECISION**: Process another sale?
- **YES**: Loop back to START
- **NO**: Return to main menu

↓

**END**

---

# FLOWCHART 3: USER MANAGEMENT - CREATE NEW USER

**START**: Superadmin/Admin selects "Create New User"

↓

Display user creation form

↓

User enters:
- Username (3-50 characters)
- Full Name
- Email
- Role (dropdown: Superadmin, Admin, Store Manager, Sales Associate)
- Password
- Confirm Password

↓

**VALIDATION CHECKS**:

**DECISION**: Username length 3-50 characters AND alphanumeric + underscore only?
- **NO**: Display error "❌ Invalid username format", loop back
- **YES**: Continue

↓

Query: `SELECT user_id FROM users WHERE username = ?`

↓

**DECISION**: Username already exists?
- **YES**: Display error "❌ Username already exists", loop back
- **NO**: Continue

↓

**DECISION**: Valid email format (contains @ and .)?
- **NO**: Display error "❌ Invalid email format", loop back
- **YES**: Continue

↓

Query: `SELECT user_id FROM users WHERE email = ?`

↓

**DECISION**: Email already exists?
- **YES**: Display error "❌ Email already exists", loop back
- **NO**: Continue

↓

**DECISION**: Password length >= 8 characters?
- **NO**: Display error "❌ Password too short (minimum 8)", loop back
- **YES**: Continue

↓

**DECISION**: Password contains uppercase letter (A-Z)?
- **NO**: Display error "❌ Must contain uppercase letter", loop back
- **YES**: Continue

↓

**DECISION**: Password contains lowercase letter (a-z)?
- **NO**: Display error "❌ Must contain lowercase letter", loop back
- **YES**: Continue

↓

**DECISION**: Password contains digit (0-9)?
- **NO**: Display error "❌ Must contain digit", loop back
- **YES**: Continue

↓

**DECISION**: Password contains special character (!@#$%^&*)?
- **NO**: Display error "❌ Must contain special character", loop back
- **YES**: Continue

↓

**DECISION**: Password == Confirm Password?
- **NO**: Display error "❌ Passwords do not match", loop back
- **YES**: Continue

↓

Hash password using SHA-256

↓

INSERT INTO users:
```sql
INSERT INTO users (
  username,
  password_hash,
  email,
  full_name,
  role,
  is_active,
  two_factor_enabled,
  created_at
) VALUES (?, ?, ?, ?, ?, TRUE, FALSE, NOW())
```

↓

Get auto-generated user_id

↓

INSERT INTO activity_logs (user_id=current_admin, activity_type='USER_CREATED', description='Created user: {username}')

↓

Display success message:
- "✅ User created successfully!"
- "User ID: {user_id}"
- "Username: {username}"
- "Role: {role}"
- "Status: Active"

↓

**DECISION**: Create another user?
- **YES**: Loop back to START
- **NO**: Return to User Management menu

↓

**END**

---

# FLOWCHART 4: PASSWORD CHANGE PROCESS

**START**: User selects "Change My Password"

↓

Display password requirements:
- Minimum 8 characters
- At least 1 uppercase (A-Z)
- At least 1 lowercase (a-z)
- At least 1 digit (0-9)
- At least 1 special character (!@#$%^&*)

↓

User enters current password (hidden input ●●●●)

↓

Query: `SELECT password_hash FROM users WHERE user_id = ?`

↓

Hash entered current password with SHA-256

↓

**DECISION**: Hashed password matches stored hash?
- **NO**: Display error "❌ Current password incorrect", END
- **YES**: Continue

↓

User enters new password (hidden input ●●●●)

↓

User enters confirm new password (hidden input ●●●●)

↓

**DECISION**: New password == Confirm new password?
- **NO**: Display error "❌ Passwords do not match", loop back
- **YES**: Continue

↓

**VALIDATION CHECKS** (same as user creation):

**DECISION**: Length >= 8?
- **NO**: Display error, loop back
- **YES**: Continue

↓

**DECISION**: Contains uppercase?
- **NO**: Display error, loop back
- **YES**: Continue

↓

**DECISION**: Contains lowercase?
- **NO**: Display error, loop back
- **YES**: Continue

↓

**DECISION**: Contains digit?
- **NO**: Display error, loop back
- **YES**: Continue

↓

**DECISION**: Contains special character?
- **NO**: Display error, loop back
- **YES**: Continue

↓

**DECISION**: New password != current password?
- **NO**: Display error "❌ New password must be different from current", loop back
- **YES**: Continue

↓

Hash new password with SHA-256

↓

UPDATE users SET password_hash = ? WHERE user_id = ?

↓

INSERT INTO activity_logs (user_id, activity_type='PASSWORD_CHANGED', description='User changed password')

↓

Display success message:
- "✅ Password changed successfully!"
- "Your password has been updated securely"

↓

**END**

---

# FLOWCHART 5: INVENTORY RESTOCK PROCESS

**START**: User selects "Restock Product"

↓

User enters product ID or barcode

↓

Query: `SELECT product_id, barcode, product_name, stock_quantity, reorder_level, price FROM products WHERE product_id = ? OR barcode = ?`

↓

**DECISION**: Product found?
- **NO**: Display error "❌ Product not found", END
- **YES**: Continue

↓

Display current product details:
- Product ID: {product_id}
- Name: {product_name}
- Barcode: {barcode}
- **Current Stock: {stock_quantity} units**
- **Reorder Level: {reorder_level} units**
- Price: {price}

↓

**DECISION**: stock_quantity < reorder_level?
- **YES**: Display warning "⚠️  BELOW REORDER LEVEL - Restocking recommended"
- **NO**: Display info "✓ Stock level adequate"

↓

User enters restock quantity

↓

**DECISION**: Restock quantity > 0 AND <= 100,000?
- **NO**: Display error "❌ Invalid quantity (must be 1-100,000)", loop back
- **YES**: Continue

↓

Store previous_quantity = current stock_quantity

↓

Calculate new_quantity = previous_quantity + restock_quantity

↓

**BEGIN TRANSACTION**:

UPDATE products SET stock_quantity = new_quantity WHERE product_id = ?

↓

INSERT INTO inventory_transactions:
```sql
INSERT INTO inventory_transactions (
  product_id,
  transaction_type = 'RESTOCK',
  quantity = restock_quantity,
  previous_quantity,
  new_quantity,
  user_id,
  notes = 'Manual restock',
  created_at = NOW()
) VALUES (?, 'RESTOCK', ?, ?, ?, ?, 'Manual restock', NOW())
```

↓

**COMMIT TRANSACTION**

↓

INSERT INTO activity_logs (user_id, activity_type='INVENTORY_RESTOCK', description='Restocked product {product_id}')

↓

Display success message:
- "✅ Restock successful!"
- "Previous stock: {previous_quantity} units"
- "Added: {restock_quantity} units"
- "**New stock: {new_quantity} units**"

↓

**DECISION**: new_quantity < reorder_level?
- **YES**: Display warning "⚠️  Still below reorder level ({reorder_level} units)"
- **NO**: Display "✅ Stock level now adequate"

↓

**DECISION**: Restock another product?
- **YES**: Loop back to START
- **NO**: Return to inventory menu

↓

**END**

---

# FLOWCHART 6: CUSTOMER AUTOMATIC SEGMENTATION

**TRIGGER**: After sale insertion with customer_id

**START**: TRIGGER after_sale_update_customer fires

↓

**DECISION**: NEW.customer_id IS NOT NULL?
- **NO**: END (skip for walk-in guests)
- **YES**: Continue

↓

Query: `SELECT SUM(total_amount) as total FROM sales WHERE customer_id = ? AND sale_status = 'COMPLETED'`

↓

Store result in total_purchases variable

↓

Query: `SELECT SUM(loyalty_points_earned) as points FROM sales WHERE customer_id = ? AND sale_status = 'COMPLETED'`

↓

Store result in loyalty_points variable

↓

UPDATE customers SET:
- total_purchases = {calculated total}
- loyalty_points = {calculated points}
- last_purchase_date = NOW()

↓

CALL auto_update_customer_segment(customer_id)

↓

Get customer's total_purchases

↓

**DECISION TREE FOR SEGMENTATION**:

**DECISION**: total_purchases >= 20000?
- **YES**:
  - Set segment = 'VIP'
  - Set remarks = "VIP Customer - Priority service, Personal shopper, First access to new collections"
  - Go to UPDATE
- **NO**: Continue

↓

**DECISION**: total_purchases >= 5000?
- **YES**:
  - Set segment = 'Premium'
  - Set remarks = "Premium Customer - Exclusive previews, Special discounts"
  - Go to UPDATE
- **NO**: Continue

↓

**DECISION**: total_purchases >= 500?
- **YES**:
  - Set segment = 'Regular'
  - Set remarks = "Regular Customer - Loyalty member, Regular promotions"
  - Go to UPDATE
- **NO**: Continue

↓

Set segment = 'New'
Set remarks = "New Customer - Welcome bonus eligible"

↓

**UPDATE CUSTOMER**:

**DECISION**: Days since last_purchase_date > 90?
- **YES**: Append " | AT-RISK - Needs re-engagement" to remarks
- **NO**: Keep remarks as is

↓

UPDATE customers SET:
- customer_segment = {segment}
- remarks = {remarks}
- updated_at = NOW()
WHERE customer_id = ?

↓

INSERT INTO activity_logs (user_id=NULL, activity_type='SEGMENT_AUTO_UPDATE', description='Customer {customer_id} segment updated to {segment}')

↓

**END**

---

# FLOWCHART 7: ADD NEW CUSTOMER

**START**: User selects "Add New Customer"

↓

Display customer form

↓

User enters:
- Name (required)
- Email (required)
- Phone (optional)
- Remarks (optional)

↓

**VALIDATION**:

**DECISION**: Name not empty AND length 2-150?
- **NO**: Display error "❌ Name required (2-150 characters)", loop back
- **YES**: Continue

↓

**DECISION**: Email not empty?
- **NO**: Display error "❌ Email required", loop back
- **YES**: Continue

↓

**DECISION**: Email valid format (contains @ and domain)?
- **NO**: Display error "❌ Invalid email format", loop back
- **YES**: Continue

↓

Query: `SELECT customer_id FROM customers WHERE email = ?`

↓

**DECISION**: Email already exists?
- **YES**: Display error "❌ Email already registered", loop back
- **NO**: Continue

↓

INSERT INTO customers:
```sql
INSERT INTO customers (
  name,
  email,
  phone,
  customer_segment = 'New',
  total_purchases = 0.00,
  loyalty_points = 0,
  remarks,
  created_at = NOW()
) VALUES (?, ?, ?, 'New', 0.00, 0, ?, NOW())
```

↓

Get auto-generated customer_id

↓

INSERT INTO activity_logs (user_id, activity_type='CUSTOMER_ADDED', description='Added customer: {name}')

↓

Display success message:
- "✅ Customer added successfully!"
- "Customer ID: {customer_id}"
- "Name: {name}"
- "Email: {email}"
- "Segment: New"
- "Loyalty Points: 0"

↓

**DECISION**: Add another customer?
- **YES**: Loop back to START
- **NO**: Return to customer menu

↓

**END**

---

# FLOWCHART 8: INVENTORY LOW STOCK ALERT CHECK

**START**: User selects "View Low Stock Products"

↓

Query: `SELECT product_id, barcode, product_name, stock_quantity, reorder_level, price FROM products WHERE stock_quantity < reorder_level AND is_active = TRUE ORDER BY stock_quantity ASC`

↓

**DECISION**: Any results found?
- **NO**: 
  - Display message "✅ No low stock products found"
  - Display "All products have adequate stock levels"
  - END
- **YES**: Continue

↓

Display header:
```
⚠️  LOW STOCK ALERT
The following products are below reorder level:
```

↓

**FOR EACH low stock product**:

Display:
- Product ID: {product_id}
- Name: {product_name}
- Barcode: {barcode}
- **Current Stock: {stock_quantity} units** 🔴
- **Reorder Level: {reorder_level} units**
- **Deficit: {reorder_level - stock_quantity} units**
- Price: {price}
- **Action: RESTOCK NEEDED**

↓

Calculate totals:
- Total low stock products: {count}
- Total deficit units: {sum of all deficits}

↓

Display summary:
- "Total Products Below Reorder Level: {count}"
- "Total Units Needed for Restock: {total_deficit}"

↓

**DECISION**: User wants to restock now?
- **YES**: Navigate to Restock Product flow
- **NO**: Return to inventory menu

↓

**END**

---

# FLOWCHART 9: GENERATE DAILY SALES REPORT

**START**: User selects "Daily Sales Report"

↓

User enters date (YYYY-MM-DD) or selects "Today"

↓

**DECISION**: Date format valid?
- **NO**: Display error "❌ Invalid date format", loop back
- **YES**: Continue

↓

Query sales data for selected date:
```sql
SELECT 
  COUNT(*) as transaction_count,
  SUM(total_amount) as total_revenue,
  AVG(total_amount) as avg_transaction,
  SUM(tax_amount) as total_tax,
  payment_method,
  COUNT(*) as method_count
FROM sales
WHERE DATE(created_at) = ?
AND sale_status = 'COMPLETED'
GROUP BY payment_method
```

↓

Query top products:
```sql
SELECT 
  p.product_name,
  SUM(si.quantity) as units_sold,
  SUM(si.total) as revenue
FROM sale_items si
JOIN products p ON si.product_id = p.product_id
JOIN sales s ON si.sale_id = s.sale_id
WHERE DATE(s.created_at) = ?
GROUP BY p.product_id
ORDER BY revenue DESC
LIMIT 5
```

↓

Query staff performance:
```sql
SELECT 
  u.full_name,
  u.role,
  COUNT(s.sale_id) as sales_count,
  SUM(s.total_amount) as total_sales
FROM sales s
JOIN users u ON s.user_id = u.user_id
WHERE DATE(s.created_at) = ?
GROUP BY u.user_id
ORDER BY total_sales DESC
```

↓

Query customer insights:
```sql
SELECT 
  COUNT(CASE WHEN customer_id IS NOT NULL THEN 1 END) as registered_customers,
  COUNT(CASE WHEN customer_id IS NULL THEN 1 END) as walk_in_guests,
  SUM(loyalty_points_earned) as total_points_issued
FROM sales
WHERE DATE(created_at) = ?
```

↓

**DECISION**: Any sales found for date?
- **NO**:
  - Display "ℹ️  No sales found for {date}"
  - END
- **YES**: Continue

↓

Display report:

```
╔═══════════════════════════════════════════╗
║     📊 DAILY SALES REPORT                 ║
║     Date: {date}                          ║
╚═══════════════════════════════════════════╝

SUMMARY:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Total Transactions:           {count}
Total Revenue:          {total_revenue}
Average Transaction:    {avg_transaction}
Total Tax Collected:      {total_tax}

PAYMENT METHODS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Cash:     {count} | {amount} ({percentage}%)
Card:     {count} | {amount} ({percentage}%)
Mobile:   {count} | {amount} ({percentage}%)
Check:    {count} | {amount} ({percentage}%)

TOP 5 PRODUCTS SOLD:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. {product_name}    {units} units | {revenue}
2. {product_name}    {units} units | {revenue}
3. {product_name}    {units} units | {revenue}
4. {product_name}    {units} units | {revenue}
5. {product_name}    {units} units | {revenue}

STAFF PERFORMANCE:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
{staff_name} ({role}):  {count} sales | {amount}

CUSTOMER INSIGHTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Registered Customers:  {count} ({percentage}%)
Walk-in Guests:        {count} ({percentage}%)
Walk-in Members:       {count} ({percentage}%)
Loyalty Points Issued: {total_points} pts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Report generated: {timestamp} by {user_name}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

↓

**DECISION**: Export report?
- **YES**: 
  - INSERT INTO reports (report_type='DAILY_SALES', report_name, parameters, user_id)
  - Save to file "reports/daily_sales_{date}.txt"
  - Display "✅ Report saved"
- **NO**: Skip

↓

**END**

---

# FLOWCHART 10: AI PRODUCT RECOMMENDATIONS

**START**: User selects "AI Product Recommendations"

↓

Display options:
1. Recommendations for specific customer
2. General trending products
3. Bundle suggestions

↓

User selects option

↓

**IF Option 1: Customer Recommendations**:

User enters customer ID

↓

Query: `SELECT customer_id, name FROM customers WHERE customer_id = ?`

↓

**DECISION**: Customer exists?
- **NO**: Display error "❌ Customer not found", END
- **YES**: Continue

↓

Query customer purchase history:
```sql
SELECT 
  p.category_id,
  c.category_name,
  COUNT(*) as purchase_count
FROM sales s
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN products p ON si.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
WHERE s.customer_id = ?
GROUP BY p.category_id
ORDER BY purchase_count DESC
LIMIT 3
```

↓

Get customer's preferred categories

↓

Query AI recommendations based on:
- Customer's purchase history
- Similar customers' purchases
- Trending products in preferred categories

```sql
SELECT 
  p.product_id,
  p.product_name,
  p.price,
  COUNT(si.sale_id) as popularity
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
WHERE p.category_id IN (customer's preferred categories)
  AND p.product_id NOT IN (customer's already purchased products)
  AND p.is_active = TRUE
GROUP BY p.product_id
ORDER BY popularity DESC
LIMIT 10
```

↓

**IF Option 2: General Trending**:

Query:
```sql
SELECT 
  p.product_id,
  p.product_name,
  p.price,
  COUNT(si.sale_id) as sales_count,
  SUM(si.total) as total_revenue
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
JOIN sales s ON si.sale_id = s.sale_id
WHERE s.created_at >= DATE_SUB(NOW(), INTERVAL 30 DAY)
  AND p.is_active = TRUE
GROUP BY p.product_id
ORDER BY sales_count DESC
LIMIT 10
```

↓

**IF Option 3: Bundle Suggestions**:

Query frequently bought together:
```sql
SELECT 
  p1.product_name as product_1,
  p2.product_name as product_2,
  COUNT(*) as times_bought_together
FROM sale_items si1
JOIN sale_items si2 ON si1.sale_id = si2.sale_id AND si1.product_id < si2.product_id
JOIN products p1 ON si1.product_id = p1.product_id
JOIN products p2 ON si2.product_id = p2.product_id
GROUP BY si1.product_id, si2.product_id
HAVING times_bought_together >= 3
ORDER BY times_bought_together DESC
LIMIT 10
```

↓

Display recommendations with:
- Product name
- Price
- Popularity score
- Recommendation reason
- Stock availability

↓

**DECISION**: User wants to add recommended product to cart?
- **YES**: Navigate to sales module
- **NO**: Continue viewing

↓

**END**

---

# FLOWCHART 11: ERROR HANDLING - GENERAL PATTERN

**START**: Any operation begins

↓

**TRY BLOCK**:

Validate all inputs

↓

**DECISION**: All inputs valid?
- **NO**: Throw validation exception
- **YES**: Continue

↓

Check database connection

↓

**DECISION**: Database connected?
- **NO**: Throw connection exception
- **YES**: Continue

↓

**BEGIN TRANSACTION** (for data modification operations)

↓

Execute business logic

↓

**DECISION**: Operation successful?
- **NO**: Throw operation exception
- **YES**: Continue

↓

**COMMIT TRANSACTION**

↓

Log success to activity_logs

↓

Display success message to user

↓

Return to calling menu

↓

**END (Success Path)**

---

**CATCH BLOCK**:

**DECISION**: Exception type?

**IF SQLException**:
- ROLLBACK transaction
- Log error to system logs
- Display user-friendly message:
  - "❌ DATABASE ERROR"
  - "A database error occurred"
  - "Error: {safe error message}"
  - "💡 TIP: Please try again or contact support"
- Log full error details (SQL state, error code)
- **DECISION**: Critical error?
  - **YES**: Terminate operation, return to main menu
  - **NO**: Allow retry, loop back

**IF ValidationException**:
- No transaction to rollback
- Display specific validation error:
  - "❌ VALIDATION ERROR"
  - "{specific validation message}"
  - "💡 TIP: {helpful suggestion}"
  - "💡 EXAMPLE: {correct format example}"
- Allow immediate retry, loop back

**IF IOException**:
- Log error
- Display:
  - "❌ FILE ERROR"
  - "Unable to read/write file"
  - "💡 TIP: Check file permissions"
- Allow retry or skip file operation

**IF ConnectionException**:
- Log error
- Display:
  - "❌ CONNECTION ERROR"
  - "Cannot connect to database"
  - "💡 ACTION: Check if MySQL service is running"
  - "💡 TIP: Verify network connection"
- **DECISION**: Auto-retry?
  - **YES**: Wait 5 seconds, retry (max 3 attempts)
  - **NO**: Return to main menu

**IF UnknownException**:
- ROLLBACK transaction
- Log full stack trace
- Display:
  - "❌ SYSTEM ERROR"
  - "An unexpected error occurred"
  - "Error has been logged"
  - "💡 ACTION: Contact system administrator"
- Return to main menu

↓

**END (Error Path)**

---

# DIAGRAM REQUIREMENTS:

**Standard Flowchart Symbols:**
- **Oval**: START / END terminals
- **Rectangle**: Process / Action steps
- **Diamond**: Decision points (YES/NO branches)
- **Parallelogram**: Input / Output operations
- **Cylinder**: Database operations
- **Rounded Rectangle**: Sub-processes
- **Arrow**: Flow direction

**Color Coding:**
- 🔵 **Blue**: User input / User actions
- 🟢 **Green**: Process steps / Calculations
- 🟡 **Yellow**: Decision points
- 🟠 **Orange**: Database operations
- 🔴 **Red**: Error messages / Validation failures
- 🟢 **Green**: Success messages
- 🟣 **Purple**: Triggers / Automated processes

**Annotations:**
- Show SQL queries in database operation nodes
- Include validation rules in decision nodes
- Add error messages in failure paths
- Show formulas in calculation nodes
- Indicate transaction boundaries (BEGIN/COMMIT/ROLLBACK)
- Mark trigger execution points
- Show loop conditions clearly

**Layout:**
- Vertical flow (top to bottom)
- Clear YES/NO labels on decision branches
- Align related elements
- Use proper spacing
- Group related processes
- Show nested loops clearly
- Indicate parallel processes where applicable

**Labels:**
- Use action verbs for processes ("Calculate", "Display", "Insert")
- Use questions for decisions ("Is valid?", "Exists?")
- Be specific with error messages
- Include field names and values
- Show data transformations

**OUTPUT FORMAT:**
- Generate as professional flowcharts
- Use standard UML notation
- Include legend for colors and symbols
- Ensure all paths connect properly
- Make diagrams suitable for technical documentation
- Optimize for printing and presentation
- Add page breaks for large flowcharts if needed

---

**SUMMARY**:

This comprehensive set includes flowcharts for:
1. ✅ User Authentication & Login (with lockout)
2. ✅ Complete Sales Transaction (with 4 customer types)
3. ✅ User Management - Create User
4. ✅ Password Change Process
5. ✅ Inventory Restock
6. ✅ Customer Automatic Segmentation
7. ✅ Add New Customer
8. ✅ Inventory Low Stock Alert
9. ✅ Daily Sales Report Generation
10. ✅ AI Product Recommendations
11. ✅ Error Handling Pattern

**Total: 11 comprehensive flowcharts covering ALL major system processes**

---

**END OF PROMPT**
