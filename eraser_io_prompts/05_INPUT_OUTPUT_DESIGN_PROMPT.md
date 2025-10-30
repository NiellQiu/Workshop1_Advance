# ERASER.IO PROMPT - INPUT/OUTPUT DESIGN
## Designer Retail Management System

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create comprehensive input/output design diagrams for a Designer Retail Management System showing all user interfaces, forms, reports, and data flow:

### DIAGRAM 1: USER INTERFACE HIERARCHY

Create a UI structure diagram showing:

**ROOT: Application Start**

Level 1: Login Screen
- Input: Username field
- Input: Password field (hidden)
- Button: Login
- Button: Exit
- Display: System logo and title

Level 2: Main Menu (Role-Based)
├─ Superadmin Menu (8 options + logout)
├─ Admin Menu (8 options + logout)
├─ Store Manager Menu (7 options + logout)
└─ Sales Associate Menu (5 options + logout)

Level 3: Module Menus
├─ User Management (7 sub-options)
│  ├─ View All Users
│  ├─ Create New User
│  ├─ Update User
│  ├─ Delete User
│  ├─ Reset Password
│  ├─ Activate/Deactivate Account
│  └─ Unlock Account
│
├─ Sales Processing (10 sub-options)
│  ├─ Add Item by Barcode
│  ├─ Add Item by ID
│  ├─ View Cart
│  ├─ Remove Item
│  ├─ Update Quantity
│  ├─ Apply Percentage Discount
│  ├─ Apply Fixed Discount
│  ├─ Apply Coupon
│  ├─ Checkout
│  └─ Clear Cart
│
├─ Customer Management (10 sub-options)
│  ├─ View All Customers
│  ├─ Search Customer
│  ├─ Add New Customer
│  ├─ Update Customer
│  ├─ View Customer Details
│  ├─ Add Remark
│  ├─ View by Segment
│  ├─ Auto-Update Segments
│  ├─ Segment Statistics
│  └─ At-Risk Customers
│
├─ Inventory Management (8 sub-options)
├─ Reporting (7 sub-options)
└─ AI Features (4 sub-options)

---

### DIAGRAM 2: INPUT FORM DESIGNS

Create detailed form layouts:

**FORM 1: LOGIN SCREEN**
```
╔═══════════════════════════════════════════════╗
║   DESIGNER RETAIL MANAGEMENT SYSTEM (DRMS)   ║
║              Version 1.0                      ║
╚═══════════════════════════════════════════════╝

┌───────────────────────────────────────────────┐
│           🔐 USER LOGIN                       │
└───────────────────────────────────────────────┘

👤 Username:
💡 TIP: Enter your system username (3-50 characters)
┌───────────────────────────────────────────────┐
│ [                                           ] │ (Text input)
└───────────────────────────────────────────────┘

🔑 Password:
💡 TIP: Password is case-sensitive
┌───────────────────────────────────────────────┐
│ [●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●●] │ (Hidden input)
└───────────────────────────────────────────────┘

[  Login  ]  [  Exit  ]
(Buttons)

Input Fields:
- Username: VARCHAR(50), NOT NULL, No spaces
- Password: VARCHAR(255), NOT NULL, Hidden characters

Validation:
- Both fields required
- Username: Alphanumeric + underscore only
- Password: Any characters allowed

Output on Success:
- Navigate to role-based main menu
- Display: "Welcome, {full_name}"
- Show role and last login time

Output on Failure:
- ❌ ERROR: "Invalid username or password"
- ❌ ERROR: "Account is inactive"
- ❌ ERROR: "Account locked (5 failed attempts)"
```

---

**FORM 2: NEW CUSTOMER REGISTRATION**
```
╔═══════════════════════════════════════════════╗
║           👥 ADD NEW CUSTOMER                 ║
╚═══════════════════════════════════════════════╝

📝 Customer Information
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👤 Full Name: *
💡 TIP: Enter customer's full name (2-150 characters)
┌───────────────────────────────────────────────┐
│ [                                           ] │
└───────────────────────────────────────────────┘

📧 Email Address: *
💡 TIP: Format: example@domain.com (Must be unique)
┌───────────────────────────────────────────────┐
│ [                                           ] │
└───────────────────────────────────────────────┘

📱 Phone Number: (Optional)
💡 TIP: Format: +1-555-1234 or 555-1234
┌───────────────────────────────────────────────┐
│ [                                           ] │
└───────────────────────────────────────────────┘

* Required fields

[  Submit  ]  [  Cancel  ]

Input Fields:
- Name: VARCHAR(150), NOT NULL, Min 2 chars
- Email: VARCHAR(100), UNIQUE, NOT NULL, Valid email format
- Phone: VARCHAR(20), NULLABLE, Numeric with optional +/-

Validation:
- Name: Not empty, 2-150 characters
- Email: Valid format (local@domain.ext), Unique check
- Phone: Optional, valid phone format if provided

Output on Success:
- ✅ SUCCESS: "Customer added successfully!"
- Display: Customer ID, Name, Email
- Show: Segment = "New", Loyalty Points = 0

Output on Failure:
- ❌ ERROR: "Name too short (minimum 2 characters)"
- ❌ ERROR: "Invalid email format"
- ❌ ERROR: "Email already exists"
```

---

**FORM 3: SALES CHECKOUT - CUSTOMER SELECTION**
```
╔═══════════════════════════════════════════════╗
║         👥 CUSTOMER SELECTION                 ║
╚═══════════════════════════════════════════════╝

💡 TIP: Link to customer to earn loyalty points!

Select customer type:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  1. 🔍 Existing Customer (Search by name/email/phone)
     → Earn loyalty points
     → Track purchase history

  2. ➕ New Customer (Quick add)
     → Create customer account
     → Start earning points immediately

  3. 👤 Walk-in Member (Quick Register)
     → Customer wants loyalty points tracked
     → Capture basic info (name, phone, email)
     → Earn points from this purchase
     → Provide customer ID for future visits

  4. 👥 Walk-in Guest (Anonymous)
     → No customer record needed
     → No points earned
     → Faster checkout

Enter choice (1-4): [  ]

IF OPTION 1 SELECTED:
┌───────────────────────────────────────────────┐
│ 🔍 Search: [                               ] │
│    (Enter name, email, or phone)              │
└───────────────────────────────────────────────┘

Display matching customers:
┌───────────────────────────────────────────────┐
│ ID: 25                                        │
│ Name: Alice Chen                              │
│ Email: alice@email.com                        │
│ Segment: ⭐ VIP                                │
│ Total Spent: $85,420.00                       │
│ Loyalty Points: 85,420 pts                    │
│                                               │
│ Use this customer? (y/n): [  ]               │
└───────────────────────────────────────────────┘

IF OPTION 2 SELECTED (New Customer):
Display quick add form:
┌───────────────────────────────────────────────┐
│ ➕ QUICK ADD NEW CUSTOMER                     │
├───────────────────────────────────────────────┤
│ Customer Name: [                            ] │
│ Phone Number:  [                            ] │
│ Email:         [                            ] │
│                                               │
│ [  Submit  ]  [  Cancel  ]                   │
└───────────────────────────────────────────────┘

IF OPTION 3 SELECTED (Walk-in Member):
Display walk-in member registration:
┌───────────────────────────────────────────────┐
│ 👤 WALK-IN MEMBER REGISTRATION                │
├───────────────────────────────────────────────┤
│ 💡 Capture customer info to track points     │
│                                               │
│ Customer Name: [                            ] │ *Required
│ Phone Number:  [                            ] │
│ Email:         [                            ] │ Optional
│                                               │
│ [  Register  ]  [  Skip - Use Guest  ]       │
└───────────────────────────────────────────────┘

On success:
✅ Walk-in member registered! ID: 123
✅ Customer will earn loyalty points!
✅ They can return with ID: 123 for future purchases

IF OPTION 4 SELECTED (Walk-in Guest):
Proceed with customer_id = NULL
Display: "✅ Proceeding without customer record"
Display: "⚠️  Note: No loyalty points will be accumulated"
```

---

**FORM 4: PAYMENT PROCESSING**
```
╔═══════════════════════════════════════════════╗
║             💳 PAYMENT PROCESSING             ║
╚═══════════════════════════════════════════════╝

Cart Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Items:                              2 items
Subtotal:                          $5,920.00
Discount:                              $0.00
Tax (8%):                            $473.60
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL:                             $6,393.60
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Payment Method:
  1. 💵 Cash
  2. 💳 Card
  3. 📱 Mobile (Apple Pay, Google Pay)
  4. 💰 Check

Select payment method (1-4): [  ]

Payment Amount: $[          ]
💡 TIP: For cash, enter amount received (minimum: $6,393.60)
💡 TIP: For card/mobile/check, amount must equal total

Input Fields:
- Payment Method: ENUM (CASH, CARD, MOBILE, CHECK)
- Payment Amount: DECIMAL(10,2), NOT NULL

Validation:
- For CASH: payment_amount >= total_amount
- For others: payment_amount = total_amount
- Must be positive number

Output:
- Change amount (for cash)
- Sale number generated
- Loyalty points earned
- Receipt printed
```

---

### DIAGRAM 3: OUTPUT REPORT DESIGNS

**REPORT 1: SALES RECEIPT**
```
╔═══════════════════════════════════════════════╗
║              DIOR BOUTIQUE                    ║
║              SALES RECEIPT                    ║
╚═══════════════════════════════════════════════╝

Sale Number: S20241027001
Date & Time: 2024-10-27 10:30:15
Cashier:     Sarah Lee (Sales Associate)
Customer:    Alice Chen (alice@email.com)
Segment:     ⭐ VIP

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ITEMS PURCHASED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Qty | Description                  | Price      | Total
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 1  | Lady Dior Medium Bag         | $5,500.00  | $5,500.00
 1  | Dior Scarf Silk              |   $420.00  |   $420.00
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

                              Subtotal: $5,920.00
                              Discount:     $0.00
                              Tax (8%):   $473.60
                              ━━━━━━━━━━━━━━━━━━
                              TOTAL:    $6,393.60

Payment Method: CARD
Amount Paid:    $6,393.60
Change:             $0.00

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
LOYALTY POINTS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Points Earned This Purchase:  6,393 pts
Previous Balance:             25,000 pts
New Balance:                  31,393 pts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
     Thank you for shopping at Dior Boutique!
       For inquiries: info@diorboutique.com
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Data Sources:
- sales table (sale_number, totals, payment info)
- sale_items table (products, quantities, prices)
- customers table (name, loyalty points)
- users table (cashier name, role)
- products table (product names)
```

---

**REPORT 2: DAILY SALES SUMMARY**
```
╔═══════════════════════════════════════════════╗
║         📊 DAILY SALES REPORT                 ║
║         Date: October 27, 2024                ║
╚═══════════════════════════════════════════════╝

Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Total Transactions:              24
Total Revenue:            $45,280.50
Average Transaction:       $1,886.69
Total Tax Collected:       $3,622.44
Total Items Sold:          67 units

Payment Methods:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Cash:        8 transactions | $12,450.00 (27.5%)
Card:       14 transactions | $28,900.50 (63.8%)
Mobile:      2 transactions |  $3,930.00 (8.7%)
Check:       0 transactions |      $0.00 (0.0%)

Top 5 Products Sold:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 1. Lady Dior Medium Bag      5 units | $27,500.00
 2. Dior Saddle Bag            8 units | $27,200.00
 3. Dior 30 Montaigne          3 units | $11,400.00
 4. Dior Scarf Silk           15 units |  $6,300.00
 5. Dior Belt Leather         10 units |  $6,800.00

Staff Performance:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Sarah Lee (SA):        12 sales | $28,450.00
John Doe (SM):          8 sales | $13,830.50
Mike Johnson (SA):      4 sales |  $3,000.00

Customer Insights:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Registered Customers:      18 (75%)
Walk-in Customers:          6 (25%)
VIP Customers:              5
Loyalty Points Issued:  45,280 pts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Report generated: 2024-10-27 18:00:00 by Admin
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Data Sources:
- sales table (totals, dates, payment methods)
- sale_items table (quantities)
- products table (names)
- users table (staff names)
- customers table (customer types)
```

---

**REPORT 3: CUSTOMER DETAILS VIEW**
```
╔═══════════════════════════════════════════════╗
║           👥 CUSTOMER DETAILS                 ║
╚═══════════════════════════════════════════════╝

Personal Information:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Customer ID:       25
Name:              Alice Chen
Email:             alice@email.com
Phone:             +1-555-0123

Account Status:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Segment:           ⭐ VIP
Total Spent:       $85,420.00
Loyalty Points:    85,420 pts
Last Purchase:     2024-10-27
Member Since:      2023-05-15

Remarks:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
VIP Customer - Priority service, Personal shopper
High-value customer, Prefers handbags
Average transaction: $5,000

Recent Purchases (Last 5):
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Date       | Sale Number   | Amount     | Points
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
2024-10-27 | S20241027001  | $6,393.60  | 6,393
2024-10-20 | S20241020045  | $5,500.00  | 5,500
2024-10-15 | S20241015123  | $3,400.00  | 3,400
2024-10-08 | S20241008089  | $8,200.00  | 8,200
2024-10-01 | S20241001056  | $4,920.00  | 4,920

Data Sources:
- customers table (all personal info)
- sales table (purchase history)
- Calculated: Total spent, points, last purchase
```

---

### DIAGRAM 4: ERROR MESSAGE DESIGNS

Create error message format diagram:

**ERROR MESSAGE STRUCTURE:**
```
┌───────────────────────────────────────────────┐
│ ❌ ERROR: [Error Type]                        │
├───────────────────────────────────────────────┤
│                                               │
│ [Descriptive error message]                   │
│                                               │
│ 💡 TIP: [Helpful guidance or suggestion]      │
│ 💡 EXAMPLE: [Correct format example]          │
│                                               │
└───────────────────────────────────────────────┘
```

**EXAMPLES:**

Input Validation Error:
```
❌ ERROR: Invalid email format
💡 TIP: Email must contain @ symbol and domain
💡 EXAMPLE: user@example.com
```

Business Rule Error:
```
❌ ERROR: Insufficient stock

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Product:    Lady Dior Medium Bag
Requested:  5 units
Available:  3 units

💡 SOLUTION: Adjust quantity to 3 or less, or restock product
```

Security Error:
```
❌ ERROR: Account is locked

Reason: Too many failed login attempts (5)

💡 ACTION REQUIRED:
  • Wait 30 minutes for automatic unlock, OR
  • Contact administrator for immediate unlock
```

Database Error:
```
❌ SYSTEM ERROR: Database connection lost

Error Code: DB_CONN_001
Timestamp: 2024-10-27 10:45:23

💡 ACTION REQUIRED:
  1. Check if MySQL service is running
  2. Verify network connection
  3. Contact system administrator if issue persists
```

---

### DIAGRAM 5: DATA FLOW - SALES TRANSACTION

Create a data flow diagram showing:

**Input → Process → Output Flow:**

```
[USER INPUT]
    ↓
  Barcode: DIOR001
  Quantity: 1
    ↓
[VALIDATION]
    ↓
  • Check product exists
  • Check stock available
  • Validate quantity > 0
    ↓
[PROCESS]
    ↓
  • Add to cart
  • Calculate item total
  • Update cart subtotal
    ↓
[DISPLAY OUTPUT]
    ↓
  Cart Item Added:
  - Product: Lady Dior Bag
  - Price: $5,500.00
  - Quantity: 1
  - Subtotal: $5,500.00
    ↓
[CONTINUE OR CHECKOUT]
    ↓
IF CHECKOUT:
    ↓
  [INPUT] Customer selection
    ↓
  [INPUT] Payment method & amount
    ↓
  [PROCESS]
    ↓
    • Calculate discount (if any)
    • Calculate tax (8%)
    • Calculate loyalty points
    • Generate sale_number
    • BEGIN TRANSACTION
      - INSERT INTO sales
      - INSERT INTO sale_items
      - UPDATE products (stock)
      - TRIGGER: Update customer
    • COMMIT TRANSACTION
    ↓
  [OUTPUT]
    ↓
    • Display success message
    • Print receipt
    • Show loyalty points earned
    • Clear cart
```

---

### DIAGRAM REQUIREMENTS:

**Visual Elements:**
- Use box-drawing characters (╔═╗, ┌─┐, etc.)
- Use consistent spacing and alignment
- Include icons (✅, ❌, ⚠️, 💡, etc.)
- Color code elements:
  - Blue: Input fields
  - Green: Success messages
  - Red: Error messages
  - Yellow: Warnings
  - Orange: Information
- Show data flow with arrows
- Indicate required (*) vs optional fields
- Include validation rules for each input
- Show sample data/examples

**Documentation:**
- Label all input/output elements
- Specify data types and lengths
- Show validation rules
- Include error handling paths
- Add helpful tips and examples
- Make suitable for UI/UX documentation

**OUTPUT FORMAT:**
- Generate as structured layouts
- Use monospace font for forms
- Include data source references
- Ensure readability and clarity
- Add annotations for complex logic

---

**END OF PROMPT**
