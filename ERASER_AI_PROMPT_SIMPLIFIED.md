# 🎨 ERASER.IO AI - SIMPLIFIED FLOWCHART PROMPT
## Designer Retail Management System

**Copy this entire prompt and paste into:** https://www.eraser.io/ai

---

## 🚀 PROMPT:

Create 14 detailed flowcharts for a C++ Retail Management System with MySQL database.

**System Overview:**
- 7 modules, 118+ functions
- 4 user roles: Superadmin, Admin, Store Manager, Sales Associate
- Security: SHA-256 passwords, 5-attempt account lockout
- Database: MySQL 8.0, triggers, stored procedures

**CRITICAL FEATURES TO SHOW:**

**1. Sales Module - 4 Customer Types (MOST IMPORTANT!):**
- Option 1: Existing Customer (search & select)
- Option 2: New Customer (quick add)
- Option 3: **Walk-in Member** (register: name, phone, email → earns points, gets customer_id)
- Option 4: **Walk-in Guest** (anonymous, customer_id = NULL, no points stored)

**2. Database Trigger (NULL-Safe):**
```sql
IF customer_id IS NOT NULL THEN
  UPDATE customers SET 
    total_purchases = SUM(sales),
    loyalty_points = SUM(loyalty_points_earned)
  CALL auto_update_customer_segment(customer_id);
END IF
-- If NULL (walk-in guest): Skip all updates
```

**3. Loyalty Points:**
- Calculation: FLOOR(total_amount) = points
- Storage: sales.loyalty_points_earned (per sale)
- Accumulation: customers.loyalty_points (trigger updates this)

**4. Customer Segments (Auto-updated):**
- VIP: ≥$20,000
- Premium: ≥$5,000
- Regular: ≥$500
- New: <$500

---

## FLOWCHARTS TO CREATE (14 total):

### 1. SYSTEM ARCHITECTURE & MAIN FLOW
- App launch → DB connection → Main menu (Login/Exit)
- Login → Role-based dashboard
- Superadmin: 8 options | Admin: 8 options | Store Manager: 7 options | Sales Associate: 5 options
- Session timeout: 120 seconds → Auto-logout
- Logout → Clear session → Return to main menu

### 2. USER AUTHENTICATION & LOGIN
- Get username & password → SHA256 hash
- Query users table → Check password_hash match
- Failed attempts counter → 5 failures = Account locked
- Success: Create session → Log login → Route to dashboard

### 3. USER MANAGEMENT (CRUD)
Menu: View All | Add New | Update | Delete | Unlock | Search
- Add User: Get details → Validate → Hash password (SHA256) → INSERT → Log activity
- Delete: Soft delete (SET is_active = FALSE)

### 4. CUSTOMER MANAGEMENT
Menu: View All | Add | Update | Search | VIP List | Loyalty Leaderboard | Segments Report
- Add Customer: Get details → Check email uniqueness → INSERT with segment='New', points=0
- View by Segment: VIP/Premium/Regular/New/At-Risk

### 5. INVENTORY MANAGEMENT
Menu: View | Add Product | Update | Update Stock | Search | Reports | Low Stock
- Update Stock: Get product → Select type (Stock In/Out/Adjustment) → UPDATE → Log transaction
- Low Stock: WHERE stock_quantity <= reorder_level

### 6. SALES PROCESSING - CHECKOUT ⭐ CRITICAL!
**Cart Operations:**
- Add Item: Get product → Check stock → Add to cart
- View Cart → Remove Item → Clear Cart

**CHECKOUT FLOW:**
1. Display 4 customer options
2. Get customer choice (1-4):
   - **Option 1:** Search existing → Select → Set customer_id
   - **Option 2:** Quick add new customer → Get details → INSERT → Set customer_id
   - **Option 3:** Walk-in Member:
     - Get name, phone, email (optional)
     - If no email: Generate "walkin_[timestamp]@guest.com"
     - INSERT customer → Get customer_id
   - **Option 4:** Walk-in Guest:
     - Set customer_id = 0 (NULL in database)
     - Display "No points will be stored"

3. Calculate totals:
   - loyalty_points_earned = FLOOR(total_amount)

4. Select payment method → Get payment → Validate

5. **BEGIN TRANSACTION**

6. INSERT into sales:
   - If customer_id = 0: Use setNull()
   - If customer_id > 0: Use actual ID

7. INSERT sale_items → UPDATE products (reduce stock)

8. **Trigger fires automatically:**
   - IF customer_id IS NOT NULL → Update customer totals + points
   - IF customer_id IS NULL → Skip (walk-in guest)

9. **COMMIT**

10. Display receipt:
    - If customer_id != 0: Show customer info + points earned
    - If customer_id = 0: Show "Anonymous purchase, points not stored"

### 7. REPORTS & ANALYTICS
Menu: Sales | Revenue | Inventory | Customer Analytics | Employee Performance | Export CSV
- Sales Report: Today/Week/Month/Year → Display stats
- Customer Analytics: Group by segment → Show totals

### 8. LOW STOCK ALERTS
- Query: WHERE stock_quantity <= reorder_level
- Display deficit, suggest restock quantity

### 9. AI FEATURES
Menu: Product Recommendations | Sales Forecasting | Customer Behavior | Demand Prediction | Cross-Sell
- Recommendations: Query ai_product_recommendations view → Display top 10
- Cross-Sell: Query ai_product_affinity → Show frequently bought together

### 10. CHANGE PASSWORD
- Get current password → Hash → Verify match
- Get new password → Validate (min 8 chars) → Hash (SHA256) → UPDATE → Log activity

### 11. LOGOUT
- Confirm → Log activity → Clear session → Return to main menu

### 12. DATABASE TRIGGER - after_sale_update_customer ⭐ CRITICAL!
```
AFTER INSERT ON sales:
  Get NEW.customer_id
  
  IF customer_id IS NOT NULL THEN
    UPDATE customers SET
      total_purchases = SUM(sales where customer_id),
      loyalty_points = SUM(loyalty_points_earned),
      last_purchase_date = NOW()
    CALL auto_update_customer_segment(customer_id)
  ELSE
    -- Skip (walk-in guest, customer_id = NULL)
  END IF
```

### 13. STORED PROCEDURE - auto_update_customer_segment
```
Get customer total_purchases
IF >= $20,000 → segment = 'VIP'
ELSE IF >= $5,000 → segment = 'Premium'
ELSE IF >= $500 → segment = 'Regular'
ELSE → segment = 'New'
UPDATE customers SET customer_segment, remarks
```

### 14. ERROR HANDLING
- DB Connection Error: Retry 3 times → Display error if fails
- SQL Error: ROLLBACK → Log → Display user-friendly message
- Input Validation: Highlight field → Allow correction
- Session Timeout: Display warning → Logout

---

## KEY REQUIREMENTS:

✅ Use proper flowchart symbols (rectangles, diamonds, cylinders)
✅ Show SQL queries in process boxes
✅ Label decision branches (YES/NO)
✅ Highlight security features (SHA-256, NULL-safe)
✅ Emphasize 4 customer types in sales checkout
✅ Show database trigger NULL check

**Generate all 14 flowcharts now.**

---

## END OF PROMPT

Copy everything above and paste into Eraser.io AI!
