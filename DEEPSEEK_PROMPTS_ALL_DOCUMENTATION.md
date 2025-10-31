# 🤖 DEEPSEEK AI PROMPTS - Complete System Documentation
## Designer Retail Management System

**Purpose:** Generate complete professional documentation for the Designer Retail Management System  
**Use:** Copy each prompt to DeepSeek AI to generate respective documents

---

## 📋 SYSTEM OVERVIEW (Give DeepSeek This Context First!)

Before using any prompts, provide DeepSeek with this system context:

```
SYSTEM CONTEXT:
You are documenting a "Designer Retail Management System" - a C++ point-of-sale system for a luxury Dior retail store.

SYSTEM DETAILS:
- Language: C++ (29 files, 15,000+ lines of code)
- Database: MySQL (15 tables, ~13,000 records)
- Data Period: 3 months (August - October 2024)
- Business: Luxury Dior products (handbags, fragrances, accessories, beauty)

KEY NUMBERS:
- 12 employees (1 Superadmin, 2 Admins, 3 Managers, 6 Sales Associates)
- 120 customers (VIP, Premium, Regular, New segments)
- 60 Dior products across 8 categories
- ~6,240 sales transactions (3 months)
- $3.8 million total revenue

DATABASE TABLES (15):
1. users - Employee accounts
2. customers - Customer database with loyalty points
3. products - 60 Dior products
4. categories - 8 product categories
5. sales - Sales transactions with payment methods
6. sale_items - Individual items per sale
7. suppliers - 7 Dior product suppliers
8. purchase_orders - 21 restock orders
9. coupons - 10 promotional discount codes
10. login_attempts - Security tracking (~450 records)
11. activity_logs - User action history (~800 records)
12. inventory_transactions - Stock movements (~200 records)
13. loyalty_points - Customer points history (~6,240 records)
14. system_settings - Configuration
15. (other supporting tables)

CORE FEATURES:
- Role-based authentication (Superadmin, Admin, Manager, Sales Associate)
- Customer management with auto-segmentation (VIP/Premium/Regular/New)
- Loyalty points system (1 point per $1, tracked in database)
- Sales processing (CARD/CASH/MOBILE/BANK_TRANSFER payments)
- Coupon/discount system (10 active promotional codes)
- Inventory management with stock tracking
- 7 types of reports (including Employee Performance)
- AI features (recommendations, forecasting, analytics)
- Security features (account lockout, session timeout, activity logging)

BUSINESS RULES:
- 10% tax on all sales
- Loyalty points: 1 point per $1 spent
- Customer segments: VIP ($5000+), Premium ($2000-4999), Regular ($500-1999), New (<$500)
- Session timeout: 2 minutes
- Account lockout: 5 failed login attempts
- Walk-in guests allowed (no customer ID required)

Now you're ready to generate documentation!
```

---

## 🎯 PROMPT 1: SYSTEM FLOWCHART (Markdown)

**Copy this to DeepSeek:**

```
Create a comprehensive SYSTEM FLOWCHART in Mermaid markdown format for the Designer Retail Management System.

REQUIREMENTS:
1. Use Mermaid flowchart syntax (```mermaid ... ```)
2. Show main system flow from login to logout
3. Include ALL major modules:
   - Authentication & Login
   - User Management (Superadmin/Admin only)
   - Customer Management
   - Inventory Management
   - Sales Processing (with coupon & payment selection)
   - Reporting Module (7 report types)
   - AI Features
4. Show decision points (role-based access, payment methods, customer type)
5. Show database interactions (read/write)
6. Use clear labels and proper flow direction

STRUCTURE:
```mermaid
flowchart TD
    Start([System Start]) --> Login[Login Screen]
    Login --> AuthCheck{Valid Credentials?}
    ... (continue with complete flow)
```

Include:
- Login flow with account lockout
- Main menu (different for each role)
- Sales processing flow (customer selection, product add, coupon apply, payment, receipt)
- Report generation flow
- Customer loyalty points update
- Inventory stock update
- Error handling paths

Make it professional, complete, and easy to understand!
```

---

## 🎯 PROMPT 2: DATA DICTIONARY (Markdown)

**Copy this to DeepSeek:**

```
Create a complete DATA DICTIONARY in markdown format for the Designer Retail Management System database.

REQUIREMENTS:
For each of the 15 tables, document:
1. Table name and purpose
2. All columns with:
   - Column name
   - Data type
   - Constraints (PK, FK, NOT NULL, UNIQUE, DEFAULT)
   - Description
   - Sample values
3. Relationships to other tables
4. Indexes
5. Business rules for that table

FORMAT EXAMPLE:

# DATA DICTIONARY
## Designer Retail Management System Database

---

### Table 1: `users`

**Purpose:** Stores employee/user accounts for system authentication

| Column Name | Data Type | Constraints | Description | Sample Values |
|-------------|-----------|-------------|-------------|---------------|
| user_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique user identifier | 1, 2, 3 |
| username | VARCHAR(50) | UNIQUE, NOT NULL | Login username | 'superadmin', 'faris_admin' |
| password_hash | VARCHAR(255) | NOT NULL | SHA-256 hashed password | (64-char hash) |
| full_name | VARCHAR(100) | NOT NULL | Employee full name | 'Muhammad Danil Ikhwan Abdullah' |
| email | VARCHAR(100) | UNIQUE, NOT NULL | Employee email | 'danil@example.com' |
| role | ENUM | NOT NULL | User role | 'Superadmin', 'Admin', 'Store Manager', 'Sales Associate' |
| is_active | BOOLEAN | DEFAULT TRUE | Account active status | TRUE, FALSE |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Account creation date | '2024-08-01 08:00:00' |

**Relationships:**
- Referenced by: sales.user_id (who processed the sale)
- Referenced by: purchase_orders.user_id (who created the PO)
- Referenced by: activity_logs.user_id (who performed the action)

**Indexes:**
- PRIMARY KEY on user_id
- UNIQUE INDEX on username
- INDEX on email

**Business Rules:**
- Username must be unique (enforced by UNIQUE constraint)
- Password must be SHA-256 hashed before storage
- Default role cannot be Superadmin (must be manually set)
- Only one Superadmin account should exist

(Continue for all 15 tables: users, customers, products, categories, sales, sale_items, suppliers, purchase_orders, coupons, login_attempts, activity_logs, inventory_transactions, loyalty_points, system_settings)

Include detailed descriptions and actual sample data from the system!
```

---

## 🎯 PROMPT 3: BUSINESS RULES (Markdown)

**Copy this to DeepSeek:**

```
Create a comprehensive BUSINESS RULES document in markdown format for the Designer Retail Management System.

REQUIREMENTS:
Document ALL business rules organized by category:

# BUSINESS RULES
## Designer Retail Management System

---

## 1. AUTHENTICATION & SECURITY RULES

### BR-AUTH-001: User Login
- **Rule:** Users must provide valid username and password
- **Validation:** Credentials checked against SHA-256 hashed passwords in database
- **Failure Action:** Display error message, record failed attempt
- **Related Tables:** users, login_attempts

### BR-AUTH-002: Account Lockout
- **Rule:** Account locks after 5 consecutive failed login attempts
- **Lockout Duration:** 30 minutes
- **Unlock Method:** Automatic after timeout OR manual by Admin
- **Related Tables:** login_attempts

### BR-AUTH-003: Session Timeout
- **Rule:** User session expires after 2 minutes of inactivity
- **Action:** Automatic logout, return to login screen
- **Security:** Prevents unauthorized access to unattended sessions

### BR-AUTH-004: Role-Based Access Control
- **Roles:** Superadmin, Admin, Store Manager, Sales Associate
- **Rule:** Each role has specific menu access:
  - Superadmin: Full system access
  - Admin: User management, all reports, inventory
  - Store Manager: Sales, reports, customer management
  - Sales Associate: Sales processing, customer view only
- **Enforcement:** Menu options filtered by role at login

(Continue for all categories...)

## 2. CUSTOMER MANAGEMENT RULES

### BR-CUST-001: Customer Segmentation
- **Rule:** Customers automatically segmented based on total_purchases
- **Segments:**
  - VIP: total_purchases >= $5,000
  - Premium: $2,000 <= total_purchases < $5,000
  - Regular: $500 <= total_purchases < $2,000
  - New: total_purchases < $500
- **Auto-Update:** Triggered after each completed sale
- **Implementation:** Stored procedure auto_update_customer_segment()

### BR-CUST-002: Loyalty Points Earning
- **Rule:** Customers earn 1 loyalty point per $1 spent
- **Calculation:** loyalty_points = FLOOR(total_amount)
- **Walk-in Guests:** Points calculated but NOT saved
- **Recording:** Logged in loyalty_points table per transaction
- **Accumulation:** Automatically added to customers.loyalty_points

(Continue with all business rules for:)
- Customer Management
- Sales Processing
- Payment Methods
- Discount/Coupon System
- Inventory Management
- Reporting
- AI Features
- Data Retention
- Security
- Tax Calculation

For EACH rule include:
- Unique ID (BR-XXX-NNN)
- Clear description
- Validation criteria
- Actions/consequences
- Related tables/functions
- Examples

Make it comprehensive and professional!
```

---

## 🎯 PROMPT 4: ERD (Entity Relationship Diagram in Markdown)

**Copy this to DeepSeek:**

```
Create an ENTITY RELATIONSHIP DIAGRAM (ERD) in Mermaid markdown format for the Designer Retail Management System database.

REQUIREMENTS:
1. Use Mermaid ERD syntax
2. Show all 15 tables
3. Show all relationships (one-to-many, many-to-one)
4. Include primary keys (PK) and foreign keys (FK)
5. Show cardinality
6. Group related tables visually

FORMAT:

```mermaid
erDiagram
    users ||--o{ sales : "processes"
    users ||--o{ purchase_orders : "creates"
    users ||--o{ activity_logs : "performs"
    
    customers ||--o{ sales : "makes"
    customers ||--o{ loyalty_points : "earns"
    
    categories ||--o{ products : "contains"
    
    products ||--o{ sale_items : "sold_in"
    products ||--o{ inventory_transactions : "tracks"
    
    sales ||--o{ sale_items : "contains"
    sales ||--o{ loyalty_points : "generates"
    
    suppliers ||--o{ purchase_orders : "fulfills"
    
    coupons ||--o{ sales : "applied_to"
    
    users {
        int user_id PK
        varchar username
        varchar password_hash
        varchar full_name
        varchar email
        enum role
        boolean is_active
        timestamp created_at
    }
    
    customers {
        int customer_id PK
        varchar name
        varchar email
        varchar phone
        decimal total_purchases
        int loyalty_points
        enum customer_segment
        date last_purchase_date
        timestamp created_at
    }
    
    sales {
        int sale_id PK
        varchar sale_number
        int user_id FK
        int customer_id FK
        decimal subtotal
        decimal tax_amount
        decimal total_amount
        enum payment_method
        int loyalty_points_earned
        enum sale_status
        timestamp created_at
    }
    
    (Continue for all 15 tables with proper relationships...)
```

RELATIONSHIPS TO SHOW:
- users → sales (1:N) - "processes"
- users → purchase_orders (1:N) - "creates"
- users → activity_logs (1:N) - "performs"
- users → inventory_transactions (1:N) - "records"
- customers → sales (1:N) - "makes"
- customers → loyalty_points (1:N) - "earns"
- categories → products (1:N) - "contains"
- products → sale_items (1:N) - "sold_in"
- products → inventory_transactions (1:N) - "tracked_in"
- sales → sale_items (1:N) - "contains"
- sales → loyalty_points (1:N) - "generates"
- suppliers → purchase_orders (1:N) - "fulfills"
- coupons → sales (1:N) - "applied_to" (indirect)

Include ALL columns for ALL tables!
Make it visually clear and professionally formatted!
```

---

## 🎯 PROMPT 5: INPUT/OUTPUT DESIGN (With UI Prototypes)

**Copy this to DeepSeek:**

```
Create a comprehensive INPUT/OUTPUT DESIGN document in markdown format for the Designer Retail Management System, including ASCII/text-based UI prototypes.

REQUIREMENTS:
Document all user interfaces with:
1. Screen name and purpose
2. User role access
3. Input fields with validation rules
4. Output display format
5. ASCII art prototype
6. Navigation flow
7. Error messages

FORMAT:

# INPUT/OUTPUT DESIGN DOCUMENT
## Designer Retail Management System

---

## SCREEN 1: LOGIN SCREEN

**Purpose:** User authentication  
**Access:** Public (before login)  
**Triggers:** System start

### Input Fields:

| Field | Type | Required | Validation | Max Length |
|-------|------|----------|------------|------------|
| Username | Text | Yes | Alphanumeric, no spaces | 50 chars |
| Password | Password | Yes | Min 8 chars, masked display | 255 chars |

### Validation Rules:
- Username: Must exist in users table
- Password: Must match SHA-256 hash in database
- Failed attempts: Track in login_attempts table
- Lockout: After 5 failed attempts, 30-minute lockout

### Output:
- **Success:** Welcome message, redirect to main menu
- **Failure:** Error message, remain on login screen
- **Lockout:** "Account locked for 30 minutes" message

### UI Prototype:
```
╔═══════════════════════════════════════════════╗
║   DESIGNER RETAIL MANAGEMENT SYSTEM           ║
║   ── Login ──                                 ║
╚═══════════════════════════════════════════════╝

          🔐 USER AUTHENTICATION

    ┌─────────────────────────────────┐
    │ Username: ________________      │
    │                                 │
    │ Password: ••••••••              │
    │                                 │
    │     [  Login  ]  [ Exit ]       │
    └─────────────────────────────────┘

    Hint: Default login - superadmin / Admin@123

══════════════════════════════════════════════════
System Version 1.0 | © 2024
```

### Navigation:
- **Success → Main Menu** (role-specific)
- **Exit → System Close**

---

## SCREEN 2: MAIN MENU (Superadmin)

**Purpose:** System navigation hub  
**Access:** Superadmin only  
**Previous:** Login Screen

### Input Fields:
| Field | Type | Required | Validation |
|-------|------|----------|------------|
| Menu Choice | Integer | Yes | 1-8 only |

### Menu Options:
1. User Management
2. Customer Management
3. Inventory Management
4. Sales Processing
5. Reports & Analytics
6. AI Features
7. System Settings
8. Logout

### UI Prototype:
```
╔═══════════════════════════════════════════════╗
║   DESIGNER RETAIL MANAGEMENT SYSTEM           ║
╚═══════════════════════════════════════════════╝

Welcome, Superadmin!
Role: Superadmin | Session: Active (2:00 remaining)

┌─────────────────────────────────────────────┐
│           🏪 MAIN MENU                      │
├─────────────────────────────────────────────┤
│  1. 👥 User Management                      │
│  2. 🛍️  Customer Management                 │
│  3. 📦 Inventory Management                 │
│  4. 💰 Sales Processing                     │
│  5. 📊 Reports & Analytics                  │
│  6. 🤖 AI Features                          │
│  7. ⚙️  System Settings                     │
│  8. 🚪 Logout                               │
└─────────────────────────────────────────────┘

Enter your choice (1-8): _

══════════════════════════════════════════════════
```

---

## SCREEN 3: SALES PROCESSING - NEW SALE

**Purpose:** Process customer purchase  
**Access:** All roles  
**Previous:** Main Menu

### Input Fields:

| Field | Type | Required | Validation | Notes |
|-------|------|----------|------------|-------|
| Customer Type | Choice | Yes | 1-4 | Existing/VIP/Premium/Guest |
| Customer ID | Integer | Conditional | Must exist if not guest | Required for non-guests |
| Product ID | Integer | Yes | Must exist in products | Barcode scan or manual |
| Quantity | Integer | Yes | > 0, <= stock | Check stock availability |
| Coupon Code | Text | No | Must exist if provided | Optional discount |
| Payment Method | Choice | Yes | 1-4 | CARD/CASH/MOBILE/BANK |

### UI Prototype:
```
╔═══════════════════════════════════════════════╗
║   SALES PROCESSING - NEW SALE                 ║
╚═══════════════════════════════════════════════╝

Step 1: Select Customer Type
┌─────────────────────────────────────────────┐
│  1. Existing Customer (Loyalty Points)      │
│  2. VIP Walk-in                             │
│  3. Premium Walk-in                         │
│  4. Walk-in Guest (No loyalty)              │
└─────────────────────────────────────────────┘

Customer Type: 1
Customer ID: 5

Customer: Emily Johnson
Email: emily.johnson@example.com
Segment: Premium ⭐
Current Loyalty Points: 2,847 ⭐

──────────────────────────────────────────────

Step 2: Add Products to Cart

Product ID (or barcode): 1
Product: Lady Dior Medium Handbag
Price: $4,500.00
Stock Available: 12 units

Quantity: 1

✅ Added to cart!

CURRENT CART:
┌────┬──────────────────────┬─────┬──────┬──────────┐
│ #  │ Product              │ Qty │ Price│ Subtotal │
├────┼──────────────────────┼─────┼──────┼──────────┤
│ 1  │ Lady Dior Medium     │  1  │$4,500│  $4,500  │
└────┴──────────────────────┴─────┴──────┴──────────┘

[A]dd More  [C]oupon  [P]ayment  [X]Cancel: P

──────────────────────────────────────────────

Step 3: Apply Coupon (Optional)
Coupon Code: WELCOME10

✅ Coupon Applied: WELCOME10
   Discount: 10% off ($450.00)

──────────────────────────────────────────────

Step 4: Select Payment Method
┌─────────────────────────────────────────────┐
│  1. 💳 Credit/Debit Card                    │
│  2. 💵 Cash                                 │
│  3. 📱 Mobile Payment                       │
│  4. 🏦 Bank Transfer                        │
└─────────────────────────────────────────────┘

Payment Method: 1

──────────────────────────────────────────────

SALE SUMMARY:
Subtotal:        $4,500.00
Discount (10%):  -$450.00
Tax (10%):       +$405.00
═══════════════════════════
TOTAL:           $4,455.00

Payment: CARD
Loyalty Points Earned: 4,455 ⭐

[Confirm Sale]  [Cancel]

══════════════════════════════════════════════════
```

---

## SCREEN 4: RECEIPT OUTPUT

**Purpose:** Print sale confirmation  
**Access:** Auto-generated after sale  
**Previous:** Sales Processing

### Output Fields:
- Sale number (unique)
- Date and time
- Customer details
- Employee name
- Items purchased (product, qty, price)
- Subtotal, tax, discounts, total
- Payment method
- Loyalty points earned
- Total loyalty points

### UI Prototype:
```
╔═══════════════════════════════════════════════╗
║                  RECEIPT                      ║
╚═══════════════════════════════════════════════╝

        DESIGNER RETAIL MANAGEMENT SYSTEM
             Luxury Dior Boutique
        123 Luxury Avenue, Fashion District
           Phone: +1-555-DIOR-SHOP

──────────────────────────────────────────────

Sale #: SALE20241031123045
Date: October 31, 2024 12:30:45 PM

Customer: Emily Johnson
Email: emily.johnson@example.com
Segment: Premium ⭐

Served by: Muhammad Danil Ikhwan Abdullah
Employee ID: DAN001

──────────────────────────────────────────────

ITEMS PURCHASED:

  Lady Dior Medium Handbag
  Qty: 1 × $4,500.00            $4,500.00

──────────────────────────────────────────────

Subtotal:                       $4,500.00
Discount (WELCOME10 - 10%):       -$450.00
                                ───────────
Discounted Subtotal:            $4,050.00
Tax (10%):                        +$405.00
                                ═══════════
TOTAL:                          $4,455.00

Payment Method: CARD
Payment Amount: $4,455.00

──────────────────────────────────────────────

Loyalty Points Earned: 4,455 ⭐
Total Loyalty Points:  7,302 ⭐

──────────────────────────────────────────────

        Thank you for your purchase!
      Visit us again at Dior Boutique

    For support: support@designerretail.com

══════════════════════════════════════════════════
Receipt saved: receipts/SALE20241031123045.txt
```

---

## SCREEN 5: EMPLOYEE PERFORMANCE REPORT

**Purpose:** View staff performance metrics  
**Access:** Superadmin, Admin, Store Manager  
**Previous:** Reports Menu

### Input Fields:
| Field | Type | Required | Validation |
|-------|------|----------|------------|
| Start Date | Date | Yes | YYYY-MM-DD format, <= End Date |
| End Date | Date | Yes | YYYY-MM-DD format, >= Start Date |

### Output Fields:
- Employee ID, Name, Role
- Total sales count
- Total revenue generated
- Average sale value
- Ranking (best to lowest)

### UI Prototype:
```
╔═══════════════════════════════════════════════╗
║      EMPLOYEE PERFORMANCE REPORT              ║
╚═══════════════════════════════════════════════╝

Report Period:
  Start Date (YYYY-MM-DD): 2024-08-01
  End Date (YYYY-MM-DD):   2024-10-31

Generating report... ✅ Done!

══════════════════════════════════════════════════

        📊 EMPLOYEE PERFORMANCE REPORT
        Period: August 1 - October 31, 2024

══════════════════════════════════════════════════

┌───┬────────────────────────┬────────────┬───────┬──────────┬──────────┐
│ # │ Employee Name          │ Role       │ Sales │ Revenue  │ Avg Sale │
├───┼────────────────────────┼────────────┼───────┼──────────┼──────────┤
│🏆1│ Muhammad Danil Ikhwan  │ Manager    │ 1,248 │$845,230  │  $677.43 │
│🥈2│ Siti Nur Bilqis        │ Sales Assoc│ 1,040 │$723,140  │  $695.13 │
│🥉3│ Zahin Syazwan          │ Sales Assoc│   936 │$642,890  │  $686.75 │
│ 4 │ John Smith             │ Manager    │   832 │$571,230  │  $686.57 │
│ 5 │ Muhammad Afif          │ Manager    │   728 │$498,670  │  $685.00 │
│ 6 │ Jai Kumar              │ Sales Assoc│   624 │$427,890  │  $685.74 │
│ 7 │ Daing Salleh           │ Sales Assoc│   520 │$356,450  │  $685.48 │
│ 8 │ Adam Qusyairi          │ Sales Assoc│   416 │$284,120  │  $683.00 │
│ 9 │ Adam Zafri             │ Sales Assoc│   312 │$213,560  │  $684.49 │
│10 │ Faris Abdullah         │ Admin      │   208 │$142,340  │  $684.33 │
│11 │ Haiqal Hassan          │ Admin      │   208 │$142,230  │  $683.80 │
│12 │ Superadmin             │ Superadmin │   168 │$114,560  │  $682.14 │
└───┴────────────────────────┴────────────┴───────┴──────────┴──────────┘

SUMMARY:
  Total Sales: 6,240
  Total Revenue: $3,838,170
  Average Sale: $685.12

TOP PERFORMER: 🏆 Muhammad Danil Ikhwan
  - Achievement: $845,230 in revenue (22% of total)
  - Recognition: Eligible for top performer bonus

══════════════════════════════════════════════════

[E]xport to CSV  [P]rint  [B]ack to Menu: _
```

---

(CONTINUE for all major screens:)
- Customer Management (View, Add, Search, Loyalty History)
- Inventory Management (View Products, Low Stock, Transactions)
- All 7 Report Types
- AI Features (Recommendations, Forecasting, Trending)
- User Management (View, Create, Update)
- System Settings

For EACH screen include:
1. Purpose
2. Access level
3. Input fields with validation
4. Output format
5. ASCII prototype
6. Navigation flow
7. Error messages
8. Success messages

Make prototypes detailed and realistic!
```

---

## 📦 HOW TO USE THESE PROMPTS

### **Step 1: Give Context to DeepSeek**
Copy the "SYSTEM CONTEXT" section first and paste it to DeepSeek

### **Step 2: Generate Each Document**
Copy each prompt one by one:
1. Flowchart → Get Mermaid flowchart
2. Data Dictionary → Get complete table documentation
3. Business Rules → Get all business rules
4. ERD → Get entity relationship diagram
5. Input/Output Design → Get UI prototypes

### **Step 3: Save Output**
Save each output as:
- `DEEPSEEK_FLOWCHART.md`
- `DEEPSEEK_DATA_DICTIONARY.md`
- `DEEPSEEK_BUSINESS_RULES.md`
- `DEEPSEEK_ERD.md`
- `DEEPSEEK_INPUT_OUTPUT_DESIGN.md`

---

## ✅ EXPECTED OUTPUTS

### **1. Flowchart** (Mermaid format)
- Complete system flow
- All decision points
- Role-based menus
- Database interactions
- Error handling

### **2. Data Dictionary** (Markdown tables)
- All 15 tables documented
- Every column described
- Relationships shown
- Business rules per table
- Sample data included

### **3. Business Rules** (Structured document)
- 50+ business rules
- Organized by category
- Each rule with ID, description, validation
- Examples included
- Related tables referenced

### **4. ERD** (Mermaid diagram)
- All 15 tables
- All relationships (1:N, N:1)
- Primary/foreign keys
- Cardinality shown
- Grouped logically

### **5. Input/Output Design** (ASCII prototypes)
- 15+ screen designs
- Login, menus, forms, reports
- Input validation rules
- Output formats
- Navigation flows
- Realistic ASCII art

---

## 🎯 QUALITY CHECKLIST

For each document generated, verify:
- ✅ Based on YOUR system (not generic)
- ✅ Uses YOUR table names
- ✅ References YOUR 15 tables
- ✅ Includes YOUR features (loyalty points, coupons, etc.)
- ✅ Shows YOUR data (12 employees, 120 customers, etc.)
- ✅ Professional formatting
- ✅ Complete and detailed
- ✅ No placeholder/dummy data

---

## 💡 TIPS FOR BEST RESULTS

1. **Always provide context first** - DeepSeek needs to understand your system
2. **Be specific** - Include numbers (15 tables, 6,240 sales, etc.)
3. **Request markdown format** - Easy to edit and render
4. **Ask for examples** - "Show sample data", "Include realistic values"
5. **Iterate if needed** - Ask DeepSeek to "add more detail" or "expand section X"

---

## 📋 BONUS: Quick Copy Checklist

Copy these in order to DeepSeek:

```
☐ System Context (always first!)
☐ Prompt 1: Flowchart
☐ Prompt 2: Data Dictionary  
☐ Prompt 3: Business Rules
☐ Prompt 4: ERD
☐ Prompt 5: Input/Output Design
```

---

**READY TO USE!** 🚀

**Copy any prompt to DeepSeek and generate professional documentation!** ✅

---

**Note:** All prompts are specifically tailored to YOUR Designer Retail Management System with:
- Your 6 SQL files (01-06)
- Your C++ system (29 files)
- Your realistic 3-month data
- Your specific features and business rules

**Result:** Professional, complete, system-specific documentation! 🎉
