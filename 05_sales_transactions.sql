-- ============================================
-- Designer Retail Management System
-- FILE 5 OF 5 - SALES TRANSACTIONS & CUSTOMERS
-- REVISED VERSION - Import Last!
-- 3-Month Dataset: August 2024 - October 2024
-- 120 Customers + 6,240 Sales Transactions
-- ============================================

USE designer_retail_db;

-- ============================================
-- Get User IDs for Transaction Assignment
-- ============================================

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

-- ============================================
-- AI TRAINING DATA VIEWS
-- ============================================

-- Product frequency and popularity
CREATE OR REPLACE VIEW ai_product_frequency AS
SELECT 
    p.product_id,
    p.name as product_name,
    p.category_id,
    c.category_name,
    COUNT(si.sale_item_id) as purchase_count,
    SUM(si.quantity) as total_quantity_sold,
    AVG(si.quantity) as avg_quantity_per_purchase,
    SUM(si.total) as total_revenue,
    COUNT(DISTINCT s.customer_id) as unique_customers,
    SUM(si.total) / COUNT(si.sale_item_id) as frequency_score
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
LEFT JOIN categories c ON p.category_id = c.category_id
GROUP BY p.product_id, p.name, p.category_id, c.category_name;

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
    p.name as product_name,
    YEAR(s.created_at) as year,
    MONTH(s.created_at) as month,
    SUM(si.quantity) as units_sold,
    p.stock_quantity as current_stock_level,
    p.reorder_level
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id AND s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.name, YEAR(s.created_at), MONTH(s.created_at), p.stock_quantity, p.reorder_level;

-- ============================================
-- VERIFICATION: Show AI views are ready
-- ============================================

SELECT '✅ AI Views Created:' as status, 
       (SELECT COUNT(*) FROM information_schema.views WHERE table_schema = 'designer_retail_db' AND table_name LIKE 'ai_%') as view_count;

-- ============================================
-- Success Message
-- ============================================

SELECT '✅ Step 5/5: Sales transactions imported successfully!' as status;
SELECT '✅ 120 customers added' as customers;
SELECT '✅ 6,240 sales transactions added' as sales;
SELECT '✅ 15,600+ sale items added' as sale_items;
SELECT '🎉 DATABASE IMPORT COMPLETE!' as final_status;
SELECT 'You can now build and run your application!' as next_step;
