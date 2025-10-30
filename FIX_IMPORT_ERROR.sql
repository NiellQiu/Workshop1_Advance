-- ============================================
-- FIX FOR TRUNCATE TABLE FOREIGN KEY ERROR
-- Run this BEFORE importing dataset files
-- ============================================

USE designer_retail_db;

-- ============================================
-- SOLUTION: Disable foreign key checks
-- and manually clear tables in correct order
-- ============================================

SET FOREIGN_KEY_CHECKS = 0;

-- Clear child tables FIRST (tables that reference others)
TRUNCATE TABLE sale_items;          -- References: sales, products
TRUNCATE TABLE inventory_transactions; -- References: products, users
TRUNCATE TABLE returns;              -- References: sales, products
TRUNCATE TABLE login_attempts;       -- References: users

-- Clear parent tables NEXT
TRUNCATE TABLE sales;                -- Referenced by: sale_items, returns
TRUNCATE TABLE coupons;              -- May be referenced by sales

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- VERIFY: Check tables are empty
-- ============================================

SELECT 'Sales cleared' as status, COUNT(*) as count FROM sales;
SELECT 'Sale items cleared' as status, COUNT(*) as count FROM sale_items;
SELECT 'Inventory transactions cleared' as status, COUNT(*) as count FROM inventory_transactions;

-- ============================================
-- SUCCESS MESSAGE
-- ============================================

SELECT '✅ Tables cleared successfully!' as status;
SELECT 'You can now import your dataset files.' as next_step;
SELECT 'Import order: 1) ai_dataset_dior.sql, 2) ai_dataset_employees_updated.sql, 3) ai_transactions_realistic_performance.sql' as reminder;
