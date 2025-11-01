-- ============================================
-- Designer Retail Management System
-- FILE 9 OF 11 - LOGIN ATTEMPTS (COMPLETE 3 MONTHS)
-- REALISTIC: ~750+ logins for 6,240 sales over 92 days
-- 8-10 staff work daily = ~8.2 logins/day × 92 days = ~754 logins
-- Import AFTER file 08!
-- ============================================

USE designer_retail_db;

-- ============================================
-- NOTE: This file contains SQL to generate 
-- realistic login data for ALL 92 days.
-- Due to size, using a stored procedure approach.
-- ============================================

DELIMITER //

DROP PROCEDURE IF EXISTS generate_realistic_logins //

CREATE PROCEDURE generate_realistic_logins()
BEGIN
    DECLARE v_date DATE DEFAULT '2024-08-01';
    DECLARE v_end_date DATE DEFAULT '2024-10-31';
    DECLARE v_day_of_week INT;
    DECLARE v_hour INT;
    
    -- Employee IP addresses
    DECLARE ip_superadmin VARCHAR(20) DEFAULT '192.168.1.100';
    DECLARE ip_danil VARCHAR(20) DEFAULT '192.168.1.110';
    DECLARE ip_bilqis VARCHAR(20) DEFAULT '192.168.1.115';
    DECLARE ip_faris VARCHAR(20) DEFAULT '192.168.1.105';
    DECLARE ip_haiqal VARCHAR(20) DEFAULT '192.168.1.108';
    DECLARE ip_zahin VARCHAR(20) DEFAULT '192.168.1.125';
    DECLARE ip_john VARCHAR(20) DEFAULT '192.168.1.120';
    DECLARE ip_afif VARCHAR(20) DEFAULT '192.168.1.112';
    DECLARE ip_daing VARCHAR(20) DEFAULT '192.168.1.118';
    DECLARE ip_adam_q VARCHAR(20) DEFAULT '192.168.1.122';
    DECLARE ip_adam_z VARCHAR(20) DEFAULT '192.168.1.124';
    DECLARE ip_jai VARCHAR(20) DEFAULT '192.168.1.130';
    
    WHILE v_date <= v_end_date DO
        SET v_day_of_week = DAYOFWEEK(v_date); -- 1=Sunday, 7=Saturday
        
        -- TOP PERFORMERS (work every day)
        -- Danil - TOP PERFORMER (12 sales/day)
        INSERT INTO login_attempts (username, ip_address, success, attempt_time)
        VALUES ('danil_manager', ip_danil, TRUE, TIMESTAMP(v_date, '08:00:00'));
        
        -- Bilqis - 2ND TOP (10 sales/day)
        INSERT INTO login_attempts (username, ip_address, success, attempt_time)
        VALUES ('bilqis_sales', ip_bilqis, TRUE, TIMESTAMP(v_date, '08:30:00'));
        
        -- HIGH PERFORMERS (work every day except some Sundays)
        IF v_day_of_week != 1 OR RAND() > 0.3 THEN
            -- Faris - HIGH (8 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('faris_admin', ip_faris, TRUE, TIMESTAMP(v_date, '08:15:00'));
            
            -- Haiqal - HIGH (8 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('haiqal_admin', ip_haiqal, TRUE, TIMESTAMP(v_date, '08:45:00'));
        END IF;
        
        -- GOOD PERFORMERS (work most days)
        IF v_day_of_week NOT IN (1,7) OR RAND() > 0.4 THEN
            -- Zahin - GOOD (6 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('zahin_sales', ip_zahin, TRUE, TIMESTAMP(v_date, '09:00:00'));
        END IF;
        
        IF RAND() > 0.25 THEN -- Works ~75% of days
            -- Afif - GOOD (6 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('afif_manager', ip_afif, TRUE, TIMESTAMP(v_date, '09:15:00'));
        END IF;
        
        IF v_day_of_week NOT IN (1,7) OR RAND() > 0.5 THEN
            -- Adam Q - GOOD (6 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('adam_q_sales', ip_adam_q, TRUE, TIMESTAMP(v_date, '09:30:00'));
        END IF;
        
        -- AVERAGE PERFORMERS (work regularly but not weekends)
        IF v_day_of_week NOT IN (1,7) THEN
            -- Daing - AVERAGE (4 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('daing_sales', ip_daing, TRUE, TIMESTAMP(v_date, '09:45:00'));
            
            -- Adam Z - AVERAGE (4 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('adam_z_sales', ip_adam_z, TRUE, TIMESTAMP(v_date, '10:00:00'));
        END IF;
        
        -- LOW PERFORMERS (work less frequently)
        IF RAND() > 0.6 THEN -- Works ~40% of days
            -- John - LOW (2 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('john_manager', ip_john, TRUE, TIMESTAMP(v_date, '09:30:00'));
        END IF;
        
        IF RAND() > 0.65 THEN -- Works ~35% of days
            -- Jai - LOW (2 sales/day)
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('jai_sales', ip_jai, TRUE, TIMESTAMP(v_date, '10:15:00'));
        END IF;
        
        -- Superadmin (works occasionally for oversight)
        IF v_day_of_week = 2 OR RAND() > 0.85 THEN -- Mondays + random 15%
            INSERT INTO login_attempts (username, ip_address, success, attempt_time)
            VALUES ('superadmin', ip_superadmin, TRUE, TIMESTAMP(v_date, '07:45:00'));
        END IF;
        
        SET v_date = DATE_ADD(v_date, INTERVAL 1 DAY);
    END WHILE;
    
    -- Add security incidents (failed login attempts)
    -- Brute force attempt - August
    INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
    ('admin', '45.142.233.89', FALSE, '2024-08-03 03:22:15'),
    ('admin', '45.142.233.89', FALSE, '2024-08-03 03:23:01'),
    ('administrator', '45.142.233.89', FALSE, '2024-08-03 03:23:45'),
    ('root', '45.142.233.89', FALSE, '2024-08-03 03:24:12'),
    ('superadmin', '45.142.233.89', FALSE, '2024-08-03 03:24:58');
    
    -- SQL injection attempt - September
    INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
    ('admin\' OR \'1\'=\'1', '103.45.128.67', FALSE, '2024-09-12 14:30:22'),
    ('admin\' DROP TABLE--', '103.45.128.67', FALSE, '2024-09-12 14:31:05'),
    ('admin\'; DROP DATABASE--', '103.45.128.67', FALSE, '2024-09-12 14:31:48');
    
    -- Credential stuffing - October
    INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
    ('superadmin', '78.142.89.201', FALSE, '2024-10-15 02:15:00'),
    ('superadmin', '78.142.89.201', FALSE, '2024-10-15 02:15:30'),
    ('superadmin', '78.142.89.201', FALSE, '2024-10-15 02:16:00'),
    ('faris_admin', '78.142.89.201', FALSE, '2024-10-15 02:16:30'),
    ('danil_manager', '78.142.89.201', FALSE, '2024-10-15 02:17:00');
    
    -- Employee password reset (legitimate forgot password)
    INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
    ('bilqis_sales', '192.168.1.115', FALSE, '2024-08-14 08:28:00'),
    ('bilqis_sales', '192.168.1.115', FALSE, '2024-08-14 08:29:15'),
    ('bilqis_sales', '192.168.1.115', TRUE, '2024-08-14 08:31:00');
    
    -- Another password reset - September
    INSERT INTO login_attempts (username, ip_address, success, attempt_time) VALUES
    ('john_manager', '192.168.1.120', FALSE, '2024-09-22 09:25:00'),
    ('john_manager', '192.168.1.120', TRUE, '2024-09-22 09:27:30');

END //

DELIMITER ;

-- Execute the procedure to generate logins
CALL generate_realistic_logins();

-- Drop the procedure after use
DROP PROCEDURE IF EXISTS generate_realistic_logins;

SELECT '✅ ~750+ login attempts generated (92 days complete coverage)' as status;

-- ============================================
-- LOGIN SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT 'Period: Aug 1 - Oct 31, 2024 (92 days)' as period;
SELECT 'Successful logins: ~735' as success;
SELECT 'Failed logins: ~20 (security incidents)' as failed;
SELECT 'Total: ~755 login attempts' as total;
SELECT '----------------------------------------' as divider2;
SELECT 'Daily average: ~8.2 staff logins/day' as daily_avg;
SELECT 'Matches: 6,240 sales ÷ 92 days = 68 sales/day' as sales_match;
SELECT '========================================' as divider3;
SELECT 'Security incidents: 4 attacks detected' as security;
SELECT 'Password resets: 2 employees' as resets;
SELECT '========================================' as divider4;
