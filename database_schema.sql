-- ============================================
-- Designer Retail Management System Database
-- ============================================

-- Create Database
CREATE DATABASE IF NOT EXISTS designer_retail_db;
USE designer_retail_db;

-- ============================================
-- User Management Tables
-- ============================================

-- Users Table
CREATE TABLE IF NOT EXISTS users (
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

-- Activity Logs Table
CREATE TABLE IF NOT EXISTS activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    activity_type VARCHAR(50) NOT NULL,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_activity_type (activity_type),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Login Attempts Table (for security)
CREATE TABLE IF NOT EXISTS login_attempts (
    attempt_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    ip_address VARCHAR(45),
    success BOOLEAN NOT NULL,
    attempt_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_attempt_time (attempt_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Product and Inventory Tables
-- ============================================

-- Categories Table
CREATE TABLE IF NOT EXISTS categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_category_name (category_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Products Table
CREATE TABLE IF NOT EXISTS products (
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

-- Inventory Transactions Table
CREATE TABLE IF NOT EXISTS inventory_transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    transaction_type ENUM('SALE', 'RESTOCK', 'ADJUSTMENT', 'AUDIT', 'RETURN') NOT NULL,
    quantity INT NOT NULL,
    previous_quantity INT NOT NULL,
    new_quantity INT NOT NULL,
    user_id INT NOT NULL,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_product_id (product_id),
    INDEX idx_transaction_type (transaction_type),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Customer Management Tables
-- ============================================

-- Customers Table
CREATE TABLE IF NOT EXISTS customers (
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

-- ============================================
-- Sales Tables
-- ============================================

-- Sales Table
CREATE TABLE IF NOT EXISTS sales (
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

-- Sale Items Table
CREATE TABLE IF NOT EXISTS sale_items (
    sale_item_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    tax_amount DECIMAL(10,2) DEFAULT 0.00,
    total DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    INDEX idx_sale_id (sale_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Discount and Coupon Tables
-- ============================================

-- Coupons Table
CREATE TABLE IF NOT EXISTS coupons (
    coupon_id INT AUTO_INCREMENT PRIMARY KEY,
    coupon_code VARCHAR(50) UNIQUE NOT NULL,
    discount_type ENUM('PERCENTAGE', 'FIXED') NOT NULL,
    discount_value DECIMAL(10,2) NOT NULL,
    min_purchase_amount DECIMAL(10,2) DEFAULT 0.00,
    max_discount_amount DECIMAL(10,2) NULL,
    valid_from DATE NOT NULL,
    valid_until DATE NOT NULL,
    usage_limit INT DEFAULT NULL,
    times_used INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_coupon_code (coupon_code),
    INDEX idx_is_active (is_active),
    INDEX idx_valid_dates (valid_from, valid_until)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- Reporting Views
-- ============================================

-- Sales Summary View
CREATE OR REPLACE VIEW sales_summary AS
SELECT 
    DATE(s.created_at) as sale_date,
    COUNT(s.sale_id) as total_sales,
    SUM(s.total_amount) as total_revenue,
    SUM(s.discount_amount) as total_discounts,
    SUM(s.tax_amount) as total_tax,
    AVG(s.total_amount) as average_sale
FROM sales s
WHERE s.sale_status = 'COMPLETED'
GROUP BY DATE(s.created_at);

-- Low Stock Products View
CREATE OR REPLACE VIEW low_stock_products AS
SELECT 
    p.product_id,
    p.barcode,
    p.product_name,
    c.category_name,
    p.stock_quantity,
    p.reorder_level,
    p.supplier
FROM products p
LEFT JOIN categories c ON p.category_id = c.category_id
WHERE p.stock_quantity <= p.reorder_level AND p.is_active = TRUE;

-- Employee Performance View
CREATE OR REPLACE VIEW employee_performance AS
SELECT 
    u.user_id,
    u.username,
    u.full_name,
    u.role,
    COUNT(s.sale_id) as total_sales,
    SUM(s.total_amount) as total_revenue,
    AVG(s.total_amount) as average_sale_value
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id
WHERE u.role IN ('Sales Associate', 'Store Manager', 'Admin')
GROUP BY u.user_id, u.username, u.full_name, u.role;

-- ============================================
-- Initial Data Setup
-- ============================================

-- Insert Default Superadmin (password: Admin@123)
-- Password hash is SHA-256 of "Admin@123"
INSERT INTO users (username, password_hash, email, full_name, role, is_active, two_factor_enabled) 
VALUES (
    'superadmin',
    '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918',
    'superadmin@designerretail.com',
    'System Administrator',
    'Superadmin',
    TRUE,
    FALSE
) ON DUPLICATE KEY UPDATE username=username;

-- Insert Sample Categories
INSERT INTO categories (category_name, description, tax_rate) VALUES
('Clothing', 'Designer clothing and apparel', 8.00),
('Accessories', 'Fashion accessories', 8.00),
('Footwear', 'Designer shoes and footwear', 8.00),
('Bags', 'Designer bags and luggage', 8.00),
('Jewelry', 'Designer jewelry and watches', 10.00)
ON DUPLICATE KEY UPDATE category_name=category_name;

-- Insert Sample Products
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('8901234567890', 'Designer Dress - Black', 'Elegant black evening dress', 1, 299.99, 150.00, 25, 10, 'Fashion House Inc.'),
('8901234567891', 'Leather Handbag - Brown', 'Premium leather handbag', 4, 499.99, 250.00, 15, 5, 'Luxury Goods Ltd.'),
('8901234567892', 'Designer Sunglasses', 'UV protection sunglasses', 2, 199.99, 100.00, 50, 15, 'Eyewear Pro'),
('8901234567893', 'High Heel Shoes - Red', 'Italian leather high heels', 3, 399.99, 200.00, 20, 8, 'Shoe Masters'),
('8901234567894', 'Gold Necklace', '18K gold necklace', 5, 1299.99, 800.00, 10, 5, 'Jewelry Crafters')
ON DUPLICATE KEY UPDATE barcode=barcode;

-- Insert Sample Coupons
INSERT INTO coupons (coupon_code, discount_type, discount_value, min_purchase_amount, valid_from, valid_until, usage_limit) VALUES
('WELCOME10', 'PERCENTAGE', 10.00, 100.00, '2025-01-01', '2025-12-31', NULL),
('SAVE50', 'FIXED', 50.00, 200.00, '2025-01-01', '2025-12-31', 100),
('VIP20', 'PERCENTAGE', 20.00, 500.00, '2025-01-01', '2025-12-31', 50)
ON DUPLICATE KEY UPDATE coupon_code=coupon_code;

-- ============================================
-- Stored Procedures
-- ============================================

DELIMITER //

-- Procedure to update product stock
CREATE PROCEDURE IF NOT EXISTS update_product_stock(
    IN p_product_id INT,
    IN p_quantity_change INT,
    IN p_transaction_type VARCHAR(20),
    IN p_user_id INT,
    IN p_notes TEXT
)
BEGIN
    DECLARE v_current_stock INT;
    DECLARE v_new_stock INT;
    
    -- Get current stock
    SELECT stock_quantity INTO v_current_stock
    FROM products
    WHERE product_id = p_product_id;
    
    -- Calculate new stock
    SET v_new_stock = v_current_stock + p_quantity_change;
    
    -- Prevent negative stock
    IF v_new_stock < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock cannot be negative';
    END IF;
    
    -- Update stock
    UPDATE products
    SET stock_quantity = v_new_stock
    WHERE product_id = p_product_id;
    
    -- Log transaction
    INSERT INTO inventory_transactions (
        product_id, transaction_type, quantity, 
        previous_quantity, new_quantity, user_id, notes
    ) VALUES (
        p_product_id, p_transaction_type, p_quantity_change,
        v_current_stock, v_new_stock, p_user_id, p_notes
    );
END //

DELIMITER ;
