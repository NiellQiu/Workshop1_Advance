-- ============================================
-- Designer Retail Management System
-- FILE 3 OF 5 - EMPLOYEE USERS
-- REVISED VERSION - Import Third!
-- Real Team Members with Performance Tracking
-- ============================================

USE designer_retail_db;

-- ============================================
-- Add Real Team Members (11 employees)
-- Use INSERT IGNORE to skip duplicates
-- ============================================

-- Top Performer: Muhammad Danil Ikhwan Abdullah (Store Manager)
-- Password: Admin@123 (SHA-256 hash)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('danil_manager', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'mddaniel03@gmail.com', 'Muhammad Danil Ikhwan Abdullah', 'Store Manager', TRUE, '2024-01-15 09:00:00');

-- 2nd Top Performer: Nur Bilqis binti Muhammad Faiz (Sales Associate)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('bilqis_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'bilqis@gmail.com', 'Nur Bilqis binti Muhammad Faiz', 'Sales Associate', TRUE, '2024-02-01 09:00:00');

-- Worst Performer #1: John Cloud (Store Manager)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('john_manager', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'john@gmail.com', 'John Cloud', 'Store Manager', TRUE, '2024-03-01 09:00:00');

-- Worst Performer #2: Jai Jayhoo (Sales Associate)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('jai_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'jai@gmail.com', 'Jai Jayhoo', 'Sales Associate', TRUE, '2024-03-15 09:00:00');

-- Additional Team Members (Various Performance Levels)

-- Faris Naqiuddin - Admin (High Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('faris_admin', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'faris.naqiuddin@diorstore.com', 'Faris Naqiuddin', 'Admin', TRUE, '2024-01-10 09:00:00');

-- Zahin Zafran - Sales Associate (Good Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('zahin_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'zahin.zafran@diorstore.com', 'Zahin Zafran', 'Sales Associate', TRUE, '2024-02-10 09:00:00');

-- Afif Irham - Store Manager (Good Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('afif_manager', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'afif.irham@diorstore.com', 'Afif Irham', 'Store Manager', TRUE, '2024-01-20 09:00:00');

-- Daing Amirul - Sales Associate (Average Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('daing_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'daing.amirul@diorstore.com', 'Daing Amirul', 'Sales Associate', TRUE, '2024-02-15 09:00:00');

-- Adam Qusyairi - Sales Associate (Good Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('adam_q_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'adam.qusyairi@diorstore.com', 'Adam Qusyairi', 'Sales Associate', TRUE, '2024-02-20 09:00:00');

-- Adam Zharif - Sales Associate (Average Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('adam_z_sales', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'adam.zharif@diorstore.com', 'Adam Zharif', 'Sales Associate', TRUE, '2024-03-01 09:00:00');

-- Haiqal Hakimi - Admin (High Performer)
INSERT IGNORE INTO users (username, password_hash, email, full_name, role, is_active, created_at) VALUES
('haiqal_admin', 'e86f78a8a3caf0b60d8e74e5942aa6d86dc150cd3c03338aef25b7d2d7e3acc7', 'haiqal.hakimi@diorstore.com', 'Haiqal Hakimi', 'Admin', TRUE, '2024-01-25 09:00:00');

-- ============================================
-- Get User IDs for Transaction Assignment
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
-- Display Employee Credentials
-- ============================================

SELECT 
    '=== EMPLOYEE LOGIN CREDENTIALS ===' as info,
    '' as username,
    '' as password,
    '' as email,
    '' as role,
    '' as performance
UNION ALL
SELECT 
    '',
    username,
    'Admin@123' as password,
    email,
    role,
    CASE 
        WHEN username = 'danil_manager' THEN '⭐ TOP PERFORMER'
        WHEN username = 'bilqis_sales' THEN '⭐ 2ND TOP PERFORMER'
        WHEN username IN ('john_manager', 'jai_sales') THEN '⚠️ NEEDS IMPROVEMENT'
        WHEN username IN ('faris_admin', 'haiqal_admin') THEN '✅ HIGH PERFORMER'
        WHEN username IN ('zahin_sales', 'afif_manager', 'adam_q_sales') THEN '✅ GOOD PERFORMER'
        ELSE '➖ AVERAGE PERFORMER'
    END as performance
FROM users 
WHERE role IN ('Admin', 'Sales Associate', 'Store Manager')
ORDER BY 
    CASE 
        WHEN username = 'danil_manager' THEN 1
        WHEN username = 'bilqis_sales' THEN 2
        WHEN username IN ('faris_admin', 'haiqal_admin') THEN 3
        WHEN username IN ('zahin_sales', 'afif_manager', 'adam_q_sales') THEN 4
        WHEN username IN ('daing_sales', 'adam_z_sales') THEN 5
        ELSE 6
    END;

-- ============================================
-- Success Message
-- ============================================

SELECT '✅ Step 3/5: Employee users imported successfully!' as status;
SELECT '✅ 11 employee users added (12 total with superadmin)' as users;
SELECT '✅ All passwords: Admin@123' as password_info;
SELECT 'Next: Import 04_loyalty_points_trigger.sql' as next_step;

-- ============================================
-- EMPLOYEE CREDENTIALS SUMMARY
-- ============================================
-- ALL PASSWORDS: Admin@123
--
-- TOP PERFORMERS:
-- 1. Username: danil_manager   | Email: mddaniel03@gmail.com              | Role: Store Manager    | ⭐ #1 TOP PERFORMER
-- 2. Username: bilqis_sales    | Email: bilqis@gmail.com                  | Role: Sales Associate  | ⭐ #2 TOP PERFORMER
--
-- HIGH PERFORMERS:
-- 3. Username: faris_admin     | Email: faris.naqiuddin@diorstore.com     | Role: Admin           | ✅ HIGH PERFORMER
-- 4. Username: haiqal_admin    | Email: haiqal.hakimi@diorstore.com       | Role: Admin           | ✅ HIGH PERFORMER
--
-- GOOD PERFORMERS:
-- 5. Username: zahin_sales     | Email: zahin.zafran@diorstore.com        | Role: Sales Associate | ✅ GOOD PERFORMER
-- 6. Username: afif_manager    | Email: afif.irham@diorstore.com          | Role: Store Manager   | ✅ GOOD PERFORMER
-- 7. Username: adam_q_sales    | Email: adam.qusyairi@diorstore.com       | Role: Sales Associate | ✅ GOOD PERFORMER
--
-- AVERAGE PERFORMERS:
-- 8. Username: daing_sales     | Email: daing.amirul@diorstore.com        | Role: Sales Associate | ➖ AVERAGE PERFORMER
-- 9. Username: adam_z_sales    | Email: adam.zharif@diorstore.com         | Role: Sales Associate | ➖ AVERAGE PERFORMER
--
-- NEEDS IMPROVEMENT:
-- 10. Username: john_manager   | Email: john@gmail.com                     | Role: Store Manager   | ⚠️ WORST PERFORMER
-- 11. Username: jai_sales      | Email: jai@gmail.com                      | Role: Sales Associate | ⚠️ WORST PERFORMER
-- ============================================
