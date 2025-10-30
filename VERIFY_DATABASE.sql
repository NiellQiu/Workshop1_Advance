-- ============================================
-- DATABASE VERIFICATION SCRIPT
-- Designer Retail Management System
-- ============================================
-- Purpose: Verify all database updates applied correctly
-- Run this AFTER applying database_customer_management_update.sql
-- ============================================

USE designer_retail_db;

-- ============================================
-- VERIFICATION CHECKS
-- ============================================

SELECT '========================================' as '';
SELECT '   DATABASE VERIFICATION SCRIPT' as '';
SELECT '========================================' as '';
SELECT '' as '';

-- Check 1: Database Exists
SELECT '✅ CHECK 1: Database Exists' as check_name;
SELECT DATABASE() as current_database;
SELECT '' as '';

-- Check 2: All Tables Exist (should be 10)
SELECT '✅ CHECK 2: All Tables Exist (expecting 10)' as check_name;
SELECT COUNT(*) as table_count FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'designer_retail_db';
SHOW TABLES;
SELECT '' as '';

-- Check 3: Customers Table Structure
SELECT '✅ CHECK 3: Customers Table - Loyalty Points Column' as check_name;
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'designer_retail_db'
  AND TABLE_NAME = 'customers'
  AND COLUMN_NAME IN ('loyalty_points', 'customer_segment', 'remarks', 'total_purchases');
SELECT '' as '';

-- Check 4: Sales Table Structure
SELECT '✅ CHECK 4: Sales Table - Loyalty Points & NULL customer_id' as check_name;
SELECT COLUMN_NAME, COLUMN_TYPE, IS_NULLABLE, COLUMN_DEFAULT
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'designer_retail_db'
  AND TABLE_NAME = 'sales'
  AND COLUMN_NAME IN ('customer_id', 'loyalty_points_earned');
SELECT '' as '';

-- Check 5: Foreign Key Constraint (NULL-Safe)
SELECT '✅ CHECK 5: Foreign Key - ON DELETE SET NULL' as check_name;
SELECT 
    CONSTRAINT_NAME,
    TABLE_NAME,
    REFERENCED_TABLE_NAME,
    DELETE_RULE,
    UPDATE_RULE
FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
WHERE TABLE_NAME = 'sales' 
  AND REFERENCED_TABLE_NAME = 'customers'
  AND CONSTRAINT_SCHEMA = 'designer_retail_db';
SELECT '' as '';

-- Check 6: Trigger Exists
SELECT '✅ CHECK 6: Trigger - after_sale_update_customer' as check_name;
SELECT 
    TRIGGER_NAME,
    EVENT_MANIPULATION,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'designer_retail_db'
  AND TRIGGER_NAME = 'after_sale_update_customer';
SELECT '' as '';

-- Check 7: Stored Procedure Exists
SELECT '✅ CHECK 7: Stored Procedure - auto_update_customer_segment' as check_name;
SELECT 
    ROUTINE_NAME,
    ROUTINE_TYPE,
    CREATED,
    SQL_DATA_ACCESS
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = 'designer_retail_db'
  AND ROUTINE_NAME = 'auto_update_customer_segment';
SELECT '' as '';

-- Check 8: Sample Data Count
SELECT '✅ CHECK 8: Current Data Count' as check_name;
SELECT 
    (SELECT COUNT(*) FROM users) as users_count,
    (SELECT COUNT(*) FROM customers) as customers_count,
    (SELECT COUNT(*) FROM products) as products_count,
    (SELECT COUNT(*) FROM sales) as sales_count;
SELECT '' as '';

-- Check 9: Customer Segments Distribution
SELECT '✅ CHECK 9: Customer Segments Distribution' as check_name;
SELECT 
    customer_segment,
    COUNT(*) as customer_count,
    CONCAT('$', FORMAT(SUM(COALESCE(total_purchases, 0)), 2)) as total_revenue,
    CONCAT('$', FORMAT(AVG(COALESCE(total_purchases, 0)), 2)) as avg_per_customer
FROM customers
GROUP BY customer_segment
ORDER BY SUM(COALESCE(total_purchases, 0)) DESC;
SELECT '' as '';

-- Check 10: Loyalty Points Summary
SELECT '✅ CHECK 10: Loyalty Points Summary' as check_name;
SELECT 
    COUNT(DISTINCT customer_id) as customers_with_points,
    SUM(loyalty_points) as total_points_issued,
    AVG(loyalty_points) as avg_points_per_customer,
    MAX(loyalty_points) as highest_points
FROM customers
WHERE loyalty_points > 0;
SELECT '' as '';

-- Check 11: Walk-in Guest Sales (customer_id = NULL)
SELECT '✅ CHECK 11: Walk-in Guest Sales (customer_id = NULL)' as check_name;
SELECT 
    COUNT(*) as walk_in_guest_count,
    CONCAT('$', FORMAT(COALESCE(SUM(total_amount), 0), 2)) as total_revenue,
    SUM(loyalty_points_earned) as points_calculated_not_stored
FROM sales
WHERE customer_id IS NULL;
SELECT '' as '';

-- Check 12: Sales with Customer Linked
SELECT '✅ CHECK 12: Sales with Customer Linked (customer_id NOT NULL)' as check_name;
SELECT 
    COUNT(*) as linked_sales_count,
    CONCAT('$', FORMAT(COALESCE(SUM(total_amount), 0), 2)) as total_revenue,
    SUM(loyalty_points_earned) as points_accumulated
FROM sales
WHERE customer_id IS NOT NULL;
SELECT '' as '';

-- ============================================
-- FUNCTIONAL TESTS
-- ============================================

SELECT '========================================' as '';
SELECT '   FUNCTIONAL TESTS' as '';
SELECT '========================================' as '';
SELECT '' as '';

-- Test 1: Insert Sale with Customer
SELECT '🧪 TEST 1: Insert sale with customer (should update customer)' as test_name;

-- Get customer before
SELECT 
    customer_id,
    name,
    total_purchases as total_before,
    loyalty_points as points_before,
    customer_segment as segment_before
FROM customers 
WHERE customer_id = 1
LIMIT 1;

-- Insert test sale
INSERT INTO sales (
    customer_id,
    sale_number,
    user_id,
    subtotal,
    discount_amount,
    tax_amount,
    total_amount,
    payment_method,
    payment_amount,
    change_amount,
    loyalty_points_earned
) VALUES (
    1,
    CONCAT('VERIFY_', UNIX_TIMESTAMP()),
    1,
    100.00,
    0.00,
    8.00,
    108.00,
    'CASH',
    120.00,
    12.00,
    108
);

-- Get customer after
SELECT 
    customer_id,
    name,
    total_purchases as total_after,
    loyalty_points as points_after,
    customer_segment as segment_after
FROM customers 
WHERE customer_id = 1;

SELECT 'Customer totals should have increased by 108.00 and 108 points' as expected_result;
SELECT '' as '';

-- Cleanup test 1
DELETE FROM sales WHERE sale_number LIKE 'VERIFY_%';
SELECT 'Test 1 cleanup complete' as status;
SELECT '' as '';

-- Test 2: Insert Walk-in Guest Sale
SELECT '🧪 TEST 2: Insert walk-in guest sale (should NOT update any customer)' as test_name;

-- Insert walk-in guest sale
INSERT INTO sales (
    customer_id,  -- NULL for walk-in guest
    sale_number,
    user_id,
    subtotal,
    discount_amount,
    tax_amount,
    total_amount,
    payment_method,
    payment_amount,
    change_amount,
    loyalty_points_earned
) VALUES (
    NULL,  -- Walk-in guest
    CONCAT('WALKIN_', UNIX_TIMESTAMP()),
    1,
    500.00,
    0.00,
    40.00,
    540.00,
    'CARD',
    540.00,
    0.00,
    540
);

-- Verify sale was recorded
SELECT 
    sale_id,
    customer_id,
    sale_number,
    total_amount,
    loyalty_points_earned
FROM sales
WHERE sale_number LIKE 'WALKIN_%';

-- Verify NO customer has exactly 540 new points (test isolation)
SELECT 
    CASE 
        WHEN COUNT(*) = 0 THEN '✅ PASS - No customer updated with walk-in points'
        ELSE '❌ FAIL - Some customer was incorrectly updated'
    END as test_result
FROM customers
WHERE loyalty_points = 540 AND total_purchases = 540.00;

SELECT '' as '';

-- Cleanup test 2
DELETE FROM sales WHERE sale_number LIKE 'WALKIN_%';
SELECT 'Test 2 cleanup complete' as status;
SELECT '' as '';

-- ============================================
-- FINAL SUMMARY
-- ============================================

SELECT '========================================' as '';
SELECT '   VERIFICATION SUMMARY' as '';
SELECT '========================================' as '';
SELECT '' as '';

SELECT 
    'Database Schema' as check_category,
    CASE 
        WHEN (SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'designer_retail_db') = 10
        THEN '✅ PASS (10 tables)'
        ELSE '❌ FAIL'
    END as status;

SELECT 
    'Loyalty Points Column' as check_category,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS 
            WHERE TABLE_SCHEMA = 'designer_retail_db' 
              AND TABLE_NAME = 'customers' 
              AND COLUMN_NAME = 'loyalty_points'
        )
        THEN '✅ PASS'
        ELSE '❌ FAIL'
    END as status;

SELECT 
    'Customer Segment Column' as check_category,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.COLUMNS 
            WHERE TABLE_SCHEMA = 'designer_retail_db' 
              AND TABLE_NAME = 'customers' 
              AND COLUMN_NAME = 'customer_segment'
        )
        THEN '✅ PASS'
        ELSE '❌ FAIL'
    END as status;

SELECT 
    'NULL-Safe Foreign Key' as check_category,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
            WHERE TABLE_NAME = 'sales' 
              AND REFERENCED_TABLE_NAME = 'customers'
              AND DELETE_RULE = 'SET NULL'
        )
        THEN '✅ PASS'
        ELSE '❌ FAIL'
    END as status;

SELECT 
    'Trigger Exists' as check_category,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.TRIGGERS
            WHERE TRIGGER_SCHEMA = 'designer_retail_db'
              AND TRIGGER_NAME = 'after_sale_update_customer'
        )
        THEN '✅ PASS'
        ELSE '❌ FAIL'
    END as status;

SELECT 
    'Stored Procedure Exists' as check_category,
    CASE 
        WHEN EXISTS (
            SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES
            WHERE ROUTINE_SCHEMA = 'designer_retail_db'
              AND ROUTINE_NAME = 'auto_update_customer_segment'
        )
        THEN '✅ PASS'
        ELSE '❌ FAIL'
    END as status;

SELECT '' as '';
SELECT '========================================' as '';
SELECT 'If all checks show ✅ PASS, database is ready!' as final_message;
SELECT '========================================' as '';
SELECT '' as '';

-- Show current status
SELECT 
    'Database Update Status' as info,
    'designer_retail_db' as database_name,
    (SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'designer_retail_db') as tables_count,
    (SELECT COUNT(*) FROM users) as users_count,
    (SELECT COUNT(*) FROM customers) as customers_count,
    (SELECT COUNT(*) FROM products) as products_count,
    (SELECT COUNT(*) FROM sales) as sales_count,
    NOW() as verification_time;

SELECT '✅ Verification script completed!' as status;
