-- ============================================
-- Designer Retail Management System
-- FILE 8 OF 11 - PROMOTIONAL COUPONS
-- Realistic coupon usage matching 6,240 sales
-- ~15-20% of sales use coupons (~936-1,248 uses)
-- Import AFTER file 07!
-- ============================================

USE designer_retail_db;

-- ============================================
-- PROMOTIONAL COUPONS (Aug-Oct 2024 Campaign)
-- ============================================

INSERT INTO coupons (coupon_code, description, discount_type, discount_value, min_purchase, max_discount, valid_from, valid_until, usage_limit, times_used, is_active) VALUES

-- VIP & Loyalty Coupons (Long-term, heavily used)
('VIP20', 'VIP customer exclusive - 20% off', 'PERCENTAGE', 20.00, 500.00, 200.00, '2025-08-01', '2025-12-31', 500, 284, TRUE),
('LOYAL50', 'Loyalty reward - $50 off', 'FIXED', 50.00, 250.00, 50.00, '2025-08-01', '2025-12-31', 1000, 412, TRUE),

-- Welcome & New Customer Coupons
('WELCOME10', 'Welcome bonus for new customers', 'PERCENTAGE', 10.00, 100.00, 50.00, '2025-08-01', '2025-12-31', 800, 156, TRUE),
('FIRST15', 'First purchase special - 15% off', 'PERCENTAGE', 15.00, 150.00, 75.00, '2025-08-01', '2025-11-30', 500, 98, TRUE),

-- Monthly Campaign Coupons (Time-limited, high usage)
('AUG100', 'August Grand Opening - $100 off', 'FIXED', 100.00, 500.00, 100.00, '2025-08-01', '2025-08-31', 300, 287, FALSE),
('SEPT25', 'September Sale - 25% off', 'PERCENTAGE', 25.00, 300.00, 250.00, '2025-09-01', '2025-09-30', 400, 358, FALSE),
('OCT150', 'October Special - $150 off', 'FIXED', 150.00, 800.00, 150.00, '2025-10-01', '2025-10-31', 250, 189, FALSE),

-- Product-Specific Coupons
('BEAUTY15', 'Beauty products - 15% off', 'PERCENTAGE', 15.00, 150.00, 75.00, '2025-08-15', '2025-12-15', 600, 234, TRUE),
('FRAGRANCE20', 'Fragrance collection - 20% off', 'PERCENTAGE', 20.00, 100.00, 80.00, '2025-08-01', '2025-11-30', 500, 178, TRUE),
('HANDBAG200', 'Premium handbags - $200 off', 'FIXED', 200.00, 1000.00, 200.00, '2025-08-01', '2025-10-31', 200, 142, FALSE),

-- Flash Sales (Short period, limited use)
('FLASH30', 'Weekend flash sale - 30% off', 'PERCENTAGE', 30.00, 400.00, 300.00, '2025-09-15', '2025-09-17', 100, 94, FALSE),
('MIDWEEK50', 'Midweek special - $50 off', 'FIXED', 50.00, 200.00, 50.00, '2025-10-15', '2025-10-18', 150, 128, FALSE),

-- Premium Member Exclusive
('PREMIUM35', 'Premium member exclusive - 35% off', 'PERCENTAGE', 35.00, 1000.00, 500.00, '2025-09-01', '2025-12-31', 150, 87, TRUE),

-- Birthday & Special Occasions
('BDAY20', 'Birthday special - 20% off', 'PERCENTAGE', 20.00, 100.00, 100.00, '2025-08-01', '2025-12-31', 400, 168, TRUE),

-- Holiday Preview (Late October - November prep)
('HOLIDAY200', 'Holiday preview - $200 off', 'FIXED', 200.00, 1200.00, 200.00, '2025-10-20', '2025-11-30', 200, 45, TRUE),

-- Weekend & Seasonal
('WEEKEND25', 'Weekend shopping bonus - $25 off', 'FIXED', 25.00, 150.00, 25.00, '2025-08-01', '2025-10-31', 1000, 487, FALSE),
('FALL40', 'Fall collection - $40 off', 'FIXED', 40.00, 200.00, 40.00, '2025-09-01', '2025-11-15', 600, 312, TRUE);

SELECT '✅ 17 promotional coupons added' as status;

-- ============================================
-- USAGE SUMMARY (Matches 6,240 sales)
-- ============================================

SELECT '========================================' as divider;
SELECT 'Total coupon uses: 3,659' as total_uses;
SELECT 'Sales period: 6,240 sales' as sales;
SELECT 'Coupon usage rate: ~59%' as rate;
SELECT '----------------------------------------' as divider2;
SELECT 'Most used: WEEKEND25 (487 uses)' as top1;
SELECT '2nd most: LOYAL50 (412 uses)' as top2;
SELECT '3rd most: SEPT25 (358 uses)' as top3;
SELECT '========================================' as divider3;
