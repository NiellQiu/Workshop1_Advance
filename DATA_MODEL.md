# 🗄️ Data Model - Designer Retail Management System

## Table of Contents
- [1. Database Overview](#1-database-overview)
- [2. Entity Relationship Diagram (ERD)](#2-entity-relationship-diagram-erd)
- [3. Table Relationships](#3-table-relationships)
- [4. Database Schema Details](#4-database-schema-details)
- [5. Views and Materialized Data](#5-views-and-materialized-data)
- [6. Indexes and Performance](#6-indexes-and-performance)
- [7. Data Integrity Constraints](#7-data-integrity-constraints)

---

## 1. Database Overview

### Database Information
- **Database Name:** `designer_retail_db`
- **Character Set:** UTF-8 (utf8mb4)
- **Collation:** utf8mb4_unicode_ci
- **Engine:** InnoDB (ACID compliant, supports transactions)
- **Version:** MySQL 8.0+
- **Total Tables:** 10 (optimized from 11)
- **Total Views:** 6 (3 standard + 3 AI-specific)

### Schema Optimization
- ✅ **Unified Activity Logging** - Merged `login_attempts` into `activity_logs`
- ✅ **Maintained Audit Trail** - Kept `loyalty_points` table for transaction history
- ✅ **Reduced Complexity** - 11 tables → 10 tables
- ✅ **Improved Performance** - Optimized indexes for common queries
- ✅ **AI-Ready Schema** - Specialized views for machine learning

---

## 2. Entity Relationship Diagram (ERD)

### High-Level ERD

```mermaid
erDiagram
    USERS ||--o{ SALES : "processes"
    USERS ||--o{ ACTIVITY_LOGS : "generates"
    USERS ||--o{ INVENTORY_TRANSACTIONS : "performs"
    
    CUSTOMERS ||--o{ SALES : "makes"
    CUSTOMERS ||--o{ LOYALTY_POINTS : "earns"
    
    CATEGORIES ||--o{ PRODUCTS : "contains"
    
    PRODUCTS ||--o{ SALE_ITEMS : "sold_in"
    PRODUCTS ||--o{ INVENTORY_TRANSACTIONS : "tracked_by"
    
    SALES ||--o{ SALE_ITEMS : "contains"
    
    COUPONS ||--o{ SALES : "applied_to"
    
    USERS {
        int user_id PK
        varchar username UK
        varchar password_hash
        varchar email UK
        varchar full_name
        enum role
        boolean is_active
        timestamp last_login
    }
    
    CUSTOMERS {
        int customer_id PK
        varchar name
        varchar email UK
        varchar phone
        enum customer_segment
        decimal total_purchases
        int loyalty_points
        date last_purchase_date
    }
    
    CATEGORIES {
        int category_id PK
        varchar category_name UK
        decimal tax_rate
    }
    
    PRODUCTS {
        int product_id PK
        varchar barcode UK
        varchar product_name
        int category_id FK
        decimal price
        decimal cost
        int stock_quantity
        int reorder_level
    }
    
    SALES {
        int sale_id PK
        varchar sale_number UK
        int user_id FK
        int customer_id FK
        decimal total_amount
        enum payment_method
        timestamp created_at
    }
    
    SALE_ITEMS {
        int item_id PK
        int sale_id FK
        int product_id FK
        int quantity
        decimal unit_price
        decimal total
    }
    
    LOYALTY_POINTS {
        int point_id PK
        int customer_id FK
        int points
        enum transaction_type
        int sale_id FK
    }
    
    INVENTORY_TRANSACTIONS {
        int transaction_id PK
        int product_id FK
        int user_id FK
        enum transaction_type
        int quantity
        int previous_quantity
        int new_quantity
    }
    
    ACTIVITY_LOGS {
        int log_id PK
        int user_id FK
        varchar username
        varchar activity_type
        text description
        boolean success
    }
    
    COUPONS {
        int coupon_id PK
        varchar coupon_code UK
        enum discount_type
        decimal discount_value
        date valid_from
        date valid_until
        boolean is_active
    }
```

---

## 3. Table Relationships

### Core Relationships

#### 1. Users ↔ Sales (One-to-Many)
- **Relationship:** One user processes many sales
- **Foreign Key:** `sales.user_id` → `users.user_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Every sale must be attributed to a user
- **Cardinality:** 1:N (mandatory)

#### 2. Customers ↔ Sales (One-to-Many)
- **Relationship:** One customer makes many sales
- **Foreign Key:** `sales.customer_id` → `customers.customer_id`
- **Constraint:** `ON DELETE SET NULL`
- **Business Rule:** Sales can exist without customer (walk-in guests)
- **Cardinality:** 1:N (optional)

#### 3. Categories ↔ Products (One-to-Many)
- **Relationship:** One category contains many products
- **Foreign Key:** `products.category_id` → `categories.category_id`
- **Constraint:** `ON DELETE SET NULL`
- **Business Rule:** Products can exist without category
- **Cardinality:** 1:N (optional)

#### 4. Products ↔ Sale Items (One-to-Many)
- **Relationship:** One product appears in many sale items
- **Foreign Key:** `sale_items.product_id` → `products.product_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Cannot delete product with sale history
- **Cardinality:** 1:N (mandatory)

#### 5. Sales ↔ Sale Items (One-to-Many)
- **Relationship:** One sale contains many sale items
- **Foreign Key:** `sale_items.sale_id` → `sales.sale_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Sale items deleted when sale is deleted
- **Cardinality:** 1:N (mandatory)

#### 6. Customers ↔ Loyalty Points (One-to-Many)
- **Relationship:** One customer has many loyalty point transactions
- **Foreign Key:** `loyalty_points.customer_id` → `customers.customer_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Point history tied to customer
- **Cardinality:** 1:N (mandatory)

#### 7. Products ↔ Inventory Transactions (One-to-Many)
- **Relationship:** One product has many inventory transactions
- **Foreign Key:** `inventory_transactions.product_id` → `products.product_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Full audit trail of stock changes
- **Cardinality:** 1:N (mandatory)

#### 8. Users ↔ Inventory Transactions (One-to-Many)
- **Relationship:** One user performs many inventory transactions
- **Foreign Key:** `inventory_transactions.user_id` → `users.user_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Track who made stock changes
- **Cardinality:** 1:N (mandatory)

#### 9. Users ↔ Activity Logs (One-to-Many)
- **Relationship:** One user generates many activity logs
- **Foreign Key:** `activity_logs.user_id` → `users.user_id`
- **Constraint:** `ON DELETE CASCADE`
- **Business Rule:** Failed logins have NULL user_id
- **Cardinality:** 1:N (optional)

#### 10. Coupons ↔ Sales (One-to-Many)
- **Relationship:** One coupon can be used in many sales
- **Foreign Key:** `sales.discount_value` (coupon code stored)
- **Constraint:** None (soft reference)
- **Business Rule:** Coupon code validated during checkout
- **Cardinality:** 1:N (optional)

---

## 4. Database Schema Details

### Table 1: `users`
**Purpose:** Store system user accounts with role-based access

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| user_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique user identifier |
| username | VARCHAR(50) | UNIQUE, NOT NULL | Login username |
| password_hash | VARCHAR(255) | NOT NULL | SHA-256 hashed password |
| email | VARCHAR(100) | UNIQUE, NOT NULL | User email address |
| full_name | VARCHAR(100) | NOT NULL | Full display name |
| role | ENUM | NOT NULL | Superadmin, Admin, Store Manager, Sales Associate |
| is_active | BOOLEAN | DEFAULT TRUE | Account active status |
| failed_login_attempts | INT | DEFAULT 0 | Failed login counter |
| account_locked_until | TIMESTAMP | NULL | Account unlock timestamp |
| two_factor_enabled | BOOLEAN | DEFAULT FALSE | 2FA status (future) |
| two_factor_secret | VARCHAR(100) | NULL | TOTP secret (future) |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Account creation date |
| updated_at | TIMESTAMP | ON UPDATE CURRENT_TIMESTAMP | Last update date |
| last_login | TIMESTAMP | NULL | Last successful login |

**Indexes:**
- PRIMARY: `user_id`
- UNIQUE: `username`, `email`
- INDEX: `role`

---

### Table 2: `customers`
**Purpose:** Store customer information with automatic segmentation

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| customer_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique customer identifier |
| name | VARCHAR(100) | NOT NULL | Customer full name |
| email | VARCHAR(100) | UNIQUE, NOT NULL | Customer email |
| phone | VARCHAR(20) | NULL | Customer phone number |
| address | TEXT | NULL | Customer address |
| customer_segment | ENUM | DEFAULT 'New' | VIP, Premium, Regular, New, At-Risk |
| total_purchases | DECIMAL(10,2) | DEFAULT 0.00 | Cumulative purchase total |
| loyalty_points | INT | DEFAULT 0 | Current loyalty points balance |
| last_purchase_date | DATE | NULL | Most recent purchase date |
| remarks | TEXT | NULL | Customer notes/remarks |
| is_active | BOOLEAN | DEFAULT TRUE | Customer active status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Registration date |
| updated_at | TIMESTAMP | ON UPDATE CURRENT_TIMESTAMP | Last update date |

**Indexes:**
- PRIMARY: `customer_id`
- UNIQUE: `email`
- INDEX: `customer_segment`

---

### Table 3: `categories`
**Purpose:** Product categorization with tax rates

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| category_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE, NOT NULL | Category name |
| description | TEXT | NULL | Category description |
| tax_rate | DECIMAL(5,2) | DEFAULT 6.00 | Tax rate percentage |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Creation date |

**Indexes:**
- PRIMARY: `category_id`
- UNIQUE: `category_name`

---

### Table 4: `products`
**Purpose:** Product inventory with stock tracking

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| product_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique product identifier |
| barcode | VARCHAR(50) | UNIQUE, NOT NULL | Product barcode |
| product_name | VARCHAR(200) | NOT NULL | Product name |
| description | TEXT | NULL | Product description |
| category_id | INT | FOREIGN KEY, NULL | Category reference |
| price | DECIMAL(10,2) | NOT NULL, CHECK >= 0 | Selling price |
| cost | DECIMAL(10,2) | NOT NULL, CHECK >= 0 | Cost price |
| stock_quantity | INT | DEFAULT 0, CHECK >= 0 | Current stock level |
| reorder_level | INT | DEFAULT 10 | Low stock threshold |
| supplier | VARCHAR(100) | NULL | Supplier name |
| is_active | BOOLEAN | DEFAULT TRUE | Product active status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Creation date |
| updated_at | TIMESTAMP | ON UPDATE CURRENT_TIMESTAMP | Last update date |

**Indexes:**
- PRIMARY: `product_id`
- UNIQUE: `barcode`
- INDEX: `product_name`, `stock_quantity`, `category_id`

**Constraints:**
- FOREIGN KEY: `category_id` → `categories.category_id` ON DELETE SET NULL
- CHECK: `price >= 0`
- CHECK: `cost >= 0`
- CHECK: `stock_quantity >= 0`

---

### Table 5: `sales`
**Purpose:** Sales transaction master record

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| sale_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique sale identifier |
| sale_number | VARCHAR(50) | UNIQUE, NOT NULL | Human-readable sale number |
| customer_id | INT | FOREIGN KEY, NULL | Customer reference |
| user_id | INT | FOREIGN KEY, NOT NULL | Cashier/user reference |
| subtotal | DECIMAL(10,2) | NOT NULL | Pre-discount subtotal |
| discount_amount | DECIMAL(10,2) | DEFAULT 0.00 | Discount applied |
| discount_type | ENUM | DEFAULT 'NONE' | NONE, PERCENTAGE, FIXED, COUPON |
| discount_value | VARCHAR(50) | NULL | Discount value/code |
| tax_amount | DECIMAL(10,2) | DEFAULT 0.00 | Tax amount |
| total_amount | DECIMAL(10,2) | NOT NULL | Final total |
| payment_method | ENUM | NOT NULL | CASH, CARD, MOBILE, BANK_TRANSFER |
| payment_amount | DECIMAL(10,2) | NOT NULL | Amount paid |
| change_amount | DECIMAL(10,2) | DEFAULT 0.00 | Change given |
| loyalty_points_earned | INT | DEFAULT 0 | Points earned |
| sale_status | ENUM | DEFAULT 'COMPLETED' | PENDING, COMPLETED, REFUNDED, CANCELLED |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Sale timestamp |
| notes | TEXT | NULL | Sale notes |

**Indexes:**
- PRIMARY: `sale_id`
- UNIQUE: `sale_number`
- INDEX: `customer_id`, `user_id`, `created_at`

**Constraints:**
- FOREIGN KEY: `customer_id` → `customers.customer_id` ON DELETE SET NULL
- FOREIGN KEY: `user_id` → `users.user_id` ON DELETE CASCADE

---

### Table 6: `sale_items`
**Purpose:** Line items for each sale

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| item_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique item identifier |
| sale_id | INT | FOREIGN KEY, NOT NULL | Sale reference |
| product_id | INT | FOREIGN KEY, NOT NULL | Product reference |
| quantity | INT | NOT NULL | Quantity sold |
| unit_price | DECIMAL(10,2) | NOT NULL | Price per unit |
| discount_amount | DECIMAL(10,2) | DEFAULT 0.00 | Item-level discount |
| subtotal | DECIMAL(10,2) | NOT NULL | Quantity × unit_price |
| tax_amount | DECIMAL(10,2) | DEFAULT 0.00 | Tax for item |
| total | DECIMAL(10,2) | NOT NULL | Final item total |

**Indexes:**
- PRIMARY: `item_id`
- INDEX: `sale_id`, `product_id`

**Constraints:**
- FOREIGN KEY: `sale_id` → `sales.sale_id` ON DELETE CASCADE
- FOREIGN KEY: `product_id` → `products.product_id` ON DELETE CASCADE

---

### Table 7: `loyalty_points`
**Purpose:** Loyalty point transaction history (audit trail)

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| point_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique transaction ID |
| customer_id | INT | FOREIGN KEY, NOT NULL | Customer reference |
| points | INT | NOT NULL | Points amount (+/−) |
| transaction_type | ENUM | NOT NULL | EARNED, REDEEMED, EXPIRED, ADJUSTED |
| sale_id | INT | FOREIGN KEY, NULL | Related sale |
| notes | TEXT | NULL | Transaction notes |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Transaction timestamp |

**Indexes:**
- PRIMARY: `point_id`
- INDEX: `customer_id`, `created_at`

**Constraints:**
- FOREIGN KEY: `customer_id` → `customers.customer_id` ON DELETE CASCADE
- FOREIGN KEY: `sale_id` → `sales.sale_id` ON DELETE SET NULL

---

### Table 8: `inventory_transactions`
**Purpose:** Complete audit trail of stock changes

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| transaction_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique transaction ID |
| product_id | INT | FOREIGN KEY, NOT NULL | Product reference |
| transaction_type | ENUM | NOT NULL | SALE, RESTOCK, ADJUSTMENT, AUDIT, RETURN |
| quantity | INT | NOT NULL | Quantity changed (+/−) |
| previous_quantity | INT | NOT NULL | Stock before |
| new_quantity | INT | NOT NULL | Stock after |
| user_id | INT | FOREIGN KEY, NOT NULL | User who made change |
| notes | TEXT | NULL | Transaction notes |
| transaction_date | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Transaction timestamp |

**Indexes:**
- PRIMARY: `transaction_id`
- INDEX: `product_id`, `user_id`, `transaction_date`

**Constraints:**
- FOREIGN KEY: `product_id` → `products.product_id` ON DELETE CASCADE
- FOREIGN KEY: `user_id` → `users.user_id` ON DELETE CASCADE

---

### Table 9: `activity_logs` (Unified Logging)
**Purpose:** Complete system activity audit trail (includes login attempts)

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| log_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique log ID |
| user_id | INT | FOREIGN KEY, NULL | User reference (NULL for failed logins) |
| username | VARCHAR(50) | NULL | Username for failed login tracking |
| activity_type | VARCHAR(50) | NOT NULL | LOGIN_SUCCESS, LOGIN_FAILED, CREATE_SALE, etc. |
| description | TEXT | NULL | Activity description |
| ip_address | VARCHAR(45) | NULL | IP address (IPv4/IPv6) |
| success | BOOLEAN | DEFAULT TRUE | Operation success status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Activity timestamp |

**Indexes:**
- PRIMARY: `log_id`
- INDEX: `user_id`, `username`, `activity_type`, `created_at`

**Constraints:**
- FOREIGN KEY: `user_id` → `users.user_id` ON DELETE CASCADE

**Key Features:**
- ✅ **Unified Logging** - Combines old `login_attempts` table
- ✅ **Failed Login Tracking** - `user_id = NULL`, `username` stored
- ✅ **Success Tracking** - `success` field for all operations
- ✅ **Complete Audit** - All user actions logged

---

### Table 10: `coupons`
**Purpose:** Discount coupon management

| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| coupon_id | INT | PRIMARY KEY, AUTO_INCREMENT | Unique coupon ID |
| coupon_code | VARCHAR(50) | UNIQUE, NOT NULL | Coupon code |
| description | TEXT | NULL | Coupon description |
| discount_type | ENUM | NOT NULL | PERCENTAGE, FIXED |
| discount_value | DECIMAL(10,2) | NOT NULL | Discount value |
| min_purchase | DECIMAL(10,2) | DEFAULT 0.00 | Minimum purchase requirement |
| max_discount | DECIMAL(10,2) | NULL | Maximum discount cap |
| valid_from | DATE | NOT NULL | Start date |
| valid_until | DATE | NOT NULL | End date |
| usage_limit | INT | NULL | Max uses (NULL = unlimited) |
| times_used | INT | DEFAULT 0 | Usage counter |
| is_active | BOOLEAN | DEFAULT TRUE | Coupon active status |
| created_at | TIMESTAMP | DEFAULT CURRENT_TIMESTAMP | Creation date |

**Indexes:**
- PRIMARY: `coupon_id`
- UNIQUE: `coupon_code`

---

## 5. Views and Materialized Data

### Standard Views (3)

#### View 1: `low_stock_products`
**Purpose:** Identify products needing reorder

```sql
CREATE VIEW low_stock_products AS
SELECT 
    p.product_id,
    p.barcode,
    p.product_name,
    c.category_name,
    p.price,
    p.stock_quantity,
    p.reorder_level,
    (p.reorder_level - p.stock_quantity) as units_needed,
    (p.price * p.stock_quantity) as current_value,
    p.supplier
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_quantity <= p.reorder_level 
  AND p.is_active = TRUE
ORDER BY p.product_id ASC;
```

---

#### View 2: `product_performance`
**Purpose:** Product sales analytics

```sql
CREATE VIEW product_performance AS
SELECT 
    p.product_id,
    p.barcode,
    p.product_name,
    c.category_name,
    COUNT(DISTINCT s.sale_id) as times_sold,
    COALESCE(SUM(si.quantity), 0) as total_units_sold,
    COALESCE(SUM(si.total), 0.00) as total_revenue,
    COALESCE(AVG(si.unit_price), 0.00) as avg_sale_price,
    p.stock_quantity as current_stock
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
WHERE p.is_active = TRUE
GROUP BY p.product_id, p.barcode, p.product_name, c.category_name, p.stock_quantity
ORDER BY p.product_id ASC;
```

---

#### View 3: `employee_performance`
**Purpose:** Employee sales metrics

```sql
CREATE VIEW employee_performance AS
SELECT 
    u.user_id,
    u.username,
    u.full_name,
    u.role,
    COUNT(DISTINCT s.sale_id) as total_sales,
    COALESCE(SUM(s.total_amount), 0.00) as total_revenue,
    COALESCE(AVG(s.total_amount), 0.00) as avg_sale_value,
    COALESCE(SUM(s.discount_amount), 0.00) as total_discounts_given
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id AND s.sale_status = 'COMPLETED'
WHERE u.is_active = TRUE
GROUP BY u.user_id, u.username, u.full_name, u.role
ORDER BY u.user_id ASC;
```

---

### AI-Specific Views (3)

#### View 4: `ai_customer_patterns`
**Purpose:** Customer purchase patterns for collaborative filtering

```sql
CREATE VIEW ai_customer_patterns AS
SELECT 
    c.customer_id,
    c.name,
    c.customer_segment,
    p.product_id,
    p.product_name,
    p.category_id,
    COUNT(*) as purchase_frequency,
    SUM(si.quantity) as total_quantity,
    SUM(si.total) as total_spent
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
JOIN sale_items si ON s.sale_id = si.sale_id
JOIN products p ON si.product_id = p.product_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY c.customer_id, c.name, c.customer_segment, 
         p.product_id, p.product_name, p.category_id;
```

---

#### View 5: `ai_product_affinity`
**Purpose:** Products frequently bought together

```sql
CREATE VIEW ai_product_affinity AS
SELECT 
    si1.product_id as product_a_id,
    p1.product_name as product_a_name,
    si2.product_id as product_b_id,
    p2.product_name as product_b_name,
    COUNT(*) as co_purchase_count,
    AVG(s.total_amount) as avg_transaction_value
FROM sale_items si1
JOIN sale_items si2 ON si1.sale_id = si2.sale_id 
    AND si1.product_id < si2.product_id
JOIN products p1 ON si1.product_id = p1.product_id
JOIN products p2 ON si2.product_id = p2.product_id
JOIN sales s ON si1.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY si1.product_id, p1.product_name, si2.product_id, p2.product_name
HAVING COUNT(*) >= 2
ORDER BY co_purchase_count DESC;
```

---

#### View 6: `ai_product_frequency`
**Purpose:** Product sales frequency for trending analysis

```sql
CREATE VIEW ai_product_frequency AS
SELECT 
    p.product_id,
    p.product_name,
    p.category_id,
    c.category_name,
    COUNT(DISTINCT s.sale_id) as sales_count,
    SUM(si.quantity) as total_quantity_sold,
    SUM(si.total) as total_revenue,
    MAX(s.created_at) as last_sold_date,
    DATEDIFF(NOW(), MAX(s.created_at)) as days_since_last_sale
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
WHERE p.is_active = TRUE
GROUP BY p.product_id, p.product_name, p.category_id, c.category_name;
```

---

## 6. Indexes and Performance

### Index Strategy

#### Primary Keys (Clustered Indexes)
- All tables have `AUTO_INCREMENT INT` primary key
- Used for row identification and fast lookups
- InnoDB uses PK for data organization

#### Unique Indexes
- `users.username` - Fast login lookup
- `users.email` - Prevent duplicates
- `customers.email` - Prevent duplicates
- `products.barcode` - Fast barcode scanning
- `sales.sale_number` - Fast receipt lookup
- `coupons.coupon_code` - Fast coupon validation

#### Foreign Key Indexes
- Automatically created for all foreign keys
- Improves JOIN performance

#### Composite Indexes
- `activity_logs(user_id, activity_type, created_at)` - Fast activity queries
- `sales(customer_id, created_at)` - Fast customer history
- `sale_items(sale_id, product_id)` - Fast sales analysis

### Query Optimization

#### Common Query Patterns
1. **User Login:** Index on `username`
2. **Product Lookup:** Index on `barcode`, `product_name`
3. **Customer History:** Index on `customer_id`, `created_at`
4. **Sales Reports:** Index on `created_at`, `user_id`
5. **Low Stock Alert:** Index on `stock_quantity`

#### Performance Guidelines
- Use prepared statements (prevents SQL injection, improves performance)
- Limit result sets with pagination
- Use views for complex queries
- Avoid SELECT * (specify columns)
- Use EXPLAIN for query analysis

---

## 7. Data Integrity Constraints

### Primary Key Constraints
- Every table has a single-column INT primary key
- Auto-incrementing for unique identification
- Cannot be NULL

### Foreign Key Constraints

| Child Table | Foreign Key | Parent Table | On Delete |
|------------|-------------|--------------|-----------|
| sales | user_id | users | CASCADE |
| sales | customer_id | customers | SET NULL |
| products | category_id | categories | SET NULL |
| sale_items | sale_id | sales | CASCADE |
| sale_items | product_id | products | CASCADE |
| loyalty_points | customer_id | customers | CASCADE |
| loyalty_points | sale_id | sales | SET NULL |
| inventory_transactions | product_id | products | CASCADE |
| inventory_transactions | user_id | users | CASCADE |
| activity_logs | user_id | users | CASCADE |

### Unique Constraints
- Prevent duplicate values
- Enforced at database level
- Used for usernames, emails, barcodes, sale numbers

### Check Constraints
- `products.price >= 0`
- `products.cost >= 0`
- `products.stock_quantity >= 0`
- Enforced by MySQL 8.0+

### Default Values
- Timestamps: `CURRENT_TIMESTAMP`
- Booleans: `TRUE` or `FALSE`
- Numerics: `0` or `0.00`
- Enums: First value or specified default

### NOT NULL Constraints
- Critical fields cannot be NULL
- Examples: username, password_hash, product_name, price
- Enforces data completeness

---

## Database Normalization

### Current Normal Form: 3NF (Third Normal Form)

#### 1NF (First Normal Form) ✅
- All columns contain atomic values
- No repeating groups
- Each column has unique name

#### 2NF (Second Normal Form) ✅
- Meets 1NF
- No partial dependencies
- All non-key columns fully dependent on primary key

#### 3NF (Third Normal Form) ✅
- Meets 2NF
- No transitive dependencies
- All non-key columns depend only on primary key

#### Why Not BCNF or 4NF?
- Performance trade-off
- Denormalization for reporting (views)
- Balance between normalization and query performance

---

## Data Migration & Versioning

### Schema Versioning
- **Current Version:** 1.0
- **Migration Strategy:** Forward-only migrations
- **Rollback Plan:** SQL scripts for each version

### Future Schema Changes
- Add `suppliers` table (currently VARCHAR in products)
- Add `purchase_orders` table for inventory management
- Add `system_settings` table for configurations
- Add `email_templates` table for notifications

---

## Database Backup Strategy

### Backup Schedule
- **Full Backup:** Daily at 2:00 AM
- **Incremental:** Every 6 hours
- **Retention:** 30 days

### Backup Methods
1. **mysqldump** - Logical backup
2. **MySQL Enterprise Backup** - Physical backup
3. **Replication** - High availability

### Disaster Recovery
- **RTO (Recovery Time Objective):** 1 hour
- **RPO (Recovery Point Objective):** 15 minutes
- **Testing:** Monthly recovery drills

---

**Document Version:** 1.0  
**Last Updated:** 2025-11-08  
**Database Version:** MySQL 8.0.33  
**Schema Version:** 1.0
