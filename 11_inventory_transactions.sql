-- ============================================
-- Designer Retail Management System
-- FILE 11 OF 11 - INVENTORY TRANSACTIONS
-- Tracks incoming stock (RESTOCK) & adjustments
-- Sales tracked separately in sale_items table
-- Import LAST!
-- ============================================

USE designer_retail_db;

-- ============================================
-- INVENTORY TRANSACTIONS (Sales + Restocks)
-- ============================================

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);

-- ============================================
-- RESTOCK TRANSACTIONS (Incoming Inventory)
-- Note: Sales are tracked in sale_items table
--       This table tracks incoming stock & adjustments
-- ============================================
INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES
-- August restocks
(1, 'RESTOCK', 10, 2, 12, @admin_faris, 'Restocked from PO-2024-08-001', '2024-08-05 14:00:00'),
(2, 'RESTOCK', 8, 3, 11, @admin_faris, 'Restocked from PO-2024-08-001', '2024-08-05 14:10:00'),
(15, 'RESTOCK', 12, 1, 13, @admin_faris, 'Restocked from PO-2024-08-002', '2024-08-08 10:00:00'),
(22, 'RESTOCK', 15, 4, 19, @manager_danil, 'Restocked from PO-2024-08-003', '2024-08-14 11:00:00'),
(28, 'RESTOCK', 10, 2, 12, @admin_haiqal, 'Restocked from PO-2024-08-004', '2024-08-19 14:00:00'),

-- September restocks
(5, 'RESTOCK', 10, 2, 12, @admin_faris, 'Restocked from PO-2024-09-001', '2024-09-09 09:00:00'),
(8, 'RESTOCK', 8, 1, 9, @manager_danil, 'Restocked from PO-2024-09-002', '2024-09-13 10:30:00'),
(16, 'RESTOCK', 20, 3, 23, @admin_haiqal, 'Restocked from PO-2024-09-003', '2024-09-18 15:00:00'),
(25, 'RESTOCK', 12, 5, 17, @admin_faris, 'Restocked from PO-2024-09-004', '2024-09-23 11:00:00'),
(30, 'RESTOCK', 15, 4, 19, @admin_haiqal, 'Restocked from PO-2024-09-005', '2024-09-27 14:00:00'),

-- October restocks
(3, 'RESTOCK', 15, 1, 16, @admin_faris, 'Restocked from PO-2024-10-001', '2024-10-10 09:00:00'),
(12, 'RESTOCK', 10, 2, 12, @manager_danil, 'Restocked from PO-2024-10-002', '2024-10-14 14:00:00'),
(18, 'RESTOCK', 18, 6, 24, @admin_faris, 'Restocked from PO-2024-10-003', '2024-10-17 10:00:00'),
(27, 'RESTOCK', 12, 3, 15, @manager_danil, 'Restocked from PO-2024-10-004', '2024-10-21 11:00:00'),
(35, 'RESTOCK', 15, 5, 20, @admin_haiqal, 'Restocked from PO-2024-10-005', '2024-10-24 15:00:00'),

-- Inventory adjustments (monthly audits)
(10, 'ADJUSTMENT', -2, 15, 13, @admin_faris, 'Aug audit - damaged items removed', '2024-08-31 16:00:00'),
(20, 'ADJUSTMENT', 1, 8, 9, @manager_danil, 'Aug audit - found extra unit', '2024-08-31 16:15:00'),
(15, 'ADJUSTMENT', -1, 12, 11, @admin_haiqal, 'Sep audit - display damage', '2024-09-30 15:30:00'),
(25, 'ADJUSTMENT', 2, 6, 8, @admin_faris, 'Sep audit - found misplaced items', '2024-09-30 15:45:00'),
(30, 'ADJUSTMENT', -3, 18, 15, @manager_danil, 'Oct audit - defective items', '2024-10-31 16:00:00');

SELECT '✅ 20 inventory transactions added' as status;

SELECT '========================================' as divider;
SELECT 'RESTOCK: 15 | ADJUSTMENTS: 5 | Total: 20' as summary;
SELECT 'Note: Sales tracked in sale_items table' as note;
SELECT '========================================' as divider;

-- ============================================
-- END OF FILE
-- ============================================
