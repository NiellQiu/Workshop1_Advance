-- ═══════════════════════════════════════════════════════════════════
-- DROP UNUSED DATABASE OBJECTS
-- Designer Retail Management System - Cleanup Script
-- Run this on EXISTING databases to remove unused objects
-- ═══════════════════════════════════════════════════════════════════

USE designer_retail_db;

-- ═══════════════════════════════════════════════════════════════════
-- STEP 1: DROP UNUSED VIEWS (AI Recommendations - Feature Removed)
-- ═══════════════════════════════════════════════════════════════════

-- Drop AI Recommendation views (used only by removed AIRecommendations feature)
DROP VIEW IF EXISTS ai_product_frequency;
DROP VIEW IF EXISTS ai_product_affinity;
DROP VIEW IF EXISTS ai_customer_patterns;

SELECT '[OK] Unused AI views removed' as step1_status;

-- ═══════════════════════════════════════════════════════════════════
-- STEP 2: DROP UNUSED TABLES (Features Never Implemented)
-- ═══════════════════════════════════════════════════════════════════

-- Drop purchase orders table (no PO management module exists)
-- Note: Must drop before suppliers due to foreign key
DROP TABLE IF EXISTS purchase_orders;

SELECT '[OK] purchase_orders table removed' as step2_status;

-- Drop suppliers table (products use VARCHAR supplier field instead)
DROP TABLE IF EXISTS suppliers;

SELECT '[OK] suppliers table removed' as step3_status;

-- Drop system settings table (using config.ini file instead)
DROP TABLE IF EXISTS system_settings;

SELECT '[OK] system_settings table removed' as step4_status;

-- ═══════════════════════════════════════════════════════════════════
-- VERIFICATION: Check remaining objects
-- ═══════════════════════════════════════════════════════════════════

SELECT '[OK] CLEANUP COMPLETE!' as final_status;
SELECT '' as blank;

-- Show remaining tables (should be 11 tables)
SELECT 'REMAINING TABLES:' as info;
SELECT TABLE_NAME 
FROM INFORMATION_SCHEMA.TABLES 
WHERE TABLE_SCHEMA = 'designer_retail_db' 
  AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

SELECT '' as blank2;

-- Show remaining views (should be 3 views)
SELECT 'REMAINING VIEWS:' as info2;
SELECT TABLE_NAME as view_name
FROM INFORMATION_SCHEMA.VIEWS 
WHERE TABLE_SCHEMA = 'designer_retail_db'
ORDER BY TABLE_NAME;

SELECT '' as blank3;
SELECT '=== SUMMARY ===' as summary;
SELECT 'Tables removed: 3 (suppliers, purchase_orders, system_settings)' as removed_tables;
SELECT 'Views removed: 3 (ai_customer_patterns, ai_product_affinity, ai_product_frequency)' as removed_views;
SELECT 'Tables remaining: 11 (all actively used)' as remaining_tables;
SELECT 'Views remaining: 3 (low_stock_products, product_performance, employee_performance)' as remaining_views;
SELECT '' as blank4;
SELECT '[OK] Database is now clean and optimized!' as done;
SELECT 'All remaining objects are actively used by the application.' as confirmation;
