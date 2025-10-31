-- ============================================
-- REALISTIC EMPLOYEE PERFORMANCE TRANSACTIONS
-- 3-Month Dataset with Performance Variations
-- August 2024 - October 2024
-- ============================================

USE designer_retail_db;

-- ============================================
-- Get User IDs for Transaction Assignment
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
    DECLARE proc_date DATE;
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
    DECLARE proc_user INT;
    DECLARE sales_for_user INT;
    DECLARE high_value_chance INT;
    
    SET proc_date = start_date;
    
    WHILE proc_date <= end_date DO
        SET day_of_week = DAYOFWEEK(proc_date);
        
        -- Muhammad Danil Ikhwan Abdullah - TOP PERFORMER (Focus on high-value items)
        SET i = 1;
        SET sales_for_user = danil_daily_sales;
        IF day_of_week IN (1, 7) THEN SET sales_for_user = sales_for_user + 3; END IF;
        
        WHILE i <= sales_for_user DO
            SET random_customer = 1 + FLOOR(RAND() * 100); -- Serves customers from all segments
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   CASE 
                       WHEN RAND() < 0.50 THEN 'CARD'
                       WHEN RAND() < 0.80 THEN 'CASH'
                       WHEN RAND() < 0.95 THEN 'MOBILE'
                       ELSE 'BANK_TRANSFER'
                   END, item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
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
            SET random_customer = 1 + FLOOR(RAND() * 100);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Other employees with proportional performance
        -- Faris (Admin) - High performer
        SET i = 1;
        WHILE i <= faris_daily_sales DO
            SET random_customer = 1 + FLOOR(RAND() * 100);
            SET random_product = 1 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Haiqal (Admin) - High performer
        SET i = 1;
        WHILE i <= haiqal_daily_sales DO
            SET random_customer = 1 + FLOOR(RAND() * 100);
            SET random_product = 1 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Good performers (Zahin, Afif, Adam Q)
        SET i = 1;
        WHILE i <= zahin_daily_sales DO
            SET random_customer = 20 + FLOOR(RAND() * 90);
            SET random_product = 10 + FLOOR(RAND() * 40);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- Average performers (Daing, Adam Z) - Lower volume, lower value
        SET i = 1;
        WHILE i <= daing_daily_sales DO
            SET random_customer = 40 + FLOOR(RAND() * 80);
            SET random_product = 40 + FLOOR(RAND() * 20); -- Lower value items
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   CASE 
                       WHEN RAND() < 0.50 THEN 'CARD'
                       WHEN RAND() < 0.80 THEN 'CASH'
                       WHEN RAND() < 0.95 THEN 'MOBILE'
                       ELSE 'BANK_TRANSFER'
                   END, item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        -- WORST PERFORMERS (John, Jai) - Very low volume, low value items only
        SET i = 1;
        WHILE i <= john_daily_sales DO
            SET random_customer = 60 + FLOOR(RAND() * 60);
            SET random_product = 50 + FLOOR(RAND() * 10); -- Lowest value items
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   CASE 
                       WHEN RAND() < 0.50 THEN 'CARD'
                       WHEN RAND() < 0.80 THEN 'CASH'
                       WHEN RAND() < 0.95 THEN 'MOBILE'
                       ELSE 'BANK_TRANSFER'
                   END, item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        SET i = 1;
        WHILE i <= jai_daily_sales DO
            SET random_customer = 70 + FLOOR(RAND() * 50);
            SET random_product = 50 + FLOOR(RAND() * 10);
            SET sale_num = CONCAT('SALE', DATE_FORMAT(proc_date, '%Y%m%d'), LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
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
                   CASE 
                       WHEN RAND() < 0.50 THEN 'CARD'
                       WHEN RAND() < 0.80 THEN 'CASH'
                       WHEN RAND() < 0.95 THEN 'MOBILE'
                       ELSE 'BANK_TRANSFER'
                   END, item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(proc_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        SET proc_date = DATE_ADD(proc_date, INTERVAL 1 DAY);
    END WHILE;
END //

DELIMITER ;

-- ============================================
-- Insert 120 customers for sales transactions
-- ============================================

-- VIP Customers (20) - IDs 1-20
INSERT IGNORE INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points) VALUES
('Sophia Anderson', 'sophia.anderson@email.com', '555-0101', 'VIP', 0, 0),
('Isabella Martinez', 'isabella.m@email.com', '555-0102', 'VIP', 0, 0),
('Emma Thompson', 'emma.thompson@email.com', '555-0103', 'VIP', 0, 0),
('Olivia Davis', 'olivia.davis@email.com', '555-0104', 'VIP', 0, 0),
('Charlotte Wilson', 'charlotte.w@email.com', '555-0105', 'VIP', 0, 0),
('Amelia Brown', 'amelia.brown@email.com', '555-0106', 'VIP', 0, 0),
('Mia Taylor', 'mia.taylor@email.com', '555-0107', 'VIP', 0, 0),
('Harper Moore', 'harper.moore@email.com', '555-0108', 'VIP', 0, 0),
('Evelyn Jackson', 'evelyn.jackson@email.com', '555-0109', 'VIP', 0, 0),
('Abigail White', 'abigail.white@email.com', '555-0110', 'VIP', 0, 0),
('Emily Harris', 'emily.harris@email.com', '555-0111', 'VIP', 0, 0),
('Elizabeth Martin', 'elizabeth.martin@email.com', '555-0112', 'VIP', 0, 0),
('Victoria Garcia', 'victoria.garcia@email.com', '555-0113', 'VIP', 0, 0),
('Madison Rodriguez', 'madison.r@email.com', '555-0114', 'VIP', 0, 0),
('Scarlett Lee', 'scarlett.lee@email.com', '555-0115', 'VIP', 0, 0),
('Grace Walker', 'grace.walker@email.com', '555-0116', 'VIP', 0, 0),
('Chloe Hall', 'chloe.hall@email.com', '555-0117', 'VIP', 0, 0),
('Penelope Allen', 'penelope.allen@email.com', '555-0118', 'VIP', 0, 0),
('Layla Young', 'layla.young@email.com', '555-0119', 'VIP', 0, 0),
('Zoe King', 'zoe.king@email.com', '555-0120', 'VIP', 0, 0);

-- Premium Customers (30) - IDs 21-50
INSERT IGNORE INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points) VALUES
('Aria Wright', 'aria.wright@email.com', '555-0201', 'Premium', 0, 0),
('Luna Lopez', 'luna.lopez@email.com', '555-0202', 'Premium', 0, 0),
('Aurora Hill', 'aurora.hill@email.com', '555-0203', 'Premium', 0, 0),
('Stella Scott', 'stella.scott@email.com', '555-0204', 'Premium', 0, 0),
('Hazel Green', 'hazel.green@email.com', '555-0205', 'Premium', 0, 0),
('Violet Adams', 'violet.adams@email.com', '555-0206', 'Premium', 0, 0),
('Savannah Baker', 'savannah.baker@email.com', '555-0207', 'Premium', 0, 0),
('Brooklyn Nelson', 'brooklyn.n@email.com', '555-0208', 'Premium', 0, 0),
('Bella Carter', 'bella.carter@email.com', '555-0209', 'Premium', 0, 0),
('Claire Mitchell', 'claire.mitchell@email.com', '555-0210', 'Premium', 0, 0),
('Skylar Perez', 'skylar.perez@email.com', '555-0211', 'Premium', 0, 0),
('Lucy Roberts', 'lucy.roberts@email.com', '555-0212', 'Premium', 0, 0),
('Paisley Turner', 'paisley.turner@email.com', '555-0213', 'Premium', 0, 0),
('Audrey Phillips', 'audrey.phillips@email.com', '555-0214', 'Premium', 0, 0),
('Maya Campbell', 'maya.campbell@email.com', '555-0215', 'Premium', 0, 0),
('Natalie Parker', 'natalie.parker@email.com', '555-0216', 'Premium', 0, 0),
('Aaliyah Evans', 'aaliyah.evans@email.com', '555-0217', 'Premium', 0, 0),
('Kennedy Edwards', 'kennedy.e@email.com', '555-0218', 'Premium', 0, 0),
('Madelyn Collins', 'madelyn.collins@email.com', '555-0219', 'Premium', 0, 0),
('Samantha Stewart', 'samantha.s@email.com', '555-0220', 'Premium', 0, 0),
('Julia Morris', 'julia.morris@email.com', '555-0221', 'Premium', 0, 0),
('Anna Rogers', 'anna.rogers@email.com', '555-0222', 'Premium', 0, 0),
('Caroline Reed', 'caroline.reed@email.com', '555-0223', 'Premium', 0, 0),
('Genesis Cook', 'genesis.cook@email.com', '555-0224', 'Premium', 0, 0),
('Allison Morgan', 'allison.morgan@email.com', '555-0225', 'Premium', 0, 0),
('Gabriella Bell', 'gabriella.bell@email.com', '555-0226', 'Premium', 0, 0),
('Elena Murphy', 'elena.murphy@email.com', '555-0227', 'Premium', 0, 0),
('Naomi Bailey', 'naomi.bailey@email.com', '555-0228', 'Premium', 0, 0),
('Alice Rivera', 'alice.rivera@email.com', '555-0229', 'Premium', 0, 0),
('Sarah Cooper', 'sarah.cooper@email.com', '555-0230', 'Premium', 0, 0);

-- Regular Customers (40) - IDs 51-90
INSERT IGNORE INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points) VALUES
('Sophie Richardson', 'sophie.r@email.com', '555-0301', 'Regular', 0, 0),
('Hannah Cox', 'hannah.cox@email.com', '555-0302', 'Regular', 0, 0),
('Lily Howard', 'lily.howard@email.com', '555-0303', 'Regular', 0, 0),
('Addison Ward', 'addison.ward@email.com', '555-0304', 'Regular', 0, 0),
('Lillian Torres', 'lillian.torres@email.com', '555-0305', 'Regular', 0, 0),
('Zoey Peterson', 'zoey.peterson@email.com', '555-0306', 'Regular', 0, 0),
('Nora Gray', 'nora.gray@email.com', '555-0307', 'Regular', 0, 0),
('Riley Ramirez', 'riley.ramirez@email.com', '555-0308', 'Regular', 0, 0),
('Leah James', 'leah.james@email.com', '555-0309', 'Regular', 0, 0),
('Ellie Watson', 'ellie.watson@email.com', '555-0310', 'Regular', 0, 0),
('Aubrey Brooks', 'aubrey.brooks@email.com', '555-0311', 'Regular', 0, 0),
('Camila Kelly', 'camila.kelly@email.com', '555-0312', 'Regular', 0, 0),
('Avery Sanders', 'avery.sanders@email.com', '555-0313', 'Regular', 0, 0),
('Ella Price', 'ella.price@email.com', '555-0314', 'Regular', 0, 0),
('Arianna Bennett', 'arianna.bennett@email.com', '555-0315', 'Regular', 0, 0),
('Mila Wood', 'mila.wood@email.com', '555-0316', 'Regular', 0, 0),
('Everly Barnes', 'everly.barnes@email.com', '555-0317', 'Regular', 0, 0),
('Nova Ross', 'nova.ross@email.com', '555-0318', 'Regular', 0, 0),
('Emilia Henderson', 'emilia.h@email.com', '555-0319', 'Regular', 0, 0),
('Willow Coleman', 'willow.coleman@email.com', '555-0320', 'Regular', 0, 0),
('Ivy Jenkins', 'ivy.jenkins@email.com', '555-0321', 'Regular', 0, 0),
('Piper Perry', 'piper.perry@email.com', '555-0322', 'Regular', 0, 0),
('Ruby Powell', 'ruby.powell@email.com', '555-0323', 'Regular', 0, 0),
('Serenity Long', 'serenity.long@email.com', '555-0324', 'Regular', 0, 0),
('Autumn Patterson', 'autumn.p@email.com', '555-0325', 'Regular', 0, 0),
('Quinn Hughes', 'quinn.hughes@email.com', '555-0326', 'Regular', 0, 0),
('Sadie Flores', 'sadie.flores@email.com', '555-0327', 'Regular', 0, 0),
('Delilah Washington', 'delilah.w@email.com', '555-0328', 'Regular', 0, 0),
('Kinsley Butler', 'kinsley.butler@email.com', '555-0329', 'Regular', 0, 0),
('Valentina Simmons', 'valentina.s@email.com', '555-0330', 'Regular', 0, 0),
('Jade Foster', 'jade.foster@email.com', '555-0331', 'Regular', 0, 0),
('Kaylee Gonzales', 'kaylee.g@email.com', '555-0332', 'Regular', 0, 0),
('Athena Bryant', 'athena.bryant@email.com', '555-0333', 'Regular', 0, 0),
('Iris Alexander', 'iris.alexander@email.com', '555-0334', 'Regular', 0, 0),
('Brielle Russell', 'brielle.russell@email.com', '555-0335', 'Regular', 0, 0),
('Alexandra Griffin', 'alexandra.g@email.com', '555-0336', 'Regular', 0, 0),
('Melody Diaz', 'melody.diaz@email.com', '555-0337', 'Regular', 0, 0),
('Mackenzie Hayes', 'mackenzie.h@email.com', '555-0338', 'Regular', 0, 0),
('Morgan Myers', 'morgan.myers@email.com', '555-0339', 'Regular', 0, 0),
('Josephine Ford', 'josephine.ford@email.com', '555-0340', 'Regular', 0, 0);

-- New Customers (30) - IDs 91-120
INSERT IGNORE INTO customers (name, email, phone, customer_segment, total_purchases, loyalty_points) VALUES
('Jasmine Hamilton', 'jasmine.h@email.com', '555-0401', 'New', 0, 0),
('Isla Graham', 'isla.graham@email.com', '555-0402', 'New', 0, 0),
('Marley Sullivan', 'marley.sullivan@email.com', '555-0403', 'New', 0, 0),
('Rebecca Wallace', 'rebecca.wallace@email.com', '555-0404', 'New', 0, 0),
('Valeria Woods', 'valeria.woods@email.com', '555-0405', 'New', 0, 0),
('Cecilia Cole', 'cecilia.cole@email.com', '555-0406', 'New', 0, 0),
('Raelynn West', 'raelynn.west@email.com', '555-0407', 'New', 0, 0),
('Daisy Jordan', 'daisy.jordan@email.com', '555-0408', 'New', 0, 0),
('Aliyah Owens', 'aliyah.owens@email.com', '555-0409', 'New', 0, 0),
('Daniela Reynolds', 'daniela.r@email.com', '555-0410', 'New', 0, 0),
('Leilani Fisher', 'leilani.fisher@email.com', '555-0411', 'New', 0, 0),
('Andrea Ellis', 'andrea.ellis@email.com', '555-0412', 'New', 0, 0),
('Julianna Harrison', 'julianna.h@email.com', '555-0413', 'New', 0, 0),
('Ariana Gibson', 'ariana.gibson@email.com', '555-0414', 'New', 0, 0),
('Gemma McDonald', 'gemma.m@email.com', '555-0415', 'New', 0, 0),
('Juliana Cruz', 'juliana.cruz@email.com', '555-0416', 'New', 0, 0),
('Remi Marshall', 'remi.marshall@email.com', '555-0417', 'New', 0, 0),
('Dakota Ortiz', 'dakota.ortiz@email.com', '555-0418', 'New', 0, 0),
('Journee Gomez', 'journee.gomez@email.com', '555-0419', 'New', 0, 0),
('Mya Murray', 'mya.murray@email.com', '555-0420', 'New', 0, 0),
('Amber Freeman', 'amber.freeman@email.com', '555-0421', 'New', 0, 0),
('Ryleigh Wells', 'ryleigh.wells@email.com', '555-0422', 'New', 0, 0),
('Tessa Webb', 'tessa.webb@email.com', '555-0423', 'New', 0, 0),
('Sienna Simpson', 'sienna.simpson@email.com', '555-0424', 'New', 0, 0),
('Genevieve Stevens', 'genevieve.s@email.com', '555-0425', 'New', 0, 0),
('Lila Tucker', 'lila.tucker@email.com', '555-0426', 'New', 0, 0),
('Adalynn Porter', 'adalynn.porter@email.com', '555-0427', 'New', 0, 0),
('Katelyn Hunter', 'katelyn.hunter@email.com', '555-0428', 'New', 0, 0),
('Annabelle Hicks', 'annabelle.h@email.com', '555-0429', 'New', 0, 0),
('Diana Crawford', 'diana.crawford@email.com', '555-0430', 'New', 0, 0);

SELECT '✅ 120 customers created successfully!' as Status;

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
    u.full_name as employee,
    u.role,
    COUNT(s.sale_id) as total_sales,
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

-- ============================================
-- AI TRAINING DATA VIEWS
-- ============================================

-- Product frequency and popularity
CREATE OR REPLACE VIEW ai_product_frequency AS
SELECT 
    p.product_id,
    p.product_name,
    p.category_id,
    c.category_name,
    COUNT(si.item_id) as purchase_count,
    SUM(si.quantity) as total_quantity_sold,
    AVG(si.quantity) as avg_quantity_per_purchase,
    SUM(si.total) as total_revenue,
    COUNT(DISTINCT s.customer_id) as unique_customers,
    SUM(si.total) / COUNT(si.item_id) as frequency_score
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
LEFT JOIN categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.product_name, p.category_id, c.category_name;

-- Customer purchase patterns
CREATE OR REPLACE VIEW ai_customer_patterns AS
SELECT 
    c.customer_id,
    c.customer_segment,
    si.product_id,
    COUNT(s.sale_id) as purchase_count,
    AVG(s.total_amount) as avg_purchase_value,
    SUM(s.total_amount) as lifetime_value,
    MAX(s.created_at) as last_purchase_date,
    DATEDIFF(CURDATE(), MAX(s.created_at)) as days_since_last_purchase
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id AND s.sale_status = 'COMPLETED'
LEFT JOIN sale_items si ON s.sale_id = si.sale_id
GROUP BY c.customer_id, c.customer_segment, si.product_id;

-- Product affinity (frequently bought together)
CREATE OR REPLACE VIEW ai_product_affinity AS
SELECT 
    si1.product_id as product1_id,
    si2.product_id as product2_id,
    COUNT(*) as times_bought_together,
    COUNT(*) / (SELECT COUNT(DISTINCT sale_id) FROM sale_items WHERE sale_id IN (SELECT sale_id FROM sales WHERE sale_status = 'COMPLETED')) * 100 as affinity_score
FROM sale_items si1
JOIN sale_items si2 ON si1.sale_id = si2.sale_id AND si1.product_id < si2.product_id
JOIN sales s ON si1.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY si1.product_id, si2.product_id
HAVING times_bought_together >= 2
ORDER BY times_bought_together DESC;

-- Daily sales trends
CREATE OR REPLACE VIEW ai_daily_trends AS
SELECT 
    DATE(created_at) as sale_date,
    DAYNAME(created_at) as day_of_week,
    COUNT(*) as transaction_count,
    SUM(total_amount) as daily_revenue,
    AVG(total_amount) as avg_transaction_value,
    MIN(total_amount) as min_transaction,
    MAX(total_amount) as max_transaction
FROM sales
WHERE sale_status = 'COMPLETED'
GROUP BY DATE(created_at), DAYNAME(created_at)
ORDER BY sale_date;

-- Monthly inventory movement
CREATE OR REPLACE VIEW ai_inventory_movement AS
SELECT 
    p.product_id,
    p.product_name,
    YEAR(s.created_at) as year,
    MONTH(s.created_at) as month,
    SUM(si.quantity) as units_sold,
    p.stock_quantity as current_stock_level,
    p.reorder_level
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name, YEAR(s.created_at), MONTH(s.created_at), p.stock_quantity, p.reorder_level;

-- ============================================
-- VERIFICATION: Show AI views are ready
-- ============================================

SELECT '✅ AI Views Created:' as status, 
       (SELECT COUNT(*) FROM information_schema.views WHERE table_schema = 'designer_retail_db' AND table_name LIKE 'ai_%') as view_count;
