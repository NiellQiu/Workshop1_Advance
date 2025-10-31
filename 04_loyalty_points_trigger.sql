-- ============================================
-- Designer Retail Management System
-- FILE 4 OF 5 - LOYALTY POINTS & SEGMENTATION
-- REVISED VERSION - Import Fourth!
-- Automatic loyalty points accumulation and customer segmentation
-- ============================================

USE designer_retail_db;

-- ============================================
-- Stored Procedure: Auto-Update Customer Segment
-- ============================================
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

-- ============================================
-- Trigger: Auto-Update Customer After Sale
-- ============================================
DELIMITER //

DROP TRIGGER IF EXISTS after_sale_update_customer //

CREATE TRIGGER after_sale_update_customer
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    -- Only update if customer_id is not NULL (skip walk-in guests)
    IF NEW.customer_id IS NOT NULL THEN
        -- Log loyalty points transaction to loyalty_points table
        IF NEW.loyalty_points_earned > 0 THEN
            INSERT INTO loyalty_points (customer_id, points, transaction_type, sale_id, notes, created_at)
            VALUES (NEW.customer_id, NEW.loyalty_points_earned, 'EARNED', NEW.sale_id, 
                    CONCAT('Points earned from sale #', NEW.sale_number), NOW());
        END IF;
        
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

-- ============================================
-- Success Message
-- ============================================

SELECT '✅ Step 4/5: Loyalty points & segmentation installed!' as status;
SELECT '✅ Trigger: after_sale_update_customer created' as trigger_status;
SELECT '✅ Stored Procedure: auto_update_customer_segment created' as procedure_status;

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

SELECT 'Next: Import 05_sales_transactions.sql' as next_step;
