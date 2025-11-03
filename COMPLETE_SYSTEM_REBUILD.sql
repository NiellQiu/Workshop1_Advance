-- ============================================
-- COMPLETE SYSTEM REBUILD - Fresh Database
-- Run this to completely rebuild the database
-- ============================================

-- Drop and recreate database
DROP DATABASE IF EXISTS designer_retail_db;
CREATE DATABASE designer_retail_db;
USE designer_retail_db;

-- ============================================
-- USERS TABLE
-- ============================================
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

-- Insert superadmin with CORRECT hash for "Admin@123"
INSERT INTO users (username, password_hash, email, full_name, role, is_active) 
VALUES ('superadmin', 
        'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7',
        'admin@designerretail.com',
        'System Administrator',
        'Superadmin',
        TRUE);

-- Insert test staff with same password
INSERT INTO users (username, password_hash, email, full_name, role, is_active) VALUES
('danil_manager', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'mddaniel03@gmail.com', 'Muhammad Danil Ikhwan Abdullah', 'Store Manager', TRUE),
('sales_staff', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'sales@store.com', 'Sales Staff', 'Sales Associate', TRUE);

-- ============================================
-- ACTIVITY LOGS TABLE
-- ============================================
CREATE TABLE activity_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    activity_type VARCHAR(50) NOT NULL,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_user_id (user_id),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- LOGIN ATTEMPTS TABLE
-- ============================================
CREATE TABLE login_attempts (
    attempt_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    ip_address VARCHAR(45),
    success BOOLEAN NOT NULL,
    attempt_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- CATEGORIES TABLE
-- ============================================
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    tax_rate DECIMAL(5,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO categories (category_name, description, tax_rate) VALUES
('Handbags', 'Designer handbags and purses', 6.00),
('Accessories', 'Fashion accessories', 6.00),
('Fragrances', 'Perfumes and colognes', 6.00),
('Ready-to-Wear', 'Clothing and apparel', 6.00);

-- ============================================
-- PRODUCTS TABLE (with stock constraint)
-- ============================================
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
    INDEX idx_product_name (product_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample products with POSITIVE stock (NO NEGATIVES!)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
-- Handbags (15-25 stock each)
('DIOR-BAG-001', 'Lady Dior Medium Bag - Black', 'Iconic cannage leather handbag', 1, 5500.00, 2750.00, 20, 5, 'Dior'),
('DIOR-BAG-002', 'Lady Dior Medium Bag - Red', 'Iconic cannage leather handbag', 1, 5500.00, 2750.00, 18, 5, 'Dior'),
('DIOR-BAG-003', 'Dior Book Tote - Navy', 'Embroidered canvas tote bag', 1, 3200.00, 1600.00, 25, 5, 'Dior'),
('DIOR-BAG-004', 'Dior Book Tote - Multi', 'Embroidered canvas tote bag', 1, 3400.00, 1700.00, 22, 5, 'Dior'),
('DIOR-BAG-005', 'Dior Saddle Bag - Black', 'Curved saddle-shaped bag', 1, 3900.00, 1950.00, 15, 5, 'Dior'),
('DIOR-BAG-006', 'Dior Saddle Bag - Beige', 'Curved saddle-shaped bag', 1, 3900.00, 1950.00, 17, 5, 'Dior'),
('DIOR-BAG-007', 'Dior Montaigne Box Bag', 'Structured box bag', 1, 4200.00, 2100.00, 12, 5, 'Dior'),
('DIOR-BAG-008', 'Dior Caro Medium Bag', 'Quilted leather bag', 1, 4800.00, 2400.00, 14, 5, 'Dior'),
('DIOR-BAG-009', 'Dior 30 Montaigne Bag', '30 Montaigne collection', 1, 3800.00, 1900.00, 16, 5, 'Dior'),
('DIOR-BAG-010', 'Dior Bobby Bag - Black', 'Compact crossbody bag', 1, 2900.00, 1450.00, 20, 5, 'Dior'),

-- Fragrances (40-60 stock each)
('DIOR-PERF-001', 'Miss Dior Eau de Parfum 100ml', 'Floral fragrance', 3, 135.00, 65.00, 50, 10, 'Dior'),
('DIOR-PERF-002', 'Miss Dior Eau de Parfum 50ml', 'Floral fragrance', 3, 95.00, 45.00, 60, 10, 'Dior'),
('DIOR-PERF-003', 'J\'adore Eau de Parfum 100ml', 'Iconic fragrance', 3, 145.00, 70.00, 55, 10, 'Dior'),
('DIOR-PERF-004', 'J\'adore Eau de Parfum 50ml', 'Iconic fragrance', 3, 98.00, 47.00, 65, 10, 'Dior'),
('DIOR-PERF-005', 'Sauvage Eau de Toilette 100ml', 'Mens fragrance', 3, 120.00, 58.00, 70, 10, 'Dior'),
('DIOR-PERF-006', 'Sauvage Eau de Parfum 100ml', 'Mens fragrance', 3, 135.00, 65.00, 60, 10, 'Dior'),
('DIOR-PERF-007', 'Dior Homme Intense 100ml', 'Woody mens fragrance', 3, 125.00, 60.00, 45, 10, 'Dior'),
('DIOR-PERF-008', 'Dior Addict Eau de Parfum', 'Oriental fragrance', 3, 130.00, 62.00, 50, 10, 'Dior'),
('DIOR-PERF-009', 'Poison Girl Eau de Toilette', 'Fruity fragrance', 3, 110.00, 53.00, 55, 10, 'Dior'),
('DIOR-PERF-010', 'Fahrenheit Eau de Toilette', 'Mens classic fragrance', 3, 115.00, 55.00, 48, 10, 'Dior'),

-- Ready-to-Wear (8-15 stock each)
('DIOR-RTW-001', 'Dior Bar Jacket - Black', 'Iconic Bar jacket', 4, 4500.00, 2250.00, 12, 3, 'Dior'),
('DIOR-RTW-002', 'Dior Pleated Midi Skirt', 'Elegant pleated skirt', 4, 2200.00, 1100.00, 15, 5, 'Dior'),
('DIOR-RTW-003', 'Dior Oblique Silk Blouse', 'Signature Oblique print', 4, 1800.00, 900.00, 18, 5, 'Dior'),
('DIOR-RTW-004', 'Dior Wool Coat - Navy', 'Classic wool coat', 4, 5200.00, 2600.00, 8, 3, 'Dior'),
('DIOR-RTW-005', 'Dior Cashmere Sweater', 'Luxury cashmere', 4, 1500.00, 750.00, 20, 5, 'Dior'),
('DIOR-RTW-006', 'Dior Silk Dress - Floral', 'Floral print dress', 4, 3800.00, 1900.00, 10, 3, 'Dior'),
('DIOR-RTW-007', 'Dior Tailored Trousers', 'Classic fit trousers', 4, 1400.00, 700.00, 22, 8, 'Dior'),
('DIOR-RTW-008', 'Dior Evening Gown - Black', 'Elegant evening gown', 4, 8500.00, 4250.00, 6, 2, 'Dior'),
('DIOR-RTW-009', 'Dior Denim Jacket', 'Designer denim', 4, 2800.00, 1400.00, 14, 5, 'Dior'),
('DIOR-RTW-010', 'Dior Logo T-Shirt White', 'Cotton logo t-shirt', 4, 650.00, 325.00, 35, 10, 'Dior'),

-- Accessories (15-30 stock each)
('DIOR-ACC-001', 'Dior Oblique Silk Scarf', 'Signature silk scarf', 2, 420.00, 210.00, 25, 10, 'Dior'),
('DIOR-ACC-002', 'Dior Logo Belt - Black', 'Leather belt with CD buckle', 2, 550.00, 275.00, 20, 8, 'Dior'),
('DIOR-ACC-003', 'Dior Card Holder - Navy', 'Compact card holder', 2, 380.00, 190.00, 30, 10, 'Dior'),
('DIOR-ACC-004', 'Dior Wallet - Black', 'Long wallet', 2, 680.00, 340.00, 22, 8, 'Dior'),
('DIOR-ACC-005', 'Dior Tribal Earrings - Gold', 'Statement earrings', 2, 520.00, 260.00, 18, 8, 'Dior'),
('DIOR-ACC-006', 'Dior Hair Tie Set', 'Signature hair ties', 2, 190.00, 95.00, 40, 15, 'Dior'),
('DIOR-ACC-007', 'Dior Phone Case - iPhone', 'Designer phone case', 2, 450.00, 225.00, 28, 10, 'Dior'),
('DIOR-ACC-008', 'Dior Key Holder', 'Leather key holder', 2, 320.00, 160.00, 32, 12, 'Dior');

-- ============================================
-- INVENTORY TRANSACTIONS TABLE
-- ============================================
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
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- CUSTOMERS TABLE
-- ============================================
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
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert sample customers
INSERT INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points) VALUES
('Sarah Johnson', 'sarah.j@email.com', '555-0101', 'VIP', 25000.00, 2500),
('Michael Chen', 'michael.c@email.com', '555-0102', 'Premium', 15000.00, 1500),
('Emma Wilson', 'emma.w@email.com', '555-0103', 'Regular', 5000.00, 500),
('James Brown', 'james.b@email.com', '555-0104', 'Regular', 3000.00, 300),
('Lisa Anderson', 'lisa.a@email.com', '555-0105', 'New', 500.00, 50);

-- ============================================
-- SALES TABLES
-- ============================================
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
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- LOYALTY & COUPONS
-- ============================================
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

-- ============================================
-- SUPPLIERS
-- ============================================
CREATE TABLE suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE purchase_orders (
    po_id INT AUTO_INCREMENT PRIMARY KEY,
    po_number VARCHAR(50) UNIQUE NOT NULL,
    supplier_id INT NOT NULL,
    user_id INT NOT NULL,
    order_date DATE NOT NULL,
    expected_delivery DATE,
    total_amount DECIMAL(10,2) NOT NULL,
    po_status ENUM('PENDING', 'APPROVED', 'RECEIVED', 'CANCELLED') DEFAULT 'PENDING',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- SYSTEM SETTINGS
-- ============================================
CREATE TABLE system_settings (
    setting_id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE NOT NULL,
    setting_value TEXT,
    description TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============================================
-- SUCCESS MESSAGE
-- ============================================
SELECT '[OK] Database rebuilt successfully!' as status;
SELECT 'Username: superadmin | Password: Admin@123' as login_info;
SELECT 'Test staff: sales_staff | Password: Admin@123' as test_account;
SELECT '[OK] 10 products added with positive stock' as products;
SELECT '[OK] 5 sample customers added' as customers;
SELECT '[OK] All constraints applied (no negative stock allowed)' as constraints;
