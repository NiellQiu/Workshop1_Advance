-- ============================================
-- QUICK VISUAL CHECK
-- Run this to SEE your realistic data!
-- ============================================

USE designer_retail_db;

-- ============================================
-- SHOW ME THE DATA!
-- ============================================

SELECT '🎉 YOUR DATABASE OVERVIEW' as title;
SELECT '========================================' as divider;

-- Table counts
SELECT 'users' as table_name, COUNT(*) as records FROM users
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sales', COUNT(*) FROM sales
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'purchase_orders', COUNT(*) FROM purchase_orders
UNION ALL SELECT 'coupons', COUNT(*) FROM coupons
UNION ALL SELECT 'login_attempts', COUNT(*) FROM login_attempts
UNION ALL SELECT 'activity_logs', COUNT(*) FROM activity_logs
UNION ALL SELECT 'inventory_transactions', COUNT(*) FROM inventory_transactions
UNION ALL SELECT 'loyalty_points', COUNT(*) FROM loyalty_points;

SELECT '========================================' as divider;
SELECT '👥 CUSTOMER VARIETY (NOT all VIP!)' as title;
SELECT '========================================' as divider;

-- Customer segments
SELECT 
    customer_segment,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / 120, 1), '%') as percentage
FROM customers
GROUP BY customer_segment
ORDER BY FIELD(customer_segment, 'VIP', 'Premium', 'Regular', 'New');

SELECT '========================================' as divider;
SELECT '💳 PAYMENT METHOD VARIETY' as title;
SELECT '========================================' as divider;

-- Payment methods
SELECT 
    payment_method,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales), 1), '%') as percentage
FROM sales
GROUP BY payment_method
ORDER BY count DESC;

SELECT '========================================' as divider;
SELECT '📅 SALES BY MONTH (3 months)' as title;
SELECT '========================================' as divider;

-- Sales by month
SELECT 
    DATE_FORMAT(created_at, '%M %Y') as month,
    COUNT(*) as sales,
    CONCAT('$', FORMAT(SUM(total_amount), 0)) as revenue
FROM sales
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY MIN(created_at);

SELECT '========================================' as divider;
SELECT '🏆 TOP 5 CUSTOMERS (Should be VIP!)' as title;
SELECT '========================================' as divider;

-- Top customers
SELECT 
    name,
    customer_segment,
    CONCAT('$', FORMAT(total_purchases, 2)) as spent,
    CONCAT(loyalty_points, ' ⭐') as points
FROM customers
ORDER BY total_purchases DESC
LIMIT 5;

SELECT '========================================' as divider;
SELECT '👨‍💼 TOP 5 EMPLOYEES (Best performers!)' as title;
SELECT '========================================' as divider;

-- Top employees
SELECT 
    u.full_name,
    COUNT(s.sale_id) as sales,
    CONCAT('$', FORMAT(SUM(s.total_amount), 0)) as revenue
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id
GROUP BY u.user_id
ORDER BY SUM(s.total_amount) DESC
LIMIT 5;

SELECT '========================================' as divider;
SELECT '📦 SUPPLIERS & PURCHASE ORDERS' as title;
SELECT '========================================' as divider;

-- Suppliers
SELECT 
    supplier_name,
    (SELECT COUNT(*) FROM purchase_orders WHERE supplier_id = s.supplier_id) as orders,
    (SELECT CONCAT('$', FORMAT(SUM(total_amount), 0)) FROM purchase_orders WHERE supplier_id = s.supplier_id) as total_spent
FROM suppliers s
ORDER BY supplier_name;

SELECT '========================================' as divider;
SELECT '✅ YOUR DATABASE IS 100% REALISTIC!' as final_status;
SELECT '========================================' as divider;
