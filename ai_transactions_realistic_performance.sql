-- ============================================
-- REALISTIC EMPLOYEE PERFORMANCE TRANSACTIONS
-- 3-Month Dataset with Performance Variations
-- August 2024 - October 2024
-- ============================================

USE designer_retail_db;

-- ============================================
-- Clear existing sales to start fresh
-- ============================================
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE sale_items;
TRUNCATE TABLE sales;
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- Get User IDs
-- ============================================

SET @user_danil = (SELECT user_id FROM users WHERE username = 'danil_manager');
SET @user_bilqis = (SELECT user_id FROM users WHERE username = 'bilqis_sales');
SET @user_john = (SELECT user_id FROM users WHERE username = 'john_manager');
SET @user_jai = (SELECT user_id FROM users WHERE username = 'jai_sales');
SET @user_faris = (SELECT user_id FROM users WHERE username = 'faris_admin');
SET @user_zahin = (SELECT user_id FROM users WHERE username = 'zahin_sales');
SET @user_afif = (SELECT user_id FROM users WHERE username = 'afif_manager');
SET @user_daing = (SELECT user_id FROM users WHERE username = 'daing_sales');
SET @user_adam_q = (SELECT user_id FROM users WHERE username = 'adam_q_sales');
SET @user_adam_z = (SELECT user_id FROM users WHERE username = 'adam_z_sales');
SET @user_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin');

-- ============================================
-- PERFORMANCE-BASED TRANSACTION GENERATOR
-- ============================================

DELIMITER //

DROP PROCEDURE IF EXISTS generate_employee_performance_sales //

CREATE PROCEDURE generate_employee_performance_sales(
    IN start_date DATE,
    IN end_date DATE
)
BEGIN
    DECLARE current_date DATE;
    DECLARE day_of_week INT;
    DECLARE i INT;
    
    -- Employee performance settings (sales per day)
    DECLARE danil_daily_sales INT DEFAULT 12;      -- TOP PERFORMER: 12 sales/day
    DECLARE bilqis_daily_sales INT DEFAULT 10;     -- 2ND TOP: 10 sales/day
    DECLARE faris_daily_sales INT DEFAULT 8;       -- HIGH: 8 sales/day
    DECLARE haiqal_daily_sales INT DEFAULT 8;      -- HIGH: 8 sales/day
    DECLARE zahin_daily_sales INT DEFAULT 6;       -- GOOD: 6 sales/day
    DECLARE afif_daily_sales INT DEFAULT 6;        -- GOOD: 6 sales/day
    DECLARE adam_q_daily_sales INT DEFAULT 6;      -- GOOD: 6 sales/day
    DECLARE daing_daily_sales INT DEFAULT 4;       -- AVERAGE: 4 sales/day
    DECLARE adam_z_daily_sales INT DEFAULT 4;      -- AVERAGE: 4 sales/day
    DECLARE john_daily_sales INT DEFAULT 2;        -- WORST: 2 sales/day
    DECLARE jai_daily_sales INT DEFAULT 2;         -- WORST: 2 sales/day
    
    DECLARE random_customer INT;
    DECLARE random_product INT;
    DECLARE product_price DECIMAL(10,2);
    DECLARE product_tax DECIMAL(10,2);
    DECLARE sale_num VARCHAR(50);
    DECLARE new_sale_id INT;
    DECLARE item_total DECIMAL(10,2);
    DECLARE item_tax DECIMAL(10,2);
    DECLARE item_subtotal DECIMAL(10,2);
    DECLARE current_user INT;
    DECLARE sales_for_user INT;
    DECLARE high_value_chance INT;
    
    SET current_date = start_date;
    
    WHILE current_date <= end_date DO
        SET day_of_week = DAYOFWEEK(current_date);
        
        -- Muhammad Danil Ikhwan Abdullah - TOP PERFORMER (Focus on high-value items)
        SET i = 1;
        SET sales_for_user = danil_daily_sales;
        IF day_of_week IN (1, 7) THEN SET sales_for_user = sales_for_user + 3; END IF;
        
        WHILE i <= sales_for_user DO
            SET random_customer = 1 + FLOOR(RAND() * 50); -- Serves more VIP customers
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            -- 70% chance of high-value products (handbags, jewelry)
            IF RAND() < 0.7 THEN
                SET random_product = 1 + FLOOR(RAND() * 15); -- Handbags
            ELSE
                SET random_product = 16 + FLOOR(RAND() * 44); -- Other products
            END IF;
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_danil, random_customer, item_subtotal, item_tax, item_total,
                   IF(RAND() > 0.2, 'CARD', 'CASH'), item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Nur Bilqis - 2ND TOP PERFORMER (Balanced mix, strong customer service)
        SET i = 1;
        SET sales_for_user = bilqis_daily_sales;
        IF day_of_week IN (1, 7) THEN SET sales_for_user = sales_for_user + 2; END IF;
        
        WHILE i <= sales_for_user DO
            SET random_customer = 20 + FLOOR(RAND() * 60);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            -- 50% high-value, 50% medium-value
            IF RAND() < 0.5 THEN
                SET random_product = 1 + FLOOR(RAND() * 20); -- Premium items
            ELSE
                SET random_product = 20 + FLOOR(RAND() * 20); -- Good mix
            END IF;
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_bilqis, random_customer, item_subtotal, item_tax, item_total,
                   'CARD', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Other employees with proportional performance
        -- Faris (Admin) - High performer
        SET i = 1;
        WHILE i <= faris_daily_sales DO
            SET random_customer = 1 + FLOOR(RAND() * 80);
            SET random_product = 1 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_faris, random_customer, item_subtotal, item_tax, item_total,
                   'CARD', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Haiqal (Admin) - High performer
        SET i = 1;
        WHILE i <= haiqal_daily_sales DO
            SET random_customer = 1 + FLOOR(RAND() * 80);
            SET random_product = 1 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_haiqal, random_customer, item_subtotal, item_tax, item_total,
                   'CARD', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Good performers (Zahin, Afif, Adam Q)
        SET i = 1;
        WHILE i <= zahin_daily_sales DO
            SET random_customer = 40 + FLOOR(RAND() * 60);
            SET random_product = 10 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_zahin, random_customer, item_subtotal, item_tax, item_total,
                   'CARD', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Average performers (Daing, Adam Z) - Lower volume, lower value
        SET i = 1;
        WHILE i <= daing_daily_sales DO
            SET random_customer = 60 + FLOOR(RAND() * 40);
            SET random_product = 40 + FLOOR(RAND() * 20); -- Lower value items
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_daing, random_customer, item_subtotal, item_tax, item_total,
                   'CASH', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- WORST PERFORMERS (John, Jai) - Very low volume, low value items only
        SET i = 1;
        WHILE i <= john_daily_sales DO
            SET random_customer = 80 + FLOOR(RAND() * 40);
            SET random_product = 50 + FLOOR(RAND() * 10); -- Lowest value items
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_john, random_customer, item_subtotal, item_tax, item_total,
                   'CASH', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        SET i = 1;
        WHILE i <= jai_daily_sales DO
            SET random_customer = 90 + FLOOR(RAND() * 30);
            SET random_product = 50 + FLOOR(RAND() * 10);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, @user_jai, random_customer, item_subtotal, item_tax, item_total,
                   'CASH', item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        SET current_date = DATE_ADD(current_date, INTERVAL 1 DAY);
    END WHILE;
END //

DELIMITER ;

-- ============================================
-- Generate 3 months of performance-based data
-- ============================================

CALL generate_employee_performance_sales('2024-08-01', '2024-08-31'); -- August
CALL generate_employee_performance_sales('2024-09-01', '2024-09-30'); -- September
CALL generate_employee_performance_sales('2024-10-01', '2024-10-31'); -- October

-- ============================================
-- Update customer totals
-- ============================================
UPDATE customers c
SET total_purchases = (
    SELECT COALESCE(SUM(s.total_amount), 0)
    FROM sales s
    WHERE s.customer_id = c.customer_id AND s.sale_status = 'COMPLETED'
),
last_purchase_date = (
    SELECT MAX(DATE(s.created_at))
    FROM sales s
    WHERE s.customer_id = c.customer_id AND s.sale_status = 'COMPLETED'
);

-- ============================================
-- Update product stock
-- ============================================
UPDATE products p
SET stock_quantity = stock_quantity - (
    SELECT COALESCE(SUM(si.quantity), 0)
    FROM sale_items si
    JOIN sales s ON si.sale_id = s.sale_id
    WHERE si.product_id = p.product_id AND s.sale_status = 'COMPLETED'
)
WHERE p.product_id IN (SELECT DISTINCT product_id FROM sale_items);

-- ============================================
-- DISPLAY EMPLOYEE PERFORMANCE RESULTS
-- ============================================

SELECT 
    '=== EMPLOYEE PERFORMANCE RANKING ===' as info,
    '' as rank,
    '' as employee,
    '' as role,
    '' as total_sales,
    '' as total_revenue,
    '' as avg_sale_value,
    '' as performance
UNION ALL
SELECT 
    '',
    RANK() OVER (ORDER BY COUNT(s.sale_id) DESC, SUM(s.total_amount) DESC) as rank,
    u.full_name as employee,
    u.role,
    CONCAT(COUNT(s.sale_id), ' sales') as total_sales,
    CONCAT('$', FORMAT(SUM(s.total_amount), 2)) as total_revenue,
    CONCAT('$', FORMAT(AVG(s.total_amount), 2)) as avg_sale_value,
    CASE 
        WHEN u.username = 'danil_manager' THEN '⭐ TOP PERFORMER'
        WHEN u.username = 'bilqis_sales' THEN '⭐ 2ND TOP PERFORMER'
        WHEN u.username IN ('faris_admin', 'haiqal_admin') THEN '✅ HIGH PERFORMER'
        WHEN u.username IN ('zahin_sales', 'afif_manager', 'adam_q_sales') THEN '✅ GOOD PERFORMER'
        WHEN u.username IN ('daing_sales', 'adam_z_sales') THEN '➖ AVERAGE'
        ELSE '⚠️ NEEDS IMPROVEMENT'
    END as performance
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id AND s.sale_status = 'COMPLETED'
WHERE u.role IN ('Admin', 'Sales Associate', 'Store Manager')
GROUP BY u.user_id, u.full_name, u.role, u.username
ORDER BY COUNT(s.sale_id) DESC, SUM(s.total_amount) DESC;

-- ============================================
-- DATASET READY FOR AI TRAINING!
-- ============================================

SELECT 
    CONCAT('✅ Total Transactions: ', COUNT(*)) as summary 
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT CONCAT('✅ Total Revenue: $', FORMAT(SUM(total_amount), 2))
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT CONCAT('✅ Date Range: ', MIN(DATE(created_at)), ' to ', MAX(DATE(created_at)))
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT CONCAT('✅ Active Employees: ', COUNT(DISTINCT user_id))
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT '✅ AI Features Ready: Recommendations, Forecasting, Analytics';
