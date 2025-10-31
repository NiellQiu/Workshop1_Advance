-- ============================================
-- Designer Retail Management System
-- FILE 2 OF 5 - PRODUCTS AND CATEGORIES
-- REVISED VERSION - Import Second!
-- Dior Designer Retail - Authentic Product Catalog
-- ============================================

USE designer_retail_db;

-- ============================================
-- Extended Categories for Dior
-- Use INSERT IGNORE to skip if already exists
-- ============================================
INSERT IGNORE INTO categories (category_id, category_name, description, tax_rate) VALUES
(1, 'Handbags & Purses', 'Luxury Dior handbags and designer purses', 8.00),
(2, 'Fragrances', 'Dior perfumes and colognes', 8.00),
(3, 'Ready-to-Wear', 'Dior clothing and fashion apparel', 8.00),
(4, 'Shoes', 'Dior luxury footwear', 8.00),
(5, 'Accessories', 'Dior accessories, belts, and small leather goods', 8.00),
(6, 'Jewelry & Watches', 'Dior fine jewelry and timepieces', 10.00),
(7, 'Sunglasses', 'Dior designer sunglasses and eyewear', 8.00),
(8, 'Beauty & Makeup', 'Dior cosmetics and beauty products', 8.00);

-- ============================================
-- Authentic Dior Product Catalog (60 Products)
-- Use INSERT IGNORE to skip duplicates
-- ============================================

-- HANDBAGS & PURSES (15 products)
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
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
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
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
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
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
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-SHOE-001', 'D-Connect Sneakers - White', 'Dior technical fabric sneakers', 4, 950.00, 475.00, 18, 6, 'Dior Footwear'),
('DIOR-SHOE-002', 'J''Dior Slingback Pumps', 'Iconic J''Dior slingback heels', 4, 1100.00, 550.00, 12, 4, 'Dior Footwear'),
('DIOR-SHOE-003', 'Dior Dway Slides', 'Embroidered cotton slides', 4, 580.00, 290.00, 22, 8, 'Dior Footwear'),
('DIOR-SHOE-004', 'Dior Walk''n''Dior Sneakers', 'Low-top embroidered sneakers', 4, 890.00, 445.00, 15, 5, 'Dior Footwear'),
('DIOR-SHOE-005', 'Dior Diorquake Ankle Boots', 'Leather ankle boots', 4, 1450.00, 725.00, 10, 4, 'Dior Footwear'),
('DIOR-SHOE-006', 'Dior Fusion Sneakers - Black', 'Chunky sole sneakers', 4, 1050.00, 525.00, 14, 5, 'Dior Footwear'),
('DIOR-SHOE-007', 'Dior Grand Bal Pumps', 'High heel pumps with ribbon', 4, 1250.00, 625.00, 9, 3, 'Dior Footwear'),
('DIOR-SHOE-008', 'Dior Explorer Derby Shoes', 'Men''s lace-up derby shoes', 4, 980.00, 490.00, 11, 4, 'Dior Footwear');

-- ACCESSORIES (8 products)
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-ACC-001', 'Dior Oblique Silk Scarf', '90x90cm silk twill scarf', 5, 420.00, 210.00, 20, 6, 'Dior Accessories'),
('DIOR-ACC-002', 'Dior Logo Belt - Black', 'Reversible leather belt with CD buckle', 5, 550.00, 275.00, 16, 5, 'Dior Accessories'),
('DIOR-ACC-003', 'Dior Card Holder - Navy', 'Grained calfskin card holder', 5, 380.00, 190.00, 25, 8, 'Dior Accessories'),
('DIOR-ACC-004', 'Dior Wallet - Black', 'Long continental wallet', 5, 680.00, 340.00, 18, 6, 'Dior Accessories'),
('DIOR-ACC-005', 'Dior Tribal Earrings - Pearl', 'Iconic tribal pearl earrings', 5, 520.00, 260.00, 14, 5, 'Dior Accessories'),
('DIOR-ACC-006', 'Dior Hair Tie Set', 'Set of embroidered hair ties', 5, 190.00, 95.00, 30, 10, 'Dior Accessories'),
('DIOR-ACC-007', 'Dior Phone Case - iPhone 14', 'Leather phone case with chain', 5, 450.00, 225.00, 12, 4, 'Dior Accessories'),
('DIOR-ACC-008', 'Dior Key Holder', 'Leather key holder with ring', 5, 320.00, 160.00, 22, 7, 'Dior Accessories');

-- JEWELRY & WATCHES (4 products)
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-JEW-001', 'Rose Dior Bagatelle Ring', '18K white gold and diamond ring', 6, 4800.00, 2400.00, 5, 2, 'Dior Fine Jewelry'),
('DIOR-JEW-002', 'Clair D Lune Necklace', 'Gold necklace with crystal pendant', 6, 3200.00, 1600.00, 6, 2, 'Dior Fine Jewelry'),
('DIOR-JEW-003', 'Dior VIII Watch - White Ceramic', 'Luxury ceramic watch for women', 6, 5500.00, 2750.00, 4, 2, 'Dior Timepieces'),
('DIOR-JEW-004', 'Dior Gem Watch - Diamond', 'Diamond-set luxury watch', 6, 12500.00, 6250.00, 2, 1, 'Dior Timepieces');

-- SUNGLASSES (7 products)
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-SUN-001', 'DiorSoStellaire1 - Black', 'Iconic square sunglasses', 7, 485.00, 242.00, 28, 10, 'Dior Eyewear'),
('DIOR-SUN-002', 'DiorSoStellaire1 - Tortoise', 'Tortoiseshell square sunglasses', 7, 485.00, 242.00, 24, 8, 'Dior Eyewear'),
('DIOR-SUN-003', 'DiorBlackSuit - Aviator', 'Aviator style sunglasses', 7, 520.00, 260.00, 20, 7, 'Dior Eyewear'),
('DIOR-SUN-004', 'Dior30Montaigne - Oversized', 'Oversized butterfly sunglasses', 7, 550.00, 275.00, 18, 6, 'Dior Eyewear'),
('DIOR-SUN-005', 'DiorClub - Visor Style', 'Sporty visor sunglasses', 7, 465.00, 232.00, 22, 8, 'Dior Eyewear'),
('DIOR-SUN-006', 'DiorSignature - Cat Eye', 'Cat eye style sunglasses', 7, 495.00, 247.00, 19, 7, 'Dior Eyewear'),
('DIOR-SUN-007', 'DiorDiorclub M1U - Unisex', 'Unisex sporty sunglasses', 7, 510.00, 255.00, 21, 7, 'Dior Eyewear');

-- BEAUTY & MAKEUP (6 products)
INSERT IGNORE INTO products (barcode, product_name, description, category_id, price, cost, stock_quantity, reorder_level, supplier) VALUES
('DIOR-MKP-001', 'Dior Addict Lipstick 999', 'Iconic red lipstick', 8, 42.00, 21.00, 60, 20, 'Dior Beauty'),
('DIOR-MKP-002', 'Diorshow Mascara Black', 'Volumizing mascara', 8, 35.00, 17.50, 75, 25, 'Dior Beauty'),
('DIOR-MKP-003', 'Dior Backstage Face & Body Foundation', 'Professional makeup foundation', 8, 45.00, 22.50, 50, 18, 'Dior Beauty'),
('DIOR-MKP-004', 'Dior Lip Glow Oil', 'Nourishing lip oil', 8, 38.00, 19.00, 55, 20, 'Dior Beauty'),
('DIOR-MKP-005', 'Diorshow 5 Couleurs Palette', 'Eyeshadow palette - Nude Look', 8, 65.00, 32.50, 40, 15, 'Dior Beauty'),
('DIOR-MKP-006', 'Capture Totale Super Potent Serum', 'Anti-aging face serum', 8, 185.00, 92.50, 30, 10, 'Dior Beauty');

-- ============================================
-- Success Message
-- ============================================

SELECT '✅ Step 2/5: Products and categories imported successfully!' as status;
SELECT '✅ 8 categories added' as categories;
SELECT '✅ 60 Dior products added' as products;
SELECT 'Next: Import 03_employee_users.sql' as next_step;
