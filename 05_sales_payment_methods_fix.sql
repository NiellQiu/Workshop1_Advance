-- ============================================
-- FIX: Payment Methods Variety in Sales
-- Apply this AFTER importing 05_sales_transactions.sql
-- OR replace the payment method logic in 05 before importing
-- ============================================

USE designer_retail_db;

-- ============================================
-- UPDATE: Add Payment Method Variety
-- Distribution: 50% CARD, 30% CASH, 15% MOBILE, 5% BANK_TRANSFER
-- ============================================

UPDATE sales
SET payment_method = CASE 
    WHEN RAND() < 0.50 THEN 'CARD'
    WHEN RAND() < 0.80 THEN 'CASH'
    WHEN RAND() < 0.95 THEN 'MOBILE'
    ELSE 'BANK_TRANSFER'
END
WHERE sale_status = 'COMPLETED';

SELECT '✅ Payment methods updated with realistic variety!' as status;

-- Verification
SELECT 
    payment_method,
    COUNT(*) as count,
    CONCAT(ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM sales), 1), '%') as percentage
FROM sales
GROUP BY payment_method
ORDER BY count DESC;

-- Expected distribution:
-- CARD: ~50%
-- CASH: ~30%
-- MOBILE: ~15%
-- BANK_TRANSFER: ~5%
