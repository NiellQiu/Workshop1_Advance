-- ============================================
-- Designer Retail Management System
-- FILE 7 OF 10 - SUPPLIERS & PURCHASE ORDERS
-- Import AFTER file 06!
-- ============================================

USE designer_retail_db;

-- ============================================
-- SUPPLIERS DATA (Dior Product Suppliers)
-- ============================================

INSERT INTO suppliers (supplier_name, contact_person, email, phone, address, is_active) VALUES
('Dior International Distribution', 'Sophie Martin', 'sophie.martin@dior.com', '+33-1-4073-5555', '30 Avenue Montaigne, 75008 Paris, France', TRUE),
('LVMH Fragrance Division', 'Pierre Dubois', 'pierre.dubois@lvmh.com', '+33-1-4476-7000', '22 Avenue Montaigne, 75008 Paris, France', TRUE),
('Christian Dior Couture', 'Marie Lefevre', 'marie.lefevre@dior.com', '+33-1-4413-2222', '11 Rue François 1er, 75008 Paris, France', TRUE),
('Dior Beauty Supply Co.', 'Jean-Claude Bernard', 'jc.bernard@diorbeauty.com', '+33-1-5367-8900', '33 Avenue Hoche, 75008 Paris, France', TRUE),
('Luxury Accessories Direct', 'Isabella Rossi', 'i.rossi@luxurydirect.it', '+39-02-7600-4500', 'Via Montenapoleone, 20121 Milano, Italy', TRUE),
('Premium Fragrance Imports', 'Hans Mueller', 'h.mueller@premiumfrag.de', '+49-30-8856-7700', 'Friedrichstraße 76, 10117 Berlin, Germany', TRUE),
('Elite Fashion Wholesale', 'Emma Thompson', 'emma.t@elitefashion.uk', '+44-20-7499-9000', '160 New Bond Street, London W1S 2UE, UK', TRUE);

SELECT '✅ 7 suppliers added' as status;

-- ============================================
-- PURCHASE ORDERS (3 Months - Weekly Restocking)
-- ============================================

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @superadmin = (SELECT user_id FROM users WHERE username = 'superadmin' LIMIT 1);

-- AUGUST 2024
INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
('PO-2024-08-001', 1, @admin_faris, '2024-07-28', '2024-08-05', 145000.00, 'RECEIVED', 'Pre-season handbag collection restock', '2024-07-28 09:30:00'),
('PO-2024-08-002', 2, @admin_faris, '2024-08-02', '2024-08-08', 52000.00, 'RECEIVED', 'Fragrance collection - J\'adore & Miss Dior', '2024-08-02 10:15:00'),
('PO-2024-08-003', 3, @manager_danil, '2024-08-07', '2024-08-14', 98000.00, 'RECEIVED', 'Fall couture collection arrival', '2024-08-07 11:00:00'),
('PO-2024-08-004', 4, @admin_haiqal, '2024-08-12', '2024-08-19', 41000.00, 'RECEIVED', 'Beauty products & makeup restock', '2024-08-12 14:20:00'),
('PO-2024-08-005', 5, @manager_danil, '2024-08-19', '2024-08-26', 63000.00, 'RECEIVED', 'Accessories mid-season restock', '2024-08-19 09:45:00'),
('PO-2024-08-006', 6, @admin_faris, '2024-08-26', '2024-09-02', 38000.00, 'RECEIVED', 'Premium fragrances import', '2024-08-26 15:30:00'),

-- SEPTEMBER 2024
('PO-2024-09-001', 1, @admin_faris, '2024-09-02', '2024-09-09', 112000.00, 'RECEIVED', 'Lady Dior & Book Tote restock', '2024-09-02 08:30:00'),
('PO-2024-09-002', 7, @manager_danil, '2024-09-06', '2024-09-13', 55000.00, 'RECEIVED', 'Fashion accessories wholesale order', '2024-09-06 10:00:00'),
('PO-2024-09-003', 3, @admin_haiqal, '2024-09-11', '2024-09-18', 87000.00, 'RECEIVED', 'September couture arrivals', '2024-09-11 11:20:00'),
('PO-2024-09-004', 2, @admin_faris, '2024-09-16', '2024-09-23', 48000.00, 'RECEIVED', 'Fall fragrance collection', '2024-09-16 09:15:00'),
('PO-2024-09-005', 4, @admin_haiqal, '2024-09-20', '2024-09-27', 39000.00, 'RECEIVED', 'Skincare & beauty restock', '2024-09-20 14:45:00'),
('PO-2024-09-006', 5, @manager_danil, '2024-09-25', '2024-10-02', 71000.00, 'RECEIVED', 'Luxury accessories fall collection', '2024-09-25 10:30:00'),
('PO-2024-09-007', 1, @superadmin, '2024-09-30', '2024-10-07', 125000.00, 'RECEIVED', 'Premium handbag collection', '2024-09-30 13:00:00'),

-- OCTOBER 2024
('PO-2024-10-001', 3, @admin_faris, '2024-10-03', '2024-10-10', 95000.00, 'RECEIVED', 'Holiday collection pre-order', '2024-10-03 09:00:00'),
('PO-2024-10-002', 6, @admin_haiqal, '2024-10-07', '2024-10-14', 44000.00, 'RECEIVED', 'Premium fragrance imports Oct', '2024-10-07 11:15:00'),
('PO-2024-10-003', 1, @manager_danil, '2024-10-10', '2024-10-17', 138000.00, 'RECEIVED', 'Book Tote bags major restock', '2024-10-10 08:45:00'),
('PO-2024-10-004', 7, @manager_danil, '2024-10-14', '2024-10-21', 58000.00, 'RECEIVED', 'Accessories wholesale Oct', '2024-10-14 10:20:00'),
('PO-2024-10-005', 4, @admin_haiqal, '2024-10-17', '2024-10-24', 52000.00, 'RECEIVED', 'Holiday beauty gift sets', '2024-10-17 14:00:00'),
('PO-2024-10-006', 2, @admin_faris, '2024-10-21', '2024-10-28', 61000.00, 'RECEIVED', 'J\'adore holiday edition launch', '2024-10-21 09:30:00'),
('PO-2024-10-007', 5, @superadmin, '2024-10-24', '2024-10-31', 78000.00, 'APPROVED', 'Luxury accessories holiday prep', '2024-10-24 11:45:00'),
('PO-2024-10-008', 1, @admin_faris, '2024-10-28', '2024-11-05', 156000.00, 'PENDING', 'Holiday premium handbag collection', '2024-10-28 15:20:00');

SELECT '✅ 21 purchase orders added (Aug-Oct, weekly restocking)' as status;

SELECT '========================================' as divider;
SELECT 'Suppliers: 7 | Purchase Orders: 21' as summary;
SELECT '========================================' as divider;
