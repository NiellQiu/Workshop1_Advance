# 🎨 Input/Output Design - Designer Retail Management System

## Table of Contents
- [1. Overview](#1-overview)
- [2. Input Design](#2-input-design)
- [3. Output Design](#3-output-design)
- [4. UI Design System](#4-ui-design-system)
- [5. Menu Structures](#5-menu-structures)
- [6. Validation & Error Handling](#6-validation--error-handling)
- [7. Receipt & Report Templates](#7-receipt--report-templates)

---

## 1. Overview

### Design Philosophy
- **User-Friendly:** Clear prompts, helpful error messages
- **Consistent:** Same patterns across all modules
- **Visual:** Color-coded outputs, centered displays
- **Professional:** Clean formatting, proper alignment
- **Accessible:** Console-based, works in any terminal

### Platform
- **Interface:** Console/Terminal (Windows/Linux)
- **Colors:** ANSI escape codes (256-color support)
- **Alignment:** Centered text (padding: 30 characters)
- **Font:** Monospace (default terminal font)

---

## 2. Input Design

### 2.1 Input Types

#### Text Input (String)
```
Format: Plain text with validation

Example:
                              Enter product name: Lady Dior Handbag
                              Enter customer email: customer@example.com
                              Enter barcode: DIOR-BAG-001

Validation:
✓ Trim whitespace
✓ Check length (min/max)
✓ Special character validation
✓ Format validation (email, phone)
```

#### Numeric Input (Integer)
```
Format: Whole numbers only

Example:
                              Enter quantity: 5
                              Enter product ID: 123
                              Select menu option: 2

Validation:
✓ Must be valid integer
✓ No decimals allowed
✓ Range checking (min/max)
✓ Cannot be negative (where applicable)
```

#### Decimal Input (Double)
```
Format: Numbers with 2 decimal places

Example:
                              Enter price: 5500.00
                              Enter discount percentage: 15.50
                              Enter payment amount: 5830.00

Validation:
✓ Must be valid number
✓ Maximum 2 decimal places
✓ Range checking (0.00 to 999999.99)
✓ Cannot be negative
```

#### Password Input (Secure)
```
Format: Hidden characters (*)

Example:
                              Enter password: ********
                              Confirm password: ********

Validation:
✓ Minimum 8 characters
✓ Contains uppercase letter
✓ Contains lowercase letter
✓ Contains number
✓ Contains special character
✓ Characters hidden during input
```

#### Date Input
```
Format: YYYY-MM-DD (ISO 8601)

Example:
                              Enter start date (YYYY-MM-DD): 2025-09-01
                              Enter end date (YYYY-MM-DD): 2025-11-30

Validation:
✓ Valid date format
✓ Date exists (no Feb 30)
✓ Start date <= End date
✓ Date <= Today (no future dates)
```

#### Choice Input (Menu Selection)
```
Format: Single number from list

Example:
                              ╔════════════════════════════════════════╗
                              ║          MAIN MENU                     ║
                              ╠════════════════════════════════════════╣
                              ║  1. Customer Management                ║
                              ║  2. Inventory Management               ║
                              ║  3. Sales Processing                   ║
                              ║  0. Logout                             ║
                              ╚════════════════════════════════════════╝
                              
                              Enter your choice: 2

Validation:
✓ Must be integer
✓ Must be in valid range (0-3)
✓ Invalid choice shows error
```

---

### 2.2 Input Patterns by Module

#### Authentication Module
```
═══════════════════════════════════════════════════════════════
                  DESIGNER RETAIL MANAGEMENT SYSTEM
                           Version 1.0.0
═══════════════════════════════════════════════════════════════

                              Username: admin
                              Password: ********

Processing login...
```

#### Customer Registration
```
═══════════════════════════════════════════════════════════════
                        ADD NEW CUSTOMER
═══════════════════════════════════════════════════════════════

                              Customer Name: Sarah Johnson
                              Email: sarah.j@email.com
                              Phone: 555-0101
                              Address: 123 Main Street, NY

Validating customer information...
```

#### Product Entry
```
═══════════════════════════════════════════════════════════════
                        ADD NEW PRODUCT
═══════════════════════════════════════════════════════════════

                              Barcode: DIOR-BAG-001
                              Product Name: Lady Dior Medium - Black
                              Category ID: 1
                              Price: 5500.00
                              Cost: 2750.00
                              Initial Stock: 15
                              Reorder Level: 5
                              Supplier: Dior Paris

Validating product details...
```

#### Sales Transaction
```
═══════════════════════════════════════════════════════════════
                        SALES - ADD ITEM
═══════════════════════════════════════════════════════════════

                              Product ID: 1
                              Quantity: 2

Checking stock availability...
```

---

### 2.3 Input Validation Feedback

#### Validation Success
```
                              ✓ Valid email format
                              ✓ Stock available
                              ✓ Payment amount sufficient
```

#### Validation Error
```
                              ✗ Error: Invalid email format
                              ℹ Example: user@example.com
                              
                              ✗ Error: Insufficient stock (Available: 5)
                              ℹ Please enter quantity between 1 and 5
                              
                              ✗ Error: Payment amount must be >= $5,830.00
                              ℹ Please enter at least $5,830.00
```

#### Validation Warning
```
                              ⚠ Warning: Selling below cost price
                              ℹ Cost: $2,750.00 | Price: $2,500.00
                              Continue? (Y/N): 
```

---

## 3. Output Design

### 3.1 Output Types

#### List/Table Display
```
═══════════════════════════════════════════════════════════════
                        PRODUCT LIST
═══════════════════════════════════════════════════════════════
ID   | Barcode         | Product Name                  | Price      | Stock | Status
─────┼─────────────────┼───────────────────────────────┼────────────┼───────┼────────
1    | DIOR-BAG-001   | Lady Dior Medium - Black      | $5,500.00  | 15    | [OK]
2    | DIOR-BAG-002   | Dior Book Tote               | $3,200.00  | 20    | [OK]
3    | DIOR-BAG-003   | Dior Saddle Bag              | $3,900.00  | 3     | [LOW]
4    | DIOR-PERF-001  | Miss Dior Eau de Parfum      | $135.00    | 0     | [OUT]
═══════════════════════════════════════════════════════════════
Total Products: 4                               Page 1 of 1
```

#### Customer Display with Segments
```
═══════════════════════════════════════════════════════════════
                        CUSTOMER LIST
═══════════════════════════════════════════════════════════════
ID   | Name                | Email                  | Segment    | Total Purchases
─────┼─────────────────────┼────────────────────────┼────────────┼────────────────
1    | Sarah Johnson       | sarah.j@email.com     | 💜 VIP     | $52,000.00
2    | Michael Chen        | michael.c@email.com   | 💜 VIP     | $45,000.00
3    | Emma Wilson         | emma.w@email.com      | 🔵 Premium | $22,000.00
4    | James Brown         | james.b@email.com     | 🔵 Premium | $18,000.00
5    | Lisa Anderson       | lisa.a@email.com      | 🟢 Regular | $10,000.00
6    | David Lee           | david.l@email.com     | 🟢 Regular | $8,500.00
7    | Maria Garcia        | maria.g@email.com     | 🟡 New     | $1,500.00
8    | John Smith          | john.s@email.com      | 🟡 New     | $1,200.00
9    | Patricia Taylor     | patricia.t@email.com  | 🔴 At-Risk | $5,000.00
═══════════════════════════════════════════════════════════════
Total Customers: 9                              Page 1 of 1
```

#### Detailed Record Display
```
═══════════════════════════════════════════════════════════════
                    CUSTOMER DETAILS
═══════════════════════════════════════════════════════════════
                              Customer ID: 1
                              Name: Sarah Johnson
                              Email: sarah.j@email.com
                              Phone: 555-0101
                              Address: 123 Main Street, NY
                              
                              Segment: 💜 VIP
                              Total Purchases: $52,000.00
                              Loyalty Points: 5,200 points
                              Last Purchase: 2025-11-28
                              
                              Member Since: 2023-01-15
                              Status: Active
═══════════════════════════════════════════════════════════════
```

#### Cart Display
```
═══════════════════════════════════════════════════════════════
                        SHOPPING CART
═══════════════════════════════════════════════════════════════
#  | Product Name                  | Qty | Unit Price | Subtotal
───┼───────────────────────────────┼─────┼────────────┼─────────────
1  | Lady Dior Medium - Black      | 1   | $5,500.00  | $5,500.00
2  | Miss Dior Eau de Parfum       | 2   | $135.00    | $270.00
═══════════════════════════════════════════════════════════════
                              Subtotal:        $5,770.00
                              Discount (10%):  -$577.00
                              ─────────────────────────────
                              After Discount:  $5,193.00
                              Tax (6%):        $311.58
                              ─────────────────────────────
                              TOTAL:           $5,504.58
                              ─────────────────────────────
                              Loyalty Points:  550 points
═══════════════════════════════════════════════════════════════
```

---

### 3.2 Success Messages

#### Operation Success
```
                              ✓ Customer added successfully!
                              Customer ID: 11
                              
                              ✓ Product restocked successfully!
                              New Stock: 50 units
                              
                              ✓ Sale completed successfully!
                              Sale Number: SALE-2025-046
                              Receipt generated.
```

#### Multiple Success
```
                              ✓ Customer segments updated
                              • 2 customers promoted to VIP
                              • 3 customers moved to Premium
                              • 1 customer flagged as At-Risk
                              Total updated: 6 customers
```

---

### 3.3 Error Messages

#### Input Error
```
                              ✗ Error: Invalid input
                              Expected: Integer between 1 and 5
                              Received: abc
                              
                              ℹ Please enter a valid number
```

#### Business Logic Error
```
                              ✗ Error: Insufficient stock
                              Requested: 10 units
                              Available: 5 units
                              
                              ℹ Please reduce quantity or restock product
```

#### Database Error
```
                              ✗ Error: Operation failed
                              
                              ℹ Please try again or contact support
                              ℹ Error logged with ID: ERR-20251108-001
```

---

### 3.4 Information Messages

#### Processing Status
```
                              ⏳ Processing transaction...
                              • Validating stock...         [✓]
                              • Calculating totals...       [✓]
                              • Updating database...        [✓]
                              • Generating receipt...       [✓]
                              
                              ✓ Transaction complete!
```

#### Tips and Help
```
                              ℹ Tip: Use barcode scanner for faster entry
                              ℹ Tip: Press ENTER to skip optional fields
                              ℹ Tip: Type 'help' for more information
```

---

## 4. UI Design System

### 4.1 Color Scheme

#### Color Definitions (ANSI)
```cpp
// Color constants from Utils.h
COLOR_BRIGHT_RED     = "\033[91m"  // Errors, Critical
COLOR_BRIGHT_GREEN   = "\033[92m"  // Success, OK status
COLOR_BRIGHT_YELLOW  = "\033[93m"  // Warnings, Low stock
COLOR_BRIGHT_BLUE    = "\033[94m"  // Info, Headers
COLOR_BRIGHT_MAGENTA = "\033[95m"  // VIP customers
COLOR_BRIGHT_CYAN    = "\033[96m"  // Premium customers, Separators
COLOR_BRIGHT_WHITE   = "\033[97m"  // Regular text
COLOR_RESET          = "\033[0m"   // Reset to default
```

#### Color Usage
```
🔴 RED     - Errors, Out of Stock, Critical alerts, At-Risk customers
🟢 GREEN   - Success, OK status, Regular customers
🟡 YELLOW  - Warnings, Low stock, New customers, Input prompts
🔵 BLUE    - Info messages, Section headers
💜 MAGENTA - VIP customers, Premium features
🔵 CYAN    - Premium customers, Separators, Borders
⚪ WHITE   - Regular text, Data display
```

#### Color Examples
```
✓ Success Message (GREEN)
✗ Error Message (RED)
⚠ Warning Message (YELLOW)
ℹ Info Message (CYAN)
💜 VIP Customer (MAGENTA)
🔵 Premium Customer (CYAN)
🟢 Regular Customer (GREEN)
🟡 New Customer (YELLOW)
🔴 At-Risk Customer (RED)
```

---

### 4.2 Layout Standards

#### Centered Layout (Padding: 30)
```
All prompts and important messages centered with 30-character left padding:

                              [30 spaces] Username: admin
                              [30 spaces] Password: ********
```

#### Box Drawing
```
═══════════════════════════════════════════════════════════════
║                        HEADER TEXT                          ║
╠═══════════════════════════════════════════════════════════════
║  Content line 1                                             ║
║  Content line 2                                             ║
╚═══════════════════════════════════════════════════════════════

Note: Using ASCII equivalents (=, |, +) for compatibility:
===================================================================
|                        HEADER TEXT                          |
===================================================================
|  Content line 1                                             |
|  Content line 2                                             |
===================================================================
```

#### Table Layout
```
Column alignment:
• ID: Right-aligned
• Text: Left-aligned
• Numbers: Right-aligned with currency symbol
• Status: Centered in brackets

Example:
ID   | Name                | Amount        | Status
─────┼─────────────────────┼───────────────┼────────
   1 | Product Name        |    $5,500.00  | [OK]
  12 | Another Product     |      $135.00  | [LOW]
```

---

### 4.3 Typography & Formatting

#### Text Formatting
```
Bold:        Not supported in basic console (use CAPS or colors)
Italic:      Not supported in basic console
Underline:   Not commonly used
All Caps:    Used for HEADERS and EMPHASIS
Title Case:  Used for section names
```

#### Number Formatting
```
Currency:    $5,500.00 (always 2 decimals)
Integer:     1,234 (no decimals)
Percentage:  15.5% (1 decimal)
Quantity:    5 units
Date:        2025-11-08 (YYYY-MM-DD)
Time:        14:30:00 (HH:MM:SS)
DateTime:    2025-11-08 14:30:00
```

#### Status Indicators
```
[OK]   - Green  - Normal status
[LOW]  - Yellow - Warning status
[OUT]  - Red    - Critical status
[✓]    - Green  - Completed
[✗]    - Red    - Failed
[!]    - Yellow - Warning
[i]    - Blue   - Information
```

---

## 5. Menu Structures

### 5.1 Main Menu (By Role)

#### Superadmin Menu
```
═══════════════════════════════════════════════════════════════
                        MAIN MENU - SUPERADMIN
═══════════════════════════════════════════════════════════════
                              User: superadmin
                              Role: Superadmin
═══════════════════════════════════════════════════════════════
                              
                              1. User Management
                              2. Customer Management
                              3. Inventory Management
                              4. Sales Processing
                              5. Reporting Module
                              6. AI Features
                              7. System Settings
                              0. Logout
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

#### Store Manager Menu
```
═══════════════════════════════════════════════════════════════
                        MAIN MENU - STORE MANAGER
═══════════════════════════════════════════════════════════════
                              User: danil_manager
                              Role: Store Manager
═══════════════════════════════════════════════════════════════
                              
                              1. Customer Management
                              2. Inventory Management
                              3. Sales Processing
                              4. Reporting Module
                              5. Low Stock Alerts
                              6. AI Features
                              0. Logout
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

#### Sales Associate Menu
```
═══════════════════════════════════════════════════════════════
                        MAIN MENU - SALES ASSOCIATE
═══════════════════════════════════════════════════════════════
                              User: sales_staff
                              Role: Sales Associate
═══════════════════════════════════════════════════════════════
                              
                              1. Sales Processing
                              2. View Products
                              3. Check Customer Info
                              4. AI Product Recommendations
                              5. Change Password
                              0. Logout
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

---

### 5.2 Submenu Examples

#### Customer Management Menu
```
═══════════════════════════════════════════════════════════════
                    CUSTOMER MANAGEMENT
═══════════════════════════════════════════════════════════════
                              
                              1. View All Customers
                              2. Add New Customer
                              3. Update Customer
                              4. Search Customer
                              5. View Purchase History
                              6. Add Customer Remark
                              7. Filter by Segment
                              8. Auto-Update All Segments
                              0. Back to Main Menu
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

#### Sales Processing Menu
```
═══════════════════════════════════════════════════════════════
                        SALES PROCESSING (POS)
═══════════════════════════════════════════════════════════════
                              Cart Items: 2
                              Cart Total: $5,770.00
═══════════════════════════════════════════════════════════════
                              
                              1. View Products List
                              2. Add Item by ID
                              3. Add Item by Barcode
                              4. View Cart
                              5. Remove Item from Cart
                              6. Clear Cart
                              7. Apply Discount
                              8. Apply Coupon
                              9. Checkout
                              0. Back to Main Menu
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

#### AI Features Menu
```
═══════════════════════════════════════════════════════════════
                        AI FEATURES
═══════════════════════════════════════════════════════════════
                              
                              ─── PRODUCT RECOMMENDATIONS ───
                              1. Personalized for Customer
                              2. Trending Products
                              3. Frequently Bought Together
                              4. Similar Products
                              
                              ─── INVENTORY FORECASTING ───
                              5. Forecast Single Product
                              6. Reorder Recommendations
                              7. Critical Stock Alerts
                              
                              ─── ANALYTICS DASHBOARD ───
                              8. Business Health Score
                              9. Sales Trend Analysis
                              10. Customer Segment Analysis
                              
                              0. Back to Main Menu
                              
═══════════════════════════════════════════════════════════════
                              Enter your choice: _
```

---

## 6. Validation & Error Handling

### 6.1 Input Validation Rules

#### Username Validation
```
Rules:
• 3-50 characters
• Alphanumeric + underscore only
• Case-sensitive

Valid:   admin, john_doe, user123
Invalid: ab (too short), user@123 (special char), user name (space)

Error Message:
                              ✗ Error: Invalid username format
                              ℹ Username must be 3-50 characters
                              ℹ Only letters, numbers, and underscore allowed
                              ℹ Example: john_doe, admin123
```

#### Email Validation
```
Rules:
• Valid email format (user@domain.com)
• Must contain @ and .
• Domain must have extension

Valid:   user@example.com, john.doe@company.co.uk
Invalid: userexample.com, user@, @example.com

Error Message:
                              ✗ Error: Invalid email format
                              ℹ Email must be in format: user@domain.com
                              ℹ Example: customer@example.com
```

#### Phone Validation
```
Rules:
• 7-20 characters
• Digits, spaces, dashes, parentheses
• No letters

Valid:   555-0101, (555) 555-5555, +1-555-0101
Invalid: 12345 (too short), PHONE (letters)

Error Message:
                              ✗ Error: Invalid phone number
                              ℹ Phone must be 7-20 digits
                              ℹ Allowed: digits, spaces, dashes, ()
                              ℹ Example: 555-0101 or (555) 555-5555
```

#### Price/Amount Validation
```
Rules:
• Must be number
• Cannot be negative
• Maximum 2 decimal places
• Range: 0.00 to 999,999.99

Valid:   5500.00, 135.5, 0.99
Invalid: -100, 1234567, abc, 5.999

Error Message:
                              ✗ Error: Invalid price format
                              ℹ Price must be between $0.00 and $999,999.99
                              ℹ Maximum 2 decimal places
                              ℹ Example: 5500.00
```

#### Quantity Validation
```
Rules:
• Must be positive integer
• Cannot be zero or negative
• Cannot exceed stock (for sales)

Valid:   1, 5, 100
Invalid: 0, -5, abc, 3.5

Error Message:
                              ✗ Error: Invalid quantity
                              ℹ Quantity must be positive integer
                              ℹ Available stock: 15 units
                              ℹ Please enter 1-15
```

---

### 6.2 Error Display Patterns

#### Single Error
```
                              ✗ Error: Product not found
                              ℹ Product ID: 999 does not exist
                              ℹ Please check and try again
```

#### Multiple Errors
```
                              ✗ Validation failed - 3 errors found:
                              
                              1. ✗ Email format invalid
                                 ℹ Must be: user@domain.com
                              
                              2. ✗ Phone number too short
                                 ℹ Minimum 7 digits required
                              
                              3. ✗ Address is required
                                 ℹ Please enter customer address
                              
                              ℹ Please correct errors and try again
```

#### Critical Error
```
═══════════════════════════════════════════════════════════════
                        ⚠ CRITICAL ERROR ⚠
═══════════════════════════════════════════════════════════════
                              
                              Database connection failed
                              
                              Possible causes:
                              • MySQL service not running
                              • Incorrect connection details
                              • Network issues
                              
                              Please check:
                              1. XAMPP MySQL is started
                              2. config.ini settings are correct
                              3. Database 'designer_retail_db' exists
                              
═══════════════════════════════════════════════════════════════
                              Press any key to exit...
```

---

## 7. Receipt & Report Templates

### 7.1 Sales Receipt

```
═══════════════════════════════════════════════════════════════
                  DESIGNER RETAIL MANAGEMENT SYSTEM
                        SALES RECEIPT
═══════════════════════════════════════════════════════════════
Sale Number: SALE-2025-046                Date: 2025-11-08 14:30
Cashier: danil_manager                    Customer: Sarah Johnson
                                          Points: 5,200
═══════════════════════════════════════════════════════════════
ITEMS
───────────────────────────────────────────────────────────────
Qty  Product Name                      Price      Total
───────────────────────────────────────────────────────────────
 1   Lady Dior Medium - Black        $5,500.00  $5,500.00
 2   Miss Dior Eau de Parfum           $135.00    $270.00
───────────────────────────────────────────────────────────────

PAYMENT SUMMARY
───────────────────────────────────────────────────────────────
Subtotal:                                         $5,770.00
Discount (10%):                                    -$577.00
                                                  ───────────
After Discount:                                   $5,193.00
Tax (6%):                                           $311.58
                                                  ───────────
TOTAL:                                            $5,504.58
═══════════════════════════════════════════════════════════════

PAYMENT DETAILS
───────────────────────────────────────────────────────────────
Payment Method: CARD
Amount Paid:                                      $5,504.58
Change:                                               $0.00
───────────────────────────────────────────────────────────────
Loyalty Points Earned: 550 points
New Balance: 5,750 points
───────────────────────────────────────────────────────────────

═══════════════════════════════════════════════════════════════
              Thank you for shopping with us!
               Visit us again soon!
═══════════════════════════════════════════════════════════════
```

---

### 7.2 Sales Summary Report

```
═══════════════════════════════════════════════════════════════
                    SALES SUMMARY REPORT
═══════════════════════════════════════════════════════════════
Period: 2025-09-01 to 2025-11-30             Generated: 2025-11-08
───────────────────────────────────────────────────────────────

OVERVIEW
───────────────────────────────────────────────────────────────
Total Sales:                    45 transactions
Total Revenue:                  $172,430.50
Total Discounts:                $8,621.50
Total Tax Collected:            $10,345.83
Average Sale Value:             $3,831.79
───────────────────────────────────────────────────────────────

MONTHLY BREAKDOWN
───────────────────────────────────────────────────────────────
Month          Sales    Revenue        Growth
───────────────────────────────────────────────────────────────
September      15       $57,476.80     -
October        15       $57,476.80     0.0%
November       15       $57,476.90     0.0%
───────────────────────────────────────────────────────────────

PAYMENT METHODS
───────────────────────────────────────────────────────────────
Method         Count    Amount         Percentage
───────────────────────────────────────────────────────────────
CARD           35       $137,944.40    80.0%
CASH           10       $34,486.10     20.0%
MOBILE         0        $0.00          0.0%
BANK_TRANSFER  0        $0.00          0.0%
───────────────────────────────────────────────────────────────

CUSTOMER SEGMENTS
───────────────────────────────────────────────────────────────
Segment        Sales    Revenue        Avg Sale
───────────────────────────────────────────────────────────────
VIP            12       $103,458.30    $8,621.53
Premium        8        $45,945.20     $5,743.15
Regular        6        $17,236.50     $2,872.75
New            2        $3,216.40      $1,608.20
Guest          17       $2,574.10      $151.42
───────────────────────────────────────────────────────────────

TOP 5 PRODUCTS
───────────────────────────────────────────────────────────────
Rank  Product Name                    Units  Revenue
───────────────────────────────────────────────────────────────
1     Lady Dior Medium - Black        15     $82,500.00
2     Dior Book Tote                  12     $38,400.00
3     Dior Saddle Bag                 10     $39,000.00
4     Dior Caro Bag                   8      $33,600.00
5     Miss Dior Eau de Parfum         45     $6,075.00
───────────────────────────────────────────────────────────────

═══════════════════════════════════════════════════════════════
                        End of Report
═══════════════════════════════════════════════════════════════
```

---

### 7.3 AI Analytics Dashboard

```
═══════════════════════════════════════════════════════════════
                    AI ANALYTICS DASHBOARD
═══════════════════════════════════════════════════════════════

BUSINESS HEALTH SCORE
───────────────────────────────────────────────────────────────
                              82.5 / 100
                         [████████████░░░░░]
                         🟢 EXCELLENT
───────────────────────────────────────────────────────────────
Metrics Breakdown:
• Sales Growth:           +15.5%  (Good)
• Customer Retention:     87.3%   (Excellent)
• Inventory Turnover:     4.2x    (Good)
• Profit Margin:          48.5%   (Excellent)
───────────────────────────────────────────────────────────────

TOP 5 PRODUCTS BY REVENUE
───────────────────────────────────────────────────────────────
1. Lady Dior Medium - Black          $82,500.00 | 15 units
2. Dior Book Tote                    $38,400.00 | 12 units
3. Dior Saddle Bag                   $39,000.00 | 10 units
4. Dior Caro Bag                     $33,600.00 | 8 units
5. Dior Bobby Bag                    $23,200.00 | 8 units
───────────────────────────────────────────────────────────────

CUSTOMER SEGMENTS
───────────────────────────────────────────────────────────────
💜 VIP       2 customers (20%)     $103,458.30  (60% revenue)
🔵 Premium   2 customers (20%)     $45,945.20   (27% revenue)
🟢 Regular   2 customers (20%)     $17,236.50   (10% revenue)
🟡 New       2 customers (20%)     $3,216.40    (2% revenue)
🔴 At-Risk   2 customers (20%)     $0.00        (0% revenue)
───────────────────────────────────────────────────────────────

SALES TREND ANALYSIS
───────────────────────────────────────────────────────────────
Pattern: STABLE
Growth Rate: 0.0% (month-over-month)
Volatility: Low
Prediction: $57,500 (next month)
───────────────────────────────────────────────────────────────

═══════════════════════════════════════════════════════════════
                    Dashboard Updated: 2025-11-08 14:30
═══════════════════════════════════════════════════════════════
```

---

## 8. Response Time Standards

### Expected Response Times
```
Operation Type              Target Time      User Feedback
─────────────────────────────────────────────────────────────
Login                      < 1 second       "Processing login..."
Product Search             < 0.5 seconds    Instant display
Add to Cart                < 0.2 seconds    Instant feedback
Checkout Transaction       1-2 seconds      "Processing transaction..."
Report Generation          2-5 seconds      "Generating report..."
AI Recommendations         2-3 seconds      "Analyzing data..."
Database Query             < 1 second       "Loading..."
```

---

## 9. Accessibility Features

### Keyboard Navigation
```
• TAB: Next field (where applicable)
• ENTER: Confirm input
• ESC: Cancel operation (where applicable)
• Arrow Keys: Navigate lists (future feature)
```

### Screen Reader Support
```
• Clear text labels
• Status messages
• Error descriptions
• No emoji-only indicators (text alternatives provided)
```

---

## 10. Design Principles Summary

### ✅ DO's
- ✓ Use consistent color coding
- ✓ Center important prompts (padding 30)
- ✓ Provide clear error messages with solutions
- ✓ Show progress indicators for long operations
- ✓ Use proper number formatting ($5,500.00)
- ✓ Validate all inputs immediately
- ✓ Give positive feedback on success
- ✓ Use tables for structured data
- ✓ Show helpful tips and examples

### ❌ DON'Ts
- ✗ Don't use excessive emojis (screen reader issues)
- ✗ Don't show technical error details to users
- ✗ Don't allow unvalidated input to proceed
- ✗ Don't use inconsistent formatting
- ✗ Don't hide important information
- ✗ Don't use unclear abbreviations
- ✗ Don't make prompts too verbose

---

**Document Version:** 1.0  
**Last Updated:** 2025-11-08  
**Status:** ✅ Complete & Production Ready

**Note:** This design document reflects the actual implemented UI/UX patterns in the Designer Retail Management System.
