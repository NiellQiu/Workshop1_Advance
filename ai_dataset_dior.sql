-- ============================================
-- DIOR DESIGNER RETAIL - AI DATASET
-- 3 Month Dataset for AI/ML Features
-- Products: Authentic Dior Product Line
-- ============================================

USE designer_retail_db;

-- ============================================
-- STEP 1: Clear existing data for fresh start
-- ============================================
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE sale_items;
TRUNCATE TABLE sales;
TRUNCATE TABLE inventory_transactions;
TRUNCATE TABLE products;
TRUNCATE TABLE categories;
TRUNCATE TABLE coupons;
DELETE FROM users WHERE username != 'superadmin';
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- STEP 2: Extended Categories for Dior
-- ============================================
INSERT INTO categories (category_id, category_name, description, tax_rate) VALUES
(1, 'Handbags & Purses', 'Luxury Dior handbags and designer purses', 8.00),
(2, 'Fragrances', 'Dior perfumes and colognes', 8.00),
(3, 'Ready-to-Wear', 'Dior clothing and fashion apparel', 8.00),
(4, 'Shoes', 'Dior luxury footwear', 8.00),
(5, 'Accessories', 'Dior accessories, belts, and small leather goods', 8.00),
(6, 'Jewelry & Watches', 'Dior fine jewelry and timepieces', 10.00),
(7, 'Sunglasses', 'Dior designer sunglasses and eyewear', 8.00),
(8, 'Beauty & Makeup', 'Dior cosmetics and beauty products', 8.00);

-- ============================================
-- STEP 3: Authentic Dior Product Catalog (60 Products)
-- ============================================

-- HANDBAGS & PURSES (15 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-BAG-001', 'Lady Dior Medium Bag - Black', 'Iconic Lady Dior bag in black lambskin with Cannage stitching', 1, 5500.00, 2750.00, 8, 3, 'Dior Boutique Paris'),
('DIOR-BAG-002', 'Lady Dior Medium Bag - Pink', 'Lady Dior bag in soft pink lambskin', 1, 5500.00, 2750.00, 5, 3, 'Dior Boutique Paris'),
('DIOR-BAG-003', 'Dior Book Tote - Navy Blue', 'Dior Oblique embroidered canvas tote bag', 1, 3200.00, 1600.00, 12, 4, 'Dior Boutique Paris'),
('DIOR-BAG-004', 'Dior Book Tote - Multicolor', 'Limited edition multicolor Book Tote', 1, 3400.00, 1700.00, 6, 3, 'Dior Boutique Paris'),
('DIOR-BAG-005', 'Dior Saddle Bag - Black', 'Iconic Saddle bag in black grained calfskin', 1, 3900.00, 1950.00, 10, 4, 'Dior Boutique Paris'),
('DIOR-BAG-006', 'Dior Saddle Bag - Beige', 'Saddle bag in Dior Oblique jacquard', 1, 3900.00, 1950.00, 7, 3, 'Dior Boutique Paris'),
('DIOR-BAG-007', 'Dior Montaigne Box Bag', 'Structured box bag with chain strap', 1, 4200.00, 2100.00, 5, 2, 'Dior Boutique Paris'),
('DIOR-BAG-008', 'Dior Caro Medium Bag', 'Quilted cannage lambskin bag', 1, 4800.00, 2400.00, 6, 3, 'Dior Boutique Paris'),
('DIOR-BAG-009', 'Dior 30 Montaigne Bag', '30 Montaigne box bag in black calfskin', 1, 3800.00, 1900.00, 9, 3, 'Dior Boutique Paris'),
('DIOR-BAG-010', 'Dior Bobby Bag - Black', 'Compact flap bag with chain', 1, 2900.00, 1450.00, 11, 4, 'Dior Boutique Paris'),
('DIOR-BAG-011', 'Dior Bobby Bag - Caramel', 'Bobby bag in caramel grained calfskin', 1, 2900.00, 1450.00, 8, 4, 'Dior Boutique Paris'),
('DIOR-BAG-012', 'Lady Dior Mini Bag - Red', 'Mini Lady Dior in vibrant red', 1, 4200.00, 2100.00, 4, 2, 'Dior Boutique Paris'),
('DIOR-BAG-013', 'Dior Diorcamp Messenger Bag', 'Practical messenger bag in Dior Oblique', 1, 2400.00, 1200.00, 10, 4, 'Dior Boutique Paris'),
('DIOR-BAG-014', 'Dior Dioriviera Tote', 'Summer collection tote bag', 1, 2800.00, 1400.00, 7, 3, 'Dior Boutique Paris'),
('DIOR-BAG-015', 'Lady Dior Large Bag - Gray', 'Large Lady Dior in slate gray', 1, 6200.00, 3100.00, 3, 2, 'Dior Boutique Paris');

-- FRAGRANCES (12 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-PERF-001', 'Miss Dior Eau de Parfum 100ml', 'Floral and fresh fragrance for women', 2, 135.00, 65.00, 45, 15, 'Parfums Christian Dior'),
('DIOR-PERF-002', 'Miss Dior Eau de Parfum 50ml', 'Floral and fresh fragrance 50ml', 2, 95.00, 45.00, 60, 20, 'Parfums Christian Dior'),
('DIOR-PERF-003', 'J''adore Eau de Parfum 100ml', 'Iconic feminine floral fragrance', 2, 145.00, 70.00, 50, 15, 'Parfums Christian Dior'),
('DIOR-PERF-004', 'J''adore Eau de Parfum 50ml', 'J''adore 50ml bottle', 2, 98.00, 47.00, 55, 20, 'Parfums Christian Dior'),
('DIOR-PERF-005', 'Sauvage Eau de Toilette 100ml', 'Men''s fresh and spicy fragrance', 2, 120.00, 58.00, 70, 25, 'Parfums Christian Dior'),
('DIOR-PERF-006', 'Sauvage Eau de Parfum 100ml', 'Intense version of Sauvage', 2, 135.00, 65.00, 55, 20, 'Parfums Christian Dior'),
('DIOR-PERF-007', 'Dior Homme Intense 100ml', 'Sophisticated men''s fragrance', 2, 125.00, 60.00, 40, 15, 'Parfums Christian Dior'),
('DIOR-PERF-008', 'Dior Addict Eau de Parfum 100ml', 'Vibrant and seductive women''s fragrance', 2, 130.00, 62.00, 42, 15, 'Parfums Christian Dior'),
('DIOR-PERF-009', 'Poison Girl Eau de Toilette 100ml', 'Modern and sensual fragrance', 2, 110.00, 53.00, 38, 12, 'Parfums Christian Dior'),
('DIOR-PERF-010', 'Fahrenheit Eau de Toilette 100ml', 'Legendary men''s fragrance', 2, 115.00, 55.00, 45, 15, 'Parfums Christian Dior'),
('DIOR-PERF-011', 'Joy by Dior Eau de Parfum 90ml', 'Radiant and luxurious fragrance', 2, 155.00, 75.00, 30, 10, 'Parfums Christian Dior'),
('DIOR-PERF-012', 'Gris Dior Unisex Parfum 125ml', 'Unisex chypre fragrance', 2, 320.00, 155.00, 20, 8, 'Parfums Christian Dior');

-- READY-TO-WEAR (10 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-RTW-001', 'Dior Bar Jacket - Black', 'Iconic Bar jacket with nipped waist', 3, 4500.00, 2250.00, 6, 2, 'Dior Atelier'),
('DIOR-RTW-002', 'Dior Pleated Midi Skirt', 'Elegant pleated midi skirt', 3, 2200.00, 1100.00, 10, 3, 'Dior Atelier'),
('DIOR-RTW-003', 'Dior Oblique Silk Blouse', 'Silk blouse with Dior Oblique pattern', 3, 1800.00, 900.00, 12, 4, 'Dior Atelier'),
('DIOR-RTW-004', 'Dior Wool Coat - Navy', 'Classic wool coat with belt', 3, 5200.00, 2600.00, 5, 2, 'Dior Atelier'),
('DIOR-RTW-005', 'Dior Cashmere Sweater', 'Luxury cashmere crew neck sweater', 3, 1500.00, 750.00, 15, 5, 'Dior Atelier'),
('DIOR-RTW-006', 'Dior Silk Dress - Floral', 'Flowing silk dress with floral print', 3, 3800.00, 1900.00, 7, 3, 'Dior Atelier'),
('DIOR-RTW-007', 'Dior Tailored Trousers', 'High-waisted tailored trousers', 3, 1400.00, 700.00, 14, 5, 'Dior Atelier'),
('DIOR-RTW-008', 'Dior Evening Gown - Black', 'Stunning black evening gown', 3, 8500.00, 4250.00, 3, 1, 'Dior Haute Couture'),
('DIOR-RTW-009', 'Dior Denim Jacket', 'Embroidered denim jacket', 3, 2800.00, 1400.00, 8, 3, 'Dior Atelier'),
('DIOR-RTW-010', 'Dior Logo T-Shirt White', 'Cotton t-shirt with Dior logo', 3, 650.00, 325.00, 25, 8, 'Dior Atelier');

-- SHOES (8 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-SHOE-001', 'D-Connect Sneakers - White', 'Dior technical fabric sneakers', 4, 950.00, 475.00, 18, 6, 'Dior Footwear'),
('DIOR-SHOE-002', 'J''Dior Slingback Pumps', 'Iconic J''Dior slingback heels', 4, 1100.00, 550.00, 12, 4, 'Dior Footwear'),
('DIOR-SHOE-003', 'Dior Dway Slides', 'Embroidered cotton slides', 4, 580.00, 290.00, 22, 8, 'Dior Footwear'),
('DIOR-SHOE-004', 'Dior Walk''n''Dior Sneakers', 'Low-top embroidered sneakers', 4, 890.00, 445.00, 15, 5, 'Dior Footwear'),
('DIOR-SHOE-005', 'Dior Diorquake Ankle Boots', 'Leather ankle boots', 4, 1450.00, 725.00, 10, 4, 'Dior Footwear'),
('DIOR-SHOE-006', 'Dior Fusion Sneakers - Black', 'Chunky sole sneakers', 4, 1050.00, 525.00, 14, 5, 'Dior Footwear'),
('DIOR-SHOE-007', 'Dior Grand Bal Pumps', 'High heel pumps with ribbon', 4, 1250.00, 625.00, 9, 3, 'Dior Footwear'),
('DIOR-SHOE-008', 'Dior Explorer Derby Shoes', 'Men''s lace-up derby shoes', 4, 980.00, 490.00, 11, 4, 'Dior Footwear');

-- ACCESSORIES (8 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-ACC-001', 'Dior Oblique Silk Scarf', '90x90cm silk twill scarf', 5, 420.00, 210.00, 20, 6, 'Dior Accessories'),
('DIOR-ACC-002', 'Dior Logo Belt - Black', 'Reversible leather belt with CD buckle', 5, 550.00, 275.00, 16, 5, 'Dior Accessories'),
('DIOR-ACC-003', 'Dior Card Holder - Navy', 'Grained calfskin card holder', 5, 380.00, 190.00, 25, 8, 'Dior Accessories'),
('DIOR-ACC-004', 'Dior Wallet - Black', 'Long continental wallet', 5, 680.00, 340.00, 18, 6, 'Dior Accessories'),
('DIOR-ACC-005', 'Dior Tribal Earrings - Pearl', 'Iconic tribal pearl earrings', 5, 520.00, 260.00, 14, 5, 'Dior Accessories'),
('DIOR-ACC-006', 'Dior Hair Tie Set', 'Set of embroidered hair ties', 5, 190.00, 95.00, 30, 10, 'Dior Accessories'),
('DIOR-ACC-007', 'Dior Phone Case - iPhone 14', 'Leather phone case with chain', 5, 450.00, 225.00, 12, 4, 'Dior Accessories'),
('DIOR-ACC-008', 'Dior Key Holder', 'Leather key holder with ring', 5, 320.00, 160.00, 22, 7, 'Dior Accessories');

-- JEWELRY & WATCHES (4 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-JEW-001', 'Rose Dior Bagatelle Ring', '18K white gold and diamond ring', 6, 4800.00, 2400.00, 5, 2, 'Dior Fine Jewelry'),
('DIOR-JEW-002', 'Clair D Lune Necklace', 'Gold necklace with crystal pendant', 6, 3200.00, 1600.00, 6, 2, 'Dior Fine Jewelry'),
('DIOR-JEW-003', 'Dior VIII Watch - White Ceramic', 'Luxury ceramic watch for women', 6, 5500.00, 2750.00, 4, 2, 'Dior Timepieces'),
('DIOR-JEW-004', 'Dior Gem Watch - Diamond', 'Diamond-set luxury watch', 6, 12500.00, 6250.00, 2, 1, 'Dior Timepieces');

-- SUNGLASSES (7 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-SUN-001', 'DiorSoStellaire1 - Black', 'Iconic square sunglasses', 7, 485.00, 242.00, 28, 10, 'Dior Eyewear'),
('DIOR-SUN-002', 'DiorSoStellaire1 - Tortoise', 'Tortoiseshell square sunglasses', 7, 485.00, 242.00, 24, 8, 'Dior Eyewear'),
('DIOR-SUN-003', 'DiorBlackSuit - Aviator', 'Aviator style sunglasses', 7, 520.00, 260.00, 20, 7, 'Dior Eyewear'),
('DIOR-SUN-004', 'Dior30Montaigne - Oversized', 'Oversized butterfly sunglasses', 7, 550.00, 275.00, 18, 6, 'Dior Eyewear'),
('DIOR-SUN-005', 'DiorClub - Visor Style', 'Sporty visor sunglasses', 7, 465.00, 232.00, 22, 8, 'Dior Eyewear'),
('DIOR-SUN-006', 'DiorSignature - Cat Eye', 'Cat eye style sunglasses', 7, 495.00, 247.00, 19, 7, 'Dior Eyewear'),
('DIOR-SUN-007', 'DiorDiorclub M1U - Unisex', 'Unisex sporty sunglasses', 7, 510.00, 255.00, 21, 7, 'Dior Eyewear');

-- BEAUTY & MAKEUP (6 products)
INSERT INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-MKP-001', 'Dior Addict Lipstick 999', 'Iconic red lipstick', 8, 42.00, 21.00, 60, 20, 'Dior Beauty'),
('DIOR-MKP-002', 'Diorshow Mascara Black', 'Volumizing mascara', 8, 35.00, 17.50, 75, 25, 'Dior Beauty'),
('DIOR-MKP-003', 'Dior Backstage Face & Body Foundation', 'Professional makeup foundation', 8, 45.00, 22.50, 50, 18, 'Dior Beauty'),
('DIOR-MKP-004', 'Dior Lip Glow Oil', 'Nourishing lip oil', 8, 38.00, 19.00, 55, 20, 'Dior Beauty'),
('DIOR-MKP-005', 'Diorshow 5 Couleurs Palette', 'Eyeshadow palette - Nude Look', 8, 65.00, 32.50, 40, 15, 'Dior Beauty'),
('DIOR-MKP-006', 'Capture Totale Super Potent Serum', 'Anti-aging face serum', 8, 185.00, 92.50, 30, 10, 'Dior Beauty');

-- ============================================
-- STEP 4: Customer Profiles (120 customers)
-- ============================================

-- Create customer table
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    gender ENUM('M', 'F', 'Other'),
    customer_segment ENUM('VIP', 'Premium', 'Regular', 'New') DEFAULT 'New',
    total_purchases DECIMAL(12,2) DEFAULT 0.00,
    loyalty_points INT DEFAULT 0,
    preferred_category INT,
    registration_date DATE,
    last_purchase_date DATE,
    INDEX idx_email (email),
    INDEX idx_segment (customer_segment)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- VIP Customers (20) - High spenders
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, gender, customer_segment, total_purchases, loyalty_points, preferred_category, registration_date) VALUES
('Sophia', 'Anderson', 'sophia.anderson@email.com', '555-0101', '1985-03-15', 'F', 'VIP', 45000.00, 4500, 1, '2023-01-05'),
('Isabella', 'Martinez', 'isabella.m@email.com', '555-0102', '1988-07-22', 'F', 'VIP', 52000.00, 5200, 1, '2023-01-08'),
('Emma', 'Thompson', 'emma.thompson@email.com', '555-0103', '1982-11-30', 'F', 'VIP', 48500.00, 4850, 3, '2023-01-10'),
('Olivia', 'Davis', 'olivia.davis@email.com', '555-0104', '1990-05-18', 'F', 'VIP', 41000.00, 4100, 1, '2023-01-12'),
('Charlotte', 'Wilson', 'charlotte.w@email.com', '555-0105', '1987-09-25', 'F', 'VIP', 39500.00, 3950, 2, '2023-01-15'),
('Amelia', 'Brown', 'amelia.brown@email.com', '555-0106', '1984-02-14', 'F', 'VIP', 44000.00, 4400, 1, '2023-01-18'),
('Mia', 'Taylor', 'mia.taylor@email.com', '555-0107', '1991-08-08', 'F', 'VIP', 37500.00, 3750, 6, '2023-01-20'),
('Harper', 'Moore', 'harper.moore@email.com', '555-0108', '1989-12-03', 'F', 'VIP', 43000.00, 4300, 1, '2023-01-22'),
('Evelyn', 'Jackson', 'evelyn.jackson@email.com', '555-0109', '1986-04-27', 'F', 'VIP', 46500.00, 4650, 3, '2023-01-25'),
('Abigail', 'White', 'abigail.white@email.com', '555-0110', '1983-10-19', 'F', 'VIP', 40500.00, 4050, 1, '2023-01-28'),
('Emily', 'Harris', 'emily.harris@email.com', '555-0111', '1992-06-11', 'F', 'VIP', 38000.00, 3800, 2, '2023-02-01'),
('Elizabeth', 'Martin', 'elizabeth.martin@email.com', '555-0112', '1988-01-23', 'F', 'VIP', 42000.00, 4200, 1, '2023-02-03'),
('Victoria', 'Garcia', 'victoria.garcia@email.com', '555-0113', '1985-09-16', 'F', 'VIP', 44500.00, 4450, 3, '2023-02-05'),
('Madison', 'Rodriguez', 'madison.r@email.com', '555-0114', '1990-03-29', 'F', 'VIP', 39000.00, 3900, 1, '2023-02-08'),
('Scarlett', 'Lee', 'scarlett.lee@email.com', '555-0115', '1987-07-12', 'F', 'VIP', 41500.00, 4150, 6, '2023-02-10'),
('Grace', 'Walker', 'grace.walker@email.com', '555-0116', '1984-11-05', 'F', 'VIP', 43500.00, 4350, 1, '2023-02-12'),
('Chloe', 'Hall', 'chloe.hall@email.com', '555-0117', '1991-05-20', 'F', 'VIP', 37000.00, 3700, 2, '2023-02-15'),
('Penelope', 'Allen', 'penelope.allen@email.com', '555-0118', '1989-08-14', 'F', 'VIP', 45500.00, 4550, 1, '2023-02-18'),
('Layla', 'Young', 'layla.young@email.com', '555-0119', '1986-12-28', 'F', 'VIP', 40000.00, 4000, 3, '2023-02-20'),
('Zoe', 'King', 'zoe.king@email.com', '555-0120', '1993-02-09', 'F', 'VIP', 38500.00, 3850, 1, '2023-02-22');

-- Premium Customers (30) - Regular high-value shoppers
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, gender, customer_segment, total_purchases, loyalty_points, preferred_category, registration_date) VALUES
('Aria', 'Wright', 'aria.wright@email.com', '555-0201', '1990-04-15', 'F', 'Premium', 15000.00, 1500, 1, '2023-01-15'),
('Luna', 'Lopez', 'luna.lopez@email.com', '555-0202', '1988-06-22', 'F', 'Premium', 16500.00, 1650, 2, '2023-01-18'),
('Aurora', 'Hill', 'aurora.hill@email.com', '555-0203', '1991-08-30', 'F', 'Premium', 14200.00, 1420, 3, '2023-01-20'),
('Stella', 'Scott', 'stella.scott@email.com', '555-0204', '1987-10-12', 'F', 'Premium', 17800.00, 1780, 1, '2023-01-22'),
('Hazel', 'Green', 'hazel.green@email.com', '555-0205', '1992-03-25', 'F', 'Premium', 13500.00, 1350, 7, '2023-01-25'),
('Violet', 'Adams', 'violet.adams@email.com', '555-0206', '1989-07-18', 'F', 'Premium', 16000.00, 1600, 1, '2023-01-28'),
('Savannah', 'Baker', 'savannah.baker@email.com', '555-0207', '1990-11-05', 'F', 'Premium', 15500.00, 1550, 2, '2023-02-01'),
('Brooklyn', 'Nelson', 'brooklyn.n@email.com', '555-0208', '1988-02-14', 'F', 'Premium', 14800.00, 1480, 4, '2023-02-03'),
('Bella', 'Carter', 'bella.carter@email.com', '555-0209', '1991-05-27', 'F', 'Premium', 17200.00, 1720, 1, '2023-02-05'),
('Claire', 'Mitchell', 'claire.mitchell@email.com', '555-0210', '1987-09-19', 'F', 'Premium', 13800.00, 1380, 3, '2023-02-08'),
('Skylar', 'Perez', 'skylar.perez@email.com', '555-0211', '1993-01-11', 'F', 'Premium', 16800.00, 1680, 1, '2023-02-10'),
('Lucy', 'Roberts', 'lucy.roberts@email.com', '555-0212', '1989-04-23', 'F', 'Premium', 15200.00, 1520, 2, '2023-02-12'),
('Paisley', 'Turner', 'paisley.turner@email.com', '555-0213', '1990-08-16', 'F', 'Premium', 14500.00, 1450, 7, '2023-02-15'),
('Audrey', 'Phillips', 'audrey.phillips@email.com', '555-0214', '1988-12-29', 'F', 'Premium', 17500.00, 1750, 1, '2023-02-18'),
('Maya', 'Campbell', 'maya.campbell@email.com', '555-0215', '1992-06-20', 'F', 'Premium', 13200.00, 1320, 8, '2023-02-20'),
('Natalie', 'Parker', 'natalie.parker@email.com', '555-0216', '1987-10-14', 'F', 'Premium', 16200.00, 1620, 1, '2023-02-22'),
('Aaliyah', 'Evans', 'aaliyah.evans@email.com', '555-0217', '1991-03-08', 'F', 'Premium', 15800.00, 1580, 3, '2023-02-25'),
('Kennedy', 'Edwards', 'kennedy.e@email.com', '555-0218', '1989-07-12', 'F', 'Premium', 14000.00, 1400, 2, '2023-02-28'),
('Madelyn', 'Collins', 'madelyn.collins@email.com', '555-0219', '1990-11-25', 'F', 'Premium', 17000.00, 1700, 1, '2023-03-02'),
('Samantha', 'Stewart', 'samantha.s@email.com', '555-0220', '1988-05-19', 'F', 'Premium', 13600.00, 1360, 4, '2023-03-05'),
('Julia', 'Morris', 'julia.morris@email.com', '555-0221', '1992-09-22', 'F', 'Premium', 16500.00, 1650, 1, '2023-03-08'),
('Anna', 'Rogers', 'anna.rogers@email.com', '555-0222', '1987-02-15', 'F', 'Premium', 15000.00, 1500, 2, '2023-03-10'),
('Caroline', 'Reed', 'caroline.reed@email.com', '555-0223', '1991-06-28', 'F', 'Premium', 14300.00, 1430, 7, '2023-03-12'),
('Genesis', 'Cook', 'genesis.cook@email.com', '555-0224', '1989-10-11', 'F', 'Premium', 17300.00, 1730, 1, '2023-03-15'),
('Allison', 'Morgan', 'allison.morgan@email.com', '555-0225', '1990-03-24', 'F', 'Premium', 13400.00, 1340, 3, '2023-03-18'),
('Gabriella', 'Bell', 'gabriella.bell@email.com', '555-0226', '1988-07-17', 'F', 'Premium', 16700.00, 1670, 1, '2023-03-20'),
('Elena', 'Murphy', 'elena.murphy@email.com', '555-0227', '1992-11-30', 'F', 'Premium', 15400.00, 1540, 2, '2023-03-22'),
('Naomi', 'Bailey', 'naomi.bailey@email.com', '555-0228', '1987-04-13', 'F', 'Premium', 14600.00, 1460, 8, '2023-03-25'),
('Alice', 'Rivera', 'alice.rivera@email.com', '555-0229', '1991-08-26', 'F', 'Premium', 17600.00, 1760, 1, '2023-03-28'),
('Sarah', 'Cooper', 'sarah.cooper@email.com', '555-0230', '1989-12-09', 'F', 'Premium', 13900.00, 1390, 4, '2023-03-30');

-- Regular Customers (40) - Occasional shoppers
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, gender, customer_segment, total_purchases, loyalty_points, preferred_category, registration_date) VALUES
('Sophie', 'Richardson', 'sophie.r@email.com', '555-0301', '1990-05-15', 'F', 'Regular', 4500.00, 450, 2, '2023-02-01'),
('Hannah', 'Cox', 'hannah.cox@email.com', '555-0302', '1992-07-22', 'F', 'Regular', 5200.00, 520, 7, '2023-02-03'),
('Lily', 'Howard', 'lily.howard@email.com', '555-0303', '1988-09-30', 'F', 'Regular', 3800.00, 380, 8, '2023-02-05'),
('Addison', 'Ward', 'addison.ward@email.com', '555-0304', '1991-11-12', 'F', 'Regular', 6100.00, 610, 2, '2023-02-08'),
('Lillian', 'Torres', 'lillian.torres@email.com', '555-0305', '1987-03-25', 'F', 'Regular', 4200.00, 420, 4, '2023-02-10'),
('Zoey', 'Peterson', 'zoey.peterson@email.com', '555-0306', '1993-06-18', 'F', 'Regular', 5800.00, 580, 2, '2023-02-12'),
('Nora', 'Gray', 'nora.gray@email.com', '555-0307', '1989-08-05', 'F', 'Regular', 4600.00, 460, 7, '2023-02-15'),
('Riley', 'Ramirez', 'riley.ramirez@email.com', '555-0308', '1990-10-14', 'F', 'Regular', 5500.00, 550, 2, '2023-02-18'),
('Leah', 'James', 'leah.james@email.com', '555-0309', '1992-02-27', 'F', 'Regular', 3500.00, 350, 8, '2023-02-20'),
('Ellie', 'Watson', 'ellie.watson@email.com', '555-0310', '1988-05-19', 'F', 'Regular', 6300.00, 630, 2, '2023-02-22'),
('Aubrey', 'Brooks', 'aubrey.brooks@email.com', '555-0311', '1991-07-11', 'F', 'Regular', 4400.00, 440, 4, '2023-02-25'),
('Camila', 'Kelly', 'camila.kelly@email.com', '555-0312', '1987-09-23', 'F', 'Regular', 5700.00, 570, 2, '2023-02-28'),
('Avery', 'Sanders', 'avery.sanders@email.com', '555-0313', '1993-01-16', 'F', 'Regular', 4100.00, 410, 7, '2023-03-02'),
('Ella', 'Price', 'ella.price@email.com', '555-0314', '1989-03-29', 'F', 'Regular', 6000.00, 600, 2, '2023-03-05'),
('Arianna', 'Bennett', 'arianna.bennett@email.com', '555-0315', '1990-06-20', 'F', 'Regular', 3900.00, 390, 8, '2023-03-08'),
('Mila', 'Wood', 'mila.wood@email.com', '555-0316', '1992-08-14', 'F', 'Regular', 5400.00, 540, 2, '2023-03-10'),
('Everly', 'Barnes', 'everly.barnes@email.com', '555-0317', '1988-10-28', 'F', 'Regular', 4700.00, 470, 4, '2023-03-12'),
('Nova', 'Ross', 'nova.ross@email.com', '555-0318', '1991-02-09', 'F', 'Regular', 5900.00, 590, 2, '2023-03-15'),
('Emilia', 'Henderson', 'emilia.h@email.com', '555-0319', '1987-04-22', 'F', 'Regular', 4300.00, 430, 7, '2023-03-18'),
('Willow', 'Coleman', 'willow.coleman@email.com', '555-0320', '1993-07-15', 'F', 'Regular', 6200.00, 620, 2, '2023-03-20'),
('Ivy', 'Jenkins', 'ivy.jenkins@email.com', '555-0321', '1989-09-28', 'F', 'Regular', 3700.00, 370, 8, '2023-03-22'),
('Piper', 'Perry', 'piper.perry@email.com', '555-0322', '1990-12-11', 'F', 'Regular', 5600.00, 560, 2, '2023-03-25'),
('Ruby', 'Powell', 'ruby.powell@email.com', '555-0323', '1992-04-24', 'F', 'Regular', 4500.00, 450, 4, '2023-03-28'),
('Serenity', 'Long', 'serenity.long@email.com', '555-0324', '1988-06-17', 'F', 'Regular', 5800.00, 580, 2, '2023-03-30'),
('Autumn', 'Patterson', 'autumn.p@email.com', '555-0325', '1991-08-30', 'F', 'Regular', 4000.00, 400, 7, '2023-04-01'),
('Quinn', 'Hughes', 'quinn.hughes@email.com', '555-0326', '1987-11-13', 'F', 'Regular', 6100.00, 610, 2, '2023-04-03'),
('Sadie', 'Flores', 'sadie.flores@email.com', '555-0327', '1993-03-26', 'F', 'Regular', 3800.00, 380, 8, '2023-04-05'),
('Delilah', 'Washington', 'delilah.w@email.com', '555-0328', '1989-05-19', 'F', 'Regular', 5500.00, 550, 2, '2023-04-08'),
('Kinsley', 'Butler', 'kinsley.butler@email.com', '555-0329', '1990-07-12', 'F', 'Regular', 4600.00, 460, 4, '2023-04-10'),
('Valentina', 'Simmons', 'valentina.s@email.com', '555-0330', '1992-09-25', 'F', 'Regular', 5900.00, 590, 2, '2023-04-12'),
('Jade', 'Foster', 'jade.foster@email.com', '555-0331', '1988-01-08', 'F', 'Regular', 4200.00, 420, 7, '2023-04-15'),
('Kaylee', 'Gonzales', 'kaylee.g@email.com', '555-0332', '1991-03-21', 'F', 'Regular', 6000.00, 600, 2, '2023-04-18'),
('Athena', 'Bryant', 'athena.bryant@email.com', '555-0333', '1987-05-14', 'F', 'Regular', 3600.00, 360, 8, '2023-04-20'),
('Iris', 'Alexander', 'iris.alexander@email.com', '555-0334', '1993-08-27', 'F', 'Regular', 5700.00, 570, 2, '2023-04-22'),
('Brielle', 'Russell', 'brielle.russell@email.com', '555-0335', '1989-10-10', 'F', 'Regular', 4400.00, 440, 4, '2023-04-25'),
('Alexandra', 'Griffin', 'alexandra.g@email.com', '555-0336', '1990-12-23', 'F', 'Regular', 5800.00, 580, 2, '2023-04-28'),
('Melody', 'Diaz', 'melody.diaz@email.com', '555-0337', '1992-04-16', 'F', 'Regular', 4100.00, 410, 7, '2023-04-30'),
('Mackenzie', 'Hayes', 'mackenzie.h@email.com', '555-0338', '1988-06-29', 'F', 'Regular', 6200.00, 620, 2, '2023-05-02'),
('Morgan', 'Myers', 'morgan.myers@email.com', '555-0339', '1991-09-12', 'F', 'Regular', 3900.00, 390, 8, '2023-05-05'),
('Josephine', 'Ford', 'josephine.ford@email.com', '555-0340', '1987-11-25', 'F', 'Regular', 5600.00, 560, 2, '2023-05-08');

-- New Customers (30) - Recent shoppers
INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, gender, customer_segment, total_purchases, loyalty_points, preferred_category, registration_date) VALUES
('Jasmine', 'Hamilton', 'jasmine.h@email.com', '555-0401', '1994-01-15', 'F', 'New', 850.00, 85, 2, '2023-05-10'),
('Isla', 'Graham', 'isla.graham@email.com', '555-0402', '1995-03-22', 'F', 'New', 1200.00, 120, 7, '2023-05-12'),
('Marley', 'Sullivan', 'marley.sullivan@email.com', '555-0403', '1993-05-30', 'F', 'New', 920.00, 92, 8, '2023-05-15'),
('Rebecca', 'Wallace', 'rebecca.wallace@email.com', '555-0404', '1994-07-12', 'F', 'New', 1500.00, 150, 2, '2023-05-18'),
('Valeria', 'Woods', 'valeria.woods@email.com', '555-0405', '1992-09-25', 'F', 'New', 780.00, 78, 4, '2023-05-20'),
('Cecilia', 'Cole', 'cecilia.cole@email.com', '555-0406', '1995-11-18', 'F', 'New', 1350.00, 135, 2, '2023-05-22'),
('Raelynn', 'West', 'raelynn.west@email.com', '555-0407', '1993-02-05', 'F', 'New', 960.00, 96, 7, '2023-05-25'),
('Daisy', 'Jordan', 'daisy.jordan@email.com', '555-0408', '1994-04-14', 'F', 'New', 1450.00, 145, 2, '2023-05-28'),
('Aliyah', 'Owens', 'aliyah.owens@email.com', '555-0409', '1992-06-27', 'F', 'New', 820.00, 82, 8, '2023-05-30'),
('Daniela', 'Reynolds', 'daniela.r@email.com', '555-0410', '1995-08-19', 'F', 'New', 1580.00, 158, 2, '2023-06-01'),
('Leilani', 'Fisher', 'leilani.fisher@email.com', '555-0411', '1993-10-11', 'F', 'New', 890.00, 89, 4, '2023-06-03'),
('Andrea', 'Ellis', 'andrea.ellis@email.com', '555-0412', '1994-12-23', 'F', 'New', 1420.00, 142, 2, '2023-06-05'),
('Julianna', 'Harrison', 'julianna.h@email.com', '555-0413', '1992-03-16', 'F', 'New', 950.00, 95, 7, '2023-06-08'),
('Ariana', 'Gibson', 'ariana.gibson@email.com', '555-0414', '1995-05-29', 'F', 'New', 1520.00, 152, 2, '2023-06-10'),
('Gemma', 'McDonald', 'gemma.m@email.com', '555-0415', '1993-07-20', 'F', 'New', 840.00, 84, 8, '2023-06-12'),
('Juliana', 'Cruz', 'juliana.cruz@email.com', '555-0416', '1994-09-14', 'F', 'New', 1380.00, 138, 2, '2023-06-15'),
('Remi', 'Marshall', 'remi.marshall@email.com', '555-0417', '1992-11-28', 'F', 'New', 970.00, 97, 4, '2023-06-18'),
('Dakota', 'Ortiz', 'dakota.ortiz@email.com', '555-0418', '1995-02-09', 'F', 'New', 1490.00, 149, 2, '2023-06-20'),
('Journee', 'Gomez', 'journee.gomez@email.com', '555-0419', '1993-04-22', 'F', 'New', 910.00, 91, 7, '2023-06-22'),
('Mya', 'Murray', 'mya.murray@email.com', '555-0420', '1994-06-15', 'F', 'New', 1540.00, 154, 2, '2023-06-25'),
('Amber', 'Freeman', 'amber.freeman@email.com', '555-0421', '1992-08-28', 'F', 'New', 860.00, 86, 8, '2023-06-28'),
('Ryleigh', 'Wells', 'ryleigh.wells@email.com', '555-0422', '1995-10-11', 'F', 'New', 1410.00, 141, 2, '2023-06-30'),
('Tessa', 'Webb', 'tessa.webb@email.com', '555-0423', '1993-12-24', 'F', 'New', 930.00, 93, 4, '2023-07-02'),
('Sienna', 'Simpson', 'sienna.simpson@email.com', '555-0424', '1994-03-17', 'F', 'New', 1560.00, 156, 2, '2023-07-05'),
('Genevieve', 'Stevens', 'genevieve.s@email.com', '555-0425', '1992-05-30', 'F', 'New', 880.00, 88, 7, '2023-07-08'),
('Lila', 'Tucker', 'lila.tucker@email.com', '555-0426', '1995-07-21', 'F', 'New', 1430.00, 143, 2, '2023-07-10'),
('Adalynn', 'Porter', 'adalynn.porter@email.com', '555-0427', '1993-09-15', 'F', 'New', 900.00, 90, 8, '2023-07-12'),
('Katelyn', 'Hunter', 'katelyn.hunter@email.com', '555-0428', '1994-11-29', 'F', 'New', 1550.00, 155, 2, '2023-07-15'),
('Annabelle', 'Hicks', 'annabelle.h@email.com', '555-0429', '1992-02-12', 'F', 'New', 940.00, 94, 4, '2023-07-18'),
('Diana', 'Crawford', 'diana.crawford@email.com', '555-0430', '1995-04-25', 'F', 'New', 1480.00, 148, 2, '2023-07-20');

-- ============================================
-- STEP 5: Modify sales table to include customer_id
-- ============================================
ALTER TABLE sales ADD COLUMN customer_id INT AFTER user_id;
ALTER TABLE sales ADD FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL;
ALTER TABLE sales ADD INDEX idx_customer_id (customer_id);

-- ============================================
-- END OF SCHEMA - Transaction data will be in Part 2
-- ============================================
