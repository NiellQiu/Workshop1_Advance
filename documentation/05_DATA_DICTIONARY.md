# DATA DICTIONARY
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Database:** MySQL 8.x

---

## TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [Table Summary](#2-table-summary)
3. [Detailed Column Specifications](#3-detailed-column-specifications)
4. [Enumerated Types](#4-enumerated-types)
5. [Constraints and Rules](#5-constraints-and-rules)
6. [Views for AI Features](#6-views-for-ai-features)

---

## 1. INTRODUCTION

### 1.1 Purpose

This data dictionary provides detailed specifications for every table and column in the Designer Retail Management System database. It serves as the authoritative reference for database structure.

### 1.2 Conventions

**Notation:**
- PK = Primary Key
- FK = Foreign Key
- UQ = Unique Constraint
- NN = Not Null
- AI = Auto Increment
- DF = Default Value

**Data Types:**
- INT: Integer (4 bytes, range: -2,147,483,648 to 2,147,483,647)
- DECIMAL(p,s): Fixed-point number (p=precision, s=scale)
- VARCHAR(n): Variable-length string (max n characters)
- TEXT: Variable-length text (up to 65,535 characters)
- BOOLEAN: True/False (stored as TINYINT(1))
- TIMESTAMP: Date and time (YYYY-MM-DD HH:MM:SS)
- DATE: Date only (YYYY-MM-DD)
- ENUM: Enumerated list of allowed values

---

## 2. TABLE SUMMARY

| # | Table Name | Primary Key | Record Count (Typical) | Purpose |
|---|------------|-------------|------------------------|---------|
| 1 | users | user_id | 10-50 | System user accounts |
| 2 | customers | customer_id | 500-10,000 | Customer information |
| 3 | products | product_id | 100-1,000 | Product catalog |
| 4 | categories | category_id | 5-20 | Product categories |
| 5 | sales | sale_id | 1,000-100,000+ | Sales transactions |
| 6 | sale_items | item_id | 5,000-500,000+ | Sale line items |
| 7 | inventory_transactions | transaction_id | 1,000-50,000 | Inventory movements |
| 8 | activity_logs | log_id | 10,000-1,000,000+ | Audit trail |
| 9 | login_attempts | attempt_id | 1,000-100,000 | Login security |
| 10 | reports | report_id | 100-10,000 | Generated reports |

**Total Tables:** 10 core tables + 5 AI views

---

## 3. DETAILED COLUMN SPECIFICATIONS

### 3.1 TABLE: users

**Purpose:** Stores system user accounts, authentication, and authorization information

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| user_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique user identifier |
| username | VARCHAR | 50 | | | ✓ | ✓ | | - | Login username (alphanumeric) |
| password_hash | VARCHAR | 255 | | | | ✓ | | - | SHA-256 hashed password |
| email | VARCHAR | 100 | | | ✓ | ✓ | | - | User email address |
| full_name | VARCHAR | 100 | | | | ✓ | | - | User's full name |
| role | ENUM | - | | | | ✓ | | - | User role (see ENUM section) |
| is_active | BOOLEAN | - | | | | | | TRUE | Account active status |
| two_factor_enabled | BOOLEAN | - | | | | | | FALSE | Two-factor authentication enabled |
| two_factor_secret | VARCHAR | 100 | | | | | | NULL | 2FA secret key (encrypted) |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Account creation timestamp |
| updated_at | TIMESTAMP | - | | | | | | ON UPDATE | Last modification timestamp |
| last_login | TIMESTAMP | - | | | | | | NULL | Last successful login time |

**Indexes:**
- PRIMARY: user_id
- UNIQUE: username, email
- INDEX: role, is_active

**Sample Data:**
```
user_id | username | email              | full_name      | role          | is_active
1       | admin    | admin@store.com    | System Admin   | Superadmin    | TRUE
2       | john_mgr | john@store.com     | John Doe       | Store Manager | TRUE
3       | sarah_sa | sarah@store.com    | Sarah Lee      | Sales Assoc.  | TRUE
```

---

### 3.2 TABLE: customers

**Purpose:** Stores customer information, loyalty data, and segmentation

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| customer_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique customer identifier |
| name | VARCHAR | 150 | | | | ✓ | | - | Customer full name |
| email | VARCHAR | 100 | | | ✓ | ✓ | | - | Customer email (unique) |
| phone | VARCHAR | 20 | | | | | | NULL | Contact phone number |
| customer_segment | ENUM | - | | | | | | 'New' | Customer segment (see ENUM) |
| total_purchases | DECIMAL | 12,2 | | | | | | 0.00 | Lifetime purchase total ($) |
| loyalty_points | INT | - | | | | | | 0 | Accumulated loyalty points |
| last_purchase_date | DATE | - | | | | | | NULL | Date of most recent purchase |
| remarks | TEXT | - | | | | | | NULL | Auto-generated customer notes |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Record creation timestamp |
| updated_at | TIMESTAMP | - | | | | | | ON UPDATE | Last modification timestamp |

**Indexes:**
- PRIMARY: customer_id
- UNIQUE: email
- INDEX: customer_segment, total_purchases

**Business Rules:**
- email must follow valid email format
- total_purchases automatically updated by trigger
- customer_segment automatically updated by stored procedure
- loyalty_points = SUM(loyalty_points_earned from all sales)

**Sample Data:**
```
customer_id | name       | email            | segment  | total_purchases | loyalty_points
1           | Alice Chen | alice@email.com  | VIP      | 25000.00        | 25000
2           | Bob Smith  | bob@email.com    | Premium  | 8500.50         | 8500
3           | Carol Wu   | carol@email.com  | Regular  | 1200.00         | 1200
```

---

### 3.3 TABLE: products

**Purpose:** Stores product catalog information and inventory levels

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| product_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique product identifier |
| barcode | VARCHAR | 50 | | | ✓ | ✓ | | - | Product barcode/SKU (unique) |
| product_name | VARCHAR | 200 | | | | ✓ | | - | Product name/title |
| description | TEXT | - | | | | | | NULL | Detailed product description |
| category_id | INT | - | | ✓ | | | | NULL | Foreign key to categories |
| price | DECIMAL | 10,2 | | | | ✓ | | - | Selling price ($) |
| cost | DECIMAL | 10,2 | | | | ✓ | | - | Product cost/wholesale price ($) |
| stock_quantity | INT | - | | | | | | 0 | Current stock on hand (units) |
| reorder_level | INT | - | | | | | | 10 | Minimum stock threshold (units) |
| supplier | VARCHAR | 100 | | | | | | NULL | Supplier/vendor name |
| is_active | BOOLEAN | - | | | | | | TRUE | Product active status (for sale) |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Record creation timestamp |
| updated_at | TIMESTAMP | - | | | | | | ON UPDATE | Last modification timestamp |

**Indexes:**
- PRIMARY: product_id
- UNIQUE: barcode
- INDEX: product_name, category_id, stock_quantity, is_active

**Foreign Keys:**
- category_id → categories(category_id) ON DELETE SET NULL

**Business Rules:**
- price must be > 0
- cost should be < price (warning if not)
- stock_quantity must be >= 0
- barcode format: alphanumeric, 6-50 characters

**Sample Data:**
```
product_id | barcode    | product_name          | price    | cost    | stock_quantity
1          | DIOR001    | Lady Dior Medium Bag  | 5500.00  | 3000.00 | 15
2          | DIOR002    | Dior Saddle Bag       | 3400.00  | 1800.00 | 8
3          | DIOR098    | Dior Scarf Silk       | 420.00   | 180.00  | 50
```

---

### 3.4 TABLE: categories

**Purpose:** Stores product categories and associated tax rates

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| category_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique category identifier |
| category_name | VARCHAR | 100 | | | ✓ | ✓ | | - | Category name (unique) |
| description | TEXT | - | | | | | | NULL | Category description |
| tax_rate | DECIMAL | 5,2 | | | | | | 0.00 | Tax rate (0.08 = 8%) |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Record creation timestamp |

**Indexes:**
- PRIMARY: category_id
- UNIQUE: category_name

**Business Rules:**
- tax_rate must be between 0.00 and 1.00 (0% to 100%)
- category_name must be unique and non-empty

**Sample Data:**
```
category_id | category_name | tax_rate | description
1           | Handbags      | 0.08     | Designer handbags and purses
2           | Accessories   | 0.08     | Scarves, belts, jewelry
3           | Shoes         | 0.08     | Designer footwear
```

---

### 3.5 TABLE: sales

**Purpose:** Stores sales transaction headers

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| sale_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique sale identifier |
| customer_id | INT | - | | ✓ | | | | NULL | Foreign key to customers (NULL = walk-in) |
| sale_number | VARCHAR | 50 | | | ✓ | ✓ | | - | Human-readable sale number |
| user_id | INT | - | | ✓ | | ✓ | | - | Foreign key to users (staff who processed) |
| subtotal | DECIMAL | 10,2 | | | | ✓ | | - | Subtotal before discounts and tax ($) |
| discount_amount | DECIMAL | 10,2 | | | | | | 0.00 | Total discount applied ($) |
| discount_type | ENUM | - | | | | | | NULL | Type of discount (see ENUM) |
| discount_value | VARCHAR | 50 | | | | | | NULL | Discount percentage or coupon code |
| tax_amount | DECIMAL | 10,2 | | | | | | 0.00 | Total tax amount ($) |
| total_amount | DECIMAL | 10,2 | | | | ✓ | | - | Final total (subtotal - discount + tax) ($) |
| payment_method | ENUM | - | | | | ✓ | | - | Payment method (see ENUM) |
| payment_amount | DECIMAL | 10,2 | | | | ✓ | | - | Amount paid by customer ($) |
| change_amount | DECIMAL | 10,2 | | | | | | 0.00 | Change returned to customer ($) |
| loyalty_points_earned | INT | - | | | | | | 0 | Loyalty points earned in this sale |
| sale_status | ENUM | - | | | | | | 'COMPLETED' | Sale status (see ENUM) |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Sale transaction timestamp |

**Indexes:**
- PRIMARY: sale_id
- UNIQUE: sale_number
- INDEX: customer_id, user_id, created_at, sale_status

**Foreign Keys:**
- user_id → users(user_id) ON DELETE CASCADE
- customer_id → customers(customer_id) ON DELETE SET NULL

**Business Rules:**
- sale_number format: S[YYYYMMDD][Sequence] (e.g., S20241027001)
- total_amount = (subtotal - discount_amount) + tax_amount
- For CASH payments: payment_amount >= total_amount, change_amount = payment_amount - total_amount
- For non-CASH: payment_amount = total_amount, change_amount = 0
- loyalty_points_earned = FLOOR(total_amount)
- Triggers after_sale_update_customer on INSERT

**Sample Data:**
```
sale_id | sale_number  | customer_id | user_id | total_amount | payment_method | created_at
1       | S20241027001 | 10          | 3       | 5940.00      | CARD           | 2024-10-27 10:30:15
2       | S20241027002 | NULL        | 3       | 420.00       | CASH           | 2024-10-27 11:15:42
```

---

### 3.6 TABLE: sale_items

**Purpose:** Stores individual line items for each sale

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| item_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique item identifier |
| sale_id | INT | - | | ✓ | | ✓ | | - | Foreign key to sales |
| product_id | INT | - | | ✓ | | ✓ | | - | Foreign key to products |
| quantity | INT | - | | | | ✓ | | - | Quantity sold (units) |
| unit_price | DECIMAL | 10,2 | | | | ✓ | | - | Price per unit at time of sale ($) |
| subtotal | DECIMAL | 10,2 | | | | ✓ | | - | quantity × unit_price ($) |
| tax_amount | DECIMAL | 10,2 | | | | | | 0.00 | Tax for this line item ($) |
| total | DECIMAL | 10,2 | | | | ✓ | | - | subtotal + tax_amount ($) |

**Indexes:**
- PRIMARY: item_id
- INDEX: sale_id, product_id

**Foreign Keys:**
- sale_id → sales(sale_id) ON DELETE CASCADE
- product_id → products(product_id) ON DELETE CASCADE

**Business Rules:**
- quantity must be > 0
- subtotal = quantity × unit_price
- total = subtotal + tax_amount
- unit_price stored at time of sale (historical pricing)

**Sample Data:**
```
item_id | sale_id | product_id | quantity | unit_price | subtotal | tax_amount | total
1       | 1       | 1          | 1        | 5500.00    | 5500.00  | 440.00     | 5940.00
2       | 2       | 98         | 1        | 420.00     | 420.00   | 33.60      | 453.60
```

---

### 3.7 TABLE: inventory_transactions

**Purpose:** Logs all inventory movements for audit trail

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| transaction_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique transaction identifier |
| product_id | INT | - | | ✓ | | ✓ | | - | Foreign key to products |
| transaction_type | ENUM | - | | | | ✓ | | - | Type of transaction (see ENUM) |
| quantity | INT | - | | | | ✓ | | - | Quantity change (+ or -) |
| previous_quantity | INT | - | | | | ✓ | | - | Stock before transaction |
| new_quantity | INT | - | | | | ✓ | | - | Stock after transaction |
| user_id | INT | - | | ✓ | | ✓ | | - | User who performed transaction |
| notes | TEXT | - | | | | | | NULL | Transaction notes/reason |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Transaction timestamp |

**Indexes:**
- PRIMARY: transaction_id
- INDEX: product_id, transaction_type, created_at

**Foreign Keys:**
- product_id → products(product_id) ON DELETE CASCADE
- user_id → users(user_id) ON DELETE CASCADE

**Business Rules:**
- new_quantity = previous_quantity + quantity (for RESTOCK, RETURN)
- new_quantity = previous_quantity - quantity (for SALE, ADJUSTMENT)
- new_quantity must be >= 0

**Sample Data:**
```
transaction_id | product_id | type      | quantity | previous_qty | new_qty | created_at
1              | 1          | RESTOCK   | 20       | 10           | 30      | 2024-10-25 09:00:00
2              | 1          | SALE      | -1       | 30           | 29      | 2024-10-27 10:30:15
```

---

### 3.8 TABLE: activity_logs

**Purpose:** Audit trail for all user actions

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| log_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique log identifier |
| user_id | INT | - | | ✓ | | ✓ | | - | Foreign key to users |
| activity_type | VARCHAR | 50 | | | | ✓ | | - | Type of activity performed |
| description | TEXT | - | | | | | | NULL | Detailed activity description |
| ip_address | VARCHAR | 45 | | | | | | NULL | User IP address (IPv4/IPv6) |
| created_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Activity timestamp |

**Indexes:**
- PRIMARY: log_id
- INDEX: user_id, activity_type, created_at

**Foreign Keys:**
- user_id → users(user_id) ON DELETE CASCADE

**Common Activity Types:**
- LOGIN
- LOGOUT
- SALE_CREATED
- PRODUCT_ADDED
- USER_CREATED
- PASSWORD_CHANGED
- REPORT_GENERATED

**Sample Data:**
```
log_id | user_id | activity_type | description              | ip_address    | created_at
1      | 3       | LOGIN         | Successful login         | 192.168.1.100 | 2024-10-27 08:00:00
2      | 3       | SALE_CREATED  | Sale #S20241027001       | 192.168.1.100 | 2024-10-27 10:30:15
```

---

### 3.9 TABLE: login_attempts

**Purpose:** Tracks login attempts for security monitoring

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| attempt_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique attempt identifier |
| username | VARCHAR | 50 | | | | ✓ | | - | Attempted username |
| ip_address | VARCHAR | 45 | | | | | | NULL | Source IP address |
| success | BOOLEAN | - | | | | ✓ | | - | Login success status |
| attempt_time | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Attempt timestamp |

**Indexes:**
- PRIMARY: attempt_id
- INDEX: username, attempt_time

**Business Rules:**
- Account locked after 5 consecutive failed attempts (success = FALSE)
- Successful login (success = TRUE) resets failed attempt counter

**Sample Data:**
```
attempt_id | username | ip_address    | success | attempt_time
1          | john_mgr | 192.168.1.100 | FALSE   | 2024-10-27 08:00:00
2          | john_mgr | 192.168.1.100 | TRUE    | 2024-10-27 08:00:30
```

---

### 3.10 TABLE: reports

**Purpose:** Stores metadata for generated reports

| Column Name | Data Type | Length | PK | FK | UQ | NN | AI | Default | Description |
|-------------|-----------|--------|----|----|----|----|----|---------| ------------|
| report_id | INT | - | ✓ | | | ✓ | ✓ | - | Unique report identifier |
| report_type | VARCHAR | 50 | | | | ✓ | | - | Type of report |
| report_name | VARCHAR | 200 | | | | ✓ | | - | Report title/description |
| parameters | TEXT | - | | | | | | NULL | Report parameters (JSON format) |
| user_id | INT | - | | ✓ | | | | NULL | User who generated report |
| generated_at | TIMESTAMP | - | | | | | | CURRENT_TIMESTAMP | Report generation timestamp |

**Indexes:**
- PRIMARY: report_id
- INDEX: report_type, generated_at

**Foreign Keys:**
- user_id → users(user_id) ON DELETE SET NULL

**Common Report Types:**
- SALES_DAILY
- SALES_MONTHLY
- INVENTORY_STATUS
- LOW_STOCK_ALERT
- CUSTOMER_SEGMENT
- PROFIT_MARGIN
- TOP_PRODUCTS

**Sample Data:**
```
report_id | report_type   | report_name         | parameters           | user_id | generated_at
1         | SALES_DAILY   | Daily Sales 10/27   | {"date":"2024-10-27"}| 2       | 2024-10-27 18:00:00
```

---

## 4. ENUMERATED TYPES

### 4.1 users.role

**Allowed Values:**
- `'Superadmin'` - Full system access, user management
- `'Admin'` - User management, all operations except system settings
- `'Store Manager'` - Sales, inventory, customers, reports
- `'Sales Associate'` - Sales processing, customer lookup, limited reports

**Usage:** Determines user access permissions throughout the system

---

### 4.2 customers.customer_segment

**Allowed Values:**
- `'VIP'` - Total purchases >= $20,000
- `'Premium'` - Total purchases >= $5,000 and < $20,000
- `'Regular'` - Total purchases >= $500 and < $5,000
- `'New'` - Total purchases < $500
- `'At-Risk'` - No purchase in last 90+ days

**Usage:** Auto-updated by stored procedure based on spending

---

### 4.3 sales.discount_type

**Allowed Values:**
- `'PERCENTAGE'` - Percentage-based discount (e.g., 10%)
- `'FIXED'` - Fixed amount discount (e.g., $50)
- `'COUPON'` - Coupon code discount
- `NULL` - No discount applied

**Usage:** Determines discount calculation method

---

### 4.4 sales.payment_method

**Allowed Values:**
- `'CASH'` - Cash payment (change calculated)
- `'CARD'` - Credit/debit card
- `'MOBILE'` - Mobile payment (Apple Pay, Google Pay, etc.)
- `'CHECK'` - Check payment

**Usage:** Records payment type for reconciliation

---

### 4.5 sales.sale_status

**Allowed Values:**
- `'COMPLETED'` - Sale successfully completed (default)
- `'REFUNDED'` - Full refund issued
- `'PARTIAL_REFUND'` - Partial refund issued

**Usage:** Tracks sale lifecycle for accounting

---

### 4.6 inventory_transactions.transaction_type

**Allowed Values:**
- `'SALE'` - Inventory sold (quantity decrease)
- `'RESTOCK'` - Inventory restocked (quantity increase)
- `'ADJUSTMENT'` - Manual stock adjustment
- `'AUDIT'` - Audit correction
- `'RETURN'` - Customer return (quantity increase)

**Usage:** Categorizes inventory movement reasons

---

## 5. CONSTRAINTS AND RULES

### 5.1 Primary Key Constraints

**Purpose:** Ensure unique identification of records

| Table | Primary Key | Type | Range |
|-------|-------------|------|-------|
| users | user_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| customers | customer_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| products | product_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| categories | category_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| sales | sale_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| sale_items | item_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| inventory_transactions | transaction_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| activity_logs | log_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| login_attempts | attempt_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |
| reports | report_id | INT AUTO_INCREMENT | 1 to 2,147,483,647 |

---

### 5.2 Foreign Key Constraints

| Child Table | Child Column | Parent Table | Parent Column | On Delete | On Update |
|-------------|--------------|--------------|---------------|-----------|-----------|
| activity_logs | user_id | users | user_id | CASCADE | CASCADE |
| sales | user_id | users | user_id | CASCADE | CASCADE |
| sales | customer_id | customers | customer_id | SET NULL | CASCADE |
| sale_items | sale_id | sales | sale_id | CASCADE | CASCADE |
| sale_items | product_id | products | product_id | CASCADE | CASCADE |
| products | category_id | categories | category_id | SET NULL | CASCADE |
| inventory_transactions | product_id | products | product_id | CASCADE | CASCADE |
| inventory_transactions | user_id | users | user_id | CASCADE | CASCADE |
| reports | user_id | users | user_id | SET NULL | CASCADE |

---

### 5.3 Unique Constraints

| Table | Column(s) | Reason |
|-------|-----------|--------|
| users | username | Prevent duplicate usernames |
| users | email | Prevent duplicate emails |
| customers | email | One account per email |
| products | barcode | Unique product identification |
| categories | category_name | Prevent duplicate categories |
| sales | sale_number | Unique transaction number |

---

### 5.4 Check Constraints (Application-Level)

| Table | Column | Rule |
|-------|--------|------|
| products | price | > 0 |
| products | cost | > 0 |
| products | stock_quantity | >= 0 |
| sales | subtotal | >= 0 |
| sales | total_amount | > 0 |
| sale_items | quantity | > 0 |
| customers | total_purchases | >= 0 |
| customers | loyalty_points | >= 0 |

---

## 6. VIEWS FOR AI FEATURES

### 6.1 ai_product_frequency

**Purpose:** Track product purchase frequency for recommendations

**Columns:**
- product_id (INT)
- product_name (VARCHAR)
- times_sold (INT)
- total_quantity (INT)
- total_revenue (DECIMAL)
- avg_price (DECIMAL)

**Query:**
```sql
SELECT 
    p.product_id,
    p.product_name,
    COUNT(DISTINCT s.sale_id) as times_sold,
    SUM(si.quantity) as total_quantity,
    SUM(si.total) as total_revenue,
    AVG(si.unit_price) as avg_price
FROM products p
INNER JOIN sale_items si ON p.product_id = si.product_id
INNER JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name
```

---

### 6.2 ai_customer_patterns

**Purpose:** Analyze customer buying behavior

**Columns:**
- customer_id (INT)
- customer_name (VARCHAR)
- purchase_count (INT)
- total_spent (DECIMAL)
- avg_purchase_amount (DECIMAL)
- last_purchase (TIMESTAMP)
- days_since_last_purchase (INT)

---

### 6.3 ai_product_affinity

**Purpose:** "Frequently bought together" analysis

**Columns:**
- product1_id (INT)
- product2_id (INT)
- co_occurrence_count (INT)
- confidence (DECIMAL) - Percentage

---

### 6.4 ai_daily_trends

**Purpose:** Daily sales trends for forecasting

**Columns:**
- sale_date (DATE)
- transaction_count (INT)
- total_revenue (DECIMAL)
- avg_transaction_value (DECIMAL)
- unique_customers (INT)

---

### 6.5 ai_inventory_movement

**Purpose:** Stock movement patterns for forecasting

**Columns:**
- product_id (INT)
- product_name (VARCHAR)
- date (DATE)
- quantity_sold (INT)
- running_avg_7day (DECIMAL)
- running_avg_30day (DECIMAL)

---

**END OF DOCUMENT**
