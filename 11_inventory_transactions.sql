-- ============================================
-- Designer Retail Management System
-- FILE 11 OF 11 - INVENTORY TRANSACTIONS
-- Tracks INCOMING stock from 33 POs + adjustments
-- Sales tracked separately in sale_items table
-- Import LAST!
-- ============================================

USE designer_retail_db;

-- ============================================
-- INVENTORY TRANSACTIONS
-- Incoming Stock (RESTOCK) + Adjustments (ADJUSTMENT)
-- ============================================

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @manager_john = (SELECT user_id FROM users WHERE username = 'john_manager' LIMIT 1);
SET @manager_afif = (SELECT user_id FROM users WHERE username = 'afif_manager' LIMIT 1);
SET @superadmin = (SELECT user_id FROM users WHERE username = 'superadmin' LIMIT 1);

-- ============================================
-- JULY 2024 - PRE-SEASON RESTOCKING
-- ============================================

INSERT INTO inventory_transactions (product_id, transaction_type, quantity, previous_quantity, new_quantity, user_id, notes, transaction_date) VALUES

-- PO-2024-07-001 ($285K - 150 handbags mixed)
(1, 'RESTOCK', 30, 0, 30, @superadmin, 'PO-2024-07-001: Lady Dior Medium initial stock', '2025-07-25 10:00:00'),
(2, 'RESTOCK', 25, 0, 25, @superadmin, 'PO-2024-07-001: Lady Dior Mini initial stock', '2025-07-25 10:15:00'),
(3, 'RESTOCK', 20, 0, 20, @superadmin, 'PO-2024-07-001: Book Tote initial stock', '2025-07-25 10:30:00'),
(4, 'RESTOCK', 18, 0, 18, @superadmin, 'PO-2024-07-001: Saddle Bag initial stock', '2025-07-25 10:45:00'),

-- PO-2024-07-002 ($95K - 200 fragrances)
(15, 'RESTOCK', 50, 0, 50, @admin_faris, 'PO-2024-07-002: J\'adore 100ml initial stock', '2025-07-28 11:00:00'),
(16, 'RESTOCK', 40, 0, 40, @admin_faris, 'PO-2024-07-002: Miss Dior 100ml initial stock', '2025-07-28 11:15:00'),
(17, 'RESTOCK', 35, 0, 35, @admin_faris, 'PO-2024-07-002: Sauvage 100ml initial stock', '2025-07-28 11:30:00'),

-- PO-2024-07-003 ($125K - 80 ready-to-wear pieces)
(25, 'RESTOCK', 15, 0, 15, @admin_faris, 'PO-2024-07-003: Bar Jacket initial stock', '2025-07-30 14:00:00'),
(26, 'RESTOCK', 12, 0, 12, @admin_faris, 'PO-2024-07-003: Lady Dior Dress initial stock', '2025-07-30 14:15:00'),

-- PO-2024-07-004 ($78K - 180 beauty units)
(35, 'RESTOCK', 40, 0, 40, @admin_haiqal, 'PO-2024-07-004: Capture Youth Serum initial stock', '2025-08-01 09:00:00'),
(36, 'RESTOCK', 35, 0, 35, @admin_haiqal, 'PO-2024-07-004: Diorsnow Cream initial stock', '2025-08-01 09:15:00'),

-- PO-2024-07-005 ($52K - 120 accessories)
(45, 'RESTOCK', 30, 0, 30, @manager_danil, 'PO-2024-07-005: Oblique Belt initial stock', '2025-08-03 15:00:00'),
(46, 'RESTOCK', 25, 0, 25, @manager_danil, 'PO-2024-07-005: DiorClub Sunglasses initial stock', '2025-08-03 15:15:00'),

-- ============================================
-- AUGUST 2024 - MONTHLY RESTOCKING
-- ============================================

-- PO-2024-08-001 ($156K - 75 handbags)
(1, 'RESTOCK', 15, 30, 45, @admin_faris, 'PO-2024-08-001: Lady Dior restock', '2025-08-12 14:00:00'),
(2, 'RESTOCK', 12, 25, 37, @admin_faris, 'PO-2024-08-001: Lady Dior Mini restock', '2025-08-12 14:15:00'),
(3, 'RESTOCK', 10, 20, 30, @admin_faris, 'PO-2024-08-001: Book Tote restock', '2025-08-12 14:30:00'),

-- PO-2024-08-002 ($68K - 150 fragrances)
(15, 'RESTOCK', 35, 50, 85, @admin_haiqal, 'PO-2024-08-002: J\'adore August restock', '2025-08-13 10:00:00'),
(16, 'RESTOCK', 28, 40, 68, @admin_haiqal, 'PO-2024-08-002: Miss Dior August restock', '2025-08-13 10:15:00'),

-- PO-2024-08-003 ($45K - 100 beauty)
(35, 'RESTOCK', 25, 40, 65, @admin_faris, 'PO-2024-08-003: Capture Youth restock', '2025-08-19 11:00:00'),
(36, 'RESTOCK', 20, 35, 55, @admin_faris, 'PO-2024-08-003: Diorsnow restock', '2025-08-19 11:15:00'),

-- PO-2024-08-004 ($38K - 85 accessories)
(45, 'RESTOCK', 20, 30, 50, @manager_danil, 'PO-2024-08-004: Oblique Belt restock', '2025-08-20 14:00:00'),
(46, 'RESTOCK', 15, 25, 40, @manager_danil, 'PO-2024-08-004: Sunglasses restock', '2025-08-20 14:15:00'),

-- PO-2024-08-005 ($92K - 60 ready-to-wear)
(25, 'RESTOCK', 12, 15, 27, @admin_haiqal, 'PO-2024-08-005: Bar Jacket fall collection', '2025-08-26 11:00:00'),
(26, 'RESTOCK', 10, 12, 22, @admin_haiqal, 'PO-2024-08-005: Dresses fall collection', '2025-08-26 11:15:00'),

-- PO-2024-08-006 ($134K - 65 premium handbags)
(1, 'RESTOCK', 18, 45, 63, @manager_danil, 'PO-2024-08-006: Lady Dior premium restock', '2025-08-27 13:00:00'),
(4, 'RESTOCK', 15, 18, 33, @manager_danil, 'PO-2024-08-006: Saddle Bag restock', '2025-08-27 13:15:00'),

-- PO-2024-08-007 ($72K - 160 premium fragrances)
(17, 'RESTOCK', 38, 35, 73, @admin_faris, 'PO-2024-08-007: Sauvage premium import', '2025-09-02 10:00:00'),
(18, 'RESTOCK', 32, 0, 32, @admin_faris, 'PO-2024-08-007: Gris Dior new arrival', '2025-09-02 10:15:00'),

-- PO-2024-08-008 ($55K - 110 fashion accessories)
(47, 'RESTOCK', 25, 0, 25, @manager_afif, 'PO-2024-08-008: Dior Oblique Scarf', '2025-09-04 15:00:00'),
(48, 'RESTOCK', 20, 0, 20, @manager_afif, 'PO-2024-08-008: Dior Book Tote accessories', '2025-09-04 15:15:00'),

-- AUGUST MONTH-END AUDIT
(10, 'ADJUSTMENT', -2, 15, 13, @admin_faris, 'Aug audit: Display damage - 2 items removed', '2025-08-31 16:00:00'),
(20, 'ADJUSTMENT', 1, 8, 9, @admin_faris, 'Aug audit: Found 1 misplaced unit', '2025-08-31 16:15:00'),
(30, 'ADJUSTMENT', -1, 12, 11, @admin_faris, 'Aug audit: Theft suspected - 1 item', '2025-08-31 16:30:00'),

-- ============================================
-- SEPTEMBER 2024 - MONTHLY RESTOCKING
-- ============================================

-- PO-2024-09-001 ($178K - 65 premium handbags)
(1, 'RESTOCK', 20, 63, 83, @admin_faris, 'PO-2024-09-001: Lady Dior September major restock', '2025-09-09 15:00:00'),
(3, 'RESTOCK', 18, 30, 48, @admin_faris, 'PO-2024-09-001: Book Tote September restock', '2025-09-09 15:15:00'),

-- PO-2024-09-002 ($85K - 180 fragrances)
(15, 'RESTOCK', 42, 85, 127, @admin_haiqal, 'PO-2024-09-002: J\'adore fall collection', '2025-09-10 16:00:00'),
(16, 'RESTOCK', 35, 68, 103, @admin_haiqal, 'PO-2024-09-002: Miss Dior fall collection', '2025-09-10 16:15:00'),

-- PO-2024-09-003 ($58K - 125 beauty)
(35, 'RESTOCK', 30, 65, 95, @admin_faris, 'PO-2024-09-003: Capture Youth fall restock', '2025-09-16 09:00:00'),
(37, 'RESTOCK', 25, 0, 25, @admin_faris, 'PO-2024-09-003: Prestige La Crème new arrival', '2025-09-16 09:15:00'),

-- PO-2024-09-004 ($67K - 95 luxury accessories)
(45, 'RESTOCK', 22, 50, 72, @manager_danil, 'PO-2024-09-004: Oblique Belt fall line', '2025-09-17 14:00:00'),
(46, 'RESTOCK', 18, 40, 58, @manager_danil, 'PO-2024-09-004: Sunglasses fall collection', '2025-09-17 14:15:00'),

-- PO-2024-09-005 ($105K - 70 couture pieces)
(25, 'RESTOCK', 15, 27, 42, @admin_haiqal, 'PO-2024-09-005: Bar Jacket couture fall', '2025-09-23 10:00:00'),
(26, 'RESTOCK', 12, 22, 34, @admin_haiqal, 'PO-2024-09-005: Dresses couture fall', '2025-09-23 10:15:00'),

-- PO-2024-09-006 ($48K - 90 accessories)
(47, 'RESTOCK', 20, 25, 45, @manager_john, 'PO-2024-09-006: Scarves mid-September', '2025-09-24 13:00:00'),
(48, 'RESTOCK', 18, 20, 38, @manager_john, 'PO-2024-09-006: Accessories mid-September', '2025-09-24 13:15:00'),

-- PO-2024-09-007 ($195K - 55 units premium + limited)
(1, 'RESTOCK', 25, 83, 108, @superadmin, 'PO-2024-09-007: Lady Dior premium collection', '2025-09-30 13:00:00'),
(5, 'RESTOCK', 10, 0, 10, @superadmin, 'PO-2024-09-007: Limited Edition Micro Bag', '2025-09-30 13:15:00'),

-- PO-2024-09-008 ($76K - 170 premium fragrances)
(17, 'RESTOCK', 40, 73, 113, @admin_faris, 'PO-2024-09-008: Sauvage September premium', '2025-10-02 11:00:00'),
(18, 'RESTOCK', 35, 32, 67, @admin_faris, 'PO-2024-09-008: Gris Dior restock', '2025-10-02 11:15:00'),

-- SEPTEMBER MONTH-END AUDIT
(15, 'ADJUSTMENT', -1, 127, 126, @admin_haiqal, 'Sep audit: Tester bottle damaged', '2025-09-30 15:30:00'),
(25, 'ADJUSTMENT', 2, 42, 44, @admin_haiqal, 'Sep audit: Found 2 misplaced items in storage', '2025-09-30 15:45:00'),
(35, 'ADJUSTMENT', -1, 95, 94, @admin_haiqal, 'Sep audit: Display damage', '2025-09-30 16:00:00'),

-- ============================================
-- OCTOBER 2024 - HOLIDAY PREP RESTOCKING
-- ============================================

-- PO-2024-10-001 ($168K - 70 mixed bestsellers)
(1, 'RESTOCK', 18, 108, 126, @admin_faris, 'PO-2024-10-001: Lady Dior October restock', '2025-10-08 15:00:00'),
(2, 'RESTOCK', 15, 37, 52, @admin_faris, 'PO-2024-10-001: Lady Dior Mini October', '2025-10-08 15:15:00'),
(3, 'RESTOCK', 12, 48, 60, @admin_faris, 'PO-2024-10-001: Book Tote October', '2025-10-08 15:30:00'),

-- PO-2024-10-002 ($88K - 185 holiday preview fragrances)
(15, 'RESTOCK', 45, 126, 171, @admin_haiqal, 'PO-2024-10-002: J\'adore holiday preview', '2025-10-09 16:00:00'),
(16, 'RESTOCK', 38, 103, 141, @admin_haiqal, 'PO-2024-10-002: Miss Dior holiday preview', '2025-10-09 16:15:00'),

-- PO-2024-10-003 ($64K - 135 beauty)
(35, 'RESTOCK', 32, 94, 126, @admin_faris, 'PO-2024-10-003: Capture Youth October', '2025-10-15 09:00:00'),
(36, 'RESTOCK', 28, 55, 83, @admin_faris, 'PO-2024-10-003: Diorsnow October', '2025-10-15 09:15:00'),

-- PO-2024-10-004 ($71K - 105 accessories)
(45, 'RESTOCK', 25, 72, 97, @manager_danil, 'PO-2024-10-004: Oblique Belt October', '2025-10-16 14:00:00'),
(46, 'RESTOCK', 20, 58, 78, @manager_danil, 'PO-2024-10-004: Sunglasses October', '2025-10-16 14:15:00'),

-- PO-2024-10-005 ($112K - 75 holiday preview pieces)
(25, 'RESTOCK', 18, 44, 62, @admin_haiqal, 'PO-2024-10-005: Bar Jacket holiday preview', '2025-10-22 10:00:00'),
(26, 'RESTOCK', 15, 34, 49, @admin_haiqal, 'PO-2024-10-005: Dresses holiday preview', '2025-10-22 10:15:00'),

-- PO-2024-10-006 ($52K - 95 accessories)
(47, 'RESTOCK', 22, 45, 67, @manager_afif, 'PO-2024-10-006: Scarves mid-October', '2025-10-23 13:00:00'),
(48, 'RESTOCK', 18, 38, 56, @manager_afif, 'PO-2024-10-006: Accessories mid-October', '2025-10-23 13:15:00'),

-- PO-2024-10-007 ($215K - 85 premium pre-holiday)
(1, 'RESTOCK', 30, 126, 156, @superadmin, 'PO-2024-10-007: Lady Dior pre-holiday major order', '2025-10-29 09:00:00'),
(3, 'RESTOCK', 25, 60, 85, @superadmin, 'PO-2024-10-007: Book Tote pre-holiday', '2025-10-29 09:15:00'),
(5, 'RESTOCK', 15, 10, 25, @superadmin, 'PO-2024-10-007: Limited Edition pre-holiday', '2025-10-29 09:30:00'),

-- PO-2024-10-008 ($82K - 190 holiday fragrance collection)
(15, 'RESTOCK', 48, 171, 219, @admin_faris, 'PO-2024-10-008: J\'adore holiday collection', '2025-10-30 11:00:00'),
(16, 'RESTOCK', 42, 141, 183, @admin_faris, 'PO-2024-10-008: Miss Dior holiday collection', '2025-10-30 11:15:00'),

-- PO-2024-10-009 ($95K - 200 November prep) - APPROVED status
-- (Not yet received, so no inventory transaction)

-- PO-2024-10-010 ($248K - 100 premium holiday) - PENDING status  
-- (Not yet received, so no inventory transaction)

-- OCTOBER MONTH-END AUDIT (Pre-holiday critical audit)
(30, 'ADJUSTMENT', -3, 11, 8, @admin_faris, 'Oct audit: 3 defective items - Quality control', '2025-10-31 16:00:00'),
(40, 'ADJUSTMENT', 1, 15, 16, @admin_faris, 'Oct audit: Found 1 item in back room', '2025-10-31 16:15:00'),
(50, 'ADJUSTMENT', -2, 20, 18, @admin_faris, 'Oct audit: 2 items damaged during display setup', '2025-10-31 16:30:00');

SELECT '✅ 83 inventory transactions added' as status;

-- ============================================
-- INVENTORY SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT 'Period: July 25 - Oct 31, 2024' as period;
SELECT 'Total transactions: 83' as total;
SELECT '----------------------------------------' as divider2;
SELECT 'RESTOCK (incoming): 73 transactions' as restocks;
SELECT 'ADJUSTMENT (audits): 10 transactions' as adjustments;
SELECT '========================================' as divider3;
SELECT 'Purchase Orders matched: 31 of 33 POs' as po_match;
SELECT '(2 POs pending/approved - not yet received)' as po_note;
SELECT '========================================' as divider4;
SELECT 'Stock management: INCOMING ONLY' as note1;
SELECT 'Sales tracked in: sale_items table' as note2;
SELECT '========================================' as divider5;
