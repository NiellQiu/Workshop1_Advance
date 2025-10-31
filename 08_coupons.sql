-- ============================================
-- Designer Retail Management System
-- FILE 8 OF 10 - PROMOTIONAL COUPONS
-- Import AFTER file 07!
-- ============================================

USE designer_retail_db;

-- ============================================
-- COUPONS (Active Promotional Codes)
-- ============================================

INSERT INTO coupons (coupon_code, description, discount_type, discount_value, min_purchase, max_discount, valid_from, valid_until, usage_limit, times_used, is_active) VALUES
('WELCOME10', 'Welcome bonus for new customers', 'PERCENTAGE', 10.00, 100.00, 50.00, '2024-08-01', '2024-12-31', 500, 87, TRUE),
('VIP20', 'VIP customer exclusive 20% off', 'PERCENTAGE', 20.00, 500.00, 200.00, '2024-08-01', '2024-12-31', 100, 45, TRUE),
('SUMMER50', 'Summer sale - $50 off', 'FIXED', 50.00, 200.00, 50.00, '2024-08-01', '2024-09-15', 200, 156, FALSE),
('FALL100', 'Fall collection - $100 off', 'FIXED', 100.00, 500.00, 100.00, '2024-09-01', '2024-11-30', 150, 68, TRUE),
('BEAUTY15', 'Beauty products 15% off', 'PERCENTAGE', 15.00, 150.00, 75.00, '2024-08-15', '2024-12-15', 300, 112, TRUE),
('FLASH25', 'Flash sale - 25% off everything', 'PERCENTAGE', 25.00, 300.00, 250.00, '2024-10-10', '2024-10-15', 50, 50, FALSE),
('LOYAL50', 'Loyalty reward - $50 off', 'FIXED', 50.00, 250.00, 50.00, '2024-08-01', '2024-12-31', 1000, 234, TRUE),
('PREMIUM30', 'Premium member exclusive', 'PERCENTAGE', 30.00, 1000.00, 500.00, '2024-09-01', '2024-12-31', 75, 32, TRUE),
('BDAY20', 'Birthday special 20% off', 'PERCENTAGE', 20.00, 100.00, 100.00, '2024-08-01', '2024-12-31', 200, 128, TRUE),
('HOLIDAY150', 'Holiday special - $150 off', 'FIXED', 150.00, 1000.00, 150.00, '2024-11-01', '2024-12-31', 100, 0, TRUE);

SELECT '✅ 10 promotional coupons added' as status;

SELECT '========================================' as divider;
SELECT 'Active Coupons: 7 | Expired: 2 | Total: 10' as summary;
SELECT '========================================' as divider;
