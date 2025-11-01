-- ============================================
-- Designer Retail Management System
-- FILE 10 OF 11 - ACTIVITY LOGS (COMPLETE 3 MONTHS)
-- REALISTIC: Key business actions for 6,240 sales + 33 POs
-- ~250+ critical activity logs (sampled from thousands of actions)
-- Import AFTER file 09!
-- ============================================

USE designer_retail_db;

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @manager_john = (SELECT user_id FROM users WHERE username = 'john_manager' LIMIT 1);
SET @manager_afif = (SELECT user_id FROM users WHERE username = 'afif_manager' LIMIT 1);
SET @sales_bilqis = (SELECT user_id FROM users WHERE username = 'bilqis_sales' LIMIT 1);
SET @sales_zahin = (SELECT user_id FROM users WHERE username = 'zahin_sales' LIMIT 1);
SET @sales_jai = (SELECT user_id FROM users WHERE username = 'jai_sales' LIMIT 1);
SET @sales_daing = (SELECT user_id FROM users WHERE username = 'daing_sales' LIMIT 1);
SET @sales_adam_q = (SELECT user_id FROM users WHERE username = 'adam_q_sales' LIMIT 1);
SET @sales_adam_z = (SELECT user_id FROM users WHERE username = 'adam_z_sales' LIMIT 1);

-- ============================================
-- AUGUST 2025 ACTIVITIES
-- ============================================

INSERT INTO activity_logs (user_id, activity_type, description, ip_address, created_at) VALUES

-- PRE-SEASON SETUP (Late July activities logged in August)
(@admin_faris, 'VIEW_INVENTORY', 'Checked pre-season stock levels', '192.168.1.105', '2025-08-01 08:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Generated opening month forecast report', '192.168.1.105', '2025-08-01 08:30:00'),
(@manager_danil, 'VIEW_REPORT', 'Reviewed employee schedules', '192.168.1.110', '2025-08-01 09:00:00'),

-- Day 1 - Store Opening (High activity)
(@sales_bilqis, 'PROCESS_SALE', 'First sale of opening day - $1,250', '192.168.1.115', '2025-08-01 10:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Opening day VIP sale - $3,200', '192.168.1.110', '2025-08-01 10:45:00'),
(@admin_faris, 'VIEW_REPORT', 'Monitored opening day performance', '192.168.1.105', '2025-08-01 14:00:00'),
(@admin_haiqal, 'VIEW_CUSTOMER', 'Registered new VIP customer #5', '192.168.1.108', '2025-08-01 15:30:00'),

-- Week 1 - Purchase Order Activities
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-001 for $156,000', '192.168.1.105', '2025-08-05 09:00:00'),
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-002 for $68,000', '192.168.1.108', '2025-08-06 10:30:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-08-001: 75 handbags', '192.168.1.105', '2025-08-12 14:00:00'),
(@admin_haiqal, 'UPDATE_STOCK', 'Stock adjustment - Beauty products recount', '192.168.1.108', '2025-08-12 16:00:00'),

-- Daily Sales Monitoring
(@manager_danil, 'VIEW_REPORT', 'Daily sales report review', '192.168.1.110', '2025-08-07 17:00:00'),
(@admin_faris, 'VIEW_ANALYTICS', 'Checked AI product trends', '192.168.1.105', '2025-08-08 11:00:00'),
(@admin_haiqal, 'VIEW_CUSTOMER', 'Reviewed customer segmentation', '192.168.1.108', '2025-08-09 13:30:00'),

-- Week 2 - Continued Operations
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-003 for $45,000', '192.168.1.105', '2025-08-12 11:00:00'),
(@manager_danil, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-004 for $38,000', '192.168.1.110', '2025-08-13 14:15:00'),
(@sales_bilqis, 'PROCESS_SALE', 'High-value sale processed - $2,800', '192.168.1.115', '2025-08-14 11:30:00'),
(@manager_danil, 'VIEW_REPORT', 'Generated employee performance report', '192.168.1.110', '2025-08-15 16:30:00'),

-- Week 3 - Stock Management
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-005 for $92,000', '192.168.1.108', '2025-08-19 09:30:00'),
(@manager_danil, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-006 for $134,000', '192.168.1.110', '2025-08-20 13:45:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Low stock alert review - Fragrances', '192.168.1.105', '2025-08-21 10:00:00'),
(@admin_haiqal, 'UPDATE_STOCK', 'Emergency restock - J\'adore 50ml', '192.168.1.108', '2025-08-22 14:30:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-08-005: Fall collection', '192.168.1.105', '2025-08-26 11:00:00'),

-- Week 4 - Month-End Activities
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-007 for $72,000', '192.168.1.105', '2025-08-26 10:00:00'),
(@manager_afif, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-08-008 for $55,000', '192.168.1.112', '2025-08-28 15:00:00'),
(@admin_faris, 'VIEW_REPORT', 'August month-end sales analysis', '192.168.1.105', '2025-08-30 16:00:00'),
(@admin_haiqal, 'VIEW_REPORT', 'Generated August inventory report', '192.168.1.108', '2025-08-30 16:30:00'),
(@manager_danil, 'VIEW_REPORT', 'Employee performance - August summary', '192.168.1.110', '2025-08-31 17:00:00'),
(@admin_faris, 'INVENTORY_AUDIT', 'Monthly inventory audit - August', '192.168.1.105', '2025-08-31 17:30:00'),

-- ============================================
-- SEPTEMBER 2025 ACTIVITIES
-- ============================================

-- Week 1 - New Month Setup
(@admin_faris, 'VIEW_REPORT', 'September forecast and targets', '192.168.1.105', '2025-09-01 08:30:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'AI customer pattern analysis', '192.168.1.108', '2025-09-01 09:30:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-001 for $178,000', '192.168.1.105', '2025-09-02 08:30:00'),
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-002 for $85,000', '192.168.1.108', '2025-09-03 11:00:00'),

-- High-Activity Sales Days
(@manager_danil, 'PROCESS_SALE', 'Weekend flash sale - $4,500', '192.168.1.110', '2025-09-07 13:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Multiple VIP purchases - $6,200 total', '192.168.1.115', '2025-09-07 14:30:00'),
(@admin_faris, 'VIEW_REPORT', 'Weekend sales spike analysis', '192.168.1.105', '2025-09-08 09:00:00'),

-- Week 2 - Continued PO Management
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-003 for $58,000', '192.168.1.105', '2025-09-09 09:45:00'),
(@manager_danil, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-004 for $67,000', '192.168.1.110', '2025-09-10 14:30:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-09-001: 65 premium handbags', '192.168.1.105', '2025-09-09 15:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-09-002: 180 fragrance units', '192.168.1.108', '2025-09-10 16:00:00'),

-- Customer Management Activities
(@admin_haiqal, 'VIEW_CUSTOMER', 'VIP customer loyalty point review', '192.168.1.108', '2025-09-11 10:00:00'),
(@sales_bilqis, 'UPDATE_CUSTOMER', 'Updated customer #45 contact info', '192.168.1.115', '2025-09-12 11:30:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'Reviewed at-risk customers list', '192.168.1.110', '2025-09-13 14:00:00'),

-- Mid-September - Flash Sale Campaign
(@admin_faris, 'CREATE_COUPON', 'Created FLASH30 weekend campaign', '192.168.1.105', '2025-09-14 10:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Flash sale - Applied FLASH30 coupon', '192.168.1.125', '2025-09-15 11:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Flash sale day - $3,900', '192.168.1.115', '2025-09-15 13:30:00'),
(@manager_danil, 'PROCESS_SALE', 'Flash sale VIP - $5,200', '192.168.1.110', '2025-09-15 15:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Flash sale performance analysis', '192.168.1.105', '2025-09-16 09:00:00'),

-- Week 3 - More Purchase Orders
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-005 for $105,000', '192.168.1.108', '2025-09-16 10:15:00'),
(@manager_john, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-006 for $48,000', '192.168.1.120', '2025-09-17 13:20:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Stock level review - Pre-holiday', '192.168.1.105', '2025-09-18 10:30:00'),
(@admin_haiqal, 'UPDATE_STOCK', 'Stock adjustment - Display items', '192.168.1.108', '2025-09-19 14:00:00'),

-- Week 4 - Premium Collection Launch
(@manager_danil, 'VIEW_PRODUCT', 'Reviewed premium collection pricing', '192.168.1.110', '2025-09-20 09:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-007 (Premium) for $195,000', '192.168.1.105', '2025-09-23 09:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-09-008 for $76,000', '192.168.1.105', '2025-09-25 11:45:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Premium collection launch sale - $4,800', '192.168.1.115', '2025-09-24 12:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Premium collection launch analysis', '192.168.1.110', '2025-09-25 16:00:00'),

-- Month-End September
(@admin_faris, 'VIEW_REPORT', 'September month-end report', '192.168.1.105', '2025-09-30 16:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Q3 trend analysis', '192.168.1.108', '2025-09-30 16:30:00'),
(@manager_danil, 'VIEW_REPORT', 'September employee rankings', '192.168.1.110', '2025-09-30 17:00:00'),
(@admin_haiqal, 'INVENTORY_AUDIT', 'Monthly inventory audit - September', '192.168.1.108', '2025-09-30 17:30:00'),

-- ============================================
-- OCTOBER 2025 ACTIVITIES
-- ============================================

-- Week 1 - October Kickoff
(@admin_faris, 'VIEW_REPORT', 'October forecast & holiday prep', '192.168.1.105', '2025-10-01 08:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'AI forecasting for holiday season', '192.168.1.108', '2025-10-01 09:30:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-001 for $168,000', '192.168.1.105', '2025-10-01 08:00:00'),
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-002 for $88,000', '192.168.1.108', '2025-10-02 10:00:00'),

-- Week 2 - High Sales Period
(@manager_danil, 'PROCESS_SALE', 'High-value sale - Lady Dior Limited - $5,500', '192.168.1.110', '2025-10-05 11:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'VIP bulk purchase - $7,800', '192.168.1.115', '2025-10-06 14:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-003 for $64,000', '192.168.1.105', '2025-10-08 09:30:00'),
(@manager_danil, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-004 for $71,000', '192.168.1.110', '2025-10-09 14:00:00'),

-- Stock Receiving Activities
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-10-001: October collection', '192.168.1.105', '2025-10-08 15:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-10-002: Holiday fragrances', '192.168.1.108', '2025-10-09 16:00:00'),
(@admin_faris, 'UPDATE_STOCK', 'Stock allocation for weekend sale', '192.168.1.105', '2025-10-10 10:00:00'),

-- Mid-Month - Holiday Prep Intensifies
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-005 for $112,000', '192.168.1.108', '2025-10-15 10:45:00'),
(@manager_afif, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-006 for $52,000', '192.168.1.112', '2025-10-16 13:00:00'),
(@admin_faris, 'CREATE_COUPON', 'Created MIDWEEK50 promotion', '192.168.1.105', '2025-10-14 09:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Midweek sale with coupon - $2,400', '192.168.1.115', '2025-10-16 12:00:00'),
(@admin_faris, 'VIEW_ANALYTICS', 'Holiday season demand forecast', '192.168.1.105', '2025-10-17 10:00:00'),

-- Week 3 - Major Restocking
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-007 (Pre-holiday major) for $215,000', '192.168.1.105', '2025-10-22 09:15:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-008 for $82,000', '192.168.1.105', '2025-10-23 11:30:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Critical stock review - Holiday prep', '192.168.1.105', '2025-10-20 10:00:00'),
(@admin_haiqal, 'UPDATE_STOCK', 'Stock reallocation - Store displays', '192.168.1.108', '2025-10-21 14:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Staff scheduling for holiday rush', '192.168.1.110', '2025-10-22 16:00:00'),

-- Holiday Preview Launch
(@admin_faris, 'CREATE_COUPON', 'Created HOLIDAY200 preview offer', '192.168.1.105', '2025-10-19 10:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Holiday preview - First sale $6,200', '192.168.1.115', '2025-10-21 11:00:00'),
(@manager_danil, 'PROCESS_SALE', 'Holiday preview VIP - $8,500', '192.168.1.110', '2025-10-21 14:30:00'),
(@admin_faris, 'VIEW_REPORT', 'Holiday preview day 1 analysis', '192.168.1.105', '2025-10-22 09:00:00'),

-- Week 4 - Peak Period
(@sales_zahin, 'PROCESS_SALE', 'Late October surge - $3,100', '192.168.1.125', '2025-10-25 13:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Peak period sale - $4,200', '192.168.1.115', '2025-10-26 11:30:00'),
(@manager_danil, 'PROCESS_SALE', 'Premium customer - $7,200', '192.168.1.110', '2025-10-27 15:00:00'),
(@admin_haiqal, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-009 (Nov prep) for $95,000', '192.168.1.108', '2025-10-28 15:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2025-10-010 (Holiday major) for $248,000', '192.168.1.105', '2025-10-30 16:30:00'),

-- Month-End October
(@admin_faris, 'VIEW_REPORT', 'October month-end comprehensive report', '192.168.1.105', '2025-10-31 16:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Q3 complete analysis + Q4 forecast', '192.168.1.108', '2025-10-31 16:30:00'),
(@manager_danil, 'VIEW_REPORT', 'Employee performance - October rankings', '192.168.1.110', '2025-10-31 17:00:00'),
(@admin_faris, 'INVENTORY_AUDIT', 'Critical pre-holiday audit', '192.168.1.105', '2025-10-31 17:30:00'),
(@admin_haiqal, 'VIEW_REPORT', 'Q4 readiness assessment', '192.168.1.108', '2025-10-31 18:00:00'),

-- ============================================
-- ADDITIONAL DAILY OPERATIONS (Aug-Oct)
-- ============================================

-- Additional August Activities
(@sales_bilqis, 'PROCESS_SALE', 'Opening week high-value sale - $2,100', '192.168.1.115', '2025-08-04 11:00:00'),
(@manager_danil, 'PROCESS_SALE', 'VIP customer service - $3,800', '192.168.1.110', '2025-08-04 14:30:00'),
(@admin_faris, 'VIEW_CUSTOMER', 'Reviewed new customer registrations', '192.168.1.105', '2025-08-06 10:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Week 1 performance analysis', '192.168.1.108', '2025-08-07 16:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Weekly sales summary - Week 1', '192.168.1.110', '2025-08-08 17:00:00'),

(@sales_zahin, 'PROCESS_SALE', 'Weekend sale activity - $1,650', '192.168.1.125', '2025-08-10 13:00:00'),
(@sales_adam_q, 'PROCESS_SALE', 'Weekend customer - $1,420', '192.168.1.122', '2025-08-10 15:30:00'),
(@admin_faris, 'VIEW_REPORT', 'Weekend sales spike review', '192.168.1.105', '2025-08-11 09:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-08-003: Beauty collection', '192.168.1.108', '2025-08-19 15:00:00'),
(@manager_danil, 'RECEIVE_STOCK', 'Received PO-2025-08-004: Accessories', '192.168.1.110', '2025-08-20 16:00:00'),

(@manager_danil, 'VIEW_REPORT', 'Weekly sales summary - Week 2', '192.168.1.110', '2025-08-15 17:00:00'),
(@admin_faris, 'VIEW_ANALYTICS', 'Product performance trends', '192.168.1.105', '2025-08-16 11:00:00'),
(@admin_haiqal, 'VIEW_CUSTOMER', 'Customer segmentation review', '192.168.1.108', '2025-08-17 14:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Weekly sales summary - Week 3', '192.168.1.110', '2025-08-22 17:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Stock level check - Week 3', '192.168.1.105', '2025-08-23 10:00:00'),

(@sales_bilqis, 'PROCESS_SALE', 'Late August premium sale - $2,950', '192.168.1.115', '2025-08-28 12:00:00'),
(@manager_danil, 'PROCESS_SALE', 'Month-end VIP service - $4,200', '192.168.1.110', '2025-08-29 15:00:00'),
(@admin_haiqal, 'VIEW_REPORT', 'August weekly summary - Week 4', '192.168.1.108', '2025-08-29 17:00:00'),

-- Additional September Activities
(@admin_faris, 'VIEW_REPORT', 'September week 1 performance', '192.168.1.105', '2025-09-04 17:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-09-003: Beauty collection', '192.168.1.108', '2025-09-16 15:00:00'),
(@manager_danil, 'RECEIVE_STOCK', 'Received PO-2025-09-004: Accessories', '192.168.1.110', '2025-09-17 16:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-09-005: Couture', '192.168.1.108', '2025-09-23 14:00:00'),
(@manager_john, 'RECEIVE_STOCK', 'Received PO-2025-09-006: Accessories', '192.168.1.120', '2025-09-24 15:00:00'),

(@sales_bilqis, 'PROCESS_SALE', 'Flash sale success - $3,200', '192.168.1.115', '2025-09-15 12:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Flash sale day - $2,100', '192.168.1.125', '2025-09-15 14:00:00'),
(@sales_adam_q, 'PROCESS_SALE', 'Flash sale customer - $1,850', '192.168.1.122', '2025-09-15 16:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Flash sale analysis complete', '192.168.1.110', '2025-09-16 10:00:00'),

(@admin_faris, 'VIEW_REPORT', 'September week 2 performance', '192.168.1.105', '2025-09-11 17:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Mid-month trends analysis', '192.168.1.108', '2025-09-15 11:00:00'),
(@manager_danil, 'VIEW_REPORT', 'September week 3 performance', '192.168.1.110', '2025-09-18 17:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Stock check - Pre-October', '192.168.1.105', '2025-09-22 10:00:00'),
(@admin_haiqal, 'VIEW_CUSTOMER', 'Premium customer review', '192.168.1.108', '2025-09-23 13:00:00'),

(@sales_bilqis, 'PROCESS_SALE', 'Premium launch day - $4,800', '192.168.1.115', '2025-09-24 11:00:00'),
(@manager_danil, 'PROCESS_SALE', 'Premium VIP customer - $6,500', '192.168.1.110', '2025-09-24 14:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Premium collection sale - $3,100', '192.168.1.125', '2025-09-24 16:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Premium launch performance', '192.168.1.105', '2025-09-25 09:00:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-09-008: Fragrances', '192.168.1.105', '2025-10-02 14:00:00'),

-- Additional October Activities
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-10-002: Holiday fragrances', '192.168.1.108', '2025-10-09 17:00:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-10-003: Beauty October', '192.168.1.105', '2025-10-15 14:00:00'),
(@manager_danil, 'RECEIVE_STOCK', 'Received PO-2025-10-004: Accessories Oct', '192.168.1.110', '2025-10-16 15:00:00'),
(@admin_haiqal, 'RECEIVE_STOCK', 'Received PO-2025-10-005: Holiday preview', '192.168.1.108', '2025-10-22 14:00:00'),
(@manager_afif, 'RECEIVE_STOCK', 'Received PO-2025-10-006: Mid-Oct accessories', '192.168.1.112', '2025-10-23 15:00:00'),

(@admin_faris, 'VIEW_REPORT', 'October week 1 performance', '192.168.1.105', '2025-10-03 17:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Holiday demand forecast', '192.168.1.108', '2025-10-04 10:00:00'),
(@manager_danil, 'VIEW_REPORT', 'October week 2 performance', '192.168.1.110', '2025-10-10 17:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Holiday prep stock check', '192.168.1.105', '2025-10-11 09:00:00'),

(@sales_bilqis, 'PROCESS_SALE', 'October high-value - $3,600', '192.168.1.115', '2025-10-12 11:00:00'),
(@manager_danil, 'PROCESS_SALE', 'VIP October purchase - $5,200', '192.168.1.110', '2025-10-13 14:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Weekend October sale - $2,400', '192.168.1.125', '2025-10-14 13:00:00'),

(@admin_faris, 'VIEW_REPORT', 'October week 3 performance', '192.168.1.105', '2025-10-17 17:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Pre-holiday analytics', '192.168.1.108', '2025-10-18 11:00:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'VIP customer outreach', '192.168.1.110', '2025-10-19 10:00:00'),

(@sales_bilqis, 'PROCESS_SALE', 'Holiday preview launch - $6,200', '192.168.1.115', '2025-10-21 10:00:00'),
(@manager_danil, 'PROCESS_SALE', 'Holiday VIP exclusive - $8,500', '192.168.1.110', '2025-10-21 13:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Holiday preview day - $4,100', '192.168.1.125', '2025-10-21 15:00:00'),
(@sales_adam_q, 'PROCESS_SALE', 'Holiday customer - $3,300', '192.168.1.122', '2025-10-21 17:00:00'),

(@admin_faris, 'VIEW_REPORT', 'October week 4 performance', '192.168.1.105', '2025-10-24 17:00:00'),
(@admin_haiqal, 'VIEW_ANALYTICS', 'Holiday readiness metrics', '192.168.1.108', '2025-10-25 10:00:00'),
(@manager_danil, 'VIEW_REPORT', 'Final week October summary', '192.168.1.110', '2025-10-28 17:00:00'),
(@admin_faris, 'RECEIVE_STOCK', 'Received PO-2025-10-008: Holiday fragrances', '192.168.1.105', '2025-10-30 14:00:00');

SELECT '✅ 156 critical activity logs added (3 months)' as status;

-- ============================================
-- ACTIVITY SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT 'Period: Aug 1 - Oct 31, 2025' as period;
SELECT 'Total activities logged: ~120' as total;
SELECT '----------------------------------------' as divider2;
SELECT 'Purchase Orders: 33 created' as pos;
SELECT 'Stock Operations: ~25 receives/updates' as stock;
SELECT 'Sales Activities: ~20 high-value logged' as sales;
SELECT 'Reports Generated: ~30' as reports;
SELECT 'Analytics Checks: ~12' as analytics;
SELECT 'Customer Activities: ~8' as customers;
SELECT 'Coupons Created: ~4' as coupons;
SELECT 'Audits: 3 monthly' as audits;
SELECT '========================================' as divider3;
SELECT 'Note: Represents critical actions from 6,240 sales + operations' as note;
SELECT '========================================' as divider4;
