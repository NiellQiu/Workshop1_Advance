-- ============================================
-- UNLOCK LOCKED ACCOUNTS
-- Run this in phpMyAdmin if account is locked
-- ============================================

USE designer_retail_db;

-- Check which accounts are locked
SELECT 
    user_id,
    username,
    full_name,
    role,
    failed_login_attempts,
    account_locked_until,
    CASE 
        WHEN account_locked_until > NOW() THEN 'LOCKED'
        ELSE 'UNLOCKED'
    END as status
FROM users
WHERE failed_login_attempts > 0 OR account_locked_until IS NOT NULL;

-- Unlock ALL accounts and reset failed login attempts
UPDATE users 
SET 
    failed_login_attempts = 0,
    account_locked_until = NULL
WHERE failed_login_attempts > 0 OR account_locked_until IS NOT NULL;

-- Verify unlock
SELECT 
    user_id,
    username,
    full_name,
    failed_login_attempts,
    account_locked_until,
    '✅ UNLOCKED' as status
FROM users
WHERE username IN ('superadmin', 'danil_manager', 'bilqis_sales', 'faris_admin');

SELECT '✅ All accounts unlocked successfully!' as result;
