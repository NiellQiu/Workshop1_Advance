# INPUT/OUTPUT DESIGN DOCUMENTATION
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Interface Type:** Console-based C++ Application

---

## TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [Design Principles](#2-design-principles)
3. [UI Design System](#3-ui-design-system)
4. [Input Designs](#4-input-designs)
5. [Output Designs](#5-output-designs)
6. [Screen Layouts](#6-screen-layouts)
7. [Report Formats](#7-report-formats)
8. [Error Handling](#8-error-handling)

---

## 1. INTRODUCTION

### 1.1 Purpose

This document specifies all input and output designs for the Designer Retail Management System. It provides detailed layouts, formats, validation rules, and user interaction patterns.

### 1.2 Interface Type

**Platform:** Console-based C++ application  
**Character Set:** UTF-8 with Unicode support  
**Display Width:** 80-120 characters (adjustable)  
**Color Support:** ANSI colors (optional)

### 1.3 Target Users

1. **Superadmin** - System administrators
2. **Admin** - Store administrators
3. **Store Manager** - Store operations managers
4. **Sales Associate** - Front-line sales staff

---

## 2. DESIGN PRINCIPLES

### 2.1 User Experience Principles

1. **Clarity**: Clear, unambiguous prompts and messages
2. **Consistency**: Uniform look and feel across all screens
3. **Feedback**: Immediate confirmation of actions
4. **Error Prevention**: Validation before submission
5. **Recovery**: Clear error messages with guidance
6. **Efficiency**: Minimal keystrokes for common tasks

### 2.2 Visual Design Principles

1. **Hierarchy**: Important information prominently displayed
2. **Spacing**: Adequate whitespace for readability
3. **Alignment**: Consistent alignment of elements
4. **Icons**: Visual indicators for quick recognition
5. **Grouping**: Related information grouped together

---

## 3. UI DESIGN SYSTEM

### 3.1 Standard Components

#### 3.1.1 Box Drawing Characters

```
╔═══════════════════════════════════════╗
║            HEADER / TITLE             ║
╚═══════════════════════════════════════╝

┌───────────────────────────────────────┐
│         CONTENT AREA                  │
└───────────────────────────────────────┘

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
          SECTION DIVIDER
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

#### 3.1.2 Standard Icons

| Icon | Meaning | Usage |
|------|---------|-------|
| ✅ | Success | Successful operations |
| ❌ | Error | Failed operations |
| ⚠️ | Warning | Warning messages |
| 💡 | Tip | Helpful hints |
| 🔍 | Search | Search operations |
| 📊 | Report | Reports and analytics |
| 🛒 | Sales | Sales-related |
| 📦 | Inventory | Inventory-related |
| 👥 | Customer | Customer-related |
| 🔑 | User | User management |
| 🤖 | AI | AI features |
| ⚙️ | Settings | System settings |

#### 3.1.3 Standard Colors (ANSI)

| Color | Usage |
|-------|-------|
| Green | Success messages, positive actions |
| Red | Error messages, critical warnings |
| Yellow | Warnings, important notices |
| Blue | Information, headers |
| Cyan | Input prompts |
| White/Default | General text |

---

## 4. INPUT DESIGNS

### 4.1 Input Design Standards

#### 4.1.1 Menu Selection Input

**Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                  🏪 MAIN MENU                             ║
╚═══════════════════════════════════════════════════════════╝

┌───────────────────────────────────────────────────────────┐
│  1. 🛒 Sales Processing                                   │
│  2. 📦 Inventory Management                               │
│  3. 👥 Customer Management                                │
│  4. 📊 Reports & Analytics                                │
│  5. 🤖 AI Features                                        │
│  6. 🔑 Change Password                                    │
│  0. 🚪 Logout                                             │
└───────────────────────────────────────────────────────────┘

💡 TIP: Enter the number of your choice (0-6)

👉 Enter choice: _
```

**Validation:**
- Input must be numeric
- Input must be within valid range (0-6 in example)
- Non-numeric input shows error and re-prompts

**Error Example:**
```
❌ ERROR: Invalid input 'abc'
💡 TIP: Please enter a number between 0 and 6
```

---

#### 4.1.2 Text Input

**Format:**
```
┌───────────────────────────────────────────────────────────┐
│                   ADD NEW CUSTOMER                        │
└───────────────────────────────────────────────────────────┘

📝 Customer Information:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👤 Full Name (2-150 characters):
💡 TIP: Enter customer's full name as it appears on ID
👉 Input: _

📧 Email Address:
💡 TIP: Format: example@domain.com
👉 Input: _

📱 Phone Number (optional):
💡 TIP: Format: +1-555-1234 or 555-1234
👉 Input: _
```

**Validation Rules:**

| Field | Min Length | Max Length | Format | Required |
|-------|-----------|-----------|--------|----------|
| Full Name | 2 | 150 | Alphabetic + spaces | YES |
| Email | 5 | 100 | name@domain.ext | YES |
| Phone | 0 | 20 | Numeric with optional +/- | NO |

**Error Examples:**
```
❌ ERROR: Name too short (minimum 2 characters)
💡 TIP: Enter at least first and last name

❌ ERROR: Invalid email format
💡 TIP: Email must contain @ and domain (e.g., user@email.com)

❌ ERROR: Email already exists
💡 TIP: This email is already registered. Use a different email.
```

---

#### 4.1.3 Numeric Input (Integer)

**Format:**
```
📦 Product Quantity:
💡 TIP: Enter a positive whole number (1-999)
👉 Input: _
```

**Validation:**
- Must be numeric
- Must be positive (> 0)
- Must be within range (if specified)

**Error Examples:**
```
❌ ERROR: Invalid input 'abc'
💡 TIP: Please enter a number (e.g., 1, 5, 10)

❌ ERROR: Quantity must be greater than 0
💡 TIP: Enter at least 1 unit

❌ ERROR: Quantity exceeds available stock
💡 TIP: Available stock: 10 units. Enter 1-10.
```

---

#### 4.1.4 Decimal Input (Money)

**Format:**
```
💰 Product Price (USD):
💡 TIP: Enter amount with up to 2 decimal places (e.g., 99.99)
👉 Input: $ _
```

**Validation:**
- Must be numeric
- Maximum 2 decimal places
- Must be positive

**Error Examples:**
```
❌ ERROR: Invalid amount 'xyz'
💡 TIP: Enter a valid dollar amount (e.g., 99.99)

❌ ERROR: Price must be greater than $0.00
💡 TIP: Enter a positive amount
```

---

#### 4.1.5 Password Input

**Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                  🔑 CHANGE PASSWORD                       ║
╚═══════════════════════════════════════════════════════════╝

📋 PASSWORD REQUIREMENTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  ✅ Minimum 8 characters
  ✅ At least 1 uppercase letter (A-Z)
  ✅ At least 1 lowercase letter (a-z)
  ✅ At least 1 digit (0-9)
  ✅ At least 1 special character (!@#$%^&*)

🔐 Current Password:
👉 Input: ********

🔐 New Password:
💡 TIP: Make it strong and unique!
👉 Input: ********

🔐 Confirm New Password:
💡 TIP: Re-type your new password
👉 Input: ********
```

**Validation:**
- All password requirements must be met
- New password must differ from current
- Confirmation must match new password
- Current password must be correct

**Error Examples:**
```
❌ ERROR: Password too short (minimum 8 characters)
💡 TIP: Your password: 6 chars. Add 2 more characters.

❌ ERROR: Password must contain at least one uppercase letter
💡 TIP: Add a capital letter (A-Z)

❌ ERROR: Passwords do not match
💡 TIP: Make sure both entries are identical

❌ ERROR: Current password incorrect
💡 TIP: Enter your existing password correctly
```

---

#### 4.1.6 Yes/No Confirmation

**Format:**
```
⚠️  CONFIRMATION REQUIRED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Are you sure you want to delete this product?

  Product Name: Lady Dior Medium Bag
  Barcode: DIOR001
  Current Stock: 15 units

⚠️  WARNING: This action cannot be undone!

💡 TIP: Enter 'y' for Yes or 'n' for No
👉 Confirm (y/n): _
```

**Validation:**
- Only 'y', 'Y', 'n', 'N' accepted
- Case-insensitive

---

### 4.2 Input Validation Summary

| Input Type | Validation Method | Error Handling |
|------------|------------------|----------------|
| Menu Choice | Range check | Re-prompt with valid range |
| Text | Length, format | Show requirements, re-prompt |
| Email | Regex pattern | Show format example |
| Numeric | Type, range | Show valid range |
| Decimal | Type, precision | Show format example |
| Password | Complexity rules | List failed requirements |
| Yes/No | Exact match | Accept y/n/Y/N only |
| Date | Format validation | Show expected format |

---

## 5. OUTPUT DESIGNS

### 5.1 Success Messages

**Standard Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                  ✅ OPERATION SUCCESSFUL                  ║
╚═══════════════════════════════════════════════════════════╝

✅ Customer added successfully!

Customer Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Customer ID:     123
  Name:            Sarah Lee
  Email:           sarah@email.com
  Segment:         New
  Loyalty Points:  0

Press Enter to continue...
```

---

### 5.2 Error Messages

**Standard Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                    ❌ ERROR OCCURRED                      ║
╚═══════════════════════════════════════════════════════════╝

❌ ERROR: Unable to process sale

Reason: Insufficient stock for selected product

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Product:         Lady Dior Medium Bag
  Requested:       5 units
  Available Stock: 3 units

💡 SUGGESTION: Reduce quantity to 3 or less, or restock product

Press Enter to continue...
```

---

### 5.3 Warning Messages

**Standard Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                  ⚠️  WARNING                              ║
╚═══════════════════════════════════════════════════════════╝

⚠️  Low Stock Alert

The following products are below reorder level:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  • Lady Dior Medium Bag (Stock: 5, Reorder: 10)
  • Dior Saddle Bag (Stock: 3, Reorder: 10)
  • Dior Scarf Silk (Stock: 8, Reorder: 20)

💡 RECOMMENDATION: Restock these items soon to avoid stockouts

Press Enter to continue...
```

---

### 5.4 Information Displays

#### 5.4.1 Single Record Display

**Customer Detail View:**
```
╔═══════════════════════════════════════════════════════════╗
║                👥 CUSTOMER DETAILS                        ║
╚═══════════════════════════════════════════════════════════╝

Personal Information:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Customer ID:       123
  Name:              Sarah Lee
  Email:             sarah@email.com
  Phone:             +1-555-1234
  
Account Status:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Segment:           ⭐ VIP
  Total Spent:       $25,000.00
  Loyalty Points:    25,000 pts
  Last Purchase:     2024-10-27
  Member Since:      2023-05-15

Remarks:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  VIP Customer - Priority service, Personal shopper available
  Prefers handbags, Average transaction: $5,000

Press Enter to continue...
```

#### 5.4.2 List Display (Table Format)

**Product List:**
```
╔═══════════════════════════════════════════════════════════════════════════════╗
║                         📦 PRODUCT INVENTORY                                  ║
╚═══════════════════════════════════════════════════════════════════════════════╝

Showing 10 of 60 products | Filter: All Categories | Sort: Name (A-Z)
═════════════════════════════════════════════════════════════════════════════════
ID    | Barcode    | Product Name              | Price      | Stock  | Status
═════════════════════════════════════════════════════════════════════════════════
1     | DIOR001    | Lady Dior Medium Bag      | $5,500.00  | 15     | ✅ Active
2     | DIOR002    | Dior Saddle Bag           | $3,400.00  | 8      | ✅ Active
3     | DIOR003    | Dior Book Tote            | $2,900.00  | 12     | ✅ Active
4     | DIOR004    | Dior 30 Montaigne         | $3,800.00  | 6      | ✅ Active
5     | DIOR005    | Dior Caro Bag             | $4,200.00  | 9      | ✅ Active
6     | DIOR098    | Dior Scarf Silk           | $420.00    | 50     | ✅ Active
7     | DIOR099    | Dior Sunglasses           | $450.00    | 30     | ✅ Active
8     | DIOR100    | Dior Belt Leather         | $680.00    | 25     | ✅ Active
9     | DIOR101    | Dior Shoes Heels          | $1,200.00  | 0      | ⚠️  Low
10    | DIOR102    | Dior Perfume 100ml        | $150.00    | 100    | ✅ Active
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Navigation: [N]ext Page | [P]revious | [S]earch | [F]ilter | [B]ack
👉 Enter command: _
```

---

### 5.5 Sales Receipt

**Standard Receipt Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                  DIOR BOUTIQUE                            ║
║                  SALES RECEIPT                            ║
╚═══════════════════════════════════════════════════════════╝

Sale Number: S20241027001
Date & Time: 2024-10-27 10:30:15
Served By:   Sarah (Sales Associate)
Customer:    Alice Chen (alice@email.com)
Segment:     ⭐ VIP

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ITEMS PURCHASED:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Qty  | Description                    | Unit Price | Total
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  1  | Lady Dior Medium Bag           |  $5,500.00 | $5,500.00
  1  | Dior Scarf Silk                |    $420.00 |   $420.00
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

                                      Subtotal:    $5,920.00
                                      Discount:         $0.00
                                      Tax (8%):      $473.60
                                      ━━━━━━━━━━━━━━━━━━━━━━
                                      TOTAL:       $6,393.60

Payment Method: CARD
Amount Paid:    $6,393.60
Change:         $0.00

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
LOYALTY POINTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Points Earned This Purchase:  6,393 pts
Previous Balance:              25,000 pts
New Balance:                   31,393 pts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
       Thank you for shopping at Dior Boutique!
       For inquiries: info@diorboutique.com
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Save receipt? (y/n): _
```

---

## 6. SCREEN LAYOUTS

### 6.1 Login Screen

```
╔═══════════════════════════════════════════════════════════╗
║                                                           ║
║         DESIGNER RETAIL MANAGEMENT SYSTEM (DRMS)          ║
║                      Version 1.0                          ║
║                                                           ║
╚═══════════════════════════════════════════════════════════╝

┌───────────────────────────────────────────────────────────┐
│                      🔐 LOGIN                             │
└───────────────────────────────────────────────────────────┘

👤 Username:
💡 TIP: Enter your system username
👉 Input: _

🔑 Password:
💡 TIP: Password is case-sensitive
👉 Input: ********

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Press [Enter] to login | [Ctrl+C] to exit
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

### 6.2 Main Menu (Role-Based)

**Superadmin Menu:**
```
╔═══════════════════════════════════════════════════════════╗
║          👤 Welcome, Admin (Superadmin)                   ║
║          Last Login: 2024-10-27 08:00:15                  ║
╚═══════════════════════════════════════════════════════════╝

┌───────────────────────────────────────────────────────────┐
│                    🏪 MAIN MENU                           │
└───────────────────────────────────────────────────────────┘

  1. 🔑 User Management
  2. 🛒 Sales Processing
  3. 📦 Inventory Management
  4. 👥 Customer Management
  5. 📊 Reports & Analytics
  6. 🤖 AI Features
  7. ⚙️  System Settings
  8. 🔐 Change My Password
  0. 🚪 Logout

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💡 TIP: Enter the number of your choice (0-8)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👉 Enter choice: _
```

**Sales Associate Menu:**
```
╔═══════════════════════════════════════════════════════════╗
║          👤 Welcome, Sarah (Sales Associate)              ║
║          Last Login: 2024-10-27 08:30:42                  ║
╚═══════════════════════════════════════════════════════════╝

┌───────────────────────────────────────────────────────────┐
│                    🏪 MAIN MENU                           │
└───────────────────────────────────────────────────────────┘

  1. 🛒 Sales Processing
  2. 🔍 View Products
  3. 👥 Check Customer Points & Segment
  4. 🤖 AI Features
  5. 🔐 Change My Password
  0. 🚪 Logout

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
💡 TIP: Enter the number of your choice (0-5)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👉 Enter choice: _
```

---

### 6.3 Sales Processing Screen

**Add to Cart:**
```
╔═══════════════════════════════════════════════════════════╗
║                  🛒 SALES PROCESSING                      ║
╚═══════════════════════════════════════════════════════════╝

Current Cart (3 items) | Subtotal: $9,320.00
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Qty | Product Name                    | Unit Price | Total
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 1  | Lady Dior Medium Bag            |  $5,500.00 | $5,500.00
 2  | Dior Saddle Bag                 |  $3,400.00 | $6,800.00
 1  | Dior Scarf Silk                 |    $420.00 |   $420.00
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

┌───────────────────────────────────────────────────────────┐
│  Actions:                                                 │
│  [A] Add item | [R] Remove item | [C] Checkout | [X] Cancel│
└───────────────────────────────────────────────────────────┘

👉 Enter command: _
```

**Checkout - Customer Selection:**
```
╔═══════════════════════════════════════════════════════════╗
║                  👥 CUSTOMER SELECTION                    ║
╚═══════════════════════════════════════════════════════════╝

Select customer type:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

  1. 🔍 Existing Customer (Search by name/email/phone)
  2. ➕ New Customer (Quick add)
  3. 👤 Walk-in Customer (No customer record)

💡 TIP: Linking to customer enables loyalty points and tracking
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

👉 Enter choice (1-3): _
```

---

## 7. REPORT FORMATS

### 7.1 Daily Sales Report

```
╔═══════════════════════════════════════════════════════════╗
║              📊 DAILY SALES REPORT                        ║
║              Date: October 27, 2024                       ║
╚═══════════════════════════════════════════════════════════╝

Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Total Transactions:        24
  Total Revenue:             $45,280.50
  Average Transaction:       $1,886.69
  Total Tax Collected:       $3,622.44
  Total Items Sold:          67 units

Payment Methods:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Cash:                      8 transactions | $12,450.00
  Card:                      14 transactions | $28,900.50
  Mobile:                    2 transactions  | $3,930.00
  Check:                     0 transactions  | $0.00

Top 5 Products Sold:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  1. Lady Dior Medium Bag        5 units | $27,500.00
  2. Dior Saddle Bag              8 units | $27,200.00
  3. Dior 30 Montaigne            3 units | $11,400.00
  4. Dior Scarf Silk             15 units | $6,300.00
  5. Dior Belt Leather           10 units | $6,800.00

Staff Performance:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Sarah Lee (SA):            12 sales | $28,450.00
  John Doe (SM):             8 sales  | $13,830.50
  Mike Johnson (SA):         4 sales  | $3,000.00

Customer Insights:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Registered Customers:      18 (75%)
  Walk-in Customers:         6 (25%)
  VIP Customers:             5
  Loyalty Points Issued:     45,280 pts

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Report generated: 2024-10-27 18:00:00 by Admin
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Save report? (y/n): _
```

---

### 7.2 Inventory Status Report

```
╔═══════════════════════════════════════════════════════════╗
║           📦 INVENTORY STATUS REPORT                      ║
║           As of: October 27, 2024                         ║
╚═══════════════════════════════════════════════════════════╝

Inventory Summary:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Total Products:            60
  Total Stock Value:         $285,450.00 (at cost)
  Total Retail Value:        $498,900.00 (at price)
  Potential Profit:          $213,450.00 (42.8% margin)

Stock Status:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  ✅ Adequate Stock:          45 products (75%)
  ⚠️  Low Stock (< reorder):  12 products (20%)
  ❌ Out of Stock:            3 products (5%)

⚠️  LOW STOCK ALERTS:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
ID   | Product Name              | Stock | Reorder | Status
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
2    | Dior Saddle Bag           | 3     | 10      | ⚠️  Low
15   | Dior Book Tote            | 5     | 10      | ⚠️  Low
23   | Dior Sunglasses           | 8     | 20      | ⚠️  Low
28   | Dior Wallet Leather       | 4     | 15      | ⚠️  Low
...  | (8 more products)         | ...   | ...     | ...

❌ OUT OF STOCK:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  • Lady Dior Small Bag (Barcode: DIOR012)
  • Dior Shoes Sneakers (Barcode: DIOR045)
  • Dior Hat (Barcode: DIOR058)

💡 RECOMMENDATION: Restock highlighted items immediately

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Report generated: 2024-10-27 18:05:00 by Store Manager
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

### 7.3 Customer Segment Report

```
╔═══════════════════════════════════════════════════════════╗
║         👥 CUSTOMER SEGMENT ANALYSIS REPORT               ║
║         Period: All Time (as of Oct 27, 2024)            ║
╚═══════════════════════════════════════════════════════════╝

Customer Overview:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Total Customers:           850
  Active (90 days):          620 (72.9%)
  Inactive (90+ days):       230 (27.1%)

Segment Distribution:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Segment   | Count | % of Total | Avg Spent  | Total Revenue
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
⭐ VIP     | 25    | 2.9%       | $32,500.00 | $812,500.00
💎 Premium | 85    | 10.0%      | $8,250.00  | $701,250.00
🟢 Regular | 340   | 40.0%      | $1,450.00  | $493,000.00
🆕 New     | 320   | 37.6%      | $145.00    | $46,400.00
⚠️  At-Risk| 80    | 9.4%       | $2,100.00  | $168,000.00
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
TOTAL      | 850   | 100%       | $2,612.53  | $2,221,150.00

Top 10 VIP Customers:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Rank | Name              | Total Spent  | Loyalty Points
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1    | Alice Chen        | $85,420.00   | 85,420 pts
2    | Bob Martinez      | $67,300.50   | 67,300 pts
3    | Carol Wong        | $54,800.00   | 54,800 pts
4    | David Kim         | $48,900.00   | 48,900 pts
5    | Emma Johnson      | $42,150.00   | 42,150 pts
...  | (5 more)          | ...          | ...

⚠️  At-Risk Customers (Last 5):
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  • Sarah Wilson - Last purchase: 95 days ago
  • Mike Brown - Last purchase: 102 days ago
  • Lisa Anderson - Last purchase: 108 days ago
  • Tom Davis - Last purchase: 115 days ago
  • Jennifer Lee - Last purchase: 120 days ago

💡 RECOMMENDATION: Send targeted promotions to at-risk customers

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Report generated: 2024-10-27 18:10:00 by Admin
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## 8. ERROR HANDLING

### 8.1 Error Message Categories

#### 8.1.1 Input Validation Errors

**Format:**
```
❌ ERROR: [Error Type]
💡 TIP: [Helpful guidance]
💡 EXAMPLE: [Correct format example]
```

**Examples:**
```
❌ ERROR: Invalid email format
💡 TIP: Email must contain @ symbol and domain
💡 EXAMPLE: user@example.com

❌ ERROR: Password too weak
💡 TIP: Password must meet all requirements:
  • 8+ characters
  • 1 uppercase
  • 1 lowercase
  • 1 number
  • 1 special character
💡 EXAMPLE: MyPass123!
```

---

#### 8.1.2 Business Logic Errors

**Format:**
```
❌ ERROR: [Business rule violation]

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Relevant data]

💡 SOLUTION: [Actionable steps]
```

**Examples:**
```
❌ ERROR: Insufficient stock

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Product:    Lady Dior Medium Bag
Requested:  5 units
Available:  3 units

💡 SOLUTION: Adjust quantity to 3 or less, or restock product
```

---

#### 8.1.3 System Errors

**Format:**
```
❌ SYSTEM ERROR: [Error description]

Error Code: [Code]
Timestamp: [Date/Time]

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
[Technical details]

💡 ACTION REQUIRED: Contact system administrator

Press Enter to return to main menu...
```

**Example:**
```
❌ SYSTEM ERROR: Database connection lost

Error Code: DB_CONN_001
Timestamp: 2024-10-27 10:45:23

Details:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Unable to reach MySQL server at localhost:3306
Connection timeout after 5 seconds

💡 ACTION REQUIRED:
  1. Check if MySQL service is running
  2. Verify network connection
  3. Contact system administrator if issue persists

Press Enter to return to main menu...
```

---

### 8.2 Error Recovery Patterns

| Error Type | Recovery Action |
|------------|-----------------|
| Invalid Input | Re-prompt with example |
| Out of Range | Show valid range, re-prompt |
| Duplicate Entry | Suggest alternative |
| Insufficient Data | Show requirements, allow retry |
| Permission Denied | Redirect to appropriate menu |
| System Error | Log error, graceful exit to safe state |
| Database Error | Retry once, then escalate |
| Network Error | Reconnect attempt, inform user |

---

### 8.3 Help System

**Format:**
```
╔═══════════════════════════════════════════════════════════╗
║                    ❓ HELP & TIPS                         ║
╚═══════════════════════════════════════════════════════════╝

Context: [Current screen/function]

Quick Tips:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  • [Tip 1]
  • [Tip 2]
  • [Tip 3]

Common Actions:
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  [Key] - [Action description]
  [Key] - [Action description]
  [Key] - [Action description]

Need more help? Contact: support@diorboutique.com

Press Enter to return...
```

---

## APPENDICES

### Appendix A: Keyboard Shortcuts

| Key | Action | Context |
|-----|--------|---------|
| Enter | Confirm/Submit | All inputs |
| Esc | Cancel/Go Back | Most screens |
| Ctrl+C | Exit Application | Anywhere |
| Arrow Keys | Navigate lists | List views |
| Tab | Next field | Forms |
| Shift+Tab | Previous field | Forms |

### Appendix B: Screen Resolution Guide

**Minimum Requirements:**
- Width: 80 characters
- Height: 24 lines

**Recommended:**
- Width: 120 characters
- Height: 30+ lines

### Appendix C: Accessibility Features

1. **High Contrast Mode**: Toggle for better visibility
2. **Font Size**: Adjustable (if terminal supports)
3. **Screen Reader Friendly**: Clear labels and structure
4. **Keyboard Only**: No mouse required

---

**END OF DOCUMENT**
