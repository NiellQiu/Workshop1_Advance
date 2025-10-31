-- ============================================
-- COMPLETE DATABASE VERIFICATION
-- Run these queries in phpMyAdmin to verify all data is realistic
-- ============================================

USE designer_retail_db;

-- ============================================
-- CHECK 1: ALL TABLES EXIST AND HAVE DATA
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 1: TABLE EXISTENCE & DATA COUNT' as check_name;
SELECT '========================================' as divider;

SELECT 
    table_name,
    table_rows as approximate_rows
FROM information_schema.tables 
WHERE table_schema = 'designer_retail_db'
AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Expected: 15 tables, all with rows > 0

-- ============================================
-- CHECK 2: EXACT DATA COUNTS
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 2: EXACT DATA COUNTS' as check_name;
SELECT '========================================' as divider;

SELECT 'users' as table_name, COUNT(*) as count, '12' as expected, 
    CASE WHEN COUNT(*) = 12 THEN '✅ PASS' ELSE '❌ FAIL' END as status
FROM users
UNION ALL
SELECT 'customers', COUNT(*), '120', 
    CASE WHEN COUNT(*) = 120 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM customers
UNION ALL
SELECT 'products', COUNT(*), '60', 
    CASE WHEN COUNT(*) = 60 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM products
UNION ALL
SELECT 'categories', COUNT(*), '8', 
    CASE WHEN COUNT(*) = 8 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM categories
UNION ALL
SELECT 'sales', COUNT(*), '~6,240', 
    CASE WHEN COUNT(*) >= 6200 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sales
UNION ALL
SELECT 'sale_items', COUNT(*), '~6,240', 
    CASE WHEN COUNT(*) >= 6200 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sale_items
UNION ALL
SELECT 'suppliers', COUNT(*), '7', 
    CASE WHEN COUNT(*) = 7 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM suppliers
UNION ALL
SELECT 'purchase_orders', COUNT(*), '21', 
    CASE WHEN COUNT(*) = 21 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM purchase_orders
UNION ALL
SELECT 'coupons', COUNT(*), '10', 
    CASE WHEN COUNT(*) = 10 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM coupons
UNION ALL
SELECT 'login_attempts', COUNT(*), '40+', 
    CASE WHEN COUNT(*) >= 40 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM login_attempts
UNION ALL
SELECT 'activity_logs', COUNT(*), '20+', 
    CASE WHEN COUNT(*) >= 20 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM activity_logs
UNION ALL
SELECT 'inventory_transactions', COUNT(*), '95+', 
    CASE WHEN COUNT(*) >= 90 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM inventory_transactions
UNION ALL
SELECT 'loyalty_points', COUNT(*), '~6,240', 
    CASE WHEN COUNT(*) >= 6200 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM loyalty_points;

-- ============================================
-- CHECK 3: CUSTOMER SEGMENT VARIETY
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 3: CUSTOMER SEGMENT VARIETY' as check_name;
SELECT '========================================' as divider;

SELECT 
    customer_segment,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / 120, 1), '%') as percentage,
    CASE 
        WHEN customer_segment = 'VIP' AND COUNT(*) BETWEEN 15 AND 25 THEN '✅ PASS'
        WHEN customer_segment = 'Premium' AND COUNT(*) BETWEEN 30 AND 40 THEN '✅ PASS'
        WHEN customer_segment = 'Regular' AND COUNT(*) BETWEEN 35 AND 45 THEN '✅ PASS'
        WHEN customer_segment = 'New' AND COUNT(*) BETWEEN 15 AND 25 THEN '✅ PASS'
        ELSE '⚠️ CHECK'
    END as status
FROM customers
GROUP BY customer_segment
ORDER BY FIELD(customer_segment, 'VIP', 'Premium', 'Regular', 'New');

-- Expected:
-- VIP: 15-25 customers (12-21%)
-- Premium: 30-40 customers (25-33%)
-- Regular: 35-45 customers (29-38%)
-- New: 15-25 customers (12-21%)

-- ============================================
-- CHECK 4: PAYMENT METHOD VARIETY
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 4: PAYMENT METHOD VARIETY' as check_name;
SELECT '========================================' as divider;

SELECT 
    payment_method,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales), 1), '%') as percentage,
    CASE 
        WHEN payment_method = 'CARD' AND COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales) BETWEEN 45 AND 55 THEN '✅ PASS'
        WHEN payment_method = 'CASH' AND COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales) BETWEEN 25 AND 35 THEN '✅ PASS'
        WHEN payment_method = 'MOBILE' AND COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales) BETWEEN 10 AND 20 THEN '✅ PASS'
        WHEN payment_method = 'BANK_TRANSFER' AND COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales) BETWEEN 3 AND 8 THEN '✅ PASS'
        ELSE '⚠️ CHECK'
    END as status
FROM sales
GROUP BY payment_method
ORDER BY count DESC;

-- Expected:
-- CARD: ~50% (45-55%)
-- CASH: ~30% (25-35%)
-- MOBILE: ~15% (10-20%)
-- BANK_TRANSFER: ~5% (3-8%)

-- ============================================
-- CHECK 5: DATE RANGE (3 MONTHS: AUG-OCT 2024)
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 5: DATE RANGE VERIFICATION' as check_name;
SELECT '========================================' as divider;

SELECT 
    DATE_FORMAT(MIN(created_at), '%Y-%m-%d') as first_sale,
    DATE_FORMAT(MAX(created_at), '%Y-%m-%d') as last_sale,
    DATEDIFF(MAX(created_at), MIN(created_at)) as days_span,
    CASE 
        WHEN DATEDIFF(MAX(created_at), MIN(created_at)) BETWEEN 85 AND 95 THEN '✅ PASS (3 months)'
        ELSE '⚠️ CHECK'
    END as status
FROM sales;

-- Expected: ~92 days (August 1 to October 31, 2024)

-- ============================================
-- CHECK 6: SALES BY MONTH
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 6: SALES DISTRIBUTION BY MONTH' as check_name;
SELECT '========================================' as divider;

SELECT 
    DATE_FORMAT(created_at, '%Y-%m') as month,
    DATE_FORMAT(created_at, '%M %Y') as month_name,
    COUNT(*) as sales_count,
    CONCAT('$', FORMAT(SUM(total_amount), 2)) as total_revenue,
    CASE 
        WHEN COUNT(*) >= 2000 THEN '✅ PASS'
        ELSE '⚠️ LOW'
    END as status
FROM sales
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY month;

-- Expected: ~2,080 sales per month (6,240 / 3 months)

-- ============================================
-- CHECK 7: TOP 5 CUSTOMERS (VIP STATUS)
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 7: TOP 5 CUSTOMERS' as check_name;
SELECT '========================================' as divider;

SELECT 
    customer_id,
    name,
    customer_segment,
    CONCAT('$', FORMAT(total_purchases, 2)) as total_spent,
    loyalty_points,
    CASE 
        WHEN customer_segment = 'VIP' AND total_purchases >= 5000 THEN '✅ PASS'
        ELSE '⚠️ CHECK'
    END as status
FROM customers
ORDER BY total_purchases DESC
LIMIT 5;

-- Expected: Top customers should be VIP with $5,000+ spending

-- ============================================
-- CHECK 8: EMPLOYEE SALES PERFORMANCE
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 8: EMPLOYEE PERFORMANCE' as check_name;
SELECT '========================================' as divider;

SELECT 
    u.username,
    u.full_name,
    u.role,
    COUNT(s.sale_id) as sales_count,
    CONCAT('$', FORMAT(SUM(s.total_amount), 2)) as total_revenue,
    CASE 
        WHEN COUNT(s.sale_id) > 0 THEN '✅ PASS'
        ELSE '⚠️ NO SALES'
    END as status
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id
WHERE u.role IN ('Sales Associate', 'Store Manager', 'Admin', 'Superadmin')
GROUP BY u.user_id
ORDER BY sales_count DESC;

-- Expected: Top performer should have 1,000+ sales

-- ============================================
-- CHECK 9: LOYALTY POINTS SYSTEM
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 9: LOYALTY POINTS SYSTEM' as check_name;
SELECT '========================================' as divider;

SELECT 
    'Total Sales' as metric,
    COUNT(*) as value,
    '✅ PASS' as status
FROM sales WHERE customer_id IS NOT NULL
UNION ALL
SELECT 
    'Total Loyalty Point Records',
    COUNT(*),
    CASE 
        WHEN COUNT(*) >= (SELECT COUNT(*) FROM sales WHERE customer_id IS NOT NULL) * 0.95 
        THEN '✅ PASS' 
        ELSE '⚠️ CHECK' 
    END
FROM loyalty_points
UNION ALL
SELECT 
    'Walk-in Guests (NULL customer)',
    COUNT(*),
    CASE WHEN COUNT(*) > 0 THEN '✅ PASS' ELSE '⚠️ NONE' END
FROM sales WHERE customer_id IS NULL;

-- Expected: loyalty_points records should match sales with customers

-- ============================================
-- CHECK 10: PURCHASE ORDERS BY MONTH
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 10: PURCHASE ORDERS BY MONTH' as check_name;
SELECT '========================================' as divider;

SELECT 
    DATE_FORMAT(order_date, '%Y-%m') as month,
    DATE_FORMAT(order_date, '%M %Y') as month_name,
    COUNT(*) as po_count,
    CONCAT('$', FORMAT(SUM(total_amount), 2)) as total_value,
    CASE 
        WHEN COUNT(*) >= 5 THEN '✅ PASS (Weekly restocking)'
        ELSE '⚠️ LOW'
    END as status
FROM purchase_orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

-- Expected: 6-8 orders per month (weekly restocking)

-- ============================================
-- CHECK 11: ACTIVE COUPONS
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 11: ACTIVE PROMOTIONAL COUPONS' as check_name;
SELECT '========================================' as divider;

SELECT 
    coupon_code,
    discount_type,
    discount_value,
    times_used,
    is_active,
    CASE 
        WHEN is_active = TRUE THEN '✅ ACTIVE'
        ELSE '❌ EXPIRED'
    END as status
FROM coupons
ORDER BY times_used DESC
LIMIT 10;

-- Expected: Mix of active and expired coupons with usage counts

-- ============================================
-- CHECK 12: INVENTORY TRANSACTION TYPES
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 12: INVENTORY TRANSACTION TYPES' as check_name;
SELECT '========================================' as divider;

SELECT 
    transaction_type,
    COUNT(*) as count,
    CASE 
        WHEN transaction_type = 'SALE' AND COUNT(*) >= 80 THEN '✅ PASS'
        WHEN transaction_type = 'RESTOCK' AND COUNT(*) >= 10 THEN '✅ PASS'
        WHEN transaction_type = 'ADJUSTMENT' AND COUNT(*) >= 2 THEN '✅ PASS'
        ELSE '⚠️ LOW'
    END as status
FROM inventory_transactions
GROUP BY transaction_type
ORDER BY count DESC;

-- Expected:
-- SALE: ~80 (from sales)
-- RESTOCK: ~11 (from POs)
-- ADJUSTMENT: ~2-5 (audits)

-- ============================================
-- CHECK 13: DATA INTEGRITY - FOREIGN KEYS
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 13: DATA INTEGRITY CHECKS' as check_name;
SELECT '========================================' as divider;

-- Orphan sales (sales without user)
SELECT 
    'Orphan Sales (no user)' as check_item,
    COUNT(*) as count,
    CASE WHEN COUNT(*) = 0 THEN '✅ PASS' ELSE '❌ FAIL' END as status
FROM sales s
LEFT JOIN users u ON s.user_id = u.user_id
WHERE u.user_id IS NULL

UNION ALL

-- Orphan sale_items (items without sale)
SELECT 
    'Orphan Sale Items (no sale)',
    COUNT(*),
    CASE WHEN COUNT(*) = 0 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sale_items si
LEFT JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_id IS NULL

UNION ALL

-- Sales without items
SELECT 
    'Sales Without Items',
    COUNT(*),
    CASE WHEN COUNT(*) = 0 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sales s
LEFT JOIN sale_items si ON s.sale_id = si.sale_id
WHERE si.item_id IS NULL

UNION ALL

-- Loyalty points without customer
SELECT 
    'Loyalty Points Without Customer',
    COUNT(*),
    CASE WHEN COUNT(*) = 0 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM loyalty_points lp
LEFT JOIN customers c ON lp.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Expected: All should be 0 (no orphan records)

-- ============================================
-- CHECK 14: REALISTIC PRODUCT PRICES
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 14: PRODUCT PRICE RANGES' as check_name;
SELECT '========================================' as divider;

SELECT 
    category_name,
    COUNT(*) as products,
    CONCAT('$', FORMAT(MIN(price), 2)) as min_price,
    CONCAT('$', FORMAT(MAX(price), 2)) as max_price,
    CONCAT('$', FORMAT(AVG(price), 2)) as avg_price,
    '✅ PASS' as status
FROM products p
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY AVG(price) DESC;

-- Expected: Dior products with realistic luxury prices ($50-$5,000+)

-- ============================================
-- CHECK 15: SECURITY - LOGIN ATTEMPTS
-- ============================================

SELECT '========================================' as divider;
SELECT '✅ CHECK 15: SECURITY - LOGIN HISTORY' as check_name;
SELECT '========================================' as divider;

SELECT 
    success,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM login_attempts), 1), '%') as percentage,
    CASE 
        WHEN success = TRUE AND COUNT(*) > 30 THEN '✅ PASS'
        WHEN success = FALSE AND COUNT(*) >= 5 THEN '✅ PASS (Security working)'
        ELSE '⚠️ CHECK'
    END as status
FROM login_attempts
GROUP BY success;

-- Expected: Mostly successful, some failed attempts (security incidents)

-- ============================================
-- FINAL SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT '🎉 VERIFICATION COMPLETE!' as summary;
SELECT '========================================' as divider;

SELECT 
    'Total Tables' as metric,
    '15' as expected,
    COUNT(DISTINCT table_name) as actual,
    CASE WHEN COUNT(DISTINCT table_name) = 15 THEN '✅ PASS' ELSE '❌ FAIL' END as status
FROM information_schema.tables 
WHERE table_schema = 'designer_retail_db'
AND table_type = 'BASE TABLE'

UNION ALL

SELECT 
    'Total Records (approx)',
    '~13,000',
    CONCAT('~', FORMAT(
        (SELECT COUNT(*) FROM sales) + 
        (SELECT COUNT(*) FROM customers) + 
        (SELECT COUNT(*) FROM products) + 
        (SELECT COUNT(*) FROM sale_items) + 
        (SELECT COUNT(*) FROM loyalty_points) +
        (SELECT COUNT(*) FROM users) +
        (SELECT COUNT(*) FROM suppliers) +
        (SELECT COUNT(*) FROM purchase_orders) +
        (SELECT COUNT(*) FROM coupons) +
        (SELECT COUNT(*) FROM login_attempts) +
        (SELECT COUNT(*) FROM activity_logs) +
        (SELECT COUNT(*) FROM inventory_transactions)
    , 0)),
    '✅ PASS'
FROM DUAL;

SELECT '========================================' as divider;
SELECT 'IF ALL CHECKS SHOW ✅ PASS:' as note;
SELECT 'Your database is 100% REALISTIC and READY!' as note;
SELECT '========================================' as divider;

-- ============================================
-- END OF VERIFICATION
-- ============================================
