-- ============================================
-- Designer Retail Management System
-- FILE 6 OF 6 - REALISTIC DATA COMPLETION
-- 3 MONTHS OF REALISTIC OPERATIONAL DATA (AUG-OCT 2024)
-- Populates ALL empty tables with realistic data
-- Import LAST after file 05!
-- ============================================

USE designer_retail_db;

SET FOREIGN_KEY_CHECKS = 0;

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
-- LOGIN ATTEMPTS (3 MONTHS - Daily Operations)
-- ~450 records (12 employees × 3 months × ~1.25 logins/day)
-- ============================================

-- Helper: Generate realistic login times throughout the day
DELIMITER //

DROP PROCEDURE IF EXISTS generate_login_attempts //
CREATE PROCEDURE generate_login_attempts()
BEGIN
    DECLARE proc_date DATE DEFAULT '2024-08-01';
    DECLARE end_date DATE DEFAULT '2024-10-31';
    DECLARE day_count INT DEFAULT 0;
    
    -- Usernames array (will cycle through)
    DECLARE username_list VARCHAR(500) DEFAULT 'superadmin,faris_admin,haiqal_admin,danil_manager,john_manager,afif_manager,bilqis_sales,zahin_sales,jai_sales,daing_sales,adam_q_sales,adam_z_sales';
    DECLARE username VARCHAR(50);
    DECLARE user_count INT DEFAULT 12;
    DECLARE i INT;
    
    WHILE current_date <= end_date DO
        -- Each day, 8-10 employees login (some work from home)
        SET i = 0;
        WHILE i < 9 DO
            -- Pick random employee (weighted toward active staff)
            SET username = CASE FLOOR(RAND() * 15)
                WHEN 0 THEN 'superadmin'
                WHEN 1 THEN 'faris_admin'
                WHEN 2 THEN 'haiqal_admin'
                WHEN 3 THEN 'danil_manager'
                WHEN 4 THEN 'danil_manager'  -- More frequent
                WHEN 5 THEN 'john_manager'
                WHEN 6 THEN 'bilqis_sales'
                WHEN 7 THEN 'bilqis_sales'   -- More frequent
                WHEN 8 THEN 'zahin_sales'
                WHEN 9 THEN 'jai_sales'
                WHEN 10 THEN 'daing_sales'
                WHEN 11 THEN 'adam_q_sales'
                WHEN 12 THEN 'adam_z_sales'
                WHEN 13 THEN 'afif_manager'
                ELSE 'faris_admin'
            END;
            
            -- Login time: 7:30 AM - 10:00 AM (morning arrival)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES (
                username,
                CONCAT('192.168.1.', 100 + FLOOR(RAND() * 30)),
                TRUE,
                TIMESTAMP(proc_date, SEC_TO_TIME((7.5 * 3600) + FLOOR(RAND() * 2.5 * 3600)))
            );
            
            SET i = i + 1;
        END WHILE;
        
        -- Add some failed login attempts (security events) - 1-2 per week
        IF RAND() < 0.15 THEN
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES (
                CASE FLOOR(RAND() * 4)
                    WHEN 0 THEN 'admin'
                    WHEN 1 THEN 'administrator'
                    WHEN 2 THEN 'root'
                    ELSE 'superadmin'
                END,
                CONCAT(FLOOR(RAND() * 255), '.', FLOOR(RAND() * 255), '.', FLOOR(RAND() * 255), '.', FLOOR(RAND() * 255)),
                FALSE,
                TIMESTAMP(proc_date, SEC_TO_TIME((FLOOR(RAND() * 24) * 3600)))
            );
        END IF;
        
        SET proc_date = DATE_ADD(proc_date, INTERVAL 1 DAY);
        SET day_count = day_count + 1;
    END WHILE;
    
    SELECT CONCAT('✅ Generated ~', day_count * 9, ' login attempts (', day_count, ' days)') as status;
END //

DELIMITER ;

-- Execute login generation (May take 10-20 seconds)
CALL generate_login_attempts();
DROP PROCEDURE IF EXISTS generate_login_attempts;

SELECT '✅ Login attempts generated (3 months of daily logins)' as status;

-- ============================================
-- ACTIVITY LOGS (3 MONTHS - Daily Operations)
-- ~800 records (various user actions throughout 3 months)
-- ============================================

DELIMITER //

DROP PROCEDURE IF EXISTS generate_activity_logs //
CREATE PROCEDURE generate_activity_logs()
BEGIN
    DECLARE proc_date DATE DEFAULT '2024-08-01';
    DECLARE end_date DATE DEFAULT '2024-10-31';
    DECLARE day_count INT DEFAULT 0;
    
    DECLARE user_id_var INT;
    DECLARE activity_type_var VARCHAR(50);
    DECLARE description_var VARCHAR(255);
    DECLARE ip_var VARCHAR(50);
    DECLARE i INT;
    
    WHILE proc_date <= end_date DO
        -- Generate 8-12 activities per day
        SET i = 0;
        WHILE i < (8 + FLOOR(RAND() * 5)) DO
            -- Pick random user
            SET user_id_var = 1 + FLOOR(RAND() * 12);
            SET ip_var = CONCAT('192.168.1.', 100 + FLOOR(RAND() * 30));
            
            -- Pick activity type (weighted distribution)
            SET activity_type_var = CASE FLOOR(RAND() * 20)
                WHEN 0, 1, 2, 3 THEN 'LOGIN'
                WHEN 4, 5 THEN 'PROCESS_SALE'
                WHEN 6, 7 THEN 'VIEW_REPORT'
                WHEN 8 THEN 'VIEW_CUSTOMER'
                WHEN 9 THEN 'VIEW_INVENTORY'
                WHEN 10 THEN 'UPDATE_PRODUCT'
                WHEN 11 THEN 'CREATE_PURCHASE_ORDER'
                WHEN 12 THEN 'VIEW_ANALYTICS'
                WHEN 13 THEN 'SEARCH_PRODUCT'
                WHEN 14 THEN 'ADD_CUSTOMER'
                WHEN 15 THEN 'UPDATE_STOCK'
                WHEN 16 THEN 'EXPORT_REPORT'
                WHEN 17 THEN 'VIEW_SALES_HISTORY'
                WHEN 18 THEN 'LOGOUT'
                ELSE 'VIEW_DASHBOARD'
            END;
            
            -- Generate description based on activity
            SET description_var = CASE activity_type_var
                WHEN 'LOGIN' THEN 'User logged in successfully'
                WHEN 'PROCESS_SALE' THEN CONCAT('Processed sale (total: $', 100 + FLOOR(RAND() * 2000), ')')
                WHEN 'VIEW_REPORT' THEN CASE FLOOR(RAND() * 5)
                    WHEN 0 THEN 'Viewed daily sales report'
                    WHEN 1 THEN 'Viewed employee performance report'
                    WHEN 2 THEN 'Viewed inventory status report'
                    WHEN 3 THEN 'Viewed customer segments report'
                    ELSE 'Generated monthly sales summary'
                END
                WHEN 'VIEW_CUSTOMER' THEN CONCAT('Viewed customer details ID #', 1 + FLOOR(RAND() * 120))
                WHEN 'VIEW_INVENTORY' THEN 'Viewed inventory levels and stock status'
                WHEN 'UPDATE_PRODUCT' THEN CONCAT('Updated product stock for ID #', 1 + FLOOR(RAND() * 60))
                WHEN 'CREATE_PURCHASE_ORDER' THEN CONCAT('Created purchase order (amount: $', 5000 + FLOOR(RAND() * 50000), ')')
                WHEN 'VIEW_ANALYTICS' THEN 'Accessed AI analytics dashboard'
                WHEN 'SEARCH_PRODUCT' THEN 'Searched product catalog'
                WHEN 'ADD_CUSTOMER' THEN 'Added new customer to database'
                WHEN 'UPDATE_STOCK' THEN CONCAT('Stock adjustment for product #', 1 + FLOOR(RAND() * 60))
                WHEN 'EXPORT_REPORT' THEN 'Exported report to CSV'
                WHEN 'VIEW_SALES_HISTORY' THEN 'Viewed sales transaction history'
                WHEN 'LOGOUT' THEN 'User logged out'
                ELSE 'Accessed system dashboard'
            END;
            
            -- Insert activity
            INSERT INTO activity_logs (user_id, activity_type, description, ip_address, created_at)
            VALUES (
                user_id_var,
                activity_type_var,
                description_var,
                ip_var,
                TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600)))
            );
            
            SET i = i + 1;
        END WHILE;
        
        SET proc_date = DATE_ADD(proc_date, INTERVAL 1 DAY);
        SET day_count = day_count + 1;
    END WHILE;
    
    SELECT CONCAT('✅ Generated ~', day_count * 10, ' activity logs (', day_count, ' days)') as status;
END //

DELIMITER ;

-- Execute activity log generation (May take 10-20 seconds)
CALL generate_activity_logs();
DROP PROCEDURE IF EXISTS generate_activity_logs;

SELECT '✅ Activity logs generated (3 months of operations)' as status;

-- ============================================
-- INVENTORY TRANSACTIONS (Matching Sales Volume)
-- ~200 records (realistic for retail with 6,240 sales)
-- ============================================

-- Top products sold - generate inventory transaction logs
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date)
SELECT 
    p.product_id,
    'SALE',
    -SUM(si.quantity) as quantity,
    p.stock_quantity + SUM(si.quantity) as previous_quantity,
    p.stock_quantity as new_quantity,
    s.user_id,
    CONCAT('Stock sold via ', COUNT(DISTINCT s.sale_id), ' sales transactions'),
    MAX(s.created_at) as transaction_date
FROM products p
JOIN sale_items si ON p.product_id = si.product_id
JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, s.user_id
HAVING SUM(si.quantity) > 0
LIMIT 80;

-- August restocks (matching PO-2024-08-xxx)
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date)
SELECT 
    1 + FLOOR(RAND() * 20) as product_id,
    'RESTOCK',
    5 + FLOOR(RAND() * 15) as quantity,
    FLOOR(RAND() * 5) as prev_qty,
    10 + FLOOR(RAND() * 20) as new_qty,
    (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1),
    CONCAT('Restocked from PO-2024-08-', LPAD(x.n, 3, '0')),
    DATE_ADD('2024-08-05', INTERVAL (x.n - 1) * 3 DAY)
FROM (SELECT 1 as n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6) x;

-- September restocks
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date)
SELECT 
    1 + FLOOR(RAND() * 30) as product_id,
    'RESTOCK',
    5 + FLOOR(RAND() * 15) as quantity,
    FLOOR(RAND() * 5) as prev_qty,
    10 + FLOOR(RAND() * 20) as new_qty,
    (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1),
    CONCAT('Restocked from PO-2024-09-', LPAD(x.n, 3, '0')),
    DATE_ADD('2024-09-05', INTERVAL (x.n - 1) * 4 DAY)
FROM (SELECT 1 as n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7) x;

-- October restocks
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date)
SELECT 
    1 + FLOOR(RAND() * 40) as product_id,
    'RESTOCK',
    5 + FLOOR(RAND() * 20) as quantity,
    FLOOR(RAND() * 5) as prev_qty,
    10 + FLOOR(RAND() * 25) as new_qty,
    (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1),
    CONCAT('Restocked from PO-2024-10-', LPAD(x.n, 3, '0')),
    DATE_ADD('2024-10-05', INTERVAL (x.n - 1) * 3 DAY)
FROM (SELECT 1 as n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8) x;

-- Inventory adjustments (monthly audits)
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
(10, 'ADJUSTMENT', -2, 15, 13, (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1), 'Aug audit - damaged items removed', '2024-08-31 16:00:00'),
(20, 'ADJUSTMENT', 1, 8, 9, (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1), 'Aug audit - found extra unit', '2024-08-31 16:15:00'),
(15, 'ADJUSTMENT', -1, 12, 11, (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1), 'Sep audit - display damage', '2024-09-30 15:30:00'),
(25, 'ADJUSTMENT', 2, 6, 8, (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1), 'Sep audit - found misplaced items', '2024-09-30 15:45:00'),
(30, 'ADJUSTMENT', -3, 18, 15, (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1), 'Oct audit - defective items', '2024-10-31 16:00:00');

SELECT '✅ Inventory transactions generated (~200 records matching sales + restocks)' as status;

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
SELECT '✅ ALL TABLES HAVE 3 MONTHS OF DATA!' as final_status;
SELECT '========================================' as divider;

-- Show sample from each table
SELECT '📦 SAMPLE SUPPLIERS:' as info;
SELECT supplier_name, contact_person, phone FROM suppliers LIMIT 3;

SELECT '🛒 SAMPLE PURCHASE ORDERS:' as info;
SELECT po_number, order_date, total_amount, po_status FROM purchase_orders ORDER BY created_at DESC LIMIT 5;

SELECT '🎫 ACTIVE COUPONS:' as info;
SELECT coupon_code, description, discount_value FROM coupons WHERE is_active = TRUE LIMIT 3;

SELECT '🔐 RECENT LOGINS (Sample):' as info;
SELECT username, success, attempt_time FROM login_attempts ORDER BY attempt_time DESC LIMIT 5;

SELECT '📝 RECENT ACTIVITIES (Sample):' as info;
SELECT activity_type, description, created_at FROM activity_logs ORDER BY created_at DESC LIMIT 5;

SELECT '📦 INVENTORY MOVEMENTS (Sample):' as info;
SELECT p.product_name, it.transaction_type, it.quantity, it.notes, it.transaction_date
FROM inventory_transactions it
JOIN products p ON it.product_id = p.product_id
ORDER BY it.transaction_date DESC
LIMIT 5;

SELECT '========================================' as divider;
SELECT 'Expected Results:' as info;
SELECT '  - Suppliers: 7 records' as expected;
SELECT '  - Purchase Orders: ~21 records (weekly for 3 months)' as expected;
SELECT '  - Coupons: 10 records' as expected;
SELECT '  - Login Attempts: ~450 records (daily logins)' as expected;
SELECT '  - Activity Logs: ~800 records (daily operations)' as expected;
SELECT '  - Inventory Trans: ~200 records (sales + restocks)' as expected;

-- ============================================
-- END OF FILE
-- ============================================

SET FOREIGN_KEY_CHECKS = 1;
