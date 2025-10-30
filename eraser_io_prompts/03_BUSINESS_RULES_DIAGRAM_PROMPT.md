# ERASER.IO PROMPT - BUSINESS RULES DIAGRAM
## Designer Retail Management System

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create visual business rules diagrams for a Designer Retail Management System showing all critical business logic and rules:

### DIAGRAM 1: CUSTOMER SEGMENTATION RULES

Create a decision tree diagram showing:

**ROOT: Customer Total Purchases**

Branch 1: total_purchases >= $20,000
- RESULT: Segment = VIP
- Benefits:
  - Priority service
  - Personal shopper available
  - First access to new collections
  - Special VIP events
- Remark: "VIP Customer - Highest priority, exclusive treatment"

Branch 2: $5,000 <= total_purchases < $20,000
- RESULT: Segment = Premium
- Benefits:
  - Exclusive previews
  - Special discounts
  - Premium customer service
- Remark: "Premium Customer - Special privileges, exclusive offers"

Branch 3: $500 <= total_purchases < $5,000
- RESULT: Segment = Regular
- Benefits:
  - Loyalty program member
  - Regular promotions
  - Points accumulation
- Remark: "Regular Customer - Valued loyalty member"

Branch 4: total_purchases < $500
- RESULT: Segment = New
- Benefits:
  - Welcome bonus eligible
  - New customer promotions
- Remark: "New Customer - Welcome to our store"

**ADDITIONAL RULE: At-Risk Detection**
- Condition: last_purchase_date > 90 days ago
- Action: Append " | AT-RISK" to segment
- Trigger: Send re-engagement promotions

**IMPLEMENTATION:**
- Automatic via database trigger: after_sale_update_customer
- Stored procedure: auto_update_customer_segment(customer_id)
- Updates after every completed sale

---

### DIAGRAM 2: LOYALTY POINTS RULES

Create a flowchart showing:

**RULE 1: Points Earning**
- Formula: loyalty_points_earned = FLOOR(total_amount)
- Example: $1,234.56 purchase = 1,234 points
- Applies to: Total amount after discounts
- Rate: 1 point = $1 spent

**RULE 2: Points Accumulation**
- Trigger: After each sale completion
- Calculation: SUM(loyalty_points_earned) from all COMPLETED sales
- Storage: customers.loyalty_points column
- Display: On receipt and customer lookup

**RULE 3: Eligibility**
- Registered customers: Full point accumulation
- New customers: Start earning immediately
- Walk-in members: Full point accumulation + customer ID for future
- Walk-in guests: Points calculated but NOT accumulated (customer_id = NULL)

**RULE 4: Point Redemption (Future)**
- Not yet implemented
- Placeholder for future feature

**WORKFLOW:**
```
Sale Completed
    ↓
Calculate Points = FLOOR(total_amount)
    ↓
Store in sales.loyalty_points_earned
    ↓
Customer Type Check:
    ├─ Existing Customer (customer_id NOT NULL)
    │     → Accumulate to customers.loyalty_points
    │     → Update total_purchases
    │     → Update segment if needed
    │
    ├─ New Customer (just added)
    │     → Accumulate to customers.loyalty_points
    │     → First purchase recorded
    │     → Segment = 'New'
    │
    ├─ Walk-in Member (customer_id NOT NULL)
    │     → Accumulate to customers.loyalty_points
    │     → Provide customer ID for future visits
    │     → Can return and identify by ID
    │
    └─ Walk-in Guest (customer_id = NULL)
          → Points shown on receipt only
          → NOT accumulated in database
          → No customer tracking
```

---

### DIAGRAM 3: SALES PROCESSING RULES

Create a structured rule diagram showing:

**RULE GROUP 1: Cart Management**

Rule 3.1: Minimum Items
- Condition: Cart must contain at least 1 item
- Validation: Before checkout
- Action: If empty, display error and block checkout

Rule 3.2: Stock Validation
- Condition: Quantity requested <= stock_quantity
- Validation: When adding to cart
- Action: If insufficient, display "Available: X units" error

Rule 3.3: Product Active
- Condition: product.is_active = TRUE
- Validation: When adding to cart
- Action: If inactive, reject with "Product not available"

**RULE GROUP 2: Discount Rules**

Rule 3.4: Percentage Discount Range
- Condition: 0% <= discount <= 100%
- Validation: When applying discount
- Formula: discount_amount = subtotal × (discount / 100)

Rule 3.5: Fixed Discount Limit
- Condition: fixed_discount <= subtotal
- Validation: When applying discount
- Action: If exceeds, reject with "Discount exceeds subtotal"

Rule 3.6: Discount Application
- Order: Discount applied to subtotal BEFORE tax
- Formula: total = (subtotal - discount) + tax

**RULE GROUP 3: Payment Rules**

Rule 3.7: Cash Payment Validation
- Condition: payment_amount >= total_amount
- Validation: For CASH method only
- Formula: change_amount = payment_amount - total_amount

Rule 3.8: Non-Cash Payment
- Condition: payment_amount = total_amount (exact)
- Applies to: CARD, MOBILE, CHECK methods
- Result: change_amount = 0

**RULE GROUP 4: Transaction Integrity**

Rule 3.9: Sale Number Generation
- Format: S[YYYYMMDD][Sequence]
- Example: S20241027001
- Uniqueness: Enforced by UNIQUE constraint

Rule 3.10: Stock Deduction
- Trigger: Immediately after sale completion
- Formula: new_stock = current_stock - quantity_sold
- Validation: Prevent negative stock (enforced at cart level)

---

### DIAGRAM 4: USER ACCOUNT SECURITY RULES

Create a security policy diagram showing:

**RULE GROUP 1: Password Requirements**

Rule 4.1: Password Strength
- Minimum length: 8 characters
- Required: At least 1 uppercase letter (A-Z)
- Required: At least 1 lowercase letter (a-z)
- Required: At least 1 digit (0-9)
- Required: At least 1 special character (!@#$%^&*)
- Validation: Before accepting new password
- Examples:
  - "Pass123!" → Valid ✅
  - "password" → Invalid (missing upper, digit, special) ❌

Rule 4.2: Password Hashing
- Algorithm: SHA-256
- Storage: password_hash VARCHAR(255)
- Hash length: 64 characters (hex)
- Plain text: NEVER stored

Rule 4.3: Password Change
- Verification: Current password must be validated first
- Constraint: New password ≠ current password
- Confirmation: New password must be entered twice

**RULE GROUP 2: Account Lockout**

Rule 4.4: Failed Login Threshold
- Limit: 5 consecutive failed attempts
- Time Window: 30 minutes
- Action: Lock account after 5th failure
- Unlock: Admin/Superadmin can manually unlock OR 30-minute timeout

Rule 4.5: Account Status
- Active accounts: is_active = TRUE (can login)
- Inactive accounts: is_active = FALSE (cannot login)
- Check: Performed during login validation

**RULE GROUP 3: Role-Based Access Control (RBAC)**

Rule 4.6: Role Permissions Matrix
```
Feature              | Superadmin | Admin | Store Mgr | Sales Assoc
---------------------|------------|-------|-----------|------------
User Management      |     ✅     |  ✅   |    ❌     |     ❌
Customer Management  |     ✅     |  ✅   |    ✅     |  View Only
Sales Processing     |     ✅     |  ✅   |    ✅     |     ✅
Inventory Mgmt       |     ✅     |  ✅   |    ✅     |  View Only
Reports (Full)       |     ✅     |  ✅   |    ✅     |  Limited
AI Features          |     ✅     |  ✅   |    ✅     |     ✅
Change Own Password  |     ✅     |  ✅   |    ✅     |     ✅
```

Rule 4.7: Menu Access
- Display: Only show menu options authorized for user's role
- Enforcement: Verify role before executing any function
- Audit: Log all access attempts (successful and denied)

---

### DIAGRAM 5: INVENTORY MANAGEMENT RULES

Create a rule diagram showing:

**RULE GROUP 1: Stock Control**

Rule 5.1: Non-Negative Stock
- Constraint: stock_quantity >= 0 always
- Enforcement: Validation before sale/adjustment
- Action: Reject operations that would create negative stock

Rule 5.2: Reorder Alert
- Condition: stock_quantity < reorder_level
- Action: Display warning "Low Stock Alert"
- Report: Include in low stock report

Rule 5.3: Stock Update Transaction
- Type: SALE → Decrease stock
- Type: RESTOCK → Increase stock
- Type: ADJUSTMENT → Manual change
- Type: AUDIT → Correction
- Type: RETURN → Increase stock
- Logging: All changes logged in inventory_transactions

**RULE GROUP 2: Product Validation**

Rule 5.4: Unique Barcode
- Constraint: Barcode must be unique
- Validation: Before creating new product
- Action: Reject duplicate barcodes

Rule 5.5: Price Validation
- Condition: price > 0
- Condition: cost > 0
- Warning: If cost >= price (negative margin)

Rule 5.6: Product Naming
- Length: 3-200 characters
- Required: product_name must NOT be empty

---

### DIAGRAM 6: DATA VALIDATION RULES

Create a validation rule matrix:

**INPUT VALIDATION RULES:**

Rule 6.1: Numeric Inputs
- Type: Integer fields (quantity, stock, etc.)
- Validation: Must be valid integer
- Range: Min and max values enforced
- Error: "Please enter a valid number (e.g., 1, 5, 10)"

Rule 6.2: Decimal Inputs
- Type: Money fields (price, cost, amounts)
- Validation: Must be valid decimal
- Precision: Maximum 2 decimal places
- Error: "Please enter a valid amount (e.g., 99.99)"

Rule 6.3: Email Format
- Pattern: local@domain.extension
- Validation: Regex pattern match
- Uniqueness: Must be unique (users and customers)
- Error: "Please enter valid email (e.g., user@example.com)"

Rule 6.4: Date Format
- Format: YYYY-MM-DD
- Validation: Valid date
- Range: Appropriate date ranges for reports
- Error: "Please enter date as YYYY-MM-DD"

Rule 6.5: String Length
```
Field               | Min Length | Max Length | Required
--------------------|------------|------------|----------
Username            |     3      |     50     |   YES
Email               |     5      |    100     |   YES
Full Name           |     2      |    100     |   YES
Customer Name       |     2      |    150     |   YES
Product Name        |     3      |    200     |   YES
Phone               |     0      |     20     |   NO
```

---

### DIAGRAM REQUIREMENTS:

**Visual Style:**
- Use decision trees for hierarchical rules
- Use flowcharts for process rules
- Use matrices/tables for permission rules
- Use color coding:
  - Green: Validation passed / Approved
  - Red: Validation failed / Rejected
  - Yellow: Warning / Caution
  - Blue: Information / Process step
- Add icons for different rule types:
  - 🛡️ Security rules
  - 💰 Financial rules
  - ✅ Validation rules
  - 🔄 Process rules
  - 📊 Business logic rules

**Annotations:**
- Include rule ID for reference (e.g., BR-SP-001)
- Show enforcement point (database, application, both)
- Indicate priority (Critical, High, Medium, Low)
- Add examples for clarity
- Show error messages for validation failures

**OUTPUT FORMAT:**
- Generate as structured diagrams
- Use clear, readable fonts
- Ensure logical grouping of related rules
- Make suitable for business documentation
- Include legend for symbols and colors

---

**END OF PROMPT**
