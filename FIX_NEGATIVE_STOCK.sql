-- ============================================
-- FIX: Negative Stock Values
-- Run this to fix all negative stock issues
-- ============================================

USE designer_retail_db;

-- ============================================
-- STEP 1: Show all products with negative stock
-- ============================================

SELECT 
    product_id,
    product_name,
    barcode,
    stock_quantity,
    CASE 
        WHEN stock_quantity < 0 THEN '[!] NEGATIVE STOCK - WILL BE RESET'
        ELSE '[OK] Stock is fine'
    END as status
FROM products
WHERE stock_quantity < 0
ORDER BY stock_quantity;

-- ============================================
-- STEP 2: Reset all negative stock to 0
-- ============================================

UPDATE products 
SET stock_quantity = 0 
WHERE stock_quantity < 0;

-- ============================================
-- STEP 3: Add database constraint to prevent future negative stock
-- ============================================

-- Drop existing check constraint if it exists
SET @check_exists = (
    SELECT COUNT(*)
    FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = 'designer_retail_db'
    AND TABLE_NAME = 'products'
    AND CONSTRAINT_NAME = 'chk_stock_non_negative'
);

SET @sql = IF(@check_exists > 0,
    'ALTER TABLE products DROP CHECK chk_stock_non_negative',
    'SELECT "No existing constraint to drop" as status'
);

PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- Add the constraint
ALTER TABLE products 
ADD CONSTRAINT chk_stock_non_negative 
CHECK (stock_quantity >= 0);

-- ============================================
-- STEP 4: Verify the fix
-- ============================================

SELECT 
    COUNT(*) as total_products,
    MIN(stock_quantity) as min_stock,
    MAX(stock_quantity) as max_stock,
    AVG(stock_quantity) as avg_stock,
    SUM(CASE WHEN stock_quantity < 0 THEN 1 ELSE 0 END) as negative_count,
    SUM(CASE WHEN stock_quantity = 0 THEN 1 ELSE 0 END) as zero_stock_count,
    SUM(CASE WHEN stock_quantity > 0 THEN 1 ELSE 0 END) as in_stock_count
FROM products;

SELECT 
    CASE 
        WHEN MIN(stock_quantity) >= 0 THEN '[OK] All stock values are non-negative!'
        ELSE '[X] ERROR: Still have negative stock!'
    END as result
FROM products;

SELECT '[OK] Database constraint added - future negative stock prevented!' as constraint_status;

-- ============================================
-- STEP 5: Optional - Set low stock products to a reasonable level
-- ============================================

-- Uncomment below to set all 0-stock products to 10 units
-- UPDATE products 
-- SET stock_quantity = 10 
-- WHERE stock_quantity = 0 AND is_active = TRUE;

SELECT 
    '[*] TIP: Products with 0 stock will show "Out of Stock"' as tip1,
    '[*] TIP: Restock products in Inventory Management menu' as tip2,
    '[*] TIP: System now prevents negative stock automatically!' as tip3;
