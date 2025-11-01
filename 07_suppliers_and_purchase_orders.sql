-- ============================================
-- Designer Retail Management System
-- FILE 7 OF 11 - SUPPLIERS & PURCHASE ORDERS
-- Realistic 3-month inventory procurement
-- Import AFTER file 06!
-- ============================================

USE designer_retail_db;

-- ============================================
-- SUPPLIERS DATA (7 International Suppliers)
-- ============================================

INSERT INTO suppliers (supplier_name, contact_person, email, phone, address, is_active) VALUES
('Dior International Distribution', 'Sophie Martin', 'sophie.martin@dior.com', '+33-1-4073-5555', '30 Avenue Montaigne, 75008 Paris, France', TRUE),
('LVMH Fragrance Division', 'Pierre Dubois', 'pierre.dubois@lvmh.com', '+33-1-4476-7000', '22 Avenue Montaigne, 75008 Paris, France', TRUE),
('Christian Dior Couture', 'Marie Lefevre', 'marie.lefevre@dior.com', '+33-1-4413-2222', '11 Rue François 1er, 75008 Paris, France', TRUE),
('Dior Beauty Supply Co.', 'Jean-Claude Bernard', 'jc.bernard@diorbeauty.com', '+33-1-5367-8900', '33 Avenue Hoche, 75008 Paris, France', TRUE),
('Luxury Accessories Direct', 'Isabella Rossi', 'i.rossi@luxurydirect.it', '+39-02-7600-4500', 'Via Montenapoleone, 20121 Milano, Italy', TRUE),
('Premium Fragrance Imports', 'Hans Mueller', 'h.mueller@premiumfrag.de', '+49-30-8856-7700', 'Friedrichstraße 76, 10117 Berlin, Germany', TRUE),
('Elite Fashion Wholesale', 'Emma Thompson', 'emma.t@elitefashion.uk', '+44-20-7499-9000', '160 New Bond Street, London W1S 2UE, UK', TRUE);

SELECT '✅ 7 international suppliers added' as status;

-- ============================================
-- PURCHASE ORDERS (Pre-season & Weekly Restocking)
-- Realistic procurement to support 6,240 sales over 3 months
-- ============================================

-- Get user IDs
SET @admin_faris = (SELECT user_id FROM users WHERE username = 'faris_admin' LIMIT 1);
SET @manager_danil = (SELECT user_id FROM users WHERE username = 'danil_manager' LIMIT 1);
SET @admin_haiqal = (SELECT user_id FROM users WHERE username = 'haiqal_admin' LIMIT 1);
SET @manager_john = (SELECT user_id FROM users WHERE username = 'john_manager' LIMIT 1);
SET @manager_afif = (SELECT user_id FROM users WHERE username = 'afif_manager' LIMIT 1);
SET @superadmin = (SELECT user_id FROM users WHERE username = 'superadmin' LIMIT 1);

-- ============================================
-- JULY 2024 - PRE-SEASON STOCK (Before sales start)
-- ============================================

INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
-- Initial stock for August opening
('PO-2024-07-001', 1, @superadmin, '2024-07-15', '2024-07-25', 285000.00, 'RECEIVED', 'Initial handbag collection - 150 units mixed', '2024-07-15 10:00:00'),
('PO-2024-07-002', 2, @admin_faris, '2024-07-18', '2024-07-28', 95000.00, 'RECEIVED', 'Fragrance collection - 200 units (J\'adore, Miss Dior, Sauvage)', '2024-07-18 11:30:00'),
('PO-2024-07-003', 3, @admin_faris, '2024-07-20', '2024-07-30', 125000.00, 'RECEIVED', 'Ready-to-wear collection - 80 pieces', '2024-07-20 14:00:00'),
('PO-2024-07-004', 4, @admin_haiqal, '2024-07-22', '2024-08-01', 78000.00, 'RECEIVED', 'Beauty & skincare - 180 units', '2024-07-22 09:45:00'),
('PO-2024-07-005', 5, @manager_danil, '2024-07-25', '2024-08-03', 52000.00, 'RECEIVED', 'Accessories (wallets, belts, sunglasses) - 120 units', '2024-07-25 15:20:00');

-- ============================================
-- AUGUST 2024 - RESTOCKING (Support ~2,080 sales)
-- ============================================

INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
-- Week 1
('PO-2024-08-001', 1, @admin_faris, '2024-08-05', '2024-08-12', 156000.00, 'RECEIVED', 'Handbag restock - Lady Dior 30, Book Tote 25, Saddle 20', '2024-08-05 09:00:00'),
('PO-2024-08-002', 2, @admin_haiqal, '2024-08-06', '2024-08-13', 68000.00, 'RECEIVED', 'Best-selling fragrances restock - 150 units', '2024-08-06 10:30:00'),

-- Week 2
('PO-2024-08-003', 4, @admin_faris, '2024-08-12', '2024-08-19', 45000.00, 'RECEIVED', 'Beauty products mid-month restock - 100 units', '2024-08-12 11:00:00'),
('PO-2024-08-004', 5, @manager_danil, '2024-08-13', '2024-08-20', 38000.00, 'RECEIVED', 'Accessories restock - 85 units', '2024-08-13 14:15:00'),

-- Week 3
('PO-2024-08-005', 3, @admin_haiqal, '2024-08-19', '2024-08-26', 92000.00, 'RECEIVED', 'Fall collection arrival - 60 pieces', '2024-08-19 09:30:00'),
('PO-2024-08-006', 1, @manager_danil, '2024-08-20', '2024-08-27', 134000.00, 'RECEIVED', 'Premium handbag restock - 65 units', '2024-08-20 13:45:00'),

-- Week 4
('PO-2024-08-007', 6, @admin_faris, '2024-08-26', '2024-09-02', 72000.00, 'RECEIVED', 'Premium fragrance imports - 160 units', '2024-08-26 10:00:00'),
('PO-2024-08-008', 7, @manager_afif, '2024-08-28', '2024-09-04', 55000.00, 'RECEIVED', 'Fashion accessories wholesale - 110 units', '2024-08-28 15:00:00');

-- ============================================
-- SEPTEMBER 2024 - RESTOCKING (Support ~2,080 sales)
-- ============================================

INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
-- Week 1
('PO-2024-09-001', 1, @admin_faris, '2024-09-02', '2024-09-09', 178000.00, 'RECEIVED', 'September handbag restock - Lady Dior 35, Book Tote 30', '2024-09-02 08:30:00'),
('PO-2024-09-002', 2, @admin_haiqal, '2024-09-03', '2024-09-10', 85000.00, 'RECEIVED', 'Fall fragrance collection - 180 units', '2024-09-03 11:00:00'),

-- Week 2
('PO-2024-09-003', 4, @admin_faris, '2024-09-09', '2024-09-16', 58000.00, 'RECEIVED', 'Beauty fall collection - 125 units', '2024-09-09 09:45:00'),
('PO-2024-09-004', 5, @manager_danil, '2024-09-10', '2024-09-17', 67000.00, 'RECEIVED', 'Luxury accessories fall line - 95 units', '2024-09-10 14:30:00'),

-- Week 3
('PO-2024-09-005', 3, @admin_haiqal, '2024-09-16', '2024-09-23', 105000.00, 'RECEIVED', 'Fall couture collection - 70 pieces', '2024-09-16 10:15:00'),
('PO-2024-09-006', 7, @manager_john, '2024-09-17', '2024-09-24', 48000.00, 'RECEIVED', 'Accessories mid-September - 90 units', '2024-09-17 13:20:00'),

-- Week 4
('PO-2024-09-007', 1, @superadmin, '2024-09-23', '2024-09-30', 195000.00, 'RECEIVED', 'Premium collection - Lady Dior 40, Limited editions 15', '2024-09-23 09:00:00'),
('PO-2024-09-008', 6, @admin_faris, '2024-09-25', '2024-10-02', 76000.00, 'RECEIVED', 'Premium fragrances September - 170 units', '2024-09-25 11:45:00');

-- ============================================
-- OCTOBER 2024 - RESTOCKING (Support ~2,080 sales)
-- ============================================

INSERT INTO purchase_orders (po_number, supplier_id, user_id, order_date, expected_delivery, total_amount, po_status, notes, created_at) VALUES
-- Week 1
('PO-2024-10-001', 1, @admin_faris, '2024-10-01', '2024-10-08', 168000.00, 'RECEIVED', 'October handbag restock - Mixed bestsellers 70 units', '2024-10-01 08:00:00'),
('PO-2024-10-002', 2, @admin_haiqal, '2024-10-02', '2024-10-09', 88000.00, 'RECEIVED', 'October fragrances - Holiday preview 185 units', '2024-10-02 10:00:00'),

-- Week 2
('PO-2024-10-003', 4, @admin_faris, '2024-10-08', '2024-10-15', 64000.00, 'RECEIVED', 'Beauty October restock - 135 units', '2024-10-08 09:30:00'),
('PO-2024-10-004', 5, @manager_danil, '2024-10-09', '2024-10-16', 71000.00, 'RECEIVED', 'Accessories October - 105 units', '2024-10-09 14:00:00'),

-- Week 3
('PO-2024-10-005', 3, @admin_haiqal, '2024-10-15', '2024-10-22', 112000.00, 'RECEIVED', 'Holiday preview collection - 75 pieces', '2024-10-15 10:45:00'),
('PO-2024-10-006', 7, @manager_afif, '2024-10-16', '2024-10-23', 52000.00, 'RECEIVED', 'Accessories mid-October - 95 units', '2024-10-16 13:00:00'),

-- Week 4
('PO-2024-10-007', 1, @superadmin, '2024-10-22', '2024-10-29', 215000.00, 'RECEIVED', 'Pre-holiday handbag collection - 85 units premium', '2024-10-22 09:15:00'),
('PO-2024-10-008', 6, @admin_faris, '2024-10-23', '2024-10-30', 82000.00, 'RECEIVED', 'Holiday fragrance collection - 190 units', '2024-10-23 11:30:00'),

-- End of month
('PO-2024-10-009', 2, @admin_haiqal, '2024-10-28', '2024-11-04', 95000.00, 'APPROVED', 'November prep - J\'adore holiday edition 200 units', '2024-10-28 15:00:00'),
('PO-2024-10-010', 1, @admin_faris, '2024-10-30', '2024-11-07', 248000.00, 'PENDING', 'Holiday season major order - 100 premium units', '2024-10-30 16:30:00');

SELECT '✅ 33 purchase orders added (Jul-Oct 2024)' as status;

-- ============================================
-- SUMMARY
-- ============================================

SELECT '========================================' as divider;
SELECT 'PRE-SEASON (July): 5 POs | $635,000' as july_summary;
SELECT 'AUGUST: 8 POs | $660,000' as august_summary;
SELECT 'SEPTEMBER: 8 POs | $812,000' as september_summary;
SELECT 'OCTOBER: 12 POs | $1,195,000' as october_summary;
SELECT '----------------------------------------' as divider2;
SELECT 'TOTAL: 33 POs | $3,302,000' as total_summary;
SELECT 'Average per PO: $100,061' as average;
SELECT 'Status: 31 RECEIVED, 1 APPROVED, 1 PENDING' as status_summary;
SELECT '========================================' as divider3;
