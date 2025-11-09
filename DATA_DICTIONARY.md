# 📚 Data Dictionary - Designer Retail Management System

## Table of Contents
- [1. Overview](#1-overview)
- [2. Table: users](#2-table-users)
- [3. Table: activity_logs](#3-table-activity_logs)
- [4. Table: categories](#4-table-categories)
- [5. Table: products](#5-table-products)
- [6. Table: inventory_transactions](#6-table-inventory_transactions)
- [7. Table: customers](#7-table-customers)
- [8. Table: sales](#8-table-sales)
- [9. Table: sale_items](#9-table-sale_items)
- [10. Table: loyalty_points](#10-table-loyalty_points)
- [11. Table: coupons](#11-table-coupons)
- [12. Database Views](#12-database-views)
- [13. Enumerated Types](#13-enumerated-types)
- [14. Data Validation Rules](#14-data-validation-rules)

---

## 1. Overview

### Database Information
- **Database Name:** `designer_retail_db`
- **DBMS:** MySQL 8.0+
- **Character Set:** UTF-8 (utf8mb4)
- **Collation:** utf8mb4_unicode_ci
- **Storage Engine:** InnoDB
- **Total Tables:** 10
- **Total Views:** 3

### Naming Conventions
- **Tables:** Lowercase, underscore-separated (e.g., `sale_items`)
- **Primary Keys:** `{table_name}_id` (e.g., `user_id`, `product_id`)
- **Foreign Keys:** Same name as referenced primary key
- **Indexes:** `idx_{column_name}` (e.g., `idx_username`)
- **Timestamps:** `created_at`, `updated_at`, specific names (e.g., `last_login`)

---

## 2. Table: users

### Description
Stores system user accounts with role-based access control. Handles authentication, authorization, and user profile information.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **user_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique user identifier |
| **username** | VARCHAR | 50 | NO | - | UK | Login username (case-sensitive) |
| **password_hash** | VARCHAR | 255 | NO | - | - | SHA-256 hashed password (64 chars hex + salt) |
| **email** | VARCHAR | 100 | NO | - | UK | User email address |
| **full_name** | VARCHAR | 100 | NO | - | - | User's full display name |
| **role** | ENUM | - | NO | - | IDX | User role: 'Superadmin', 'Admin', 'Sales Associate', 'Store Manager' |
| **is_active** | BOOLEAN | - | NO | TRUE | - | Account active status (FALSE = soft deleted) |
| **failed_login_attempts** | INT | - | NO | 0 | - | Counter for failed login attempts |
| **account_locked_until** | TIMESTAMP | - | YES | NULL | - | Account unlock timestamp (NULL = not locked) |
| **two_factor_enabled** | BOOLEAN | - | NO | FALSE | - | 2FA status (future feature, currently unused) |
| **two_factor_secret** | VARCHAR | 100 | YES | NULL | - | TOTP secret key (future feature) |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | - | Account creation timestamp |
| **updated_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP ON UPDATE | - | Last modification timestamp |
| **last_login** | TIMESTAMP | - | YES | NULL | - | Last successful login timestamp |

### Indexes
- **PRIMARY KEY:** `user_id`
- **UNIQUE INDEX:** `username`
- **UNIQUE INDEX:** `email`
- **INDEX:** `idx_username` (for fast login lookup)
- **INDEX:** `idx_role` (for role-based queries)

### Constraints
- `username` must be unique and 3-50 characters
- `email` must be unique and valid format
- `role` must be one of 4 enum values
- `failed_login_attempts` resets to 0 on successful login
- Account locks after 5 failed attempts (15 minutes)

### Business Rules
- Default password for all test accounts: `Admin@123` (hash: `e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7`)
- Cannot delete last Superadmin (system protection)
- Password must meet complexity requirements
- Session timeout: 120 seconds (configurable)

### Sample Data
```sql
-- Superadmin account
('superadmin', 'e86f78a8...', 'admin@dior.com', 'System Administrator', 'Superadmin')

-- Store Manager
('danil_manager', 'e86f78a8...', 'danil@dior.com', 'Danil Manager', 'Store Manager')

-- Sales Associate
('sales_staff', 'e86f78a8...', 'sales@dior.com', 'Sales Staff', 'Sales Associate')
```

---

## 3. Table: activity_logs

### Description
Unified activity logging table that tracks all user actions including login attempts (replaces old `login_attempts` table). Provides complete audit trail for compliance and security.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **log_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique log entry identifier |
| **user_id** | INT | - | YES | NULL | FK, IDX | User reference (NULL for failed logins) |
| **username** | VARCHAR | 50 | YES | NULL | IDX | Username for failed login tracking |
| **activity_type** | VARCHAR | 50 | NO | - | IDX | Type of activity (e.g., LOGIN_SUCCESS, CREATE_SALE) |
| **description** | TEXT | 65535 | YES | NULL | - | Detailed activity description |
| **ip_address** | VARCHAR | 45 | YES | NULL | - | IP address (IPv4 or IPv6 format) |
| **success** | BOOLEAN | - | NO | TRUE | - | Operation success status (FALSE for failures) |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | IDX | Activity timestamp |

### Indexes
- **PRIMARY KEY:** `log_id`
- **FOREIGN KEY:** `user_id` → `users.user_id` (ON DELETE CASCADE)
- **INDEX:** `idx_user_id`
- **INDEX:** `idx_username` (for failed login tracking)
- **INDEX:** `idx_activity_type` (for filtering by type)
- **INDEX:** `idx_created_at` (for date range queries)

### Constraints
- `user_id` can be NULL (for failed logins where user doesn't exist)
- `username` stored separately for failed login tracking
- `activity_type` is mandatory
- Foreign key cascades on user deletion

### Activity Types
| Activity Type | Description | Success Field |
|--------------|-------------|---------------|
| LOGIN_SUCCESS | Successful user login | TRUE |
| LOGIN_FAILED | Failed login attempt | FALSE |
| CREATE_USER | New user created | TRUE/FALSE |
| UPDATE_USER | User information updated | TRUE/FALSE |
| DELETE_USER | User account deleted | TRUE/FALSE |
| CREATE_SALE | Sale transaction created | TRUE/FALSE |
| UPDATE_INVENTORY | Inventory stock updated | TRUE/FALSE |
| CREATE_CUSTOMER | New customer registered | TRUE/FALSE |
| UPDATE_CUSTOMER | Customer info updated | TRUE/FALSE |
| GENERATE_REPORT | Report generated | TRUE/FALSE |
| APPLY_DISCOUNT | Discount applied to sale | TRUE/FALSE |
| PROCESS_PAYMENT | Payment processed | TRUE/FALSE |

### Business Rules
- All user actions must be logged
- Failed logins have `user_id = NULL`, `username` = attempted username
- Successful logins have `user_id` = actual user ID
- Logs are permanent (never deleted)
- Used for security audits and compliance

### Sample Data
```sql
-- Successful login
(1, 'LOGIN_SUCCESS', 'User logged in successfully', '127.0.0.1', TRUE, '2025-11-08 10:30:00')

-- Failed login (user not found)
(NULL, 'admin123', 'LOGIN_FAILED', 'User not found', '192.168.1.100', FALSE, '2025-11-08 10:25:00')

-- Sale created
(2, 'CREATE_SALE', 'Sale #SALE-2025-001 created, Total: $5,830.00', '127.0.0.1', TRUE, '2025-11-08 10:35:00')
```

---

## 4. Table: categories

### Description
Product categorization system with category-specific tax rates. Used for organizing products and calculating taxes.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **category_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique category identifier |
| **category_name** | VARCHAR | 100 | NO | - | UK | Category name (unique) |
| **description** | TEXT | 65535 | YES | NULL | - | Category description |
| **tax_rate** | DECIMAL | (5,2) | NO | 6.00 | - | Tax rate percentage (e.g., 6.00 = 6%) |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | - | Category creation timestamp |

### Indexes
- **PRIMARY KEY:** `category_id`
- **UNIQUE INDEX:** `category_name`
- **INDEX:** `idx_category_name` (for category lookup)

### Constraints
- `category_name` must be unique
- `tax_rate` must be between 0.00 and 99.99

### Business Rules
- Default tax rate: 6.00% (configurable per category)
- Category cannot be deleted if products exist (FK constraint)
- Tax rate changes affect future sales only

### Sample Data
| category_id | category_name | description | tax_rate |
|------------|---------------|-------------|----------|
| 1 | Handbags | Designer handbags and purses | 6.00 |
| 2 | Fragrances | Perfumes and colognes | 6.00 |
| 3 | Accessories | Fashion accessories and jewelry | 6.00 |
| 4 | Ready-to-Wear | Designer clothing and apparel | 6.00 |

---

## 5. Table: products

### Description
Product inventory master table with stock tracking, pricing, and supplier information. Core table for inventory management.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **product_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique product identifier |
| **barcode** | VARCHAR | 50 | NO | - | UK | Product barcode (e.g., DIOR-BAG-001) |
| **product_name** | VARCHAR | 200 | NO | - | IDX | Product name |
| **description** | TEXT | 65535 | YES | NULL | - | Product description |
| **category_id** | INT | - | YES | NULL | FK | Category reference |
| **price** | DECIMAL | (10,2) | NO | - | - | Selling price (CHECK >= 0) |
| **cost** | DECIMAL | (10,2) | NO | - | - | Cost price (CHECK >= 0) |
| **stock_quantity** | INT | - | NO | 0 | IDX | Current stock level (CHECK >= 0) |
| **reorder_level** | INT | - | NO | 10 | - | Low stock alert threshold |
| **supplier** | VARCHAR | 100 | YES | NULL | - | Supplier name (e.g., Dior Paris) |
| **is_active** | BOOLEAN | - | NO | TRUE | - | Product active status |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | - | Product creation timestamp |
| **updated_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP ON UPDATE | - | Last modification timestamp |

### Indexes
- **PRIMARY KEY:** `product_id`
- **UNIQUE INDEX:** `barcode`
- **FOREIGN KEY:** `category_id` → `categories.category_id` (ON DELETE SET NULL)
- **INDEX:** `idx_barcode` (for barcode scanning)
- **INDEX:** `idx_product_name` (for product search)
- **INDEX:** `idx_stock` (for low stock queries)

### Constraints
- `barcode` must be unique
- `price >= 0` (CHECK constraint)
- `cost >= 0` (CHECK constraint)
- `stock_quantity >= 0` (CHECK constraint - prevents negative stock)
- If category deleted, `category_id` set to NULL

### Calculated Fields (Not Stored)
- **Profit Margin:** `((price - cost) / price) * 100`
- **Needs Reorder:** `stock_quantity <= reorder_level`
- **Stock Status:** 
  - `[OUT]` if stock = 0
  - `[LOW]` if stock ≤ reorder_level
  - `[OK]` if stock > reorder_level

### Business Rules
- Cannot sell product if `stock_quantity = 0`
- Low stock alert triggers when `stock_quantity <= reorder_level`
- Inactive products cannot be sold but remain in database
- Stock updates must be logged in `inventory_transactions`
- Price changes affect future sales only

### Sample Data
```sql
-- Luxury handbag
(1, 'DIOR-BAG-001', 'Lady Dior Medium - Black', 'Iconic cannage leather handbag', 
 1, 5500.00, 2750.00, 15, 5, 'Dior Paris', TRUE)

-- Perfume
(6, 'DIOR-PERF-001', 'Miss Dior Eau de Parfum 100ml', 'Floral fragrance for women',
 2, 135.00, 65.00, 50, 10, 'Dior Beauty', TRUE)
```

---

## 6. Table: inventory_transactions

### Description
Complete audit trail of all stock movements. Tracks every change to product stock with before/after quantities, transaction type, and responsible user.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **transaction_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique transaction identifier |
| **product_id** | INT | - | NO | - | FK, IDX | Product reference |
| **transaction_type** | ENUM | - | NO | - | - | SALE, RESTOCK, ADJUSTMENT, AUDIT, RETURN |
| **quantity** | INT | - | NO | - | - | Quantity changed (positive or negative) |
| **previous_quantity** | INT | - | NO | - | - | Stock before transaction |
| **new_quantity** | INT | - | NO | - | - | Stock after transaction |
| **user_id** | INT | - | NO | - | FK | User who performed transaction |
| **notes** | TEXT | 65535 | YES | NULL | - | Transaction notes/reason |
| **transaction_date** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | IDX | Transaction timestamp |

### Indexes
- **PRIMARY KEY:** `transaction_id`
- **FOREIGN KEY:** `product_id` → `products.product_id` (ON DELETE CASCADE)
- **FOREIGN KEY:** `user_id` → `users.user_id` (ON DELETE CASCADE)
- **INDEX:** `idx_product_id` (for product history)
- **INDEX:** `idx_transaction_date` (for date range queries)

### Constraints
- `product_id` and `user_id` are mandatory
- `new_quantity` must equal `previous_quantity + quantity`
- Foreign keys cascade on deletion

### Transaction Types
| Type | Description | Quantity Sign | Example |
|------|-------------|---------------|---------|
| **SALE** | Product sold | Negative (-) | -2 (sold 2 units) |
| **RESTOCK** | Inventory replenished | Positive (+) | +50 (received 50 units) |
| **ADJUSTMENT** | Manual correction | Either | +/-5 (audit correction) |
| **AUDIT** | Physical count adjustment | Either | +/-3 (count discrepancy) |
| **RETURN** | Customer return | Positive (+) | +1 (returned 1 unit) |

### Business Rules
- Every stock change must create a transaction record
- Transactions are immutable (no updates/deletes)
- Used for inventory auditing and variance analysis
- Provides complete traceability for stock movements

### Sample Data
```sql
-- Sale transaction
(1, 1, 'SALE', -1, 16, 15, 2, 'Sold via sale #SALE-2025-001', '2025-09-05 10:30:00')

-- Restock transaction
(2, 1, 'RESTOCK', 20, 15, 35, 1, 'Received from Dior Paris', '2025-09-10 14:00:00')

-- Adjustment
(3, 6, 'ADJUSTMENT', -2, 52, 50, 1, 'Physical count discrepancy', '2025-09-15 09:00:00')
```

---

## 7. Table: customers

### Description
Customer master data with automatic segmentation based on purchase behavior. Tracks customer profile, purchase history, and loyalty points.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **customer_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique customer identifier |
| **name** | VARCHAR | 100 | NO | - | - | Customer full name |
| **email** | VARCHAR | 100 | NO | - | UK, IDX | Customer email (unique) |
| **phone** | VARCHAR | 20 | YES | NULL | - | Customer phone number |
| **address** | TEXT | 65535 | YES | NULL | - | Customer address |
| **customer_segment** | ENUM | - | NO | 'New' | IDX | VIP, Premium, Regular, New, At-Risk |
| **total_purchases** | DECIMAL | (10,2) | NO | 0.00 | - | Cumulative purchase total |
| **loyalty_points** | INT | - | NO | 0 | - | Current loyalty points balance |
| **last_purchase_date** | DATE | - | YES | NULL | - | Most recent purchase date |
| **remarks** | TEXT | 65535 | YES | NULL | - | Customer notes/remarks |
| **is_active** | BOOLEAN | - | NO | TRUE | - | Customer active status |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | - | Registration timestamp |
| **updated_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP ON UPDATE | - | Last modification timestamp |

### Indexes
- **PRIMARY KEY:** `customer_id`
- **UNIQUE INDEX:** `email`
- **INDEX:** `idx_email` (for customer lookup)
- **INDEX:** `idx_segment` (for segmentation queries)

### Constraints
- `email` must be unique and valid format
- `customer_segment` must be one of 5 enum values
- `total_purchases` automatically updated on each sale
- `loyalty_points` is current balance (history in `loyalty_points` table)

### Customer Segments (Automatic)
| Segment | Color | Threshold | Description |
|---------|-------|-----------|-------------|
| **VIP** | 💜 Bright Magenta | ≥ $20,000 | Top-tier customers |
| **Premium** | 🔵 Bright Cyan | ≥ $5,000 | High-value customers |
| **Regular** | 🟢 Bright Green | ≥ $500 | Active customers |
| **New** | 🟡 Bright Yellow | < $500 | First-time/new customers |
| **At-Risk** | 🔴 Bright Red | No purchase in 90+ days | Inactive customers |

### Segmentation Logic
```
IF no purchase in 90+ days THEN 'At-Risk'
ELSE IF total_purchases >= 20000 THEN 'VIP'
ELSE IF total_purchases >= 5000 THEN 'Premium'
ELSE IF total_purchases >= 500 THEN 'Regular'
ELSE 'New'
```

### Business Rules
- Segment automatically recalculated after each sale
- Loyalty points: 1 point per $10 spent
- Walk-in guests can use generic email (guest@store.com)
- `total_purchases` updated via sale transaction
- Points balance vs. transaction history (audit trail)

### Sample Data
```sql
-- VIP customer
(1, 'Sarah Johnson', 'sarah.j@email.com', '555-0101', '123 Main St', 
 'VIP', 52000.00, 5200, '2025-11-28', NULL, TRUE)

-- At-Risk customer
(9, 'Patricia Taylor', 'patricia.t@email.com', '555-0109', '789 Oak Ave',
 'At-Risk', 5000.00, 500, '2025-08-15', 'Has not shopped in 3 months', TRUE)
```

---

## 8. Table: sales

### Description
Sales transaction master record. Stores header information for each sale including customer, totals, discounts, payment, and loyalty points earned.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **sale_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique sale identifier |
| **sale_number** | VARCHAR | 50 | NO | - | UK | Human-readable sale number (SALE-YYYY-NNN) |
| **customer_id** | INT | - | YES | NULL | FK, IDX | Customer reference (NULL for walk-in guests) |
| **user_id** | INT | - | NO | - | FK | Cashier/user who processed sale |
| **subtotal** | DECIMAL | (10,2) | NO | - | - | Pre-discount subtotal |
| **discount_amount** | DECIMAL | (10,2) | NO | 0.00 | - | Total discount applied |
| **discount_type** | ENUM | - | NO | 'NONE' | - | NONE, PERCENTAGE, FIXED, COUPON |
| **discount_value** | VARCHAR | 50 | YES | NULL | - | Discount percentage/amount/coupon code |
| **tax_amount** | DECIMAL | (10,2) | NO | 0.00 | - | Total tax (default 6%) |
| **total_amount** | DECIMAL | (10,2) | NO | - | - | Final total (subtotal - discount + tax) |
| **payment_method** | ENUM | - | NO | - | - | CASH, CARD, MOBILE, BANK_TRANSFER |
| **payment_amount** | DECIMAL | (10,2) | NO | - | - | Amount paid by customer |
| **change_amount** | DECIMAL | (10,2) | NO | 0.00 | - | Change given (for CASH only) |
| **loyalty_points_earned** | INT | - | NO | 0 | - | Points earned (total_amount / 10) |
| **sale_status** | ENUM | - | NO | 'COMPLETED' | - | PENDING, COMPLETED, REFUNDED, CANCELLED |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | IDX | Sale timestamp |
| **notes** | TEXT | 65535 | YES | NULL | - | Sale notes |

### Indexes
- **PRIMARY KEY:** `sale_id`
- **UNIQUE INDEX:** `sale_number`
- **FOREIGN KEY:** `customer_id` → `customers.customer_id` (ON DELETE SET NULL)
- **FOREIGN KEY:** `user_id` → `users.user_id` (ON DELETE CASCADE)
- **INDEX:** `idx_sale_number` (for receipt lookup)
- **INDEX:** `idx_customer_id` (for customer history)
- **INDEX:** `idx_created_at` (for date range reports)

### Constraints
- `sale_number` must be unique (format: SALE-YYYY-NNN)
- `customer_id` can be NULL (walk-in guests)
- `payment_amount >= total_amount` (validation in code)
- `change_amount = payment_amount - total_amount` (for CASH)

### Calculation Flow
```
1. Item Subtotals: quantity × unit_price
2. Cart Subtotal: SUM(item_subtotals)
3. Apply Discount: subtotal_after_discount = subtotal - discount_amount
4. Calculate Tax: tax = subtotal_after_discount × 0.06
5. Final Total: total = subtotal_after_discount + tax
6. Loyalty Points: points = floor(total / 10)
```

### Discount Types
| Type | Description | discount_value Format | Example |
|------|-------------|----------------------|---------|
| **NONE** | No discount | NULL | - |
| **PERCENTAGE** | % off subtotal | "10" (means 10%) | "15" = 15% off |
| **FIXED** | Fixed $ off | "50.00" | "100.00" = $100 off |
| **COUPON** | Coupon code | "SAVE20" | "VIP50" = $50 off |

### Business Rules
- Sale number auto-generated (SALE-2025-001, SALE-2025-002, etc.)
- Guests (customer_id = NULL) do NOT earn loyalty points
- All sales default to COMPLETED status
- Stock deducted immediately on sale completion
- Transaction rollback if any step fails

### Sample Data
```sql
-- Sale with registered customer
(1, 'SALE-2025-001', 1, 2, 5500.00, 0.00, 'NONE', NULL, 330.00, 5830.00,
 'CARD', 5830.00, 0.00, 583, 'COMPLETED', '2025-09-05 10:30:00', NULL)

-- Walk-in guest (no points)
(9, 'SALE-2025-009', NULL, 2, 420.00, 0.00, 'NONE', NULL, 25.20, 445.20,
 'CASH', 450.00, 4.80, 0, 'COMPLETED', '2025-09-22 14:30:00', NULL)
```

---

## 9. Table: sale_items

### Description
Line items for each sale. Stores individual product details, quantities, prices, and item-level calculations. One sale can have multiple sale items.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **item_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique line item identifier |
| **sale_id** | INT | - | NO | - | FK, IDX | Sale reference |
| **product_id** | INT | - | NO | - | FK, IDX | Product reference |
| **quantity** | INT | - | NO | - | - | Quantity sold |
| **unit_price** | DECIMAL | (10,2) | NO | - | - | Price per unit at time of sale |
| **discount_amount** | DECIMAL | (10,2) | NO | 0.00 | - | Item-level discount (if any) |
| **subtotal** | DECIMAL | (10,2) | NO | - | - | quantity × unit_price |
| **tax_amount** | DECIMAL | (10,2) | NO | 0.00 | - | Tax for this item |
| **total** | DECIMAL | (10,2) | NO | - | - | subtotal - discount + tax |

### Indexes
- **PRIMARY KEY:** `item_id`
- **FOREIGN KEY:** `sale_id` → `sales.sale_id` (ON DELETE CASCADE)
- **FOREIGN KEY:** `product_id` → `products.product_id` (ON DELETE CASCADE)
- **INDEX:** `idx_sale_id` (for sale details lookup)
- **INDEX:** `idx_product_id` (for product sales history)

### Constraints
- `sale_id` and `product_id` are mandatory
- `quantity` must be > 0
- If sale deleted, all items cascade delete
- Price captured at time of sale (historical pricing)

### Calculation Formulas
```
subtotal = quantity × unit_price
discount_per_item = total_sale_discount / number_of_items (if sale-level discount)
tax_amount = (subtotal - discount) × category_tax_rate
total = subtotal - discount_amount + tax_amount
```

### Business Rules
- `unit_price` captures price at time of sale (not current price)
- Quantity must be ≤ available stock at time of sale
- Item-level discounts rare (usually sale-level)
- Stock deducted when sale completed
- Cannot modify items after sale completed

### Sample Data
```sql
-- Single item sale
(1, 1, 1, 1, 5500.00, 0.00, 5500.00, 330.00, 5830.00)

-- Multiple items in one sale
(3, 3, 1, 1, 5500.00, 0.00, 5500.00, 330.00, 5830.00)  -- Item 1
(4, 3, 6, 4, 135.00, 0.00, 540.00, 32.40, 572.40)      -- Item 2 (4 qty)
```

---

## 10. Table: loyalty_points

### Description
Loyalty points transaction history (audit trail). Tracks every point earning, redemption, expiration, and adjustment. Provides transparency for customers and dispute resolution.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **point_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique transaction identifier |
| **customer_id** | INT | - | NO | - | FK, IDX | Customer reference |
| **points** | INT | - | NO | - | - | Points amount (positive = earned, negative = redeemed) |
| **transaction_type** | ENUM | - | NO | - | - | EARNED, REDEEMED, EXPIRED, ADJUSTED |
| **sale_id** | INT | - | YES | NULL | FK | Related sale (if applicable) |
| **notes** | TEXT | 65535 | YES | NULL | - | Transaction notes |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | IDX | Transaction timestamp |

### Indexes
- **PRIMARY KEY:** `point_id`
- **FOREIGN KEY:** `customer_id` → `customers.customer_id` (ON DELETE CASCADE)
- **FOREIGN KEY:** `sale_id` → `sales.sale_id` (ON DELETE SET NULL)
- **INDEX:** `idx_customer_id` (for customer point history)
- **INDEX:** `idx_created_at` (for date range queries)

### Constraints
- `customer_id` is mandatory (points tied to customer)
- `sale_id` can be NULL (for manual adjustments)
- If customer deleted, point history cascade deletes
- If sale deleted, `sale_id` set to NULL but record remains

### Transaction Types
| Type | Points Sign | Description | Example |
|------|-------------|-------------|---------|
| **EARNED** | Positive (+) | Points from purchase | +583 (from $5,830 sale) |
| **REDEEMED** | Negative (-) | Points used for discount | -500 (used for $5 off) |
| **EXPIRED** | Negative (-) | Points expired (12 months) | -200 (expired points) |
| **ADJUSTED** | Either (+/-) | Manual admin adjustment | +100 (goodwill gesture) |

### Business Rules
- Every point transaction logged (permanent record)
- Earning rate: 1 point per $10 spent (floor function)
- Current balance: `customers.loyalty_points` (aggregated)
- Transaction history: This table (audit trail)
- Points expire after 12 months of inactivity (future feature)
- Redemption: 100 points = $1 discount (future feature)

### Why Separate Table?
- **Audit Trail:** Complete history for disputes
- **Customer Transparency:** Show all point movements
- **Compliance:** Required for loyalty program regulations
- **Analytics:** Analyze point usage patterns

### Sample Data
```sql
-- Earned from sale
(1, 1, 583, 'EARNED', 1, 'Earned from sale #SALE-2025-001', '2025-09-05 10:30:00')

-- Manual adjustment
(2, 1, 100, 'ADJUSTED', NULL, 'Birthday bonus - 100 points', '2025-09-10 09:00:00')

-- Redeemed (future)
(3, 1, -500, 'REDEEMED', 15, 'Redeemed 500 points for $5 discount', '2025-09-20 14:00:00')
```

---

## 11. Table: coupons

### Description
Discount coupon management system. Stores coupon codes, discount rules, validity periods, and usage tracking.

### Table Structure

| Column Name | Data Type | Length | Nullable | Default | Key | Description |
|------------|-----------|---------|----------|---------|-----|-------------|
| **coupon_id** | INT | - | NO | AUTO_INCREMENT | PK | Unique coupon identifier |
| **coupon_code** | VARCHAR | 50 | NO | - | UK | Coupon code (e.g., SAVE20, VIP50) |
| **description** | TEXT | 65535 | YES | NULL | - | Coupon description |
| **discount_type** | ENUM | - | NO | - | - | PERCENTAGE or FIXED |
| **discount_value** | DECIMAL | (10,2) | NO | - | - | Discount amount (% or $) |
| **min_purchase** | DECIMAL | (10,2) | NO | 0.00 | - | Minimum purchase requirement |
| **max_discount** | DECIMAL | (10,2) | YES | NULL | - | Maximum discount cap (NULL = no cap) |
| **valid_from** | DATE | - | NO | - | - | Coupon start date |
| **valid_until** | DATE | - | NO | - | - | Coupon end date |
| **usage_limit** | INT | - | YES | NULL | - | Maximum uses (NULL = unlimited) |
| **times_used** | INT | - | NO | 0 | - | Usage counter |
| **is_active** | BOOLEAN | - | NO | TRUE | - | Coupon active status |
| **created_at** | TIMESTAMP | - | NO | CURRENT_TIMESTAMP | - | Coupon creation timestamp |

### Indexes
- **PRIMARY KEY:** `coupon_id`
- **UNIQUE INDEX:** `coupon_code`

### Constraints
- `coupon_code` must be unique (case-sensitive)
- `discount_value` must be > 0
- `valid_until` must be >= `valid_from`
- `times_used` <= `usage_limit` (if limit set)

### Discount Types
| Type | discount_value Format | Description | Example |
|------|----------------------|-------------|---------|
| **PERCENTAGE** | Decimal (e.g., 20.00) | Percentage off | 20.00 = 20% off |
| **FIXED** | Decimal (e.g., 50.00) | Fixed amount off | 50.00 = $50 off |

### Validation Logic
```
1. Check coupon_code exists
2. Check is_active = TRUE
3. Check CURDATE() BETWEEN valid_from AND valid_until
4. Check times_used < usage_limit (if limit set)
5. Check subtotal >= min_purchase
6. Calculate discount:
   - PERCENTAGE: discount = subtotal × (discount_value / 100)
   - FIXED: discount = discount_value
7. Apply max_discount cap (if set)
8. Increment times_used
```

### Business Rules
- Coupon codes case-sensitive (SAVE20 ≠ save20)
- One coupon per sale (cannot stack)
- Coupons checked at checkout
- Invalid/expired coupons rejected
- Usage count incremented after successful application
- Can be deactivated without deletion

### Sample Data
```sql
-- Percentage discount
(1, 'SAVE20', '20% off entire purchase', 'PERCENTAGE', 20.00, 100.00, NULL,
 '2025-09-01', '2025-12-31', NULL, 15, TRUE, '2025-09-01 00:00:00')

-- Fixed discount with cap
(2, 'VIP50', 'VIP customers - $50 off', 'FIXED', 50.00, 500.00, 50.00,
 '2025-09-01', '2025-12-31', 100, 42, TRUE, '2025-09-01 00:00:00')

-- Limited use coupon
(3, 'FIRST10', 'First-time customer 10% off', 'PERCENTAGE', 10.00, 0.00, NULL,
 '2025-09-01', '2025-12-31', 50, 23, TRUE, '2025-09-01 00:00:00')
```

---

## 12. Database Views

### View 1: low_stock_products
**Purpose:** Identify products needing reorder

**Columns:**
- `product_id` (INT) - Product identifier
- `barcode` (VARCHAR) - Product barcode
- `product_name` (VARCHAR) - Product name
- `category_name` (VARCHAR) - Category name
- `price` (DECIMAL) - Selling price
- `stock_quantity` (INT) - Current stock
- `reorder_level` (INT) - Reorder threshold
- `units_needed` (INT) - Calculated: reorder_level - stock_quantity
- `current_value` (DECIMAL) - Calculated: price × stock_quantity
- `supplier` (VARCHAR) - Supplier name

**Filter Condition:** `stock_quantity <= reorder_level AND is_active = TRUE`

---

### View 2: product_performance
**Purpose:** Product sales analytics and performance metrics

**Columns:**
- `product_id` (INT) - Product identifier
- `barcode` (VARCHAR) - Product barcode
- `product_name` (VARCHAR) - Product name
- `category_name` (VARCHAR) - Category name
- `times_sold` (INT) - Number of sales transactions
- `total_units_sold` (INT) - Total quantity sold
- `total_revenue` (DECIMAL) - Total sales revenue
- `avg_sale_price` (DECIMAL) - Average unit price
- `current_stock` (INT) - Current stock level

**Filter Condition:** `is_active = TRUE AND sale_status = 'COMPLETED'`

---

### View 3: employee_performance
**Purpose:** Employee/user sales performance metrics

**Columns:**
- `user_id` (INT) - User identifier
- `username` (VARCHAR) - Username
- `full_name` (VARCHAR) - Full name
- `role` (VARCHAR) - User role
- `total_sales` (INT) - Number of sales processed
- `total_revenue` (DECIMAL) - Total sales revenue
- `avg_sale_value` (DECIMAL) - Average sale amount
- `total_discounts_given` (DECIMAL) - Total discounts applied

**Filter Condition:** `is_active = TRUE AND sale_status = 'COMPLETED'`

---

## 13. Enumerated Types

### ENUM: UserRole (users.role)
| Value | Description | Access Level |
|-------|-------------|--------------|
| Superadmin | Full system access | 100% |
| Admin | Management functions | 90% |
| Store Manager | Store operations | 70% |
| Sales Associate | Sales only | 40% |

### ENUM: CustomerSegment (customers.customer_segment)
| Value | Color | Threshold | Priority |
|-------|-------|-----------|----------|
| VIP | 💜 Magenta | ≥ $20,000 | 1 |
| Premium | 🔵 Cyan | ≥ $5,000 | 2 |
| Regular | 🟢 Green | ≥ $500 | 3 |
| New | 🟡 Yellow | < $500 | 4 |
| At-Risk | 🔴 Red | 90+ days inactive | 0 (highest) |

### ENUM: TransactionType (inventory_transactions.transaction_type)
| Value | Description | Quantity Sign |
|-------|-------------|---------------|
| SALE | Product sold | Negative (-) |
| RESTOCK | Inventory replenished | Positive (+) |
| ADJUSTMENT | Manual correction | Either (+/-) |
| AUDIT | Physical count | Either (+/-) |
| RETURN | Customer return | Positive (+) |

### ENUM: DiscountType (sales.discount_type)
| Value | Description | discount_value Format |
|-------|-------------|----------------------|
| NONE | No discount | NULL |
| PERCENTAGE | Percentage off | "10" (10%) |
| FIXED | Fixed amount off | "50.00" ($50) |
| COUPON | Coupon code | "SAVE20" |

### ENUM: PaymentMethod (sales.payment_method)
| Value | Description | Change Applicable |
|-------|-------------|-------------------|
| CASH | Cash payment | Yes |
| CARD | Credit/debit card | No |
| MOBILE | Mobile payment (e.g., Apple Pay) | No |
| BANK_TRANSFER | Bank transfer | No |

### ENUM: SaleStatus (sales.sale_status)
| Value | Description | Reversible |
|-------|-------------|------------|
| PENDING | Sale in progress | Yes |
| COMPLETED | Sale finalized | No (can refund) |
| REFUNDED | Sale refunded | No |
| CANCELLED | Sale cancelled | No |

### ENUM: LoyaltyTransactionType (loyalty_points.transaction_type)
| Value | Points Sign | Description |
|-------|-------------|-------------|
| EARNED | Positive (+) | Points from purchase |
| REDEEMED | Negative (-) | Points used |
| EXPIRED | Negative (-) | Points expired |
| ADJUSTED | Either (+/-) | Manual adjustment |

### ENUM: CouponDiscountType (coupons.discount_type)
| Value | Description | Example |
|-------|-------------|---------|
| PERCENTAGE | Percentage off | 20.00 = 20% off |
| FIXED | Fixed amount off | 50.00 = $50 off |

---

## 14. Data Validation Rules

### String Validation
| Field | Min Length | Max Length | Format | Example |
|-------|-----------|-----------|--------|---------|
| username | 3 | 50 | Alphanumeric, underscore | admin, john_doe |
| email | 5 | 100 | Valid email format | user@example.com |
| phone | 7 | 20 | Digits, spaces, dashes, () | 555-0101, (555) 555-5555 |
| barcode | 5 | 50 | Alphanumeric, dash | DIOR-BAG-001 |
| sale_number | 10 | 50 | SALE-YYYY-NNN | SALE-2025-001 |
| coupon_code | 3 | 50 | Alphanumeric | SAVE20, VIP50 |

### Numeric Validation
| Field | Min | Max | Precision | Description |
|-------|-----|-----|-----------|-------------|
| price | 0.00 | 99999.99 | 2 decimals | Product price |
| cost | 0.00 | 99999.99 | 2 decimals | Product cost |
| stock_quantity | 0 | 999999 | Integer | No negative stock |
| discount_value (%) | 0.00 | 100.00 | 2 decimals | 0-100% |
| tax_rate | 0.00 | 99.99 | 2 decimals | 0-99.99% |
| loyalty_points | 0 | 999999 | Integer | Points balance |

### Date/Time Validation
| Field | Format | Min Value | Max Value | Description |
|-------|--------|-----------|-----------|-------------|
| created_at | YYYY-MM-DD HH:MM:SS | 1970-01-01 | 2038-01-19 | Timestamp |
| valid_from | YYYY-MM-DD | 2000-01-01 | 2099-12-31 | Coupon start |
| valid_until | YYYY-MM-DD | 2000-01-01 | 2099-12-31 | Coupon end |
| last_purchase_date | YYYY-MM-DD | 2000-01-01 | Today | Purchase date |

### Business Logic Validation
| Rule | Description | Enforcement |
|------|-------------|-------------|
| stock_quantity >= 0 | No negative stock | CHECK constraint + code |
| price >= cost | No loss sales (warning) | Code validation |
| payment_amount >= total_amount | Sufficient payment | Code validation |
| valid_until >= valid_from | Valid date range | Code validation |
| times_used <= usage_limit | Usage limit | Code validation |
| new_quantity = previous + quantity | Inventory integrity | Code logic |

---

## Data Integrity Summary

### Referential Integrity
- ✅ All foreign keys enforced with CASCADE or SET NULL
- ✅ No orphaned records possible
- ✅ Parent-child relationships maintained

### Domain Integrity
- ✅ CHECK constraints prevent invalid values
- ✅ ENUM types enforce valid options
- ✅ NOT NULL constraints ensure data completeness

### Entity Integrity
- ✅ Primary keys on all tables
- ✅ Unique constraints on business keys
- ✅ Auto-increment ensures uniqueness

### Business Rule Integrity
- ✅ Triggers for automatic calculations (future)
- ✅ Transaction management for atomic operations
- ✅ Application-level validation

---

**Document Version:** 1.0  
**Last Updated:** 2025-11-08  
**Total Fields Documented:** 135 columns across 10 tables  
**Maintained By:** System Administrator
