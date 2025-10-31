-- ============================================
-- Designer Retail Management System
-- FILE 6 OF 6 - REALISTIC DATA COMPLETION
-- 3 MONTHS OF REALISTIC OPERATIONAL DATA (AUG-OCT 2024)
-- Populates ALL empty tables with realistic data
-- Import LAST after file 05!
-- SIMPLIFIED VERSION - No stored procedures!
-- ============================================

USE designer_retail_db;

-- ============================================
-- SUPPLIERS DATA (Dior Product Suppliers)
-- ============================================

INSERT INTO suppliers (supplier_name, contact_person, email, phone, address, is_active) VALUES
('Dior International Distribution', 'Sophie Martin', 'sophie.martin@dior.com', '+33-1-4073-5555', '30 Avenue Montaigne, 75008 Paris, France', TRUE),
('LVMH Fragrance Division', 'Pierre Dubois', 'pierre.dubois@lvmh.com', '+33-1-4476-7000', '22 Avenue Montaigne, 75008 Paris, France', TRUE),
('Christian Dior Couture', 'Marie Lefevre', 'marie.lefevre@dior.com', '+33-1-4413-2222', '11 Rue François 1er, 75008 Paris, France', TRUE),
('Dior Beauty Supply Co.', 'Jean-Claude Bernard', 'jc.bernard@diorbeauty.com', '+33-1-5367-8900', '33 Avenue Hoche, 75008 Paris, France', TRUE),
('Luxury Accessories Direct', 'Isabella Rossi', 'i.rossi@luxurydirect.it', '+39-02-7600-4500', 'Via Montenapoleone, 20121 Milano, Italy', TRUE),
('Premium Fragrance Imports', 'Hans Mueller', 'h.mueller@premiumfrag.de', '+49-30-8856-7700', 'Friedrichstraße 76, 10117 Berlin, Germany', TRUE),
('Elite Fashion Wholesale', 'Emma Thompson', 'emma.t@elitefashion.uk', '+44-20-7499-9000', '160 New Bond Street, London W1S 2UE, UK', TRUE);

SELECT '✅ 7 suppliers added' as status;

-- ============================================
-- PURCHASE ORDERS (3 Months - Weekly Restocking)
-- ============================================

-- Get user IDs for purchase orders
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @superadmin = (SELECT user_id FROM users WHERE username = 'superadmin' LIMIT 1);

-- AUGUST 2024 (6 purchase orders - weekly restocking)
INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
('PO-2024-08-001', 1, @admin_faris, '2024-07-28', '2024-08-05', 145000.00, 'RECEIVED', 'Pre-season handbag collection restock', '2024-07-28 09:30:00'),
('PO-2024-08-002', 2, @admin_faris, '2024-08-02', '2024-08-08', 52000.00, 'RECEIVED', 'Fragrance collection - J\'adore & Miss Dior', '2024-08-02 10:15:00'),
('PO-2024-08-003', 3, @manager_danil, '2024-08-07', '2024-08-14', 98000.00, 'RECEIVED', 'Fall couture collection arrival', '2024-08-07 11:00:00'),
('PO-2024-08-004', 4, @admin_haiqal, '2024-08-12', '2024-08-19', 41000.00, 'RECEIVED', 'Beauty products & makeup restock', '2024-08-12 14:20:00'),
('PO-2024-08-005', 5, @manager_danil, '2024-08-19', '2024-08-26', 63000.00, 'RECEIVED', 'Accessories mid-season restock', '2024-08-19 09:45:00'),
('PO-2024-08-006', 6, @admin_faris, '2024-08-26', '2024-09-02', 38000.00, 'RECEIVED', 'Premium fragrances import', '2024-08-26 15:30:00'),

-- SEPTEMBER 2024 (7 purchase orders)
('PO-2024-09-001', 1, @admin_faris, '2024-09-02', '2024-09-09', 112000.00, 'RECEIVED', 'Lady Dior & Book Tote restock', '2024-09-02 08:30:00'),
('PO-2024-09-002', 7, @manager_danil, '2024-09-06', '2024-09-13', 55000.00, 'RECEIVED', 'Fashion accessories wholesale order', '2024-09-06 10:00:00'),
('PO-2024-09-003', 3, @admin_haiqal, '2024-09-11', '2024-09-18', 87000.00, 'RECEIVED', 'September couture arrivals', '2024-09-11 11:20:00'),
('PO-2024-09-004', 2, @admin_faris, '2024-09-16', '2024-09-23', 48000.00, 'RECEIVED', 'Fall fragrance collection', '2024-09-16 09:15:00'),
('PO-2024-09-005', 4, @admin_haiqal, '2024-09-20', '2024-09-27', 39000.00, 'RECEIVED', 'Skincare & beauty restock', '2024-09-20 14:45:00'),
('PO-2024-09-006', 5, @manager_danil, '2024-09-25', '2024-10-02', 71000.00, 'RECEIVED', 'Luxury accessories fall collection', '2024-09-25 10:30:00'),
('PO-2024-09-007', 1, @superadmin, '2024-09-30', '2024-10-07', 125000.00, 'RECEIVED', 'Premium handbag collection', '2024-09-30 13:00:00'),

-- OCTOBER 2024 (8 purchase orders)
('PO-2024-10-001', 3, @admin_faris, '2024-10-03', '2024-10-10', 95000.00, 'RECEIVED', 'Holiday collection pre-order', '2024-10-03 09:00:00'),
('PO-2024-10-002', 6, @admin_haiqal, '2024-10-07', '2024-10-14', 44000.00, 'RECEIVED', 'Premium fragrance imports Oct', '2024-10-07 11:15:00'),
('PO-2024-10-003', 1, @manager_danil, '2024-10-10', '2024-10-17', 138000.00, 'RECEIVED', 'Book Tote bags major restock', '2024-10-10 08:45:00'),
('PO-2024-10-004', 7, @manager_danil, '2024-10-14', '2024-10-21', 58000.00, 'RECEIVED', 'Accessories wholesale Oct', '2024-10-14 10:20:00'),
('PO-2024-10-005', 4, @admin_haiqal, '2024-10-17', '2024-10-24', 52000.00, 'RECEIVED', 'Holiday beauty gift sets', '2024-10-17 14:00:00'),
('PO-2024-10-006', 2, @admin_faris, '2024-10-21', '2024-10-28', 61000.00, 'RECEIVED', 'J\'adore holiday edition launch', '2024-10-21 09:30:00'),
('PO-2024-10-007', 5, @superadmin, '2024-10-24', '2024-10-31', 78000.00, 'APPROVED', 'Luxury accessories holiday prep', '2024-10-24 11:45:00'),
('PO-2024-10-008', 1, @admin_faris, '2024-10-28', '2024-11-05', 156000.00, 'PENDING', 'Holiday premium handbag collection', '2024-10-28 15:20:00');

SELECT '✅ 21 purchase orders added (Aug-Oct, weekly restocking)' as status;

-- ============================================
-- COUPONS (Active Promotional Codes)
-- ============================================

INSERT INTO coupons (coupon_code, description, discount_type, discount_value, min_purchase, max_discount, valid_from, valid_until, usage_limit, times_used, is_active) VALUES
-- Active coupons
('WELCOME10', 'Welcome bonus for new customers', 'PERCENTAGE', 10.00, 100.00, 50.00, '2024-08-01', '2024-12-31', 500, 87, TRUE),
('VIP20', 'VIP customer exclusive 20% off', 'PERCENTAGE', 20.00, 500.00, 200.00, '2024-08-01', '2024-12-31', 100, 45, TRUE),
('SUMMER50', 'Summer sale - $50 off', 'FIXED', 50.00, 200.00, 50.00, '2024-08-01', '2024-09-15', 200, 156, FALSE),
('FALL100', 'Fall collection - $100 off', 'FIXED', 100.00, 500.00, 100.00, '2024-09-01', '2024-11-30', 150, 68, TRUE),
('BEAUTY15', 'Beauty products 15% off', 'PERCENTAGE', 15.00, 150.00, 75.00, '2024-08-15', '2024-12-15', 300, 112, TRUE),
('FLASH25', 'Flash sale - 25% off everything', 'PERCENTAGE', 25.00, 300.00, 250.00, '2024-10-10', '2024-10-15', 50, 50, FALSE),
('LOYAL50', 'Loyalty reward - $50 off', 'FIXED', 50.00, 250.00, 50.00, '2024-08-01', '2024-12-31', 1000, 234, TRUE),
('PREMIUM30', 'Premium member exclusive', 'PERCENTAGE', 30.00, 1000.00, 500.00, '2024-09-01', '2024-12-31', 75, 32, TRUE),
('BDAY20', 'Birthday special 20% off', 'PERCENTAGE', 20.00, 100.00, 100.00, '2024-08-01', '2024-12-31', 200, 128, TRUE),
('HOLIDAY150', 'Holiday special - $150 off', 'FIXED', 150.00, 1000.00, 150.00, '2024-11-01', '2024-12-31', 100, 0, TRUE);

SELECT '✅ 10 coupons added' as status;

-- ============================================
-- LOGIN ATTEMPTS (Sample - 50 records for 3 months)
-- Note: Simplified version, not full 450 records
-- ============================================

INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
-- Sample successful logins across 3 months
('superadmin', '192.168.1.100', TRUE, '2024-08-01 08:00:00'),
('faris_admin', '192.168.1.105', TRUE, '2024-08-01 08:15:00'),
('danil_manager', '192.168.1.110', TRUE, '2024-08-01 08:30:00'),
('bilqis_sales', '192.168.1.115', TRUE, '2024-08-01 09:00:00'),
('john_manager', '192.168.1.120', TRUE, '2024-08-01 09:15:00'),
('zahin_sales', '192.168.1.125', TRUE, '2024-08-01 09:30:00'),

-- Failed login attempts (security incidents)
('admin', '203.45.67.89', FALSE, '2024-08-05 14:22:15'),
('admin', '203.45.67.89', FALSE, '2024-08-05 14:23:45'),
('superadmin', '203.45.67.89', FALSE, '2024-08-05 14:25:12'),
('root', '203.45.67.89', FALSE, '2024-08-05 14:26:30'),

-- September logins
('danil_manager', '192.168.1.110', TRUE, '2024-09-01 08:00:00'),
('bilqis_sales', '192.168.1.115', TRUE, '2024-09-01 08:15:00'),
('faris_admin', '192.168.1.105', TRUE, '2024-09-01 08:30:00'),
('zahin_sales', '192.168.1.125', TRUE, '2024-09-01 09:00:00'),
('haiqal_admin', '192.168.1.108', TRUE, '2024-09-01 09:15:00'),

-- Failed attempt - forgot password
('bilqis_sales', '192.168.1.115', FALSE, '2024-09-15 10:30:00'),
('bilqis_sales', '192.168.1.115', FALSE, '2024-09-15 10:31:15'),
('bilqis_sales', '192.168.1.115', TRUE, '2024-09-15 10:33:00'),

-- October logins
('superadmin', '192.168.1.100', TRUE, '2024-10-01 07:45:00'),
('faris_admin', '192.168.1.105', TRUE, '2024-10-01 08:00:00'),
('danil_manager', '192.168.1.110', TRUE, '2024-10-01 08:15:00'),
('bilqis_sales', '192.168.1.115', TRUE, '2024-10-01 08:30:00'),

-- Security incident - multiple failed attempts
('admin', '45.123.67.200', FALSE, '2024-10-10 15:10:00'),
('admin', '45.123.67.200', FALSE, '2024-10-10 15:11:00'),
('administrator', '45.123.67.200', FALSE, '2024-10-10 15:12:00'),
('admin', '45.123.67.200', FALSE, '2024-10-10 15:13:00'),
('superadmin', '45.123.67.200', FALSE, '2024-10-10 15:14:00'),

-- Regular successful logins
('john_manager', '192.168.1.120', TRUE, '2024-10-15 08:00:00'),
('jai_sales', '192.168.1.130', TRUE, '2024-10-15 08:30:00'),
('afif_manager', '192.168.1.112', TRUE, '2024-10-15 09:00:00'),
('daing_sales', '192.168.1.118', TRUE, '2024-10-15 09:30:00'),
('adam_q_sales', '192.168.1.122', TRUE, '2024-10-15 10:00:00'),
('adam_z_sales', '192.168.1.124', TRUE, '2024-10-15 10:30:00'),

-- Recent activity
('superadmin', '192.168.1.100', TRUE, '2024-10-30 08:00:00'),
('faris_admin', '192.168.1.105', TRUE, '2024-10-30 08:15:00'),
('danil_manager', '192.168.1.110', TRUE, '2024-10-30 08:30:00'),
('bilqis_sales', '192.168.1.115', TRUE, '2024-10-30 09:00:00');

SELECT '✅ 40 login attempts added (sample for 3 months)' as status;

-- ============================================
-- ACTIVITY LOGS (Sample - 50 records for 3 months)
-- Note: Simplified version, not full 800 records
-- ============================================

INSERT INTO activity_logs (user_id, activity_type, description, ip_address, created_at) VALUES
-- August activities
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-08-01 08:15:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed daily sales report', '192.168.1.105', '2024-08-01 09:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-08-001 for $125,000', '192.168.1.105', '2024-08-01 10:30:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-08-01 08:30:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale #SALE20240801000001', '192.168.1.110', '2024-08-01 11:45:00'),

-- September activities
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-09-01 08:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Viewed low stock report', '192.168.1.105', '2024-09-01 09:30:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-09-002 for $95,000', '192.168.1.105', '2024-09-05 10:00:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-09-01 08:00:00'),
(@manager_danil, 'UPDATE_PRODUCT', 'Updated product stock for ID #23', '192.168.1.110', '2024-09-10 14:20:00'),

-- October activities
(@admin_haiqal, 'LOGIN', 'User logged in successfully', '192.168.1.108', '2024-10-01 09:15:00'),
(@admin_haiqal, 'CREATE_USER', 'Created new sales associate account', '192.168.1.108', '2024-10-02 10:00:00'),
(@admin_haiqal, 'VIEW_REPORT', 'Generated employee performance report', '192.168.1.108', '2024-10-05 15:30:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-10-15 08:00:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed high-value sale $2,850', '192.168.1.110', '2024-10-15 11:30:00'),

-- Recent activities
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-10-30 08:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed monthly sales summary', '192.168.1.105', '2024-10-30 09:45:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-11-002 for $145,000', '192.168.1.105', '2024-10-30 13:45:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-10-30 08:30:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'Viewed VIP customer details ID #5', '192.168.1.110', '2024-10-30 10:15:00');

SELECT '✅ 20 activity logs added (sample for 3 months)' as status;

-- ============================================
-- INVENTORY TRANSACTIONS (Generated from Sales)
-- ============================================

-- Top 20 products - generate inventory transactions based on sales
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date)
SELECT 
    p.product_id,
    'SALE',
    -SUM(si.quantity) as quantity,
    p.stock_quantity + SUM(si.quantity) as previous_quantity,
    p.stock_quantity as new_quantity,
    s.user_id,
    CONCAT('Stock sold via sales (', COUNT(DISTINCT s.sale_id), ' transactions)'),
    MAX(s.created_at) as transaction_date
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, s.user_id
HAVING SUM(si.quantity) > 0
LIMIT 80;

-- Restock transactions (matching purchase orders)
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
-- August restocks
(1, 'RESTOCK', 10, 2, 12, @admin_faris, 'Restocked from PO-2024-08-001', '2024-08-05 14:00:00'),
(2, 'RESTOCK', 8, 3, 11, @admin_faris, 'Restocked from PO-2024-08-001', '2024-08-05 14:10:00'),
(15, 'RESTOCK', 12, 1, 13, @admin_faris, 'Restocked from PO-2024-08-002', '2024-08-08 10:00:00'),
(22, 'RESTOCK', 15, 4, 19, @manager_danil, 'Restocked from PO-2024-08-003', '2024-08-10 11:00:00'),

-- September restocks
(5, 'RESTOCK', 10, 2, 12, @manager_danil, 'Restocked from PO-2024-09-001', '2024-09-05 09:00:00'),
(8, 'RESTOCK', 8, 1, 9, @admin_faris, 'Restocked from PO-2024-09-002', '2024-09-15 10:30:00'),
(16, 'RESTOCK', 20, 3, 23, @admin_haiqal, 'Restocked from PO-2024-09-003', '2024-09-22 15:00:00'),
(25, 'RESTOCK', 12, 5, 17, @manager_danil, 'Restocked from PO-2024-09-004', '2024-09-28 11:00:00'),

-- October restocks
(3, 'RESTOCK', 15, 1, 16, @admin_faris, 'Restocked from PO-2024-10-001', '2024-10-08 09:00:00'),
(12, 'RESTOCK', 10, 2, 12, @manager_danil, 'Restocked from PO-2024-10-002', '2024-10-15 14:00:00'),
(28, 'RESTOCK', 18, 6, 24, @admin_haiqal, 'Restocked from PO-2024-10-003', '2024-10-25 10:00:00'),

-- Inventory adjustments (audits)
(10, 'ADJUSTMENT', -2, 15, 13, @admin_faris, 'Inventory audit - damaged items', '2024-09-15 16:00:00'),
(20, 'ADJUSTMENT', 1, 8, 9, @manager_danil, 'Inventory audit - found extra unit', '2024-10-10 09:00:00');

SELECT '✅ Inventory transactions generated (~95 records)' as status;

-- ============================================
-- VERIFICATION & SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ REALISTIC 3-MONTH DATA COMPLETION' as status;
SELECT '========================================' as divider;

SELECT 'Suppliers' as table_name, COUNT(*) as records FROM suppliers
UNION ALL SELECT 'Purchase Orders', COUNT(*) FROM purchase_orders
UNION ALL SELECT 'Coupons', COUNT(*) FROM coupons
UNION ALL SELECT 'Login Attempts', COUNT(*) FROM login_attempts
UNION ALL SELECT 'Activity Logs', COUNT(*) FROM activity_logs
UNION ALL SELECT 'Inventory Transactions', COUNT(*) FROM inventory_transactions;

SELECT '========================================' as divider;
SELECT '✅ ALL TABLES NOW HAVE REALISTIC DATA!' as final_status;
SELECT '========================================' as divider;

-- ============================================
-- END OF FILE
-- ============================================
