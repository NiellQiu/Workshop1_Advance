-- ═══════════════════════════════════════════════════════════════════
-- COMPLETE DATABASE SETUP - ALL IN ONE FILE
-- Designer Retail Management System - 3 Months Test Data
-- Run this ONCE in phpMyAdmin to create everything!
-- ═══════════════════════════════════════════════════════════════════

-- Drop existing database
DROP DATABASE IF EXISTS designer_retail_db;

-- Create fresh database
CREATE DATABASE designer_retail_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE designer_retail_db;

-- ═══════════════════════════════════════════════════════════════════
-- PART 1: CREATE ALL TABLES
-- ═══════════════════════════════════════════════════════════════════

-- Users table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('Superadmin', 'Admin', 'Sales Associate', 'Store Manager') NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    failed_login_attempts INT DEFAULT 0,
    account_locked_until TIMESTAMP NULL,
    two_factor_enabled BOOLEAN DEFAULT FALSE,
    two_factor_secret VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Activity logs table (unified logging including login attempts)
CREATE TABLE activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NULL,                      -- NULL for failed logins (user not found)
    username VARCHAR(50),                  -- Store username for failed login tracking
    activity_type VARCHAR(50) NOT NULL,    -- 'LOGIN_SUCCESS', 'LOGIN_FAILED', 'CREATE_SALE', etc.
    description TEXT,
    ip_address VARCHAR(45),
    success BOOLEAN DEFAULT TRUE,          -- Track success/failure status
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_username (username),
    INDEX idx_activity_type (activity_type),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Categories table
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    tax_rate DECIMAL(5,2) DEFAULT 6.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_category_name (category_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Products table with stock constraint
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    barcode VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    category_id INT,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    cost DECIMAL(10,2) NOT NULL CHECK (cost >= 0),
    stock_quantity INT DEFAULT 0 CHECK (stock_quantity >= 0),
    reorder_level INT DEFAULT 10,
    supplier VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL,
    INDEX idx_barcode (barcode),
    INDEX idx_product_name (product_name),
    INDEX idx_stock (stock_quantity)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inventory transactions table
CREATE TABLE inventory_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type ENUM('SALE', 'RESTOCK', 'ADJUSTMENT', 'AUDIT', 'RETURN') NOT NULL,
    quantity INT NOT NULL,
    previous_quantity INT NOT NULL,
    new_quantity INT NOT NULL,
    user_id INT NOT NULL,
    notes TEXT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_product_id (product_id),
    INDEX idx_transaction_date (transaction_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Customers table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    customer_segment ENUM('VIP', 'Premium', 'Regular', 'New', 'At-Risk') DEFAULT 'New',
    total_purchases DECIMAL(10,2) DEFAULT 0.00,
    loyalty_points INT DEFAULT 0,
    last_purchase_date DATE,
    remarks TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_segment (customer_segment)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sales table
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NULL,
    sale_number VARCHAR(50) UNIQUE NOT NULL,
    user_id INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) DEFAULT 0.00,
    discount_type ENUM('NONE', 'PERCENTAGE', 'FIXED', 'COUPON') DEFAULT 'NONE',
    discount_value VARCHAR(50),
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    total_amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('CASH', 'CARD', 'MOBILE', 'BANK_TRANSFER') NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    change_amount DECIMAL(10,2) DEFAULT 0.00,
    loyalty_points_earned INT DEFAULT 0,
    sale_status ENUM('PENDING', 'COMPLETED', 'REFUNDED', 'CANCELLED') DEFAULT 'COMPLETED',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_sale_number (sale_number),
    INDEX idx_created_at (created_at),
    INDEX idx_customer_id (customer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sale items table
CREATE TABLE sale_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount_amount DECIMAL(10,2) DEFAULT 0.00,
    subtotal DECIMAL(10,2) NOT NULL,
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    INDEX idx_sale_id (sale_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Loyalty points table
CREATE TABLE loyalty_points (
    point_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    points INT NOT NULL,
    transaction_type ENUM('EARNED', 'REDEEMED', 'EXPIRED', 'ADJUSTED') NOT NULL,
    sale_id INT,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Coupons table
CREATE TABLE coupons (
    coupon_id INT AUTO_INCREMENT PRIMARY KEY,
    coupon_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    discount_type ENUM('PERCENTAGE', 'FIXED') NOT NULL,
    discount_value DECIMAL(10,2) NOT NULL,
    min_purchase DECIMAL(10,2) DEFAULT 0.00,
    max_discount DECIMAL(10,2),
    valid_from DATE NOT NULL,
    valid_until DATE NOT NULL,
    usage_limit INT,
    times_used INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ═══════════════════════════════════════════════════════════════════
-- PART 2: INSERT TEST DATA (3 Months: Sep, Oct, Nov 2025)
-- ═══════════════════════════════════════════════════════════════════

-- Insert users (password: Admin@123 for all)
INSERT INTO users (username, password_hash, email, full_name, role) VALUES
('superadmin', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'admin@dior.com', 'System Administrator', 'Superadmin'),
('danil_manager', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'danil@dior.com', 'Danil Manager', 'Store Manager'),
('sales_staff', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'sales@dior.com', 'Sales Staff', 'Sales Associate');

-- Insert categories (ID order: 1-4)
INSERT INTO categories (category_name, description, tax_rate) VALUES
('Handbags', 'Designer handbags and purses', 6.00),
('Fragrances', 'Perfumes and colognes', 6.00),
('Accessories', 'Fashion accessories and jewelry', 6.00),
('Ready-to-Wear', 'Designer clothing and apparel', 6.00);

-- Insert products (ID order: 1-15, properly sequenced)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
-- ID 1-5: Handbags (Category 1)
('DIOR-BAG-001', 'Lady Dior Medium - Black', 'Iconic cannage leather handbag', 1, 5500.00, 2750.00, 15, 5, 'Dior Paris'),
('DIOR-BAG-002', 'Dior Book Tote', 'Embroidered canvas tote bag', 1, 3200.00, 1600.00, 20, 5, 'Dior Paris'),
('DIOR-BAG-003', 'Dior Saddle Bag', 'Curved saddle-shaped bag', 1, 3900.00, 1950.00, 18, 5, 'Dior Paris'),
('DIOR-BAG-004', 'Dior Bobby Bag', 'Compact crossbody bag', 1, 2900.00, 1450.00, 25, 5, 'Dior Paris'),
('DIOR-BAG-005', 'Dior Caro Bag', 'Quilted leather bag', 1, 4200.00, 2100.00, 12, 5, 'Dior Paris'),

-- ID 6-10: Fragrances (Category 2)
('DIOR-PERF-001', 'Miss Dior Eau de Parfum 100ml', 'Floral fragrance for women', 2, 135.00, 65.00, 50, 10, 'Dior Beauty'),
('DIOR-PERF-002', 'J\'adore Eau de Parfum 100ml', 'Iconic womens fragrance', 2, 145.00, 70.00, 55, 10, 'Dior Beauty'),
('DIOR-PERF-003', 'Sauvage Eau de Toilette 100ml', 'Mens fragrance', 2, 120.00, 58.00, 60, 10, 'Dior Beauty'),
('DIOR-PERF-004', 'Dior Homme Intense 100ml', 'Woody mens fragrance', 2, 125.00, 60.00, 45, 10, 'Dior Beauty'),
('DIOR-PERF-005', 'Poison Girl Eau de Toilette 100ml', 'Fruity womens fragrance', 2, 110.00, 53.00, 48, 10, 'Dior Beauty'),

-- ID 11-13: Accessories (Category 3)
('DIOR-ACC-001', 'Dior Oblique Silk Scarf', 'Signature silk scarf', 3, 420.00, 210.00, 30, 10, 'Dior Paris'),
('DIOR-ACC-002', 'Dior Logo Belt', 'Leather belt with CD buckle', 3, 550.00, 275.00, 25, 8, 'Dior Paris'),
('DIOR-ACC-003', 'DiorSignature Sunglasses', 'Designer sunglasses', 3, 485.00, 242.00, 35, 10, 'Dior Paris'),

-- ID 14-15: Ready-to-Wear (Category 4)
('DIOR-RTW-001', 'Dior Silk Dress - Floral', 'Elegant silk dress', 4, 3800.00, 1900.00, 10, 3, 'Dior Paris'),
('DIOR-RTW-002', 'Dior Cashmere Sweater', 'Luxury cashmere sweater', 4, 1500.00, 750.00, 20, 5, 'Dior Paris');

-- Insert customers (ID order: 1-10)
INSERT INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points, last_purchase_date) VALUES
-- ID 1-2: VIP customers
('Sarah Johnson', 'sarah.j@email.com', '555-0101', 'VIP', 52000.00, 5200, '2025-11-01'),
('Michael Chen', 'michael.c@email.com', '555-0102', 'VIP', 45000.00, 4500, '2025-11-02'),

-- ID 3-4: Premium customers
('Emma Wilson', 'emma.w@email.com', '555-0103', 'Premium', 22000.00, 2200, '2025-10-28'),
('James Brown', 'james.b@email.com', '555-0104', 'Premium', 18000.00, 1800, '2025-11-05'),

-- ID 5-6: Regular customers
('Lisa Anderson', 'lisa.a@email.com', '555-0105', 'Regular', 10000.00, 1000, '2025-11-08'),
('David Lee', 'david.l@email.com', '555-0106', 'Regular', 8500.00, 850, '2025-11-10'),

-- ID 7-8: New customers
('Maria Garcia', 'maria.g@email.com', '555-0107', 'New', 1500.00, 150, '2025-09-22'),
('John Smith', 'john.s@email.com', '555-0108', 'New', 1200.00, 120, '2025-10-20'),

-- ID 9-10: At-Risk customers
('Patricia Taylor', 'patricia.t@email.com', '555-0109', 'At-Risk', 5000.00, 500, '2025-08-15'),
('Robert Martinez', 'robert.m@email.com', '555-0110', 'At-Risk', 4200.00, 420, '2025-07-20');

-- ═══════════════════════════════════════════════════════════════════
-- SALES DATA: 3 MONTHS (September, October, November 2025)
-- Total: 15 sales (5 per month)
-- ═══════════════════════════════════════════════════════════════════

-- ═══════════════════════════════════════════════════════════════════
-- SEPTEMBER 2025 - 5 Sales
-- ═══════════════════════════════════════════════════════════════════

-- Sale 1: September 5, 2025 - Customer 1 (Sarah Johnson) - VIP
-- Products: Lady Dior Bag (1) + Miss Dior Perfume (6)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-001', 1, 3, 5635.00, 0.00, 'NONE', 338.10, 5973.10, 'CARD', 6000.00, 26.90, 597, '2025-09-05 14:30:00');

SET @sale_id_1 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_1, 1, 1, 5500.00, 5500.00, 330.00, 5830.00),
(@sale_id_1, 6, 1, 135.00, 135.00, 8.10, 143.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 6;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(1, 'SALE', -1, 15, 14, 3, 'Sale #SALE-2025-001', '2025-09-05 14:30:00'),
(6, 'SALE', -1, 50, 49, 3, 'Sale #SALE-2025-001', '2025-09-05 14:30:00');

UPDATE customers SET total_purchases = total_purchases + 5973.10, loyalty_points = loyalty_points + 597, last_purchase_date = '2025-09-05' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 597, 'EARNED', @sale_id_1, 'Purchase on 2025-09-05');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-09-05 08:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-001 for customer Sarah Johnson', TRUE, '2025-09-05 14:30:00');

-- Sale 2: September 12, 2025 - Customer 3 (Emma Wilson) - Premium
-- Products: Dior Book Tote (2) + J'adore Perfume (7)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-002', 3, 2, 3345.00, 0.00, 'NONE', 200.70, 3545.70, 'CARD', 3545.70, 0.00, 355, '2025-09-12 11:15:00');

SET @sale_id_2 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_2, 2, 1, 3200.00, 3200.00, 192.00, 3392.00),
(@sale_id_2, 7, 1, 145.00, 145.00, 8.70, 153.70);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 2;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 7;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(2, 'SALE', -1, 20, 19, 2, 'Sale #SALE-2025-002', '2025-09-12 11:15:00'),
(7, 'SALE', -1, 55, 54, 2, 'Sale #SALE-2025-002', '2025-09-12 11:15:00');

UPDATE customers SET total_purchases = total_purchases + 3545.70, loyalty_points = loyalty_points + 355, last_purchase_date = '2025-09-12' WHERE customer_id = 3;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (3, 355, 'EARNED', @sale_id_2, 'Purchase on 2025-09-12');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-09-12 09:00:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-002 for customer Emma Wilson', TRUE, '2025-09-12 11:15:00');

-- Sale 3: September 18, 2025 - Customer 5 (Lisa Anderson) - Regular
-- Products: Dior Saddle Bag (3) + Silk Scarf (11)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-003', 5, 3, 4320.00, 0.00, 'NONE', 259.20, 4579.20, 'CARD', 4579.20, 0.00, 458, '2025-09-18 16:45:00');

SET @sale_id_3 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_3, 3, 1, 3900.00, 3900.00, 234.00, 4134.00),
(@sale_id_3, 11, 1, 420.00, 420.00, 25.20, 445.20);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 11;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(3, 'SALE', -1, 18, 17, 3, 'Sale #SALE-2025-003', '2025-09-18 16:45:00'),
(11, 'SALE', -1, 30, 29, 3, 'Sale #SALE-2025-003', '2025-09-18 16:45:00');

UPDATE customers SET total_purchases = total_purchases + 4579.20, loyalty_points = loyalty_points + 458, last_purchase_date = '2025-09-18' WHERE customer_id = 5;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (5, 458, 'EARNED', @sale_id_3, 'Purchase on 2025-09-18');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-09-18 14:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-003 for customer Lisa Anderson', TRUE, '2025-09-18 16:45:00');

-- Sale 4: September 22, 2025 - Customer 7 (Maria Garcia) - New
-- Products: Dior Bobby Bag (4) + Sauvage Perfume (8)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-004', 7, 2, 3020.00, 0.00, 'NONE', 181.20, 3201.20, 'CASH', 3300.00, 98.80, 320, '2025-09-22 10:20:00');

SET @sale_id_4 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_4, 4, 1, 2900.00, 2900.00, 174.00, 3074.00),
(@sale_id_4, 8, 1, 120.00, 120.00, 7.20, 127.20);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 4;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 8;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(4, 'SALE', -1, 25, 24, 2, 'Sale #SALE-2025-004', '2025-09-22 10:20:00'),
(8, 'SALE', -1, 60, 59, 2, 'Sale #SALE-2025-004', '2025-09-22 10:20:00');

UPDATE customers SET total_purchases = total_purchases + 3201.20, loyalty_points = loyalty_points + 320, last_purchase_date = '2025-09-22' WHERE customer_id = 7;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (7, 320, 'EARNED', @sale_id_4, 'Purchase on 2025-09-22');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-09-22 08:30:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-004 for customer Maria Garcia', TRUE, '2025-09-22 10:20:00');

-- Sale 5: September 28, 2025 - Customer 2 (Michael Chen) - VIP
-- Products: Dior Caro Bag (5) + Dior Logo Belt (12) + Sunglasses (13)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-005', 2, 3, 5235.00, 0.00, 'NONE', 314.10, 5549.10, 'CARD', 5549.10, 0.00, 555, '2025-09-28 15:30:00');

SET @sale_id_5 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_5, 5, 1, 4200.00, 4200.00, 252.00, 4452.00),
(@sale_id_5, 12, 1, 550.00, 550.00, 33.00, 583.00),
(@sale_id_5, 13, 1, 485.00, 485.00, 29.10, 514.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 5;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 12;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 13;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(5, 'SALE', -1, 12, 11, 3, 'Sale #SALE-2025-005', '2025-09-28 15:30:00'),
(12, 'SALE', -1, 25, 24, 3, 'Sale #SALE-2025-005', '2025-09-28 15:30:00'),
(13, 'SALE', -1, 35, 34, 3, 'Sale #SALE-2025-005', '2025-09-28 15:30:00');

UPDATE customers SET total_purchases = total_purchases + 5549.10, loyalty_points = loyalty_points + 555, last_purchase_date = '2025-09-28' WHERE customer_id = 2;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (2, 555, 'EARNED', @sale_id_5, 'Purchase on 2025-09-28');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-09-28 13:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-005 for customer Michael Chen', TRUE, '2025-09-28 15:30:00');

-- ═══════════════════════════════════════════════════════════════════
-- OCTOBER 2025 - 5 Sales
-- ═══════════════════════════════════════════════════════════════════

-- Sale 6: October 3, 2025 - Customer 4 (James Brown) - Premium
-- Products: Dior Homme Intense (9) + Poison Girl (10) + Silk Scarf (11)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-006', 4, 2, 1055.00, 0.00, 'NONE', 63.30, 1118.30, 'MOBILE', 1118.30, 0.00, 112, '2025-10-03 13:20:00');

SET @sale_id_6 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_6, 9, 1, 125.00, 125.00, 7.50, 132.50),
(@sale_id_6, 10, 1, 110.00, 110.00, 6.60, 116.60),
(@sale_id_6, 11, 1, 420.00, 420.00, 25.20, 445.20);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 9;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 10;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 11;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(9, 'SALE', -1, 45, 44, 2, 'Sale #SALE-2025-006', '2025-10-03 13:20:00'),
(10, 'SALE', -1, 48, 47, 2, 'Sale #SALE-2025-006', '2025-10-03 13:20:00'),
(11, 'SALE', -1, 29, 28, 2, 'Sale #SALE-2025-006', '2025-10-03 13:20:00');

UPDATE customers SET total_purchases = total_purchases + 1118.30, loyalty_points = loyalty_points + 112, last_purchase_date = '2025-10-03' WHERE customer_id = 4;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (4, 112, 'EARNED', @sale_id_6, 'Purchase on 2025-10-03');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-10-03 10:00:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-006 for customer James Brown', TRUE, '2025-10-03 13:20:00');

-- Sale 7: October 10, 2025 - Customer 1 (Sarah Johnson) - VIP
-- Products: Dior Silk Dress (14) + Cashmere Sweater (15)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-007', 1, 3, 5300.00, 0.00, 'NONE', 318.00, 5618.00, 'CARD', 5618.00, 0.00, 562, '2025-10-10 14:15:00');

SET @sale_id_7 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_7, 14, 1, 3800.00, 3800.00, 228.00, 4028.00),
(@sale_id_7, 15, 1, 1500.00, 1500.00, 90.00, 1590.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 14;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 15;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(14, 'SALE', -1, 10, 9, 3, 'Sale #SALE-2025-007', '2025-10-10 14:15:00'),
(15, 'SALE', -1, 20, 19, 3, 'Sale #SALE-2025-007', '2025-10-10 14:15:00');

UPDATE customers SET total_purchases = total_purchases + 5618.00, loyalty_points = loyalty_points + 562, last_purchase_date = '2025-10-10' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 562, 'EARNED', @sale_id_7, 'Purchase on 2025-10-10');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-10-10 11:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-007 for customer Sarah Johnson', TRUE, '2025-10-10 14:15:00');

-- Sale 8: October 15, 2025 - Customer 6 (David Lee) - Regular
-- Products: Dior Book Tote (2) + Miss Dior Perfume (6)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-008', 6, 2, 3335.00, 0.00, 'NONE', 200.10, 3535.10, 'CARD', 3535.10, 0.00, 354, '2025-10-15 11:45:00');

SET @sale_id_8 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_8, 2, 1, 3200.00, 3200.00, 192.00, 3392.00),
(@sale_id_8, 6, 1, 135.00, 135.00, 8.10, 143.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 2;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 6;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(2, 'SALE', -1, 19, 18, 2, 'Sale #SALE-2025-008', '2025-10-15 11:45:00'),
(6, 'SALE', -1, 49, 48, 2, 'Sale #SALE-2025-008', '2025-10-15 11:45:00');

UPDATE customers SET total_purchases = total_purchases + 3535.10, loyalty_points = loyalty_points + 354, last_purchase_date = '2025-10-15' WHERE customer_id = 6;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (6, 354, 'EARNED', @sale_id_8, 'Purchase on 2025-10-15');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-10-15 09:00:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-008 for customer David Lee', TRUE, '2025-10-15 11:45:00');

-- Sale 9: October 20, 2025 - Customer 8 (John Smith) - New
-- Products: Dior Bobby Bag (4) + J'adore Perfume (7) + Belt (12)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-009', 8, 3, 3595.00, 0.00, 'NONE', 215.70, 3810.70, 'CASH', 4000.00, 189.30, 381, '2025-10-20 16:30:00');

SET @sale_id_9 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_9, 4, 1, 2900.00, 2900.00, 174.00, 3074.00),
(@sale_id_9, 7, 1, 145.00, 145.00, 8.70, 153.70),
(@sale_id_9, 12, 1, 550.00, 550.00, 33.00, 583.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 4;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 7;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 12;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(4, 'SALE', -1, 24, 23, 3, 'Sale #SALE-2025-009', '2025-10-20 16:30:00'),
(7, 'SALE', -1, 54, 53, 3, 'Sale #SALE-2025-009', '2025-10-20 16:30:00'),
(12, 'SALE', -1, 24, 23, 3, 'Sale #SALE-2025-009', '2025-10-20 16:30:00');

UPDATE customers SET total_purchases = total_purchases + 3810.70, loyalty_points = loyalty_points + 381, last_purchase_date = '2025-10-20' WHERE customer_id = 8;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (8, 381, 'EARNED', @sale_id_9, 'Purchase on 2025-10-20');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-10-20 14:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-009 for customer John Smith', TRUE, '2025-10-20 16:30:00');

-- Sale 10: October 28, 2025 - Customer 3 (Emma Wilson) - Premium
-- Products: Dior Saddle Bag (3) + Sunglasses (13)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-010', 3, 2, 4385.00, 0.00, 'NONE', 263.10, 4648.10, 'CARD', 4648.10, 0.00, 465, '2025-10-28 12:00:00');

SET @sale_id_10 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_10, 3, 1, 3900.00, 3900.00, 234.00, 4134.00),
(@sale_id_10, 13, 1, 485.00, 485.00, 29.10, 514.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 13;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(3, 'SALE', -1, 17, 16, 2, 'Sale #SALE-2025-010', '2025-10-28 12:00:00'),
(13, 'SALE', -1, 34, 33, 2, 'Sale #SALE-2025-010', '2025-10-28 12:00:00');

UPDATE customers SET total_purchases = total_purchases + 4648.10, loyalty_points = loyalty_points + 465, last_purchase_date = '2025-10-28' WHERE customer_id = 3;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (3, 465, 'EARNED', @sale_id_10, 'Purchase on 2025-10-28');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-10-28 09:30:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-010 for customer Emma Wilson', TRUE, '2025-10-28 12:00:00');

-- ═══════════════════════════════════════════════════════════════════
-- NOVEMBER 2025 - 5 Sales
-- ═══════════════════════════════════════════════════════════════════

-- Sale 11: November 2, 2025 - Customer 2 (Michael Chen) - VIP
-- Products: Lady Dior Bag (1) + Dior Caro Bag (5)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-011', 2, 3, 9700.00, 0.00, 'NONE', 582.00, 10282.00, 'CARD', 10282.00, 0.00, 1028, '2025-11-02 15:20:00');

SET @sale_id_11 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_11, 1, 1, 5500.00, 5500.00, 330.00, 5830.00),
(@sale_id_11, 5, 1, 4200.00, 4200.00, 252.00, 4452.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 1;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 5;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(1, 'SALE', -1, 14, 13, 3, 'Sale #SALE-2025-011', '2025-11-02 15:20:00'),
(5, 'SALE', -1, 11, 10, 3, 'Sale #SALE-2025-011', '2025-11-02 15:20:00');

UPDATE customers SET total_purchases = total_purchases + 10282.00, loyalty_points = loyalty_points + 1028, last_purchase_date = '2025-11-02' WHERE customer_id = 2;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (2, 1028, 'EARNED', @sale_id_11, 'Purchase on 2025-11-02');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-11-02 12:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-011 for customer Michael Chen', TRUE, '2025-11-02 15:20:00');

-- Sale 12: November 8, 2025 - Customer 5 (Lisa Anderson) - Regular
-- Products: Dior Book Tote (2) + Sauvage Perfume (8) + Scarf (11)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-012', 5, 2, 3740.00, 0.00, 'NONE', 224.40, 3964.40, 'CARD', 3964.40, 0.00, 396, '2025-11-08 10:30:00');

SET @sale_id_12 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_12, 2, 1, 3200.00, 3200.00, 192.00, 3392.00),
(@sale_id_12, 8, 1, 120.00, 120.00, 7.20, 127.20),
(@sale_id_12, 11, 1, 420.00, 420.00, 25.20, 445.20);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 2;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 8;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 11;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(2, 'SALE', -1, 18, 17, 2, 'Sale #SALE-2025-012', '2025-11-08 10:30:00'),
(8, 'SALE', -1, 59, 58, 2, 'Sale #SALE-2025-012', '2025-11-08 10:30:00'),
(11, 'SALE', -1, 28, 27, 2, 'Sale #SALE-2025-012', '2025-11-08 10:30:00');

UPDATE customers SET total_purchases = total_purchases + 3964.40, loyalty_points = loyalty_points + 396, last_purchase_date = '2025-11-08' WHERE customer_id = 5;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (5, 396, 'EARNED', @sale_id_12, 'Purchase on 2025-11-08');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-11-08 08:00:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-012 for customer Lisa Anderson', TRUE, '2025-11-08 10:30:00');

-- Sale 13: November 1, 2025 - Customer 1 (Sarah Johnson) - VIP
-- Products: Dior Silk Dress (14) + Miss Dior Perfume (6) + Belt (12)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-013', 1, 3, 4875.00, 0.00, 'NONE', 292.50, 5167.50, 'CARD', 5167.50, 0.00, 517, '2025-11-01 14:00:00');

SET @sale_id_13 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_13, 14, 1, 3800.00, 3800.00, 228.00, 4028.00),
(@sale_id_13, 6, 1, 135.00, 135.00, 8.10, 143.10),
(@sale_id_13, 12, 1, 550.00, 550.00, 33.00, 583.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 14;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 6;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 12;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(14, 'SALE', -1, 9, 8, 3, 'Sale #SALE-2025-013', '2025-11-01 14:00:00'),
(6, 'SALE', -1, 48, 47, 3, 'Sale #SALE-2025-013', '2025-11-01 14:00:00'),
(12, 'SALE', -1, 23, 22, 3, 'Sale #SALE-2025-013', '2025-11-01 14:00:00');

UPDATE customers SET total_purchases = total_purchases + 5167.50, loyalty_points = loyalty_points + 517, last_purchase_date = '2025-11-01' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 517, 'EARNED', @sale_id_13, 'Purchase on 2025-11-01');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-11-01 10:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-013 for customer Sarah Johnson', TRUE, '2025-11-01 14:00:00');

-- Sale 14: November 5, 2025 - Customer 4 (James Brown) - Premium
-- Products: Dior Saddle Bag (3) + J'adore Perfume (7) + Sunglasses (13)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-014', 4, 2, 4530.00, 0.00, 'NONE', 271.80, 4801.80, 'MOBILE', 4801.80, 0.00, 480, '2025-11-05 11:15:00');

SET @sale_id_14 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_14, 3, 1, 3900.00, 3900.00, 234.00, 4134.00),
(@sale_id_14, 7, 1, 145.00, 145.00, 8.70, 153.70),
(@sale_id_14, 13, 1, 485.00, 485.00, 29.10, 514.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 7;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 13;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(3, 'SALE', -1, 16, 15, 2, 'Sale #SALE-2025-014', '2025-11-05 11:15:00'),
(7, 'SALE', -1, 53, 52, 2, 'Sale #SALE-2025-014', '2025-11-05 11:15:00'),
(13, 'SALE', -1, 33, 32, 2, 'Sale #SALE-2025-014', '2025-11-05 11:15:00');

UPDATE customers SET total_purchases = total_purchases + 4801.80, loyalty_points = loyalty_points + 480, last_purchase_date = '2025-11-05' WHERE customer_id = 4;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (4, 480, 'EARNED', @sale_id_14, 'Purchase on 2025-11-05');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(2, 'danil_manager', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-11-05 08:30:00'),
(2, 'danil_manager', 'CREATE_SALE', 'Created sale SALE-2025-014 for customer James Brown', TRUE, '2025-11-05 11:15:00');

-- Sale 15: November 10, 2025 - Customer 6 (David Lee) - Regular
-- Products: Dior Bobby Bag (4) + Cashmere Sweater (15) + Dior Homme Intense (9)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-015', 6, 3, 4525.00, 0.00, 'NONE', 271.50, 4796.50, 'CARD', 4796.50, 0.00, 480, '2025-11-10 13:45:00');

SET @sale_id_15 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_15, 4, 1, 2900.00, 2900.00, 174.00, 3074.00),
(@sale_id_15, 15, 1, 1500.00, 1500.00, 90.00, 1590.00),
(@sale_id_15, 9, 1, 125.00, 125.00, 7.50, 132.50);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 4;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 15;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 9;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(4, 'SALE', -1, 23, 22, 3, 'Sale #SALE-2025-015', '2025-11-10 13:45:00'),
(15, 'SALE', -1, 19, 18, 3, 'Sale #SALE-2025-015', '2025-11-10 13:45:00'),
(9, 'SALE', -1, 44, 43, 3, 'Sale #SALE-2025-015', '2025-11-10 13:45:00');

UPDATE customers SET total_purchases = total_purchases + 4796.50, loyalty_points = loyalty_points + 480, last_purchase_date = '2025-11-10' WHERE customer_id = 6;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (6, 480, 'EARNED', @sale_id_15, 'Purchase on 2025-11-10');
INSERT INTO activity_logs (user_id, username, activity_type, description, success, created_at) VALUES 
(3, 'sales_staff', 'LOGIN_SUCCESS', 'User logged in successfully', TRUE, '2025-11-10 11:00:00'),
(3, 'sales_staff', 'CREATE_SALE', 'Created sale SALE-2025-015 for customer David Lee', TRUE, '2025-11-10 13:45:00');

-- ═══════════════════════════════════════════════════════════════════
-- PART 3: CREATE VIEWS FOR REPORTS
-- ═══════════════════════════════════════════════════════════════════

-- Low stock products view
CREATE OR REPLACE VIEW low_stock_products AS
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

-- Product performance view
CREATE OR REPLACE VIEW product_performance AS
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

-- Employee performance view
CREATE OR REPLACE VIEW employee_performance AS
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

-- ═══════════════════════════════════════════════════════════════════
-- VERIFICATION AND SUCCESS MESSAGE
-- ═══════════════════════════════════════════════════════════════════

SELECT '[OK] DATABASE SETUP COMPLETE - 3 MONTHS TEST DATA!' as status;
SELECT '' as blank1;
SELECT '=== DATABASE SUMMARY ===' as summary;
SELECT CONCAT('Tables: 10 (optimized schema)') as tables;
SELECT CONCAT('Products: ', COUNT(*), ' items (ID 1-15 in sequence)') as products FROM products;
SELECT CONCAT('Customers: ', COUNT(*), ' (ID 1-10 in sequence)') as customers FROM customers;
SELECT CONCAT('Sales Period: September - November 2025') as period;
SELECT CONCAT('Total Sales: ', COUNT(*), ' transactions (5 per month)') as sales FROM sales;
SELECT CONCAT('September Revenue: $', FORMAT(SUM(total_amount), 2)) as sep_rev FROM sales WHERE MONTH(created_at) = 9;
SELECT CONCAT('October Revenue: $', FORMAT(SUM(total_amount), 2)) as oct_rev FROM sales WHERE MONTH(created_at) = 10;
SELECT CONCAT('November Revenue: $', FORMAT(SUM(total_amount), 2)) as nov_rev FROM sales WHERE MONTH(created_at) = 11;
SELECT CONCAT('Total Revenue: $', FORMAT(SUM(total_amount), 2)) as total_revenue FROM sales;
SELECT '' as blank2;
SELECT '=== READY TO USE ===' as ready;
SELECT 'Login: superadmin / Admin@123' as login;
SELECT 'All IDs in proper sequence (1, 2, 3...)' as id_order;
SELECT 'Monthly reports ready for testing!' as reports;
SELECT 'Colorful UI enabled!' as ui_status;
