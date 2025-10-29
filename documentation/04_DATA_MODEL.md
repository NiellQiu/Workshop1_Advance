# DATA MODEL DOCUMENTATION
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Database:** MySQL 8.x (InnoDB Engine)

---

## TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [Entity-Relationship Diagram](#2-entity-relationship-diagram)
3. [Entity Descriptions](#3-entity-descriptions)
4. [Relationship Descriptions](#4-relationship-descriptions)
5. [Database Schema](#5-database-schema)
6. [Normalization](#6-normalization)
7. [Indexing Strategy](#7-indexing-strategy)
8. [Triggers and Stored Procedures](#8-triggers-and-stored-procedures)

---

## 1. INTRODUCTION

### 1.1 Purpose

This document provides comprehensive documentation of the data model for the Designer Retail Management System. It describes all entities, relationships, constraints, and database structures.

### 1.2 Database Platform

- **DBMS**: MySQL 8.x
- **Storage Engine**: InnoDB (ACID compliance, foreign keys)
- **Character Set**: UTF8MB4 (full Unicode support)
- **Collation**: utf8mb4_general_ci

### 1.3 Design Principles

1. **Normalization**: All tables normalized to 3NF
2. **Referential Integrity**: Foreign keys enforce relationships
3. **Data Integrity**: Constraints prevent invalid data
4. **Audit Trail**: Timestamps track data changes
5. **Scalability**: Indexed for performance

---

## 2. ENTITY-RELATIONSHIP DIAGRAM

### 2.1 ERD Overview

```
┌─────────────────────────────────────────────────────────────────────┐
│                    ENTITY-RELATIONSHIP DIAGRAM                      │
│                  Designer Retail Management System                  │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────┐                    ┌─────────────┐
│   USERS     │                    │ ACTIVITY_   │
│             │───────────────────►│   LOGS      │
│ PK: user_id │  1                 │             │
│             │                  * │ FK: user_id │
└──────┬──────┘                    └─────────────┘
       │                    
       │ 1              ┌─────────────┐
       │                │  LOGIN_     │
       │                │ ATTEMPTS    │
       ├───────────────►│             │
       │              * │             │
       │                └─────────────┘
       │
       │ 1
       │
       ▼ *
┌─────────────┐
│   SALES     │
│             │
│ PK: sale_id │
│ FK: user_id │───────┐
│ FK:customer │       │
└──────┬──────┘       │
       │              │ 1
       │ 1            │
       │              │
       ▼ *            ▼ *
┌─────────────┐  ┌─────────────┐
│ SALE_ITEMS  │  │ CUSTOMERS   │
│             │  │             │
│ FK: sale_id │  │ PK:customer │
│ FK:product  │  │    _id      │
└──────┬──────┘  └─────────────┘
       │
       │ *
       │
       ▼ 1
┌─────────────┐         ┌─────────────┐
│  PRODUCTS   │         │ CATEGORIES  │
│             │  *    1 │             │
│ PK:product  │◄────────│ PK:category │
│    _id      │         │    _id      │
│ FK:category │         └─────────────┘
└──────┬──────┘
       │
       │ 1
       │
       ▼ *
┌─────────────────┐
│  INVENTORY_     │
│  TRANSACTIONS   │
│                 │
│ FK: product_id  │
└─────────────────┘


LEGEND:
───────► One-to-Many Relationship
PK: Primary Key
FK: Foreign Key
1 : One
* : Many
```

### 2.2 Detailed ERD with Cardinality

```
┌───────────────────────────────────────────────────────────┐
│                DETAILED ENTITY RELATIONSHIPS              │
└───────────────────────────────────────────────────────────┘

USERS (1) ──────────────── (M) ACTIVITY_LOGS
  • One user can have many activity logs
  • Activity log must belong to one user
  • Cascade delete: logs deleted when user deleted

USERS (1) ──────────────── (M) SALES
  • One user (staff) can process many sales
  • Sale must be processed by one user
  • Cascade delete: sales deleted when user deleted

USERS (1) ──────────────── (M) LOGIN_ATTEMPTS
  • One user can have many login attempts
  • Login attempt may be for one username (not FK)
  • No cascade: attempts kept for audit

CUSTOMERS (1) ──────────────── (M) SALES
  • One customer can make many purchases
  • Sale may have one customer (optional: walk-in)
  • Set null: customer_id = NULL if customer deleted

SALES (1) ──────────────── (M) SALE_ITEMS
  • One sale contains many items
  • Sale item belongs to one sale
  • Cascade delete: items deleted with sale

PRODUCTS (1) ──────────────── (M) SALE_ITEMS
  • One product can be in many sale items
  • Sale item must reference one product
  • Cascade delete: items deleted if product deleted

CATEGORIES (1) ──────────────── (M) PRODUCTS
  • One category contains many products
  • Product may belong to one category (optional)
  • Set null: category_id = NULL if category deleted

PRODUCTS (1) ──────────────── (M) INVENTORY_TRANSACTIONS
  • One product has many inventory transactions
  • Transaction must reference one product
  • Cascade delete: transactions deleted with product

USERS (1) ──────────────── (M) REPORTS
  • One user can generate many reports
  • Report generated by one user (optional)
  • Set null: user_id = NULL if user deleted
```

---

## 3. ENTITY DESCRIPTIONS

### 3.1 USERS Entity

**Purpose**: Stores system user accounts and authentication information

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| user_id | INT | PK | AUTO_INCREMENT | Unique user identifier |
| username | VARCHAR(50) | UNIQUE | NOT NULL | Login username |
| password_hash | VARCHAR(255) | | NOT NULL | SHA-256 hashed password |
| email | VARCHAR(100) | UNIQUE | NOT NULL | User email address |
| full_name | VARCHAR(100) | | NOT NULL | Full name of user |
| role | ENUM | | NOT NULL | User role (Superadmin, Admin, Store Manager, Sales Associate) |
| is_active | BOOLEAN | | DEFAULT TRUE | Account status |
| two_factor_enabled | BOOLEAN | | DEFAULT FALSE | 2FA status |
| two_factor_secret | VARCHAR(100) | | NULL | 2FA secret key |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Account creation time |
| updated_at | TIMESTAMP | | ON UPDATE CURRENT_TIMESTAMP | Last update time |
| last_login | TIMESTAMP | | NULL | Last successful login |

**Indexes**:
- PRIMARY KEY (user_id)
- UNIQUE INDEX (username)
- UNIQUE INDEX (email)
- INDEX (role)
- INDEX (is_active)

---

### 3.2 CUSTOMERS Entity

**Purpose**: Stores customer information and loyalty data

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| customer_id | INT | PK | AUTO_INCREMENT | Unique customer identifier |
| name | VARCHAR(150) | | NOT NULL | Customer full name |
| email | VARCHAR(100) | UNIQUE | NOT NULL | Customer email |
| phone | VARCHAR(20) | | NULL | Contact phone number |
| customer_segment | ENUM | | DEFAULT 'New' | Segment (VIP, Premium, Regular, New, At-Risk) |
| total_purchases | DECIMAL(12,2) | | DEFAULT 0.00 | Lifetime purchase total |
| loyalty_points | INT | | DEFAULT 0 | Accumulated loyalty points |
| last_purchase_date | DATE | | NULL | Date of last purchase |
| remarks | TEXT | | NULL | Auto-generated customer notes |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Record creation time |
| updated_at | TIMESTAMP | | ON UPDATE CURRENT_TIMESTAMP | Last update time |

**Indexes**:
- PRIMARY KEY (customer_id)
- UNIQUE INDEX (email)
- INDEX (customer_segment)
- INDEX (total_purchases)

---

### 3.3 PRODUCTS Entity

**Purpose**: Stores product catalog information

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| product_id | INT | PK | AUTO_INCREMENT | Unique product identifier |
| barcode | VARCHAR(50) | UNIQUE | NOT NULL | Product barcode/SKU |
| product_name | VARCHAR(200) | | NOT NULL | Product name |
| description | TEXT | | NULL | Product description |
| category_id | INT | FK | NULL | References categories(category_id) |
| price | DECIMAL(10,2) | | NOT NULL | Selling price |
| cost | DECIMAL(10,2) | | NOT NULL | Product cost |
| stock_quantity | INT | | DEFAULT 0 | Current stock level |
| reorder_level | INT | | DEFAULT 10 | Minimum stock threshold |
| supplier | VARCHAR(100) | | NULL | Supplier name |
| is_active | BOOLEAN | | DEFAULT TRUE | Product active status |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Record creation time |
| updated_at | TIMESTAMP | | ON UPDATE CURRENT_TIMESTAMP | Last update time |

**Indexes**:
- PRIMARY KEY (product_id)
- UNIQUE INDEX (barcode)
- INDEX (product_name)
- INDEX (category_id)
- INDEX (stock_quantity)
- INDEX (is_active)

---

### 3.4 SALES Entity

**Purpose**: Stores sales transaction headers

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| sale_id | INT | PK | AUTO_INCREMENT | Unique sale identifier |
| customer_id | INT | FK | NULL | References customers(customer_id) |
| sale_number | VARCHAR(50) | UNIQUE | NOT NULL | Human-readable sale number |
| user_id | INT | FK | NOT NULL | References users(user_id) - staff who processed |
| subtotal | DECIMAL(10,2) | | NOT NULL | Subtotal before tax/discount |
| discount_amount | DECIMAL(10,2) | | DEFAULT 0.00 | Discount applied |
| discount_type | ENUM | | NULL | PERCENTAGE, FIXED, COUPON |
| discount_value | VARCHAR(50) | | NULL | Discount value/code |
| tax_amount | DECIMAL(10,2) | | DEFAULT 0.00 | Tax amount |
| total_amount | DECIMAL(10,2) | | NOT NULL | Final total |
| payment_method | ENUM | | NOT NULL | CASH, CARD, MOBILE, CHECK |
| payment_amount | DECIMAL(10,2) | | NOT NULL | Amount paid by customer |
| change_amount | DECIMAL(10,2) | | DEFAULT 0.00 | Change returned |
| loyalty_points_earned | INT | | DEFAULT 0 | Points earned in this sale |
| sale_status | ENUM | | DEFAULT 'COMPLETED' | COMPLETED, REFUNDED, PARTIAL_REFUND |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Sale timestamp |

**Indexes**:
- PRIMARY KEY (sale_id)
- UNIQUE INDEX (sale_number)
- INDEX (customer_id)
- INDEX (user_id)
- INDEX (created_at)
- INDEX (sale_status)

---

### 3.5 SALE_ITEMS Entity

**Purpose**: Stores individual line items for each sale

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| item_id | INT | PK | AUTO_INCREMENT | Unique item identifier |
| sale_id | INT | FK | NOT NULL | References sales(sale_id) |
| product_id | INT | FK | NOT NULL | References products(product_id) |
| quantity | INT | | NOT NULL | Quantity sold |
| unit_price | DECIMAL(10,2) | | NOT NULL | Price per unit at time of sale |
| subtotal | DECIMAL(10,2) | | NOT NULL | quantity × unit_price |
| tax_amount | DECIMAL(10,2) | | DEFAULT 0.00 | Tax for this item |
| total | DECIMAL(10,2) | | NOT NULL | subtotal + tax |

**Indexes**:
- PRIMARY KEY (item_id)
- INDEX (sale_id)
- INDEX (product_id)

---

### 3.6 CATEGORIES Entity

**Purpose**: Stores product categories and associated tax rates

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| category_id | INT | PK | AUTO_INCREMENT | Unique category identifier |
| category_name | VARCHAR(100) | UNIQUE | NOT NULL | Category name |
| description | TEXT | | NULL | Category description |
| tax_rate | DECIMAL(5,2) | | DEFAULT 0.00 | Tax rate (0.08 = 8%) |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Record creation time |

**Indexes**:
- PRIMARY KEY (category_id)
- UNIQUE INDEX (category_name)

---

### 3.7 INVENTORY_TRANSACTIONS Entity

**Purpose**: Logs all inventory movements

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| transaction_id | INT | PK | AUTO_INCREMENT | Unique transaction ID |
| product_id | INT | FK | NOT NULL | References products(product_id) |
| transaction_type | ENUM | | NOT NULL | SALE, RESTOCK, ADJUSTMENT, AUDIT, RETURN |
| quantity | INT | | NOT NULL | Quantity change (+ or -) |
| previous_quantity | INT | | NOT NULL | Stock before transaction |
| new_quantity | INT | | NOT NULL | Stock after transaction |
| reference_id | INT | | NULL | Related sale_id or PO number |
| notes | TEXT | | NULL | Transaction notes |
| user_id | INT | FK | NULL | User who performed transaction |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Transaction time |

**Indexes**:
- PRIMARY KEY (transaction_id)
- INDEX (product_id)
- INDEX (transaction_type)
- INDEX (created_at)

---

### 3.8 ACTIVITY_LOGS Entity

**Purpose**: Audit trail for all user actions

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| log_id | INT | PK | AUTO_INCREMENT | Unique log identifier |
| user_id | INT | FK | NOT NULL | References users(user_id) |
| activity_type | VARCHAR(50) | | NOT NULL | Type of activity |
| description | TEXT | | NULL | Activity description |
| ip_address | VARCHAR(45) | | NULL | User IP address (IPv4/IPv6) |
| created_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Activity timestamp |

**Indexes**:
- PRIMARY KEY (log_id)
- INDEX (user_id)
- INDEX (activity_type)
- INDEX (created_at)

---

### 3.9 LOGIN_ATTEMPTS Entity

**Purpose**: Tracks login attempts for security

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| attempt_id | INT | PK | AUTO_INCREMENT | Unique attempt identifier |
| username | VARCHAR(50) | | NOT NULL | Attempted username |
| ip_address | VARCHAR(45) | | NULL | Source IP address |
| success | BOOLEAN | | NOT NULL | Login success status |
| attempt_time | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Attempt timestamp |

**Indexes**:
- PRIMARY KEY (attempt_id)
- INDEX (username)
- INDEX (attempt_time)

---

### 3.10 REPORTS Entity

**Purpose**: Stores generated report metadata

**Attributes**:

| Attribute | Type | Key | Constraints | Description |
|-----------|------|-----|-------------|-------------|
| report_id | INT | PK | AUTO_INCREMENT | Unique report identifier |
| report_type | VARCHAR(50) | | NOT NULL | Type of report |
| report_name | VARCHAR(200) | | NOT NULL | Report title |
| parameters | TEXT | | NULL | Report parameters (JSON) |
| user_id | INT | FK | NULL | User who generated report |
| generated_at | TIMESTAMP | | DEFAULT CURRENT_TIMESTAMP | Generation time |

**Indexes**:
- PRIMARY KEY (report_id)
- INDEX (report_type)
- INDEX (generated_at)

---

## 4. RELATIONSHIP DESCRIPTIONS

### 4.1 users → activity_logs (1:M)

**Type**: One-to-Many (Mandatory on both sides)  
**Foreign Key**: activity_logs.user_id → users.user_id  
**Delete Rule**: CASCADE  
**Description**: Each user can have multiple activity logs. Each log belongs to exactly one user. When a user is deleted, all their logs are deleted.

---

### 4.2 users → sales (1:M)

**Type**: One-to-Many (Mandatory on both sides)  
**Foreign Key**: sales.user_id → users.user_id  
**Delete Rule**: CASCADE  
**Description**: Each user (staff member) can process multiple sales. Each sale is processed by exactly one user. If user is deleted, their sales are also deleted.

---

### 4.3 customers → sales (1:M)

**Type**: One-to-Many (Optional on sale side)  
**Foreign Key**: sales.customer_id → customers.customer_id  
**Delete Rule**: SET NULL  
**Description**: Each customer can make multiple purchases. Each sale may be linked to one customer (or NULL for walk-in). If customer is deleted, their sales remain with customer_id = NULL.

---

### 4.4 sales → sale_items (1:M)

**Type**: One-to-Many (Mandatory on both sides)  
**Foreign Key**: sale_items.sale_id → sales.sale_id  
**Delete Rule**: CASCADE  
**Description**: Each sale contains one or more items. Each item belongs to exactly one sale. When a sale is deleted, all its items are deleted.

---

### 4.5 products → sale_items (1:M)

**Type**: One-to-Many (Mandatory on both sides)  
**Foreign Key**: sale_items.product_id → products.product_id  
**Delete Rule**: CASCADE  
**Description**: Each product can appear in multiple sale items. Each sale item references exactly one product. If product is deleted, related sale items are deleted.

---

### 4.6 categories → products (1:M)

**Type**: One-to-Many (Optional on product side)  
**Foreign Key**: products.category_id → categories.category_id  
**Delete Rule**: SET NULL  
**Description**: Each category contains multiple products. Each product may belong to one category (or NULL). If category is deleted, products have category_id = NULL.

---

### 4.7 products → inventory_transactions (1:M)

**Type**: One-to-Many (Mandatory on both sides)  
**Foreign Key**: inventory_transactions.product_id → products.product_id  
**Delete Rule**: CASCADE  
**Description**: Each product has multiple inventory transactions. Each transaction references exactly one product. When product is deleted, transaction history is deleted.

---

## 5. DATABASE SCHEMA

### 5.1 Complete Schema Diagram

```sql
-- Users table (authentication and authorization)
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('Superadmin', 'Admin', 'Sales Associate', 'Store Manager') NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    two_factor_secret VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_role (role),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Customers table (customer relationship management)
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    customer_segment ENUM('VIP', 'Premium', 'Regular', 'New', 'At-Risk') DEFAULT 'New',
    total_purchases DECIMAL(12,2) DEFAULT 0.00,
    loyalty_points INT DEFAULT 0,
    last_purchase_date DATE NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_customer_segment (customer_segment),
    INDEX idx_total_purchases (total_purchases)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Categories table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_category_name (category_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Products table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_id INT,
    price DECIMAL(10,2) NOT NULL,
    cost DECIMAL(10,2) NOT NULL,
    stock_quantity INT DEFAULT 0,
    reorder_level INT DEFAULT 10,
    supplier VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL,
    INDEX idx_barcode (barcode),
    INDEX idx_product_name (product_name),
    INDEX idx_category_id (category_id),
    INDEX idx_stock_quantity (stock_quantity),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sales table
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NULL,
    sale_number VARCHAR(50) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) DEFAULT 0.00,
    discount_type ENUM('PERCENTAGE', 'FIXED', 'COUPON') NULL,
    discount_value VARCHAR(50),
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('CASH', 'CARD', 'MOBILE', 'CHECK') NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    change_amount DECIMAL(10,2) DEFAULT 0.00,
    loyalty_points_earned INT DEFAULT 0,
    sale_status ENUM('COMPLETED', 'REFUNDED', 'PARTIAL_REFUND') DEFAULT 'COMPLETED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL,
    INDEX idx_sale_number (sale_number),
    INDEX idx_user_id (user_id),
    INDEX idx_customer_id (customer_id),
    INDEX idx_created_at (created_at),
    INDEX idx_sale_status (sale_status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Additional tables: sale_items, inventory_transactions,
-- activity_logs, login_attempts, reports (see database_schema.sql)
```

---

## 6. NORMALIZATION

### 6.1 First Normal Form (1NF) ✅

**Rule**: All attributes contain atomic (indivisible) values

**Example**:
```
❌ VIOLATION:
products (product_id, name, colors)
  (1, 'Bag', 'Red,Blue,Black')  -- Multiple values in one column

✅ COMPLIANT:
products (product_id, name, color)
  (1, 'Bag', 'Red')
  (1, 'Bag', 'Blue')
  (1, 'Bag', 'Black')
```

**Status**: All tables comply with 1NF. No multi-valued attributes exist.

---

### 6.2 Second Normal Form (2NF) ✅

**Rule**: No partial dependencies (all non-key attributes fully depend on entire primary key)

**Example**:
```
❌ VIOLATION:
sale_items (sale_id, product_id, product_name, quantity, price)
  -- product_name depends only on product_id, not on (sale_id, product_id)

✅ COMPLIANT:
sale_items (sale_id, product_id, quantity, price)
products (product_id, product_name)
```

**Status**: All tables comply with 2NF. All tables have single-column primary keys OR all attributes depend on the complete composite key.

---

### 6.3 Third Normal Form (3NF) ✅

**Rule**: No transitive dependencies (non-key attributes depend only on primary key, not on other non-key attributes)

**Example**:
```
❌ VIOLATION:
products (product_id, product_name, category_id, category_name, category_tax_rate)
  -- category_name and tax_rate depend on category_id (transitive dependency)

✅ COMPLIANT:
products (product_id, product_name, category_id)
categories (category_id, category_name, tax_rate)
```

**Status**: All tables comply with 3NF. Category information separated into categories table.

---

## 7. INDEXING STRATEGY

### 7.1 Index Types

| Index Type | Usage | Example |
|------------|-------|---------|
| PRIMARY KEY | Clustered index, unique | user_id, product_id |
| UNIQUE | Ensures uniqueness | username, email, barcode |
| FOREIGN KEY | Speeds up joins | sales.customer_id |
| REGULAR INDEX | Speeds up queries | created_at, role |

### 7.2 Indexing Justification

**users.username (UNIQUE)**:
- **Why**: Login lookups occur frequently
- **Benefit**: O(1) lookup instead of O(n) table scan

**products.barcode (UNIQUE)**:
- **Why**: Barcode scanning during sales
- **Benefit**: Instant product lookup

**sales.created_at (INDEX)**:
- **Why**: Date range queries for reports
- **Benefit**: Fast filtering by date

**customers.customer_segment (INDEX)**:
- **Why**: Filtering customers by segment
- **Benefit**: Quick segment-based queries

---

## 8. TRIGGERS AND STORED PROCEDURES

### 8.1 Trigger: after_sale_update_customer

**Purpose**: Automatically update customer totals and segment after sale

**Event**: AFTER INSERT ON sales

**Logic**:
1. Calculate new total_purchases (sum of all sales)
2. Calculate new loyalty_points (sum of all points earned)
3. Update last_purchase_date to NOW()
4. Call stored procedure to update segment

**Code**:
```sql
CREATE TRIGGER after_sale_update_customer
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    IF NEW.customer_id IS NOT NULL THEN
        UPDATE customers
        SET total_purchases = (
                SELECT COALESCE(SUM(total_amount), 0)
                FROM sales
                WHERE customer_id = NEW.customer_id 
                  AND sale_status = 'COMPLETED'
            ),
            loyalty_points = (
                SELECT COALESCE(SUM(loyalty_points_earned), 0)
                FROM sales
                WHERE customer_id = NEW.customer_id 
                  AND sale_status = 'COMPLETED'
            ),
            last_purchase_date = NOW()
        WHERE customer_id = NEW.customer_id;
        
        CALL auto_update_customer_segment(NEW.customer_id);
    END IF;
END;
```

---

### 8.2 Stored Procedure: auto_update_customer_segment

**Purpose**: Update customer segment based on total purchases

**Parameters**: IN p_customer_id INT

**Logic**:
1. Get customer's total_purchases
2. Determine segment:
   - >= $20,000 → VIP
   - >= $5,000 → Premium
   - >= $500 → Regular
   - < $500 → New
3. Generate appropriate remark
4. Update customer record

**Code** (see `database_customer_management_update.sql`)

---

**END OF DOCUMENT**
