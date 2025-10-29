-- ============================================
-- CUSTOMER MANAGEMENT MODULE UPDATE
-- Adds remarks/notes field for automatic labeling
-- ============================================

USE designer_retail_db;

-- Add remarks column if it doesn't exist
ALTER TABLE customers ADD COLUMN IF NOT EXISTS remarks TEXT;

-- Update existing customers with auto-generated remarks based on their current segment
UPDATE customers c
SET remarks = CASE 
    WHEN c.customer_segment = 'VIP' THEN 
        CONCAT('⭐ VIP Customer - Lifetime value: $', FORMAT(COALESCE(c.total_purchases, 0), 2), ' | Priority service | Personal shopping recommended')
    WHEN c.customer_segment = 'Premium' THEN 
        CONCAT('✨ Premium Customer - Spent: $', FORMAT(COALESCE(c.total_purchases, 0), 2), ' | Exclusive previews | Consider VIP upgrade')
    WHEN c.customer_segment = 'Regular' THEN 
        CONCAT('Regular Customer - Spent: $', FORMAT(COALESCE(c.total_purchases, 0), 2), ' | Loyalty program member')
    WHEN c.customer_segment = 'At-Risk' THEN 
        CONCAT('⚠️ At-Risk Customer - No purchase in 90+ days | Send win-back offer')
    ELSE 
        'New Customer - Welcome! | Encourage 2nd purchase with 10% coupon'
END
WHERE remarks IS NULL OR remarks = '';

-- Create stored procedure for automatic segment update
DELIMITER //

DROP PROCEDURE IF EXISTS auto_update_customer_segment //

CREATE PROCEDURE auto_update_customer_segment(IN p_customer_id INT)
BEGIN
    DECLARE v_total_purchases DECIMAL(10,2);
    DECLARE v_days_since_purchase INT;
    DECLARE v_new_segment VARCHAR(20);
    DECLARE v_auto_remark TEXT;
    
    -- Get customer data
    SELECT 
        COALESCE(total_purchases, 0),
        COALESCE(DATEDIFF(NOW(), last_purchase_date), 999)
    INTO v_total_purchases, v_days_since_purchase
    FROM customers
    WHERE customer_id = p_customer_id;
    
    -- Determine segment based on spending and activity
    IF v_total_purchases >= 5000 AND v_days_since_purchase > 90 THEN
        SET v_new_segment = 'At-Risk';
        SET v_auto_remark = CONCAT('⚠️ At-Risk Customer - Was high-value | No purchase in ', v_days_since_purchase, ' days | Send win-back offer');
    ELSEIF v_total_purchases >= 20000 THEN
        SET v_new_segment = 'VIP';
        SET v_auto_remark = CONCAT('⭐ VIP Customer - Lifetime value: $', FORMAT(v_total_purchases, 2), ' | Priority service | Personal shopping recommended');
    ELSEIF v_total_purchases >= 5000 THEN
        SET v_new_segment = 'Premium';
        SET v_auto_remark = CONCAT('✨ Premium Customer - Spent: $', FORMAT(v_total_purchases, 2), ' | Exclusive previews | Consider VIP upgrade');
    ELSEIF v_total_purchases >= 500 THEN
        SET v_new_segment = 'Regular';
        SET v_auto_remark = CONCAT('Regular Customer - Spent: $', FORMAT(v_total_purchases, 2), ' | Loyalty program member');
    ELSE
        SET v_new_segment = 'New';
        SET v_auto_remark = 'New Customer - Welcome! | Encourage 2nd purchase with 10% coupon';
    END IF;
    
    -- Update customer
    UPDATE customers
    SET customer_segment = v_new_segment,
        remarks = v_auto_remark
    WHERE customer_id = p_customer_id;
    
END //

DELIMITER ;

-- Create trigger to auto-update segment after sale
DELIMITER //

DROP TRIGGER IF EXISTS after_sale_update_customer //

CREATE TRIGGER after_sale_update_customer
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    -- Only update if customer_id is not NULL (skip walk-in customers)
    IF NEW.customer_id IS NOT NULL THEN
        -- Update customer totals and loyalty points
        UPDATE customers
        SET total_purchases = (
                SELECT COALESCE(SUM(total_amount), 0)
                FROM sales
                WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'
            ),
            loyalty_points = (
                SELECT COALESCE(SUM(loyalty_points_earned), 0)
                FROM sales
                WHERE customer_id = NEW.customer_id AND sale_status = 'COMPLETED'
            ),
            last_purchase_date = NOW()
        WHERE customer_id = NEW.customer_id;
        
        -- Auto-update segment
        CALL auto_update_customer_segment(NEW.customer_id);
    END IF;
END //

DELIMITER ;

-- Display summary
SELECT '✅ Customer Management Module Installed!' as status;

SELECT 
    'Customer Segmentation Thresholds:' as info,
    '' as segment,
    '' as threshold,
    '' as features
UNION ALL
SELECT '', 'VIP', '$20,000+', 'Priority service, Personal shopping'
UNION ALL
SELECT '', 'Premium', '$5,000 - $19,999', 'Exclusive previews, Special offers'
UNION ALL
SELECT '', 'Regular', '$500 - $4,999', 'Loyalty program'
UNION ALL
SELECT '', 'New', '< $500', 'Welcome bonus'
UNION ALL
SELECT '', 'At-Risk', '90+ days inactive', 'Win-back campaigns';

SELECT 
    customer_segment,
    COUNT(*) as count,
    CONCAT('$', FORMAT(SUM(COALESCE(total_purchases, 0)), 2)) as total_revenue
FROM customers
GROUP BY customer_segment
ORDER BY SUM(COALESCE(total_purchases, 0)) DESC;
