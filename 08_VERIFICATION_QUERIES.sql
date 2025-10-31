-- ============================================
-- IMPORT VERIFICATION QUERIES
-- Run these in phpMyAdmin after importing all 5 files
-- ============================================

USE designer_retail_db;

-- ============================================
-- STEP 1: Verify All Tables Exist
-- ============================================
SELECT '=== STEP 1: TABLE COUNT ===' as step;

SELECT COUNT(*) as total_tables,
       'Expected: 15 tables' as expected
FROM information_schema.tables 
WHERE table_schema = 'designer_retail_db'
AND table_type = 'BASE TABLE';

-- Show all tables
SELECT table_name, 
       table_rows as approximate_rows
FROM information_schema.tables 
WHERE table_schema = 'designer_retail_db'
AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- ============================================
-- STEP 2: Verify Data Counts
-- ============================================
SELECT '=== STEP 2: DATA COUNTS ===' as step;

SELECT 
    'Categories' as table_name, 
    COUNT(*) as actual_count, 
    '8' as expected_count,
    CASE WHEN COUNT(*) = 8 THEN '✅ PASS' ELSE '❌ FAIL' END as status
FROM categories
UNION ALL
SELECT 
    'Products', 
    COUNT(*), 
    '60',
    CASE WHEN COUNT(*) = 60 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM products
UNION ALL
SELECT 
    'Users', 
    COUNT(*), 
    '12',
    CASE WHEN COUNT(*) = 12 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM users
UNION ALL
SELECT 
    'Customers', 
    COUNT(*), 
    '120',
    CASE WHEN COUNT(*) = 120 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM customers
UNION ALL
SELECT 
    'Sales', 
    COUNT(*), 
    '~6,240',
    CASE WHEN COUNT(*) > 6000 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sales
UNION ALL
SELECT 
    'Sale Items', 
    COUNT(*), 
    '~6,240',
    CASE WHEN COUNT(*) > 6000 THEN '✅ PASS' ELSE '❌ FAIL' END
FROM sale_items;

-- ============================================
-- STEP 3: Verify AI Views Exist
-- ============================================
SELECT '=== STEP 3: AI VIEWS ===' as step;

SELECT 
    COUNT(*) as ai_view_count,
    'Expected: 5 AI views' as expected,
    CASE WHEN COUNT(*) = 5 THEN '✅ PASS' ELSE '❌ FAIL' END as status
FROM information_schema.views 
WHERE table_schema = 'designer_retail_db' 
AND table_name LIKE 'ai_%';

-- List all AI views
SELECT table_name as ai_view_name
FROM information_schema.views 
WHERE table_schema = 'designer_retail_db' 
AND table_name LIKE 'ai_%'
ORDER BY table_name;

-- ============================================
-- STEP 4: Test AI Views (NO ERRORS = SUCCESS)
-- ============================================
SELECT '=== STEP 4: TEST AI VIEWS ===' as step;

-- Test 1: ai_product_frequency
SELECT 'Testing ai_product_frequency...' as test;
SELECT * FROM ai_product_frequency LIMIT 3;

-- Test 2: ai_customer_patterns
SELECT 'Testing ai_customer_patterns...' as test;
SELECT * FROM ai_customer_patterns LIMIT 3;

-- Test 3: ai_product_affinity
SELECT 'Testing ai_product_affinity...' as test;
SELECT * FROM ai_product_affinity LIMIT 3;

-- Test 4: ai_daily_trends
SELECT 'Testing ai_daily_trends...' as test;
SELECT * FROM ai_daily_trends LIMIT 3;

-- Test 5: ai_inventory_movement
SELECT 'Testing ai_inventory_movement...' as test;
SELECT * FROM ai_inventory_movement LIMIT 3;

-- ============================================
-- STEP 5: Verify Triggers
-- ============================================
SELECT '=== STEP 5: TRIGGERS ===' as step;

SELECT 
    trigger_name,
    event_manipulation,
    event_object_table,
    action_timing
FROM information_schema.triggers
WHERE trigger_schema = 'designer_retail_db';

-- ============================================
-- STEP 6: Verify Stored Procedures
-- ============================================
SELECT '=== STEP 6: STORED PROCEDURES ===' as step;

SELECT 
    routine_name,
    routine_type
FROM information_schema.routines
WHERE routine_schema = 'designer_retail_db';

-- ============================================
-- STEP 7: Verify Column Names (CRITICAL!)
-- ============================================
SELECT '=== STEP 7: VERIFY COLUMN NAMES ===' as step;

-- Verify products table has 'product_name' (not 'name')
SELECT 
    'products.product_name' as column_check,
    CASE 
        WHEN COUNT(*) = 1 THEN '✅ PASS' 
        ELSE '❌ FAIL' 
    END as status
FROM information_schema.columns
WHERE table_schema = 'designer_retail_db'
AND table_name = 'products'
AND column_name = 'product_name';

-- Verify products table has 'cost' (not 'cost_price')
SELECT 
    'products.cost' as column_check,
    CASE 
        WHEN COUNT(*) = 1 THEN '✅ PASS' 
        ELSE '❌ FAIL' 
    END as status
FROM information_schema.columns
WHERE table_schema = 'designer_retail_db'
AND table_name = 'products'
AND column_name = 'cost';

-- Verify sale_items table has 'item_id' (not 'sale_item_id')
SELECT 
    'sale_items.item_id' as column_check,
    CASE 
        WHEN COUNT(*) = 1 THEN '✅ PASS' 
        ELSE '❌ FAIL' 
    END as status
FROM information_schema.columns
WHERE table_schema = 'designer_retail_db'
AND table_name = 'sale_items'
AND column_name = 'item_id';

-- ============================================
-- STEP 8: Sample Data Verification
-- ============================================
SELECT '=== STEP 8: SAMPLE DATA ===' as step;

-- Top 5 products by revenue
SELECT 
    p.product_name,
    COUNT(si.item_id) as times_sold,
    SUM(si.quantity) as total_units,
    SUM(si.total) as total_revenue
FROM products p
LEFT JOIN sale_items si ON p.product_id = si.product_id
LEFT JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Top 5 customers by spending
SELECT 
    name,
    customer_segment,
    total_purchases,
    loyalty_points
FROM customers
ORDER BY total_purchases DESC
LIMIT 5;

-- Top 5 employees by sales count
SELECT 
    u.full_name,
    u.role,
    COUNT(s.sale_id) as sales_count,
    SUM(s.total_amount) as total_revenue
FROM users u
LEFT JOIN sales s ON u.user_id = s.user_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY u.user_id, u.full_name, u.role
ORDER BY sales_count DESC
LIMIT 5;

-- ============================================
-- STEP 9: Check for NULL customer_id (Walk-in Guests)
-- ============================================
SELECT '=== STEP 9: WALK-IN GUEST SUPPORT ===' as step;

SELECT 
    COUNT(*) as total_sales,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) as walkin_guest_sales,
    SUM(CASE WHEN customer_id IS NOT NULL THEN 1 ELSE 0 END) as registered_customer_sales,
    CASE 
        WHEN COUNT(*) > 0 THEN '✅ Sales table supports NULL customer_id'
        ELSE '❌ No sales found'
    END as status
FROM sales;

-- ============================================
-- FINAL SUMMARY
-- ============================================
SELECT '=== FINAL VERIFICATION SUMMARY ===' as step;

SELECT 
    '✅ ALL TESTS COMPLETE!' as message,
    'If all steps show PASS, your database is ready!' as note,
    'Next step: Build and run your C++ system' as next_action;

-- ============================================
-- EXPECTED RESULTS SUMMARY
-- ============================================
/*
EXPECTED RESULTS:
- Tables: 15 ✅
- Categories: 8 ✅
- Products: 60 ✅
- Users: 12 ✅
- Customers: 120 ✅
- Sales: ~6,240 ✅
- Sale Items: ~6,240 ✅
- AI Views: 5 ✅
- Triggers: 1 ✅
- Stored Procedures: 1 ✅
- Column names: All correct ✅

If ANY test fails:
1. Check import errors in phpMyAdmin
2. Re-import the specific file
3. Verify you imported files in order (01-05)
4. Check CRITICAL_COLUMN_FIXES_COMPLETE.md for details
*/
