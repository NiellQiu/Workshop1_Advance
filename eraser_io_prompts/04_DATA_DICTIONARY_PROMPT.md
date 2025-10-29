# ERASER.IO PROMPT - DATA DICTIONARY DIAGRAM
## Designer Retail Management System

**Instructions:** Copy the prompt below and paste it into https://www.eraser.io/ai

---

## PROMPT FOR ERASER.IO:

Create comprehensive visual data dictionary diagrams for a Designer Retail Management System showing all tables, columns, data types, and constraints:

### DIAGRAM 1: DATABASE SCHEMA OVERVIEW

Create a high-level schema diagram showing:

**DATABASE: designer_retail_db**
- Engine: InnoDB
- Charset: UTF8MB4
- Collation: utf8mb4_general_ci
- Total Tables: 10

**TABLE GROUPS:**

Group 1: User Management
- users (12 columns)
- activity_logs (6 columns)
- login_attempts (5 columns)

Group 2: Product & Inventory
- categories (5 columns)
- products (13 columns)
- inventory_transactions (9 columns)

Group 3: Customer Management
- customers (11 columns)

Group 4: Sales & Transactions
- sales (16 columns)
- sale_items (8 columns)

Group 5: Reporting
- reports (6 columns)

**TOTAL:**
- Tables: 10
- Columns: 85+
- Foreign Keys: 9 relationships
- Indexes: 30+ indexes
- Triggers: 1 (after_sale_update_customer)
- Stored Procedures: 1 (auto_update_customer_segment)
- Views: 5 (AI training data)

---

### DIAGRAM 2: DETAILED TABLE STRUCTURE - USERS

Create a detailed table diagram:

**TABLE: users**
**Purpose:** System user accounts and authentication

| Column Name | Data Type | Length | Constraints | Default | Description |
|-------------|-----------|--------|-------------|---------|-------------|
| user_id | INT | - | PK, AUTO_INCREMENT, NOT NULL | - | Unique user identifier |
| username | VARCHAR | 50 | UNIQUE, NOT NULL | - | Login username (alphanumeric + underscore) |
| password_hash | VARCHAR | 255 | NOT NULL | - | SHA-256 hashed password (64 chars) |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | - | User email address |
| full_name | VARCHAR | 100 | NOT NULL | - | User's full name |
| role | ENUM | - | NOT NULL | - | 'Superadmin', 'Admin', 'Sales Associate', 'Store Manager' |
| is_active | BOOLEAN | - | NOT NULL | TRUE | Account active status |
| two_factor_enabled | BOOLEAN | - | NOT NULL | FALSE | 2FA enabled flag |
| two_factor_secret | VARCHAR | 100 | NULL | NULL | 2FA secret key (encrypted) |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Account creation date |
| updated_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Last modification date (auto-update) |
| last_login | TIMESTAMP | - | NULL | NULL | Last successful login timestamp |

**Indexes:**
- PRIMARY KEY: user_id (Clustered)
- UNIQUE: username (Non-clustered)
- UNIQUE: email (Non-clustered)
- INDEX: role (Non-clustered)
- INDEX: is_active (Non-clustered)

**Sample Data:**
```
user_id | username    | email              | full_name      | role          | is_active
1       | superadmin  | admin@store.com    | System Admin   | Superadmin    | TRUE
2       | john_mgr    | john@store.com     | John Doe       | Store Manager | TRUE
3       | emma_sales  | emma@store.com     | Emma Johnson   | Sales Assoc.  | TRUE
```

**Business Rules:**
- Username: 3-50 characters, alphanumeric + underscore only
- Password: Minimum 8 chars, must contain uppercase, lowercase, digit, special character
- Email: Must be valid email format
- Role: Determines access permissions throughout system
- Account Lockout: After 5 failed login attempts (tracked separately)

---

### DIAGRAM 3: DETAILED TABLE STRUCTURE - CUSTOMERS

**TABLE: customers**
**Purpose:** Customer information and loyalty tracking

| Column Name | Data Type | Length | Constraints | Default | Description |
|-------------|-----------|--------|-------------|---------|-------------|
| customer_id | INT | - | PK, AUTO_INCREMENT, NOT NULL | - | Unique customer identifier |
| name | VARCHAR | 150 | NOT NULL | - | Customer full name |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | - | Customer email (unique) |
| phone | VARCHAR | 20 | NULL | NULL | Contact phone number |
| customer_segment | ENUM | - | NOT NULL | 'New' | 'VIP', 'Premium', 'Regular', 'New', 'At-Risk' |
| total_purchases | DECIMAL | 12,2 | NOT NULL | 0.00 | Lifetime purchase total (USD) |
| loyalty_points | INT | - | NOT NULL | 0 | Accumulated loyalty points |
| last_purchase_date | DATE | - | NULL | NULL | Date of most recent purchase |
| remarks | TEXT | - | NULL | NULL | Auto-generated customer notes |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Record creation date |
| updated_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Last update date (auto-update) |

**Indexes:**
- PRIMARY KEY: customer_id (Clustered)
- UNIQUE: email (Non-clustered)
- INDEX: customer_segment (Non-clustered)
- INDEX: total_purchases (Non-clustered)

**Automatic Segmentation Rules:**
```
total_purchases >= $20,000 → Segment = VIP
total_purchases >= $5,000  → Segment = Premium
total_purchases >= $500    → Segment = Regular
total_purchases < $500     → Segment = New
last_purchase > 90 days    → Append 'At-Risk' flag
```

**Trigger Integration:**
- Updated by: after_sale_update_customer trigger
- Procedure: auto_update_customer_segment(customer_id)
- Updates: total_purchases, loyalty_points, last_purchase_date, customer_segment

---

### DIAGRAM 4: DETAILED TABLE STRUCTURE - SALES

**TABLE: sales**
**Purpose:** Sales transaction headers

| Column Name | Data Type | Length | Constraints | Default | Description |
|-------------|-----------|--------|-------------|---------|-------------|
| sale_id | INT | - | PK, AUTO_INCREMENT, NOT NULL | - | Unique sale identifier |
| customer_id | INT | - | FK, NULL | NULL | FK to customers (NULL = walk-in) |
| sale_number | VARCHAR | 50 | UNIQUE, NOT NULL | - | Human-readable sale number (S[YYYYMMDD][###]) |
| user_id | INT | - | FK, NOT NULL | - | FK to users (staff who processed) |
| subtotal | DECIMAL | 10,2 | NOT NULL | - | Subtotal before discount/tax (USD) |
| discount_amount | DECIMAL | 10,2 | NOT NULL | 0.00 | Total discount applied (USD) |
| discount_type | ENUM | - | NULL | NULL | 'PERCENTAGE', 'FIXED', 'COUPON' |
| discount_value | VARCHAR | 50 | NULL | NULL | Discount percentage or coupon code |
| tax_amount | DECIMAL | 10,2 | NOT NULL | 0.00 | Total tax amount (USD) |
| total_amount | DECIMAL | 10,2 | NOT NULL | - | Final total (USD) |
| payment_method | ENUM | - | NOT NULL | - | 'CASH', 'CARD', 'MOBILE', 'CHECK' |
| payment_amount | DECIMAL | 10,2 | NOT NULL | - | Amount paid by customer (USD) |
| change_amount | DECIMAL | 10,2 | NOT NULL | 0.00 | Change returned (USD) |
| loyalty_points_earned | INT | - | NOT NULL | 0 | Loyalty points earned (1 pt = $1) |
| sale_status | ENUM | - | NOT NULL | 'COMPLETED' | 'COMPLETED', 'REFUNDED', 'PARTIAL_REFUND' |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Sale transaction timestamp |

**Indexes:**
- PRIMARY KEY: sale_id (Clustered)
- UNIQUE: sale_number (Non-clustered)
- INDEX: customer_id (Non-clustered)
- INDEX: user_id (Non-clustered)
- INDEX: created_at (Non-clustered)
- INDEX: sale_status (Non-clustered)

**Foreign Keys:**
- user_id → users(user_id) ON DELETE CASCADE
- customer_id → customers(customer_id) ON DELETE SET NULL

**Business Logic:**
- total_amount = (subtotal - discount_amount) + tax_amount
- loyalty_points_earned = FLOOR(total_amount)
- For CASH: change_amount = payment_amount - total_amount
- For others: change_amount = 0

---

### DIAGRAM 5: DETAILED TABLE STRUCTURE - PRODUCTS

**TABLE: products**
**Purpose:** Product catalog and inventory

| Column Name | Data Type | Length | Constraints | Default | Description |
|-------------|-----------|--------|-------------|---------|-------------|
| product_id | INT | - | PK, AUTO_INCREMENT, NOT NULL | - | Unique product identifier |
| barcode | VARCHAR | 50 | UNIQUE, NOT NULL | - | Product barcode/SKU |
| product_name | VARCHAR | 200 | NOT NULL | - | Product name/title |
| description | TEXT | - | NULL | NULL | Detailed product description |
| category_id | INT | - | FK, NULL | NULL | FK to categories |
| price | DECIMAL | 10,2 | NOT NULL | - | Selling price (USD) |
| cost | DECIMAL | 10,2 | NOT NULL | - | Product cost (USD) |
| stock_quantity | INT | - | NOT NULL | 0 | Current stock on hand (units) |
| reorder_level | INT | - | NOT NULL | 10 | Minimum stock threshold (units) |
| supplier | VARCHAR | 100 | NULL | NULL | Supplier/vendor name |
| is_active | BOOLEAN | - | NOT NULL | TRUE | Product active status |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Record creation date |
| updated_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Last update date (auto-update) |

**Indexes:**
- PRIMARY KEY: product_id (Clustered)
- UNIQUE: barcode (Non-clustered)
- INDEX: product_name (Non-clustered)
- INDEX: category_id (Non-clustered)
- INDEX: stock_quantity (Non-clustered)
- INDEX: is_active (Non-clustered)

**Foreign Keys:**
- category_id → categories(category_id) ON DELETE SET NULL

**Validation Rules:**
- price > 0 (must be positive)
- cost > 0 (must be positive)
- stock_quantity >= 0 (cannot be negative)
- Alert if stock_quantity < reorder_level

---

### DIAGRAM 6: ENUMERATED TYPES

Create a reference diagram showing all ENUM types:

**ENUM 1: users.role**
Values:
1. 'Superadmin' - Full system access, user management
2. 'Admin' - User management, all operations
3. 'Store Manager' - Sales, inventory, customers, reports
4. 'Sales Associate' - Sales processing, customer lookup

**ENUM 2: customers.customer_segment**
Values:
1. 'VIP' - Total purchases >= $20,000
2. 'Premium' - Total purchases >= $5,000
3. 'Regular' - Total purchases >= $500
4. 'New' - Total purchases < $500
5. 'At-Risk' - No purchase in 90+ days

**ENUM 3: sales.discount_type**
Values:
1. 'PERCENTAGE' - Percentage-based (e.g., 10%)
2. 'FIXED' - Fixed amount (e.g., $50)
3. 'COUPON' - Coupon code
4. NULL - No discount

**ENUM 4: sales.payment_method**
Values:
1. 'CASH' - Cash payment (change calculated)
2. 'CARD' - Credit/debit card
3. 'MOBILE' - Mobile payment (Apple Pay, Google Pay)
4. 'CHECK' - Check payment

**ENUM 5: sales.sale_status**
Values:
1. 'COMPLETED' - Sale successfully completed (default)
2. 'REFUNDED' - Full refund issued
3. 'PARTIAL_REFUND' - Partial refund issued

**ENUM 6: inventory_transactions.transaction_type**
Values:
1. 'SALE' - Inventory sold (decrease)
2. 'RESTOCK' - Inventory restocked (increase)
3. 'ADJUSTMENT' - Manual stock adjustment
4. 'AUDIT' - Audit correction
5. 'RETURN' - Customer return (increase)

---

### DIAGRAM 7: CONSTRAINTS AND RELATIONSHIPS SUMMARY

Create a constraint matrix:

**PRIMARY KEYS:**
- All tables have single-column INT AUTO_INCREMENT primary key
- Naming convention: {table_name}_id
- All primary keys indexed (clustered)

**FOREIGN KEY CONSTRAINTS:**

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

**UNIQUE CONSTRAINTS:**
- users.username (login uniqueness)
- users.email (contact uniqueness)
- customers.email (one account per email)
- products.barcode (product identification)
- categories.category_name (no duplicate categories)
- sales.sale_number (transaction uniqueness)

**CHECK CONSTRAINTS (Application-level):**
- price > 0
- cost > 0
- stock_quantity >= 0
- discount percentage: 0-100
- payment_amount >= total_amount (for cash)

---

### DIAGRAM REQUIREMENTS:

**Visual Style:**
- Use table format for column details
- Use matrix format for relationships
- Use color coding:
  - Blue: Primary Keys
  - Green: Foreign Keys
  - Yellow: UNIQUE constraints
  - Red: NOT NULL constraints
  - Orange: ENUM types
- Add icons:
  - 🔑 Primary Key
  - 🔗 Foreign Key
  - ⭐ UNIQUE
  - ❗ NOT NULL
  - 🔢 AUTO_INCREMENT

**Documentation Elements:**
- Show data type with precision for decimals
- Show length for VARCHAR fields
- Indicate nullable vs NOT NULL
- Show default values
- Include sample data rows
- Add business rule annotations

**OUTPUT FORMAT:**
- Generate as structured tables/diagrams
- Include legend for symbols
- Make suitable for database documentation
- Ensure all constraints clearly visible
- Add notes for special rules

---

**END OF PROMPT**
