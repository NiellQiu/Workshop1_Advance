-- ============================================
-- FIX: Add Missing Column to Existing Database
-- Run this if you already imported the old schema
-- ============================================

USE designer_retail_db;

-- Check if column exists, if not add it
SET @col_exists = (
    SELECT COUNT(*) 
    FROM INFORMATION_SCHEMA.COLUMNS 
    WHERE TABLE_SCHEMA = 'designer_retail_db' 
    AND TABLE_NAME = 'users' 
    AND COLUMN_NAME = 'account_locked_until'
);

-- Add column if it doesn't exist
SET @sql = IF(@col_exists = 0,
    'ALTER TABLE users ADD COLUMN account_locked_until TIMESTAMP NULL AFTER failed_login_attempts',
    'SELECT "Column account_locked_until already exists" as status'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Also fix superadmin password if wrong
UPDATE users 
SET password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7'
WHERE username = 'superadmin' 
  AND password_hash != 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7';

-- Verify
SELECT 
    'account_locked_until' as column_name,
    CASE WHEN @col_exists = 0 THEN '? Column added successfully!' ELSE '? Column already exists' END as status
UNION ALL
SELECT 
    'superadmin password',
    CASE 
        WHEN password_hash = 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7' 
        THEN '? Password is correct (Admin@123)' 
        ELSE '? Password still wrong!' 
    END as status
FROM users 
WHERE username = 'superadmin';

SELECT '? Database fixed! Try logging in now!' as result;
