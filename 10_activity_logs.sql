-- ============================================
-- Designer Retail Management System  
-- FILE 10 OF 10 - ACTIVITY LOGS (3 MONTHS)
-- ~80 sample activity records
-- Import AFTER file 09!
-- ============================================

USE designer_retail_db;

-- ============================================
-- ACTIVITY LOGS (User Actions - 3 Months)
-- ============================================

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @manager_john = (SELECT user_id FROM users WHERE username = 'john_manager' LIMIT 1);
SET @sales_bilqis = (SELECT user_id FROM users WHERE username = 'bilqis_sales' LIMIT 1);
SET @sales_zahin = (SELECT user_id FROM users WHERE username = 'zahin_sales' LIMIT 1);
SET @sales_jai = (SELECT user_id FROM users WHERE username = 'jai_sales' LIMIT 1);

INSERT INTO activity_logs (user_id, activity_type, description, ip_address, created_at) VALUES
-- AUGUST 2024
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-08-01 08:15:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed daily sales report', '192.168.1.105', '2024-08-01 09:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-08-001 for $145,000', '192.168.1.105', '2024-08-01 10:30:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-08-01 08:30:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $1,250)', '192.168.1.110', '2024-08-01 11:45:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'Viewed customer details ID #15', '192.168.1.110', '2024-08-01 13:00:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-08-01 09:00:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $680)', '192.168.1.115', '2024-08-01 10:30:00'),
(@sales_bilqis, 'SEARCH_PRODUCT', 'Searched product catalog', '192.168.1.115', '2024-08-01 14:15:00'),

(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-08-05 08:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Viewed low stock report', '192.168.1.105', '2024-08-05 09:30:00'),
(@admin_faris, 'UPDATE_STOCK', 'Stock adjustment for product #22', '192.168.1.105', '2024-08-05 11:00:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-08-05 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $2,100)', '192.168.1.110', '2024-08-05 10:45:00'),
(@sales_zahin, 'LOGIN', 'User logged in successfully', '192.168.1.125', '2024-08-05 09:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Processed sale (total: $950)', '192.168.1.125', '2024-08-05 11:30:00'),

(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-08-12 08:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-08-004 for $41,000', '192.168.1.105', '2024-08-12 10:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Generated employee performance report', '192.168.1.105', '2024-08-12 14:30:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-08-12 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed high-value sale $3,500', '192.168.1.110', '2024-08-12 11:00:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-08-12 08:30:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $1,150)', '192.168.1.115', '2024-08-12 10:15:00'),

-- SEPTEMBER 2024
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-09-01 08:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed monthly sales summary', '192.168.1.105', '2024-09-01 09:45:00'),
(@admin_faris, 'EXPORT_REPORT', 'Exported August report to CSV', '192.168.1.105', '2024-09-01 11:00:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-09-01 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $1,800)', '192.168.1.110', '2024-09-01 10:30:00'),
(@manager_danil, 'VIEW_ANALYTICS', 'Accessed AI forecasting dashboard', '192.168.1.110', '2024-09-01 14:00:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-09-01 08:30:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $890)', '192.168.1.115', '2024-09-01 11:15:00'),
(@sales_zahin, 'LOGIN', 'User logged in successfully', '192.168.1.125', '2024-09-01 09:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Processed sale (total: $1,250)', '192.168.1.125', '2024-09-01 12:30:00'),

(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-09-09 08:00:00'),
(@admin_faris, 'VIEW_INVENTORY', 'Checked stock levels', '192.168.1.105', '2024-09-09 09:30:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-09-002 for $55,000', '192.168.1.105', '2024-09-09 11:00:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-09-09 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $2,400)', '192.168.1.110', '2024-09-09 10:45:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-09-09 08:30:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $1,050)', '192.168.1.115', '2024-09-09 11:30:00'),

(@admin_haiqal, 'LOGIN', 'User logged in successfully', '192.168.1.108', '2024-09-16 09:00:00'),
(@admin_haiqal, 'VIEW_REPORT', 'Viewed customer segments report', '192.168.1.108', '2024-09-16 10:30:00'),
(@admin_haiqal, 'UPDATE_PRODUCT', 'Updated product details ID #30', '192.168.1.108', '2024-09-16 14:00:00'),
(@manager_john, 'LOGIN', 'User logged in successfully', '192.168.1.120', '2024-09-16 08:00:00'),
(@manager_john, 'PROCESS_SALE', 'Processed sale (total: $1,650)', '192.168.1.120', '2024-09-16 11:00:00'),

-- OCTOBER 2024
(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-10-01 08:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Generated Q3 sales report', '192.168.1.105', '2024-10-01 10:00:00'),
(@admin_faris, 'VIEW_ANALYTICS', 'Accessed AI product recommendations', '192.168.1.105', '2024-10-01 14:30:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-10-01 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $2,900)', '192.168.1.110', '2024-10-01 11:30:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'Viewed VIP customer details ID #5', '192.168.1.110', '2024-10-01 15:00:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-10-01 08:30:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $1,350)', '192.168.1.115', '2024-10-01 12:00:00'),
(@sales_zahin, 'LOGIN', 'User logged in successfully', '192.168.1.125', '2024-10-01 09:00:00'),
(@sales_zahin, 'PROCESS_SALE', 'Processed sale (total: $1,550)', '192.168.1.125', '2024-10-01 13:30:00'),

(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-10-15 08:00:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-10-005 for $52,000', '192.168.1.105', '2024-10-15 10:30:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed inventory status report', '192.168.1.105', '2024-10-15 14:00:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-10-15 08:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $2,650)', '192.168.1.110', '2024-10-15 11:45:00'),
(@sales_bilqis, 'LOGIN', 'User logged in successfully', '192.168.1.115', '2024-10-15 08:30:00'),
(@sales_bilqis, 'PROCESS_SALE', 'Processed sale (total: $1,200)', '192.168.1.115', '2024-10-15 12:15:00'),
(@sales_jai, 'LOGIN', 'User logged in successfully', '192.168.1.130', '2024-10-15 09:00:00'),
(@sales_jai, 'PROCESS_SALE', 'Processed sale (total: $980)', '192.168.1.130', '2024-10-15 13:00:00'),

(@admin_faris, 'LOGIN', 'User logged in successfully', '192.168.1.105', '2024-10-30 08:00:00'),
(@admin_faris, 'VIEW_REPORT', 'Viewed October sales summary', '192.168.1.105', '2024-10-30 09:45:00'),
(@admin_faris, 'CREATE_PURCHASE_ORDER', 'Created PO-2024-11-002 for $156,000', '192.168.1.105', '2024-10-30 13:45:00'),
(@manager_danil, 'LOGIN', 'User logged in successfully', '192.168.1.110', '2024-10-30 08:30:00'),
(@manager_danil, 'VIEW_CUSTOMER', 'Viewed Premium customer details ID #25', '192.168.1.110', '2024-10-30 10:15:00'),
(@manager_danil, 'PROCESS_SALE', 'Processed sale (total: $3,100)', '192.168.1.110', '2024-10-30 14:30:00');

SELECT '✅ ~80 activity logs added (3 months sample)' as status;

SELECT '========================================' as divider;
SELECT 'Activity Logs: ~80 records' as summary;
SELECT '========================================' as divider;
