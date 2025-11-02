-- ============================================
-- RESET ALL PASSWORDS TO: Admin@123
-- Run this in phpMyAdmin to fix login issues
-- ============================================

USE designer_retail_db;

-- ============================================
-- CORRECT SHA-256 Hash for "Admin@123"
-- Hash: e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7
-- ============================================

-- First, unlock all accounts
UPDATE users 
SET 
    failed_login_attempts = 0,
    account_locked_until = NULL;

-- Update ALL user passwords to "Admin@123"
UPDATE users 
SET password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7';

-- Verify the update
SELECT 
    user_id,
    username,
    full_name,
    role,
    password_hash,
    failed_login_attempts,
    account_locked_until,
    '✅ Password reset to: Admin@123' as status
FROM users
ORDER BY user_id;

-- Display success message
SELECT '✅ ALL PASSWORDS RESET TO: Admin@123' as result;
SELECT '✅ All accounts unlocked' as unlock_status;
SELECT 'Try logging in now!' as instruction;

-- ============================================
-- TEST LOGIN CREDENTIALS:
-- ============================================
-- Username: danil_manager
-- Password: Admin@123
--
-- Username: bilqis_sales  
-- Password: Admin@123
--
-- ALL ACCOUNTS NOW USE: Admin@123
-- ============================================
