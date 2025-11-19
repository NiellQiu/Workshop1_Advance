-- ═══════════════════════════════════════════════════════════════════
-- SALES DATA FOR 3 MONTHS (September, October, November 2025)
-- 5 sales per month = 15 total sales
-- ═══════════════════════════════════════════════════════════════════
-- IMPORTANT: Run this AFTER 00_CLEAN_DATABASE_SETUP.sql
-- This file assumes the database already has:
-- - Users (user_id: 1=superadmin, 2=danil_manager, 3=sales_staff)
-- - Products (product_id: 1-15)
-- - Customers (customer_id: 1-10)
-- ═══════════════════════════════════════════════════════════════════

USE designer_retail_db;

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(1, 'SALE', -1, 15, 14, 3, 'Sale #SALE-2025-001'),
(6, 'SALE', -1, 50, 49, 3, 'Sale #SALE-2025-001');

UPDATE customers SET total_purchases = total_purchases + 5973.10, loyalty_points = loyalty_points + 597, last_purchase_date = '2025-09-05' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 597, 'EARNED', @sale_id_1, 'Purchase on 2025-09-05');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(2, 'SALE', -1, 20, 19, 2, 'Sale #SALE-2025-002'),
(7, 'SALE', -1, 55, 54, 2, 'Sale #SALE-2025-002');

UPDATE customers SET total_purchases = total_purchases + 3545.70, loyalty_points = loyalty_points + 355, last_purchase_date = '2025-09-12' WHERE customer_id = 3;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (3, 355, 'EARNED', @sale_id_2, 'Purchase on 2025-09-12');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(3, 'SALE', -1, 18, 17, 3, 'Sale #SALE-2025-003'),
(11, 'SALE', -1, 30, 29, 3, 'Sale #SALE-2025-003');

UPDATE customers SET total_purchases = total_purchases + 4579.20, loyalty_points = loyalty_points + 458, last_purchase_date = '2025-09-18' WHERE customer_id = 5;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (5, 458, 'EARNED', @sale_id_3, 'Purchase on 2025-09-18');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(4, 'SALE', -1, 25, 24, 2, 'Sale #SALE-2025-004'),
(8, 'SALE', -1, 60, 59, 2, 'Sale #SALE-2025-004');

UPDATE customers SET total_purchases = total_purchases + 3201.20, loyalty_points = loyalty_points + 320, last_purchase_date = '2025-09-22' WHERE customer_id = 7;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (7, 320, 'EARNED', @sale_id_4, 'Purchase on 2025-09-22');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(5, 'SALE', -1, 12, 11, 3, 'Sale #SALE-2025-005'),
(12, 'SALE', -1, 25, 24, 3, 'Sale #SALE-2025-005'),
(13, 'SALE', -1, 35, 34, 3, 'Sale #SALE-2025-005');

UPDATE customers SET total_purchases = total_purchases + 5549.10, loyalty_points = loyalty_points + 555, last_purchase_date = '2025-09-28' WHERE customer_id = 2;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (2, 555, 'EARNED', @sale_id_5, 'Purchase on 2025-09-28');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(9, 'SALE', -1, 45, 44, 2, 'Sale #SALE-2025-006'),
(10, 'SALE', -1, 48, 47, 2, 'Sale #SALE-2025-006'),
(11, 'SALE', -1, 29, 28, 2, 'Sale #SALE-2025-006');

UPDATE customers SET total_purchases = total_purchases + 1118.30, loyalty_points = loyalty_points + 112, last_purchase_date = '2025-10-03' WHERE customer_id = 4;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (4, 112, 'EARNED', @sale_id_6, 'Purchase on 2025-10-03');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(14, 'SALE', -1, 10, 9, 3, 'Sale #SALE-2025-007'),
(15, 'SALE', -1, 20, 19, 3, 'Sale #SALE-2025-007');

UPDATE customers SET total_purchases = total_purchases + 5618.00, loyalty_points = loyalty_points + 562, last_purchase_date = '2025-10-10' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 562, 'EARNED', @sale_id_7, 'Purchase on 2025-10-10');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(2, 'SALE', -1, 19, 18, 2, 'Sale #SALE-2025-008'),
(6, 'SALE', -1, 49, 48, 2, 'Sale #SALE-2025-008');

UPDATE customers SET total_purchases = total_purchases + 3535.10, loyalty_points = loyalty_points + 354, last_purchase_date = '2025-10-15' WHERE customer_id = 6;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (6, 354, 'EARNED', @sale_id_8, 'Purchase on 2025-10-15');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(4, 'SALE', -1, 24, 23, 3, 'Sale #SALE-2025-009'),
(7, 'SALE', -1, 54, 53, 3, 'Sale #SALE-2025-009'),
(12, 'SALE', -1, 24, 23, 3, 'Sale #SALE-2025-009');

UPDATE customers SET total_purchases = total_purchases + 3810.70, loyalty_points = loyalty_points + 381, last_purchase_date = '2025-10-20' WHERE customer_id = 8;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (8, 381, 'EARNED', @sale_id_9, 'Purchase on 2025-10-20');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(3, 'SALE', -1, 17, 16, 2, 'Sale #SALE-2025-010'),
(13, 'SALE', -1, 34, 33, 2, 'Sale #SALE-2025-010');

UPDATE customers SET total_purchases = total_purchases + 4648.10, loyalty_points = loyalty_points + 465, last_purchase_date = '2025-10-28' WHERE customer_id = 3;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (3, 465, 'EARNED', @sale_id_10, 'Purchase on 2025-10-28');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(1, 'SALE', -1, 14, 13, 3, 'Sale #SALE-2025-011'),
(5, 'SALE', -1, 11, 10, 3, 'Sale #SALE-2025-011');

UPDATE customers SET total_purchases = total_purchases + 10282.00, loyalty_points = loyalty_points + 1028, last_purchase_date = '2025-11-02' WHERE customer_id = 2;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (2, 1028, 'EARNED', @sale_id_11, 'Purchase on 2025-11-02');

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
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(2, 'SALE', -1, 18, 17, 2, 'Sale #SALE-2025-012'),
(8, 'SALE', -1, 59, 58, 2, 'Sale #SALE-2025-012'),
(11, 'SALE', -1, 28, 27, 2, 'Sale #SALE-2025-012');

UPDATE customers SET total_purchases = total_purchases + 3964.40, loyalty_points = loyalty_points + 396, last_purchase_date = '2025-11-08' WHERE customer_id = 5;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (5, 396, 'EARNED', @sale_id_12, 'Purchase on 2025-11-08');

-- Sale 13: November 14, 2025 - Customer 1 (Sarah Johnson) - VIP
-- Products: Dior Silk Dress (14) + Miss Dior Perfume (6) + Belt (12)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-013', 1, 3, 4875.00, 0.00, 'NONE', 292.50, 5167.50, 'CARD', 5167.50, 0.00, 517, '2025-11-14 14:00:00');

SET @sale_id_13 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_13, 14, 1, 3800.00, 3800.00, 228.00, 4028.00),
(@sale_id_13, 6, 1, 135.00, 135.00, 8.10, 143.10),
(@sale_id_13, 12, 1, 550.00, 550.00, 33.00, 583.00);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 14;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 6;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 12;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(14, 'SALE', -1, 9, 8, 3, 'Sale #SALE-2025-013'),
(6, 'SALE', -1, 48, 47, 3, 'Sale #SALE-2025-013'),
(12, 'SALE', -1, 23, 22, 3, 'Sale #SALE-2025-013');

UPDATE customers SET total_purchases = total_purchases + 5167.50, loyalty_points = loyalty_points + 517, last_purchase_date = '2025-11-14' WHERE customer_id = 1;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (1, 517, 'EARNED', @sale_id_13, 'Purchase on 2025-11-14');

-- Sale 14: November 20, 2025 - Customer 4 (James Brown) - Premium
-- Products: Dior Saddle Bag (3) + J'adore Perfume (7) + Sunglasses (13)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-014', 4, 2, 4530.00, 0.00, 'NONE', 271.80, 4801.80, 'MOBILE', 4801.80, 0.00, 480, '2025-11-20 11:15:00');

SET @sale_id_14 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_14, 3, 1, 3900.00, 3900.00, 234.00, 4134.00),
(@sale_id_14, 7, 1, 145.00, 145.00, 8.70, 153.70),
(@sale_id_14, 13, 1, 485.00, 485.00, 29.10, 514.10);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 3;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 7;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 13;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(3, 'SALE', -1, 16, 15, 2, 'Sale #SALE-2025-014'),
(7, 'SALE', -1, 53, 52, 2, 'Sale #SALE-2025-014'),
(13, 'SALE', -1, 33, 32, 2, 'Sale #SALE-2025-014');

UPDATE customers SET total_purchases = total_purchases + 4801.80, loyalty_points = loyalty_points + 480, last_purchase_date = '2025-11-20' WHERE customer_id = 4;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (4, 480, 'EARNED', @sale_id_14, 'Purchase on 2025-11-20');

-- Sale 15: November 25, 2025 - Customer 6 (David Lee) - Regular
-- Products: Dior Bobby Bag (4) + Cashmere Sweater (15) + Dior Homme Intense (9)
INSERT INTO sales (sale_number, customer_id, user_id, subtotal, discount_amount, discount_type, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, created_at) VALUES
('SALE-2025-015', 6, 3, 4525.00, 0.00, 'NONE', 271.50, 4796.50, 'CARD', 4796.50, 0.00, 480, '2025-11-25 13:45:00');

SET @sale_id_15 = LAST_INSERT_ID();

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) VALUES
(@sale_id_15, 4, 1, 2900.00, 2900.00, 174.00, 3074.00),
(@sale_id_15, 15, 1, 1500.00, 1500.00, 90.00, 1590.00),
(@sale_id_15, 9, 1, 125.00, 125.00, 7.50, 132.50);

UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 4;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 15;
UPDATE products SET stock_quantity = stock_quantity - 1 WHERE product_id = 9;
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes) VALUES
(4, 'SALE', -1, 23, 22, 3, 'Sale #SALE-2025-015'),
(15, 'SALE', -1, 19, 18, 3, 'Sale #SALE-2025-015'),
(9, 'SALE', -1, 44, 43, 3, 'Sale #SALE-2025-015');

UPDATE customers SET total_purchases = total_purchases + 4796.50, loyalty_points = loyalty_points + 480, last_purchase_date = '2025-11-25' WHERE customer_id = 6;
INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes) VALUES (6, 480, 'EARNED', @sale_id_15, 'Purchase on 2025-11-25');

-- ═══════════════════════════════════════════════════════════════════
-- SUMMARY
-- ═══════════════════════════════════════════════════════════════════
-- Total Sales: 15
-- September: 5 sales (SALE-2025-001 to SALE-2025-005)
-- October: 5 sales (SALE-2025-006 to SALE-2025-010)
-- November: 5 sales (SALE-2025-011 to SALE-2025-015)
-- 
-- Customer Spending Summary:
-- Customer 1 (Sarah Johnson): 5,973.10 + 5,618.00 + 5,167.50 = 16,758.60
-- Customer 2 (Michael Chen): 5,549.10 + 10,282.00 = 15,831.10
-- Customer 3 (Emma Wilson): 3,545.70 + 4,648.10 = 8,193.80
-- Customer 4 (James Brown): 1,118.30 + 4,801.80 = 5,920.10
-- Customer 5 (Lisa Anderson): 4,579.20 + 3,964.40 = 8,543.60
-- Customer 6 (David Lee): 3,535.10 + 4,796.50 = 8,331.60
-- Customer 7 (Maria Garcia): 3,201.20
-- Customer 8 (John Smith): 3,810.70
-- ═══════════════════════════════════════════════════════════════════


