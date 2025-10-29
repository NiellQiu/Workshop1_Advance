# ERASER.IO PROMPT - SYSTEM FLOWCHARTS
## Designer Retail Management System

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create comprehensive flowcharts for a Designer Retail Management System with the following specifications:

### FLOWCHART 1: USER LOGIN AND AUTHENTICATION FLOW

Create a detailed flowchart showing:
- START: User launches application
- Display login screen with username and password fields
- User enters credentials
- DECISION: Check if fields are empty
  - YES: Display error "Username and password required", loop back
  - NO: Continue
- Hash password using SHA-256
- Query database: SELECT * FROM users WHERE username = ?
- DECISION: User exists?
  - NO: Log failed attempt, display "Invalid credentials", loop back
  - YES: Continue
- DECISION: Password hash matches?
  - NO: Log failed attempt, increment counter, display "Invalid credentials"
  - YES: Continue
- DECISION: Account active (is_active = TRUE)?
  - NO: Display "Account inactive", loop back
  - YES: Continue
- DECISION: Failed login attempts < 5?
  - NO: Display "Account locked", loop back
  - YES: Continue
- Create user session object
- Log successful login to activity_logs
- Update last_login timestamp
- DECISION: User role?
  - Superadmin: Show Superadmin Menu (8 options)
  - Admin: Show Admin Menu (8 options)
  - Store Manager: Show Store Manager Menu (7 options)
  - Sales Associate: Show Sales Associate Menu (5 options)
- END

Use standard flowchart symbols:
- Ovals for START/END
- Rectangles for processes
- Diamonds for decisions
- Parallelograms for input/output
- Arrows showing flow direction

---

### FLOWCHART 2: COMPLETE SALES TRANSACTION FLOW

Create a detailed flowchart showing:
- START: User selects "Sales Processing"
- Initialize empty shopping cart
- Display sales menu with 10 options
- LOOP: Add items to cart
  - User enters barcode or product ID
  - Query database: SELECT * FROM products WHERE barcode = ?
  - DECISION: Product found?
    - NO: Display error "Product not found", loop back
    - YES: Continue
  - User enters quantity
  - DECISION: Quantity <= stock_quantity?
    - NO: Display error "Insufficient stock (Available: X)", loop back
    - YES: Continue
  - Add item to cart: Store {product, quantity, unit_price, subtotal}
  - Display updated cart with subtotal
  - DECISION: Add more items?
    - YES: Loop back to add items
    - NO: Continue to checkout
- DECISION: Cart empty?
  - YES: Display error "Cart is empty", return to menu
  - NO: Continue
- Display cart summary
- DECISION: Apply discount?
  - YES: 
    - User selects discount type (Percentage/Fixed/Coupon)
    - User enters discount value
    - DECISION: Valid discount (0-100% or amount <= subtotal)?
      - NO: Display error, loop back
      - YES: Calculate discount, update totals
  - NO: Continue
- Calculate subtotal
- Calculate tax (8%) based on category tax rates
- Calculate total = subtotal - discount + tax
- DECISION: Link to customer?
  - Option 1: Search existing customer
    - User enters search term
    - Query: SELECT * FROM customers WHERE name LIKE ? OR email LIKE ?
    - Display matching customers
    - User selects customer
    - Set customer_id
  - Option 2: Quick add new customer
    - User enters name, email, phone
    - Validate email unique
    - INSERT INTO customers
    - Set customer_id
  - Option 3: Walk-in sale
    - Set customer_id = NULL
- Display payment options: 1.Cash 2.Card 3.Mobile 4.Check
- User selects payment method
- User enters payment amount
- DECISION: Payment method = Cash?
  - YES: DECISION: Payment amount >= total?
    - NO: Display error "Insufficient payment", loop back
    - YES: Calculate change = payment - total
  - NO: Set payment amount = total, change = 0
- Generate unique sale_number format: S[YYYYMMDD][Sequence]
- Calculate loyalty points = FLOOR(total_amount)
- BEGIN TRANSACTION:
  - INSERT INTO sales (customer_id, sale_number, user_id, subtotal, discount_amount, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned)
  - Get auto-generated sale_id
  - FOR EACH item in cart:
    - INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
    - UPDATE products SET stock_quantity = stock_quantity - quantity WHERE product_id = ?
  - COMMIT TRANSACTION
- TRIGGER FIRES: after_sale_update_customer
  - DECISION: customer_id IS NOT NULL?
    - YES:
      - UPDATE customers SET total_purchases = SUM(all sales), loyalty_points = SUM(all points_earned), last_purchase_date = NOW()
      - CALL auto_update_customer_segment(customer_id)
        - Calculate total_purchases
        - DECISION: total >= $20,000? → Segment = VIP
        - ELSE DECISION: total >= $5,000? → Segment = Premium
        - ELSE DECISION: total >= $500? → Segment = Regular
        - ELSE: Segment = New
        - UPDATE customers SET customer_segment, remarks
    - NO: Skip customer update
- Display success message
- Print receipt showing:
  - Sale number
  - Date and time
  - Cashier name
  - Customer name (if linked)
  - List of items with prices
  - Subtotal, discount, tax, total
  - Payment method and change
  - Loyalty points earned
  - Customer's new point balance
- Clear shopping cart
- END

---

### FLOWCHART 3: CUSTOMER AUTOMATIC SEGMENTATION PROCESS

Create a flowchart showing:
- START: Sale inserted with customer_id
- TRIGGER: after_sale_update_customer fires
- DECISION: customer_id IS NOT NULL?
  - NO: End (skip for walk-in sales)
  - YES: Continue
- Query: SELECT SUM(total_amount) as total FROM sales WHERE customer_id = ? AND sale_status = 'COMPLETED'
- Store result in total_purchases variable
- UPDATE customers SET total_purchases = result
- Query: SELECT SUM(loyalty_points_earned) as points FROM sales WHERE customer_id = ? AND sale_status = 'COMPLETED'
- Store result in loyalty_points variable
- UPDATE customers SET loyalty_points = result
- UPDATE customers SET last_purchase_date = NOW()
- CALL auto_update_customer_segment(customer_id)
- DECISION: total_purchases >= 20000?
  - YES: Set segment = "VIP", remark = "VIP Customer - Priority service, Personal shopper"
  - NO: DECISION: total_purchases >= 5000?
    - YES: Set segment = "Premium", remark = "Premium Customer - Exclusive previews"
    - NO: DECISION: total_purchases >= 500?
      - YES: Set segment = "Regular", remark = "Regular Customer - Loyalty member"
      - NO: Set segment = "New", remark = "New Customer - Welcome bonus eligible"
- DECISION: Days since last_purchase > 90?
  - YES: Append to remark " | AT-RISK - Needs engagement"
- UPDATE customers SET customer_segment = segment, remarks = remark WHERE customer_id = ?
- END

---

### FLOWCHART 4: INVENTORY RESTOCK PROCESS

Create a flowchart showing:
- START: User selects "Restock Product"
- User enters product ID or barcode
- Query: SELECT * FROM products WHERE product_id = ? OR barcode = ?
- DECISION: Product found?
  - NO: Display error "Product not found", END
  - YES: Continue
- Display current product details:
  - Product name
  - Current stock quantity
  - Reorder level
- User enters restock quantity
- DECISION: Quantity > 0?
  - NO: Display error "Quantity must be positive", loop back
  - YES: Continue
- Store previous_quantity = current stock_quantity
- Calculate new_quantity = previous_quantity + restock_quantity
- BEGIN TRANSACTION:
  - UPDATE products SET stock_quantity = new_quantity WHERE product_id = ?
  - INSERT INTO inventory_transactions (product_id, transaction_type='RESTOCK', quantity=restock_quantity, previous_quantity, new_quantity, user_id, notes)
- COMMIT TRANSACTION
- Display success message:
  - "Restock successful!"
  - "Previous stock: X units"
  - "Added: Y units"
  - "New stock: Z units"
- DECISION: new_quantity < reorder_level?
  - YES: Display warning "Still below reorder level (Reorder: R units)"
  - NO: Display "Stock level adequate"
- END

---

### FLOWCHART 5: PASSWORD CHANGE PROCESS

Create a flowchart showing:
- START: User selects "Change My Password"
- Display password requirements:
  - Minimum 8 characters
  - At least 1 uppercase (A-Z)
  - At least 1 lowercase (a-z)
  - At least 1 digit (0-9)
  - At least 1 special character (!@#$%^&*)
- User enters current password (hidden input)
- Query: SELECT password_hash FROM users WHERE user_id = ?
- Hash entered current password with SHA-256
- DECISION: Hashes match?
  - NO: Display error "Current password incorrect", END
  - YES: Continue
- User enters new password (hidden input)
- User enters confirm new password (hidden input)
- DECISION: New passwords match?
  - NO: Display error "Passwords do not match", loop back
  - YES: Continue
- Validate new password:
  - DECISION: Length >= 8?
    - NO: Display error "Password too short", loop back
  - DECISION: Contains uppercase?
    - NO: Display error "Must contain uppercase letter", loop back
  - DECISION: Contains lowercase?
    - NO: Display error "Must contain lowercase letter", loop back
  - DECISION: Contains digit?
    - NO: Display error "Must contain digit", loop back
  - DECISION: Contains special character?
    - NO: Display error "Must contain special character", loop back
- DECISION: New password != current password?
  - NO: Display error "New password must be different", loop back
  - YES: Continue
- Hash new password with SHA-256
- UPDATE users SET password_hash = new_hash WHERE user_id = ?
- INSERT INTO activity_logs (user_id, activity_type='PASSWORD_CHANGED', description)
- Display success message "Password changed successfully!"
- END

---

**DIAGRAM REQUIREMENTS:**
- Use professional flowchart symbols and colors
- Show clear YES/NO paths for all decisions
- Include error handling paths
- Show database operations in distinct color
- Use different colors for:
  - User input (blue)
  - Process/calculation (green)
  - Decision points (yellow)
  - Database operations (orange)
  - Error messages (red)
  - Success messages (green)
- Add annotations for important business logic
- Make it suitable for technical documentation

**OUTPUT FORMAT:**
- Generate as a flowchart diagram
- Use standard UML flowchart notation
- Include legend for symbols and colors
- Ensure readability with proper spacing
- Add notes for complex logic

---

**END OF PROMPT**
