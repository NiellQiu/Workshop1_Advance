# 🤖 DEEPSEEK AI - DATA DICTIONARY DOCUMENTATION
## Designer Retail Management System

**Copy this prompt and paste into:** https://chat.deepseek.com

---

## 🚀 PROMPT:

Create a comprehensive **Data Dictionary** in **table format** for my Designer Retail Management System database.

**Database:** designer_retail_db (MySQL 8.0)
**Purpose:** Academic documentation for System Analysis & Design course

---

## DATA DICTIONARY REQUIREMENTS:

For each table, provide:
- Table name and purpose
- All columns with details:
  - Column name
  - Data type
  - Size/Precision
  - Constraints (PK, FK, UNIQUE, NOT NULL)
  - Default value
  - Description

---

## TABLES TO DOCUMENT (15 tables):

### **TABLE 1: users**

**Purpose:** System user accounts (employees with access to system)

**Columns:**

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| user_id | INT | - | PK, AUTO_INCREMENT | - | Unique user identifier |
| username | VARCHAR | 50 | UNIQUE, NOT NULL | - | Login username (case-sensitive) |
| password_hash | VARCHAR | 64 | NOT NULL | - | SHA-256 hashed password (never plain text) |
| full_name | VARCHAR | 100 | NOT NULL | - | Employee's full name |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | - | Employee email address |
| role | ENUM | - | NOT NULL | - | User role: Superadmin, Admin, Store Manager, Sales Associate |
| is_active | BOOLEAN | - | NOT NULL | TRUE | Account status (FALSE = locked/deactivated) |
| failed_login_attempts | INT | - | NOT NULL | 0 | Counter for failed logins (5 = account locked) |
| last_login | TIMESTAMP | - | NULL | NULL | Last successful login timestamp |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Account creation date |
| updated_at | TIMESTAMP | - | NULL | ON UPDATE CURRENT_TIMESTAMP | Last modification date |

**Indexes:**
- PRIMARY KEY (user_id)
- UNIQUE KEY (username)
- UNIQUE KEY (email)
- INDEX (role)

**Business Rules:**
- username: No spaces, alphanumeric + underscore only
- password_hash: Always 64 characters (SHA-256)
- failed_login_attempts: Auto-increments on failed login, reset on success
- is_active: Set to FALSE after 5 failed attempts (lockout)

---

### **TABLE 2: customers**

**Purpose:** Customer profiles with loyalty tracking and segmentation

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| customer_id | INT | - | PK, AUTO_INCREMENT | - | Unique customer identifier |
| name | VARCHAR | 100 | NOT NULL | - | Customer full name |
| email | VARCHAR | 100 | UNIQUE, NOT NULL | - | Customer email (unique across system) |
| phone | VARCHAR | 20 | NULL | - | Contact phone number |
| address | TEXT | - | NULL | - | Customer address |
| customer_segment | ENUM | - | NOT NULL | 'New' | Segment: VIP, Premium, Regular, New, At-Risk |
| total_purchases | DECIMAL | 10,2 | NOT NULL | 0.00 | Lifetime spending (auto-updated by trigger) |
| loyalty_points | INT | - | NOT NULL | 0 | Accumulated points (auto-updated by trigger) |
| last_purchase_date | DATE | - | NULL | NULL | Date of most recent purchase |
| remarks | TEXT | - | NULL | - | Auto-generated notes by stored procedure |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Registration date |
| updated_at | TIMESTAMP | - | NULL | ON UPDATE CURRENT_TIMESTAMP | Last update |

**Indexes:**
- PRIMARY KEY (customer_id)
- UNIQUE KEY (email)
- INDEX (customer_segment)

**Business Rules:**
- email: Must be unique; auto-generated for walk-in members: `walkin_[timestamp]@guest.com`
- total_purchases: Updated by trigger after each sale
- loyalty_points: SUM of all loyalty_points_earned from sales
- customer_segment: Auto-updated by stored procedure based on total_purchases

**Segmentation Thresholds:**
- VIP: >= $20,000
- Premium: >= $5,000
- Regular: >= $500
- New: < $500

---

### **TABLE 3: categories**

**Purpose:** Product categories for classification

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| category_id | INT | - | PK, AUTO_INCREMENT | - | Unique category identifier |
| category_name | VARCHAR | 50 | UNIQUE, NOT NULL | - | Category name (Women, Men, Bags, etc.) |
| description | TEXT | - | NULL | - | Category description |

**Default Values:**
- Women, Men, Accessories, Bags, Shoes

---

### **TABLE 4: suppliers**

**Purpose:** Product suppliers/vendors

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| supplier_id | INT | - | PK, AUTO_INCREMENT | - | Unique supplier identifier |
| supplier_name | VARCHAR | 100 | UNIQUE, NOT NULL | - | Supplier company name |
| contact_person | VARCHAR | 100 | NULL | - | Contact person at supplier |
| phone | VARCHAR | 20 | NULL | - | Supplier phone |
| email | VARCHAR | 100 | NULL | - | Supplier email |
| address | TEXT | - | NULL | - | Supplier address |

---

### **TABLE 5: products**

**Purpose:** Inventory items (luxury Dior products)

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| product_id | INT | - | PK, AUTO_INCREMENT | - | Unique product identifier |
| category_id | INT | - | FK → categories, NOT NULL | - | Product category |
| supplier_id | INT | - | FK → suppliers, NULL | - | Product supplier |
| product_name | VARCHAR | 200 | NOT NULL | - | Product name (e.g., "Dior Lady Dior Bag") |
| barcode | VARCHAR | 50 | UNIQUE, NULL | - | Product barcode (optional) |
| description | TEXT | - | NULL | - | Product description |
| price | DECIMAL | 10,2 | NOT NULL | - | Selling price to customers |
| cost | DECIMAL | 10,2 | NULL | - | Cost from supplier |
| stock_quantity | INT | - | NOT NULL | 0 | Current stock level |
| reorder_level | INT | - | NOT NULL | 10 | Low stock threshold (alert when <= this) |
| is_active | BOOLEAN | - | NOT NULL | TRUE | Product status (soft delete) |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Product added date |
| updated_at | TIMESTAMP | - | NULL | ON UPDATE CURRENT_TIMESTAMP | Last update |

**Business Rules:**
- price: Must be > 0
- stock_quantity: Cannot be negative
- Low stock alert: When stock_quantity <= reorder_level

---

### **TABLE 6: sales** ⭐ CRITICAL

**Purpose:** Sales transactions with loyalty points tracking

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| sale_id | INT | - | PK, AUTO_INCREMENT | - | Unique sale identifier |
| sale_number | VARCHAR | 50 | UNIQUE, NOT NULL | - | Sale number: SALE-YYYYMMDD-XXXX |
| customer_id | INT | - | FK → customers, **NULL allowed**, ON DELETE SET NULL | NULL | Customer who made purchase (NULL = walk-in guest) |
| user_id | INT | - | FK → users, NOT NULL | - | Cashier who processed sale |
| subtotal | DECIMAL | 10,2 | NOT NULL | - | Sum of line items |
| discount_amount | DECIMAL | 10,2 | NOT NULL | 0.00 | Total discount applied |
| discount_type | ENUM | - | NOT NULL | 'NONE' | PERCENTAGE, FIXED, or NONE |
| discount_value | DECIMAL | 10,2 | NOT NULL | 0.00 | Discount percentage or amount |
| tax_amount | DECIMAL | 10,2 | NOT NULL | - | Tax amount (8% of subtotal - discount) |
| total_amount | DECIMAL | 10,2 | NOT NULL | - | Final total = subtotal - discount + tax |
| payment_method | ENUM | - | NOT NULL | - | CASH, CARD, MOBILE, or CHECK |
| payment_amount | DECIMAL | 10,2 | NOT NULL | - | Amount paid by customer |
| change_amount | DECIMAL | 10,2 | NOT NULL | 0.00 | Change given (for CASH) |
| loyalty_points_earned | INT | - | NOT NULL | 0 | Points earned = FLOOR(total_amount) |
| sale_status | ENUM | - | NOT NULL | 'COMPLETED' | COMPLETED, PENDING, or CANCELLED |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Sale date and time |

**Critical Business Rules:**
- **customer_id NULL = Walk-in Guest** (anonymous purchase, no loyalty tracking)
- loyalty_points_earned = FLOOR(total_amount) - Always calculated
- **Trigger:** after_sale_update_customer fires AFTER INSERT
  - IF customer_id IS NOT NULL: Updates customer totals and points
  - IF customer_id IS NULL: Skip all customer updates

**Calculation:**
- tax_amount = (subtotal - discount_amount) × 0.08
- total_amount = subtotal - discount_amount + tax_amount
- loyalty_points_earned = FLOOR(total_amount)

---

### **TABLE 7: sale_items**

**Purpose:** Line items for each sale (shopping cart items)

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| sale_item_id | INT | - | PK, AUTO_INCREMENT | - | Unique line item identifier |
| sale_id | INT | - | FK → sales, NOT NULL, ON DELETE CASCADE | - | Parent sale |
| product_id | INT | - | FK → products, NOT NULL | - | Product sold |
| product_name | VARCHAR | 200 | NOT NULL | - | Product name snapshot |
| quantity | INT | - | NOT NULL | - | Quantity sold |
| unit_price | DECIMAL | 10,2 | NOT NULL | - | Price per unit at time of sale |
| line_total | DECIMAL | 10,2 | NOT NULL | - | quantity × unit_price |

**Business Rules:**
- ON DELETE CASCADE: If sale deleted, all line items deleted
- product_name and unit_price: Snapshot at time of sale (historical preservation)
- line_total = quantity × unit_price

---

### **TABLE 8: inventory_transactions**

**Purpose:** Audit trail for all stock movements

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| transaction_id | INT | - | PK, AUTO_INCREMENT | - | Unique transaction identifier |
| product_id | INT | - | FK → products, NOT NULL | - | Product affected |
| transaction_type | ENUM | - | NOT NULL | - | STOCK_IN, STOCK_OUT, ADJUSTMENT, SALE |
| quantity | INT | - | NOT NULL | - | Quantity changed (+ or -) |
| reason | VARCHAR | 200 | NULL | - | Reason for transaction |
| reference_id | INT | - | NULL | - | Links to sale_id if type = SALE |
| performed_by | INT | - | FK → users, NULL | - | User who performed action |
| transaction_date | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Transaction timestamp |

---

### **TABLE 9: activity_logs**

**Purpose:** Audit trail for all system actions

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| log_id | INT | - | PK, AUTO_INCREMENT | - | Unique log identifier |
| user_id | INT | - | FK → users, NULL | - | User who performed action (NULL = system) |
| activity_type | VARCHAR | 50 | NOT NULL | - | LOGIN, LOGOUT, SALE_COMPLETED, etc. |
| description | TEXT | - | NULL | - | Detailed description |
| ip_address | VARCHAR | 45 | NULL | - | IP address of user |
| created_at | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Action timestamp |

**Common activity_type values:**
- LOGIN_SUCCESS, LOGIN_FAILED
- LOGOUT, SESSION_TIMEOUT
- USER_CREATED, USER_UPDATED, USER_DELETED
- CUSTOMER_CREATED, CUSTOMER_UPDATED
- SALE_COMPLETED
- PASSWORD_CHANGED
- ACCOUNT_LOCKED, ACCOUNT_UNLOCKED

---

### **TABLE 10: login_attempts**

**Purpose:** Track login attempts for security

| Column Name | Data Type | Size | Constraints | Default | Description |
|------------|-----------|------|-------------|---------|-------------|
| attempt_id | INT | - | PK, AUTO_INCREMENT | - | Unique attempt identifier |
| user_id | INT | - | FK → users, NULL | - | User ID (if found) |
| username | VARCHAR | 50 | NOT NULL | - | Attempted username |
| ip_address | VARCHAR | 45 | NULL | - | Source IP address |
| success | BOOLEAN | - | NOT NULL | - | TRUE = success, FALSE = failed |
| attempt_time | TIMESTAMP | - | NOT NULL | CURRENT_TIMESTAMP | Attempt timestamp |

---

### **TABLES 11-15 (Brief Summary):**

11. **coupons** - Discount coupons (code, discount_type, value, expiry)
12. **purchase_orders** - Orders to suppliers (PO number, products, quantities)
13. **returns** - Product returns/refunds (sale_id, reason, refund_amount)
14. **loyalty_points** - Loyalty transaction history (earned, redeemed)
15. **system_settings** - System configuration (tax_rate, points_rate, etc.)

---

## DATABASE AUTOMATION:

### **TRIGGER: after_sale_update_customer**

**Event:** AFTER INSERT ON sales
**For Each Row:**
```
IF NEW.customer_id IS NOT NULL THEN
  UPDATE customers SET
    total_purchases = SUM(sales where customer_id),
    loyalty_points = SUM(loyalty_points_earned),
    last_purchase_date = NOW()
  CALL auto_update_customer_segment(customer_id)
END IF
```

### **STORED PROCEDURE: auto_update_customer_segment**

**Parameters:** customer_id INT
**Logic:** Update customer_segment based on total_purchases thresholds

---

## DELIVERABLE:

Please create:

1. **Complete data dictionary tables** for all 15 tables
2. **Data type definitions** with sizes and constraints
3. **Business rules** for critical columns
4. **Foreign key relationships** clearly documented
5. **Index definitions** for performance
6. **Trigger and procedure details**

Format as professional tables suitable for academic submission.

---

## END OF PROMPT

Copy and paste into DeepSeek AI!
