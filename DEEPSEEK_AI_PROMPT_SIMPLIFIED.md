# 🤖 DEEPSEEK AI - SIMPLIFIED FLOWCHART PROMPT
## Designer Retail Management System

**Copy this entire prompt and paste into:** https://chat.deepseek.com

---

## 🚀 PROMPT:

Generate 14 detailed flowcharts in **Mermaid diagram syntax** for my Designer Retail Management System (C++ + MySQL).

**System Context:**
- Academic project for System Analysis & Design course
- 7 modules, 118+ functions, 4 user roles
- Security: SHA-256 password hashing, 5-attempt lockout
- Database: MySQL 8.0 with triggers and stored procedures

**CRITICAL FEATURES (Must highlight in flowcharts):**

**1. Sales Module - 4 Customer Types:**
- Existing Customer (search/select)
- New Customer (quick add)
- **Walk-in Member** (quick register → earns points → gets customer_id)
- **Walk-in Guest** (anonymous → customer_id = NULL → no points stored)

**2. NULL-Safe Database Trigger:**
```sql
IF customer_id IS NOT NULL THEN
  UPDATE customers (totals + loyalty points)
  CALL auto_update_customer_segment
ELSE
  -- Skip (walk-in guest)
END IF
```

**3. Loyalty Points:**
- Formula: FLOOR(total_amount)
- Per-sale: sales.loyalty_points_earned
- Lifetime: customers.loyalty_points (trigger updates)

**4. Auto-Segmentation:**
VIP ≥$20k | Premium ≥$5k | Regular ≥$500 | New <$500

---

## FLOWCHARTS (Use Mermaid syntax):

### 1. SYSTEM ARCHITECTURE
```
Start → DB Connect → Main Menu (Login/Exit)
Login → Auth → Role-based Dashboard
Dashboard → Modules → Session Timeout Check (120s)
Logout → Clear Session → Main Menu
```

### 2. USER AUTHENTICATION
```
Get username/password → Hash (SHA256)
Query users → Check password_hash
Mismatch → Increment failed_attempts
If failed_attempts >= 5 → Lock account
Success → Reset counter → Create session → Dashboard
```

### 3. USER MANAGEMENT
Menu: View | Add | Update | Delete | Unlock
- Add: Get details → Validate → Hash password → INSERT
- Delete: Soft delete (is_active = FALSE)

### 4. CUSTOMER MANAGEMENT
Menu: View | Add | Update | Search | VIP | Leaderboard | Segments
- Add: Get details → Check email unique → INSERT (segment='New', points=0)

### 5. INVENTORY MANAGEMENT
Menu: View | Add | Update Stock | Search | Reports | Low Stock
- Update Stock: Get product → Type (In/Out/Adjust) → UPDATE → Log

### 6. SALES CHECKOUT ⭐ MOST IMPORTANT
```
Cart: Add items → View → Remove
Checkout:
  1. Select customer (4 options):
     Option 1: Search existing → customer_id
     Option 2: Quick add → INSERT → customer_id
     Option 3: Walk-in Member:
       - Name, phone, email (optional)
       - If no email: "walkin_[timestamp]@guest.com"
       - INSERT → customer_id
     Option 4: Walk-in Guest:
       - customer_id = 0 (NULL)
       - No points stored
  
  2. Calculate: loyalty_points = FLOOR(total_amount)
  
  3. Payment → BEGIN TRANSACTION
  
  4. INSERT sales:
     - If customer_id = 0: setNull()
     - Else: actual ID
  
  5. INSERT sale_items → UPDATE stock
  
  6. TRIGGER FIRES:
     IF customer_id IS NOT NULL THEN
       UPDATE customers (totals, points)
       CALL segment procedure
     END IF
  
  7. COMMIT
  
  8. Receipt:
     If customer_id: Show points earned
     Else: Show "Anonymous, no points"
```

### 7. REPORTS & ANALYTICS
Sales | Revenue | Inventory | Customer | Employee | Export

### 8. LOW STOCK ALERTS
Query: stock_quantity <= reorder_level → Display deficit

### 9. AI FEATURES
Recommendations | Forecasting | Behavior | Demand | Cross-Sell

### 10. CHANGE PASSWORD
Current password → Verify → New password → Validate → Hash → UPDATE

### 11. LOGOUT
Confirm → Log → Clear session → Main menu

### 12. DATABASE TRIGGER ⭐ CRITICAL
```mermaid
AFTER INSERT ON sales:
  IF customer_id IS NOT NULL THEN
    UPDATE customers:
      total_purchases = SUM(sales)
      loyalty_points = SUM(loyalty_points_earned)
    CALL auto_update_customer_segment
  ELSE
    Skip (walk-in guest)
  END IF
```

### 13. STORED PROCEDURE
```mermaid
Get total_purchases
IF >= $20,000 → VIP
ELSE IF >= $5,000 → Premium  
ELSE IF >= $500 → Regular
ELSE → New
UPDATE customers
```

### 14. ERROR HANDLING
DB Error → Retry 3x | SQL Error → ROLLBACK → Log | Validation → Retry

---

## MERMAID REQUIREMENTS:

Use these shapes:
- `[Rectangle]` - Process
- `{Diamond}` - Decision
- `[(Database)]` - DB operation
- `((Circle))` - Start/End

Include:
✅ All 14 flowcharts
✅ SQL snippets in boxes
✅ YES/NO labels on decision branches
✅ Highlight 4 customer types in sales
✅ Show NULL-safe trigger logic
✅ Include security features (SHA-256)

**Generate all 14 Mermaid flowcharts now.**

---

## END OF PROMPT

Copy everything above and paste into DeepSeek AI!
