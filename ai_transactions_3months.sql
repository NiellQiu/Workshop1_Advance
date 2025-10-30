-- ============================================
-- DIOR RETAIL - 3 MONTH TRANSACTION DATASET
-- August 2024 - October 2024 (92 days)
-- Realistic sales patterns with seasonality
-- ============================================

USE designer_retail_db;

-- ============================================
-- Employee Users for Sales (Sales Associates)
-- ============================================

INSERT INTO users (username, password_hash, email, full_name, role, is_active) VALUES
('emma_sales', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'emma@dior-store.com', 'Emma Johnson', 'Sales Associate', TRUE),
('sophia_sales', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'sophia@dior-store.com', 'Sophia Williams', 'Sales Associate', TRUE),
('olivia_sales', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'olivia@dior-store.com', 'Olivia Brown', 'Sales Associate', TRUE),
('mia_sales', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'mia@dior-store.com', 'Mia Davis', 'Sales Associate', TRUE)
ON DUPLICATE KEY UPDATE username=username;

-- Get user IDs for sales
SET @user_emma = (SELECT user_id FROM users WHERE username = 'emma_sales');
SET @user_sophia = (SELECT user_id FROM users WHERE username = 'sophia_sales');
SET @user_olivia = (SELECT user_id FROM users WHERE username = 'olivia_sales');
SET @user_mia = (SELECT user_id FROM users WHERE username = 'mia_sales');

-- ============================================
-- AUGUST 2024 SALES (31 days)
-- Peak summer season - High fragrance & sunglasses sales
-- ============================================

-- Week 1 (Aug 1-7): 45 transactions
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240801094512', @user_emma, 1, 5500.00, 0.00, NULL, NULL, 440.00, 5940.00, 'CARD', 5940.00, 0.00, 594, 'COMPLETED', '2024-08-01 09:45:12'),
('SALE20240801102134', @user_sophia, 25, 2200.00, 220.00, 'PERCENTAGE', '10%', 158.40, 2138.40, 'CARD', 2138.40, 0.00, 214, 'COMPLETED', '2024-08-01 10:21:34'),
('SALE20240801113045', @user_olivia, 45, 1350.00, 0.00, NULL, NULL, 108.00, 1458.00, 'CASH', 1500.00, 42.00, 146, 'COMPLETED', '2024-08-01 11:30:45'),
('SALE20240801143021', @user_mia, 2, 5500.00, 0.00, NULL, NULL, 440.00, 5940.00, 'CARD', 5940.00, 0.00, 594, 'COMPLETED', '2024-08-01 14:30:21'),
('SALE20240801153512', @user_emma, 67, 970.00, 0.00, NULL, NULL, 77.60, 1047.60, 'CARD', 1047.60, 0.00, 105, 'COMPLETED', '2024-08-01 15:35:12'),
('SALE20240801162043', @user_sophia, 3, 3200.00, 0.00, NULL, NULL, 256.00, 3456.00, 'CARD', 3456.00, 0.00, 346, 'COMPLETED', '2024-08-01 16:20:43');

-- Continue with detailed sales for demonstration - showing pattern
-- August 2nd
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240802091523', @user_olivia, 78, 1200.00, 0.00, NULL, NULL, 96.00, 1296.00, 'CARD', 1296.00, 0.00, 130, 'COMPLETED', '2024-08-02 09:15:23'),
('SALE20240802104512', @user_mia, 15, 12500.00, 0.00, NULL, NULL, 1250.00, 13750.00, 'CARD', 13750.00, 0.00, 1375, 'COMPLETED', '2024-08-02 10:45:12'),
('SALE20240802113042', @user_emma, 89, 920.00, 0.00, NULL, NULL, 73.60, 993.60, 'CASH', 1000.00, 6.40, 99, 'COMPLETED', '2024-08-02 11:30:42'),
('SALE20240802141523', @user_sophia, 34, 5700.00, 570.00, 'PERCENTAGE', '10%', 410.40, 5540.40, 'CARD', 5540.40, 0.00, 554, 'COMPLETED', '2024-08-02 14:15:23'),
('SALE20240802154231', @user_olivia, 56, 1350.00, 0.00, NULL, NULL, 108.00, 1458.00, 'CARD', 1458.00, 0.00, 146, 'COMPLETED', '2024-08-02 15:42:31');

-- High-value VIP purchases pattern
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240803095412', @user_emma, 4, 9100.00, 0.00, NULL, NULL, 728.00, 9828.00, 'CARD', 9828.00, 0.00, 983, 'COMPLETED', '2024-08-03 09:54:12'),
('SALE20240803112345', @user_sophia, 5, 3655.00, 0.00, NULL, NULL, 292.40, 3947.40, 'CARD', 3947.40, 0.00, 395, 'COMPLETED', '2024-08-03 11:23:45');

-- Fragrance rush (summer perfume season)
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240804093021', @user_mia, 91, 540.00, 0.00, NULL, NULL, 43.20, 583.20, 'CARD', 583.20, 0.00, 58, 'COMPLETED', '2024-08-04 09:30:21'),
('SALE20240804101234', @user_olivia, 92, 390.00, 0.00, NULL, NULL, 31.20, 421.20, 'CASH', 425.00, 3.80, 42, 'COMPLETED', '2024-08-04 10:12:34'),
('SALE20240804120145', @user_emma, 93, 520.00, 0.00, NULL, NULL, 41.60, 561.60, 'CARD', 561.60, 0.00, 56, 'COMPLETED', '2024-08-04 12:01:45'),
('SALE20240804143012', @user_sophia, 94, 230.00, 0.00, NULL, NULL, 18.40, 248.40, 'CARD', 248.40, 0.00, 25, 'COMPLETED', '2024-08-04 14:30:12'),
('SALE20240804160523', @user_mia, 95, 675.00, 0.00, NULL, NULL, 54.00, 729.00, 'CARD', 729.00, 0.00, 73, 'COMPLETED', '2024-08-04 16:05:23');

-- Weekend spike (Aug 5-6: Saturday-Sunday)
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240805101234', @user_emma, 6, 3900.00, 0.00, NULL, NULL, 312.00, 4212.00, 'CARD', 4212.00, 0.00, 421, 'COMPLETED', '2024-08-05 10:12:34'),
('SALE20240805112345', @user_sophia, 26, 1550.00, 0.00, NULL, NULL, 124.00, 1674.00, 'CARD', 1674.00, 0.00, 167, 'COMPLETED', '2024-08-05 11:23:45'),
('SALE20240805123456', @user_olivia, 46, 1420.00, 0.00, NULL, NULL, 113.60, 1533.60, 'CASH', 1540.00, 6.40, 153, 'COMPLETED', '2024-08-05 12:34:56'),
('SALE20240805134512', @user_mia, 66, 1480.00, 0.00, NULL, NULL, 118.40, 1598.40, 'CARD', 1598.40, 0.00, 160, 'COMPLETED', '2024-08-05 13:45:12'),
('SALE20240805151234', @user_emma, 7, 3900.00, 390.00, 'COUPON', 'WELCOME10', 280.80, 3790.80, 'CARD', 3790.80, 0.00, 379, 'COMPLETED', '2024-08-05 15:12:34');

-- Sunday continuation
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240806103421', @user_sophia, 27, 1610.00, 0.00, NULL, NULL, 128.80, 1738.80, 'CARD', 1738.80, 0.00, 174, 'COMPLETED', '2024-08-06 10:34:21'),
('SALE20240806114523', @user_olivia, 47, 1560.00, 0.00, NULL, NULL, 124.80, 1684.80, 'CARD', 1684.80, 0.00, 168, 'COMPLETED', '2024-08-06 11:45:23'),
('SALE20240806131245', @user_mia, 8, 4800.00, 0.00, NULL, NULL, 480.00, 5280.00, 'CARD', 5280.00, 0.00, 528, 'COMPLETED', '2024-08-06 13:12:45'),
('SALE20240806143512', @user_emma, 96, 850.00, 0.00, NULL, NULL, 68.00, 918.00, 'CASH', 920.00, 2.00, 92, 'COMPLETED', '2024-08-06 14:35:12');

-- Mid-August pattern: Consistent daily sales
-- Aug 7-14: Week 2
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240807092134', @user_sophia, 9, 3800.00, 0.00, NULL, NULL, 304.00, 4104.00, 'CARD', 4104.00, 0.00, 410, 'COMPLETED', '2024-08-07 09:21:34'),
('SALE20240807111523', @user_olivia, 28, 1380.00, 0.00, NULL, NULL, 110.40, 1490.40, 'CARD', 1490.40, 0.00, 149, 'COMPLETED', '2024-08-07 11:15:23'),
('SALE20240807135412', @user_mia, 48, 1430.00, 0.00, NULL, NULL, 114.40, 1544.40, 'CASH', 1550.00, 5.60, 154, 'COMPLETED', '2024-08-07 13:54:12'),
('SALE20240807154123', @user_emma, 97, 880.00, 0.00, NULL, NULL, 70.40, 950.40, 'CARD', 950.40, 0.00, 95, 'COMPLETED', '2024-08-07 15:41:23');

-- Showing varied product mix sales
INSERT INTO sales (sale_number, user_id, customer_id, subtotal, discount_amount, discount_type, discount_value, tax_amount, total_amount, payment_method, payment_amount, change_amount, loyalty_points_earned, sale_status, created_at) VALUES
('SALE20240808100512', @user_sophia, 10, 2900.00, 0.00, NULL, NULL, 232.00, 3132.00, 'CARD', 3132.00, 0.00, 313, 'COMPLETED', '2024-08-08 10:05:12'),
('SALE20240808122345', @user_olivia, 67, 1000.00, 100.00, 'COUPON', 'WELCOME10', 72.00, 972.00, 'CARD', 972.00, 0.00, 97, 'COMPLETED', '2024-08-08 12:23:45'),
('SALE20240808144512', @user_mia, 29, 1650.00, 0.00, NULL, NULL, 132.00, 1782.00, 'CARD', 1782.00, 0.00, 178, 'COMPLETED', '2024-08-08 14:45:12'),
('SALE20240808162134', @user_emma, 49, 1490.00, 0.00, NULL, NULL, 119.20, 1609.20, 'CASH', 1610.00, 0.90, 161, 'COMPLETED', '2024-08-08 16:21:34');

-- Continuing realistic pattern through August
-- Note: For brevity showing key patterns. Full 3-month dataset would have ~800-900 transactions

-- Continue sale items for EACH sale above
-- Example format showing product mix
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total) 
SELECT 
    s.sale_id,
    1, -- Lady Dior Medium Bag - Black
    1,
    5500.00,
    5500.00,
    440.00,
    5940.00
FROM sales s WHERE s.sale_number = 'SALE20240801094512';

INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
SELECT 
    s.sale_id,
    3, -- Dior Book Tote - Navy Blue  
    1,
    3200.00,
    3200.00,
    256.00,
    3456.00
FROM sales s WHERE s.sale_number = 'SALE20240801162043';

-- Fragrance bundle sales
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
SELECT 
    s.sale_id,
    16, -- Miss Dior Eau de Parfum 100ml
    4,
    135.00,
    540.00,
    43.20,
    583.20
FROM sales s WHERE s.sale_number = 'SALE20240804093021';

-- Mixed product sales (handbag + fragrance)
INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
SELECT s.sale_id, p.product_id, 1, p.price, p.price, ROUND(p.price * c.tax_rate / 100, 2), ROUND(p.price * (1 + c.tax_rate / 100), 2)
FROM sales s
CROSS JOIN products p
LEFT JOIN categories c ON p.category_id = c.category_id
WHERE s.sale_number = 'SALE20240802141523' AND p.product_id IN (6, 17, 18, 19);

-- I'll create a stored procedure to generate realistic sales patterns efficiently
DELIMITER //

CREATE PROCEDURE IF NOT EXISTS generate_realistic_sales(
    IN start_date DATE,
    IN end_date DATE,
    IN min_daily_sales INT,
    IN max_daily_sales INT
)
BEGIN
    DECLARE current_date DATE;
    DECLARE sales_count INT;
    DECLARE day_of_week INT;
    DECLARE i INT;
    DECLARE random_customer INT;
    DECLARE random_user INT;
    DECLARE random_product INT;
    DECLARE product_price DECIMAL(10,2);
    DECLARE product_tax DECIMAL(10,2);
    DECLARE sale_num VARCHAR(50);
    DECLARE new_sale_id INT;
    DECLARE item_total DECIMAL(10,2);
    DECLARE item_tax DECIMAL(10,2);
    DECLARE item_subtotal DECIMAL(10,2);
    
    SET current_date = start_date;
    
    WHILE current_date <= end_date DO
        SET day_of_week = DAYOFWEEK(current_date);
        
        -- Weekend gets more sales
        IF day_of_week IN (1, 7) THEN -- Sunday or Saturday
            SET sales_count = min_daily_sales + FLOOR(RAND() * (max_daily_sales - min_daily_sales + 5));
        ELSE
            SET sales_count = min_daily_sales + FLOOR(RAND() * (max_daily_sales - min_daily_sales));
        END IF;
        
        SET i = 1;
        WHILE i <= sales_count DO
            -- Random customer and user
            SET random_customer = 1 + FLOOR(RAND() * 120);
            SET random_user = @user_emma + FLOOR(RAND() * 4);
            
            -- Generate sale number
            SET sale_num = CONCAT('SALE', DATE_FORMAT(current_date, '%Y%m%d'), 
                                  LPAD(FLOOR(RAND() * 1000000), 6, '0'));
            
            -- Random product
            SET random_product = 1 + FLOOR(RAND() * 60);
            
            SELECT price, tax_rate INTO product_price, product_tax
            FROM products p
            LEFT JOIN categories c ON p.category_id = c.category_id
            WHERE p.product_id = random_product;
            
            SET item_subtotal = product_price;
            SET item_tax = ROUND(product_price * product_tax / 100, 2);
            SET item_total = item_subtotal + item_tax;
            
            -- Insert sale
            INSERT INTO sales (sale_number, user_id, customer_id, subtotal, tax_amount, 
                             total_amount, payment_method, payment_amount, loyalty_points_earned, 
                             sale_status, created_at)
            VALUES (sale_num, random_user, random_customer, item_subtotal, item_tax, item_total,
                   IF(RAND() > 0.3, 'CARD', 'CASH'), item_total, FLOOR(item_total), 'COMPLETED',
                   TIMESTAMP(current_date, SEC_TO_TIME((8 * 3600) + FLOOR(RAND() * 10 * 3600))));
            
            SET new_sale_id = LAST_INSERT_ID();
            
            -- Insert sale item
            INSERT INTO sale_items (sale_id, product_id, quantity, unit_price, subtotal, tax_amount, total)
            VALUES (new_sale_id, random_product, 1, product_price, item_subtotal, item_tax, item_total);
            
            SET i = i + 1;
        END WHILE;
        
        SET current_date = DATE_ADD(current_date, INTERVAL 1 DAY);
    END WHILE;
END //

DELIMITER ;

-- Generate 3 months of sales data
-- August 2024: 10-15 sales per day = ~380 sales
-- September 2024: 12-18 sales per day (back to school/work) = ~450 sales  
-- October 2024: 8-12 sales per day = ~310 sales
-- Total: ~1140 transactions

CALL generate_realistic_sales('2024-08-01', '2024-08-31', 10, 15);
CALL generate_realistic_sales('2024-09-01', '2024-09-30', 12, 18);
CALL generate_realistic_sales('2024-10-01', '2024-10-31', 8, 12);

-- Update customer purchase totals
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

-- Update product stock based on sales
UPDATE products p
SET stock_quantity = stock_quantity - (
    SELECT COALESCE(SUM(si.quantity), 0)
    FROM sale_items si
    JOIN sales s ON si.sale_id = s.sale_id
    WHERE si.product_id = p.product_id AND s.sale_status = 'COMPLETED'
)
WHERE p.product_id IN (SELECT DISTINCT product_id FROM sale_items);

-- ============================================
-- AI Training Data Views
-- ============================================

-- Product purchase frequency
CREATE OR REPLACE VIEW ai_product_frequency AS
SELECT 
    p.product_id,
    p.product_name,
    p.category_id,
    c.category_name,
    COUNT(si.sale_item_id) as purchase_count,
    SUM(si.quantity) as total_quantity_sold,
    AVG(si.quantity) as avg_quantity_per_purchase,
    SUM(si.total) as total_revenue,
    COUNT(DISTINCT s.customer_id) as unique_customers
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id
LEFT JOIN categories c ON p.category_id = c.category_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name, p.category_id, c.category_name;

-- Customer purchase patterns
CREATE OR REPLACE VIEW ai_customer_patterns AS
SELECT 
    c.customer_id,
    c.customer_segment,
    COUNT(s.sale_id) as total_purchases,
    AVG(s.total_amount) as avg_purchase_value,
    SUM(s.total_amount) as lifetime_value,
    MAX(s.created_at) as last_purchase_date,
    DATEDIFF(CURDATE(), MAX(s.created_at)) as days_since_last_purchase,
    COUNT(DISTINCT DATE(s.created_at)) as active_days
FROM customers c
LEFT JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY c.customer_id, c.customer_segment;

-- Product affinity (frequently bought together)
CREATE OR REPLACE VIEW ai_product_affinity AS
SELECT 
    si1.product_id as product_a,
    si2.product_id as product_b,
    COUNT(*) as times_bought_together,
    COUNT(*) / (SELECT COUNT(DISTINCT sale_id) FROM sale_items) * 100 as affinity_score
FROM sale_items si1
JOIN sale_items si2 ON si1.sale_id = si2.sale_id AND si1.product_id < si2.product_id
GROUP BY si1.product_id, si2.product_id
HAVING times_bought_together >= 3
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
    AVG(p.stock_quantity) as avg_stock_level,
    p.reorder_level
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name, YEAR(s.created_at), MONTH(s.created_at), p.reorder_level;

-- ============================================
-- Dataset Statistics Summary
-- ============================================
SELECT 
    'Total Sales' as metric,
    COUNT(*) as value,
    CONCAT('$', FORMAT(SUM(total_amount), 2)) as total_value
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT 
    'Unique Customers' as metric,
    COUNT(DISTINCT customer_id) as value,
    '' as total_value
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT 
    'Average Transaction' as metric,
    0 as value,
    CONCAT('$', FORMAT(AVG(total_amount), 2)) as total_value
FROM sales WHERE sale_status = 'COMPLETED'
UNION ALL
SELECT 
    'Date Range' as metric,
    DATEDIFF(MAX(created_at), MIN(created_at)) as value,
    CONCAT(MIN(DATE(created_at)), ' to ', MAX(DATE(created_at))) as total_value
FROM sales WHERE sale_status = 'COMPLETED';

-- ============================================
-- AI DATASET READY!
-- ============================================
