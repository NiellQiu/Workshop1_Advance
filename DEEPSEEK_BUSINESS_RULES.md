# 🤖 DEEPSEEK AI - BUSINESS RULES DOCUMENTATION
## Designer Retail Management System

**Copy this prompt and paste into:** https://chat.deepseek.com

---

## 🚀 PROMPT:

Create comprehensive business rules documentation in **Markdown format with diagrams** for my Designer Retail Management System (C++ + MySQL).

**System Context:** Academic project for luxury retail store (Dior products), 7 modules, 4 user roles, MySQL database with triggers and stored procedures.

---

## BUSINESS RULES TO DOCUMENT:

### **1. USER AUTHENTICATION & SECURITY RULES**

**Rules:**
- Password must be minimum 8 characters
- Password hashed using SHA-256 before storage
- Failed login attempts tracked per user
- **Account lockout:** After 5 consecutive failed login attempts, account is automatically locked
- Only Admin or Superadmin can unlock locked accounts
- All login attempts logged to `login_attempts` table
- Session timeout: 120 seconds of inactivity
- Users cannot delete their own account

**Create diagram showing:**
- Login validation flow
- Account lockout mechanism
- Password hashing process

---

### **2. USER ROLE HIERARCHY & PERMISSIONS**

**4 Roles (Hierarchical):**

1. **Superadmin** (Highest)
   - Can manage ALL users including Admins
   - Can unlock ANY account
   - Can modify system settings

2. **Admin**
   - Can manage Store Managers and Sales Associates ONLY
   - Cannot manage Superadmins or other Admins
   - Can unlock Store Manager and Sales Associate accounts

3. **Store Manager**
   - View-only access to users
   - Cannot create, modify, or unlock any accounts
   - Can process sales and manage customers

4. **Sales Associate** (Lowest)
   - No user management access
   - Can process sales (4 customer types)
   - View-only customer access
   - Quick register Walk-in Members during checkout only

**Rule:** Users can only manage accounts in roles BELOW their level

**Create diagram showing:**
- Role hierarchy
- Permission inheritance
- Who can manage whom

---

### **3. CUSTOMER MANAGEMENT RULES**

**Customer Types (4 types in sales):**

1. **Existing Customer**
   - Must have valid customer_id
   - Earns loyalty points
   - Purchase history tracked

2. **New Customer**
   - Email must be unique (duplicate check)
   - Initial segment = 'New'
   - Initial loyalty points = 0
   - Earns points from first purchase

3. **Walk-in Member** ⭐ NEW
   - Quick registration during checkout
   - Requires: Name (mandatory), Phone, Email (optional)
   - If no email: Auto-generate `walkin_[timestamp]@guest.com`
   - Creates customer record (gets customer_id)
   - Earns loyalty points ✅
   - Can return using customer_id

4. **Walk-in Guest** ⭐ NEW
   - No registration required
   - customer_id = NULL in database
   - Points calculated but NOT stored ❌
   - Anonymous purchase (no tracking)

**Email Validation Rule:**
- Must contain '@' and '.'
- Must be unique across all customers
- Format: username@domain.extension

**Create diagram showing:**
- 4 customer types decision tree
- Email uniqueness check flow
- Walk-in Member vs Guest comparison

---

### **4. CUSTOMER SEGMENTATION RULES (AUTOMATIC)**

**Auto-Segmentation Thresholds:**

| Segment | Threshold | Benefits | Trigger |
|---------|-----------|----------|---------|
| **VIP** | ≥ $20,000 lifetime | Priority service, Personal shopping, Exclusive access | Auto-upgrade |
| **Premium** | ≥ $5,000 | Exclusive previews, Special offers | Auto-upgrade |
| **Regular** | ≥ $500 | Loyalty program member | Auto-upgrade |
| **New** | < $500 | Welcome bonus | Default |
| **At-Risk** | No purchase 90+ days | Win-back offers | Auto-flag |

**Automation Rules:**
- Segmentation updates AUTOMATICALLY after each sale
- Triggered by: `after_sale_update_customer` trigger
- Stored procedure: `auto_update_customer_segment`
- No manual intervention required
- Customer can be upgraded but not downgraded (one-way)

**Calculation:**
```
total_purchases = SUM(all completed sales for customer)
IF total_purchases >= 20000 → VIP
ELSE IF total_purchases >= 5000 → Premium
ELSE IF total_purchases >= 500 → Regular
ELSE → New

IF (no purchase in 90+ days AND previous segment was Premium/VIP) → At-Risk
```

**Create diagram showing:**
- Segmentation decision tree
- Upgrade path
- At-Risk detection logic

---

### **5. LOYALTY POINTS RULES**

**Earning Rules:**
- **Formula:** loyalty_points_earned = FLOOR(total_amount)
- **Rate:** 1 point per $1 spent (rounded down)
- **Example:** 
  - Purchase $264.56 → Earn 264 points
  - Purchase $99.99 → Earn 99 points

**Storage Rules:**
- **Per-Sale:** Stored in `sales.loyalty_points_earned` column
- **Lifetime Total:** Accumulated in `customers.loyalty_points` column
- **Automatic Update:** Trigger updates customer total after each sale

**Applicability by Customer Type:**

| Customer Type | Points Calculated? | Points Stored? |
|---------------|-------------------|----------------|
| Existing Customer | ✅ YES | ✅ YES |
| New Customer | ✅ YES | ✅ YES |
| Walk-in Member | ✅ YES | ✅ YES |
| Walk-in Guest | ✅ YES | ❌ NO (shown on receipt only) |

**NULL-Safe Rule:**
- If customer_id IS NULL (walk-in guest):
  - Points calculated and displayed
  - Points NOT accumulated in database
  - Trigger skips customer update

**Create diagram showing:**
- Points calculation flow
- Storage mechanism (per-sale vs lifetime)
- Trigger accumulation process
- Walk-in Guest exception

---

### **6. SALES & CHECKOUT RULES**

**Cart Rules:**
- Minimum items: 1 (cannot checkout empty cart)
- Stock validation: Quantity must be ≤ available stock
- If insufficient stock: Display available quantity, allow adjustment

**Checkout Process Rules:**
1. Customer selection REQUIRED (choose 1 of 4 types)
2. Payment amount must be ≥ total amount
3. Change calculated only for CASH payments

**Transaction Rules:**
- All sales processed in database transactions (BEGIN/COMMIT)
- If any step fails: ROLLBACK entire transaction
- Stock reduced automatically during sale
- Inventory transaction logged for audit

**Payment Methods:**
- Cash, Card, Mobile Payment, Check
- All methods accepted
- Change only applicable to Cash

**Create diagram showing:**
- Checkout process flow
- Transaction boundaries
- Stock validation logic

---

### **7. INVENTORY MANAGEMENT RULES**

**Stock Rules:**
- Stock quantity cannot be negative
- Low stock alert: stock_quantity ≤ reorder_level
- Three transaction types:
  1. **Stock In:** Add to current stock
  2. **Stock Out:** Subtract from current stock (must have sufficient stock)
  3. **Stock Adjustment:** Set exact quantity

**Product Rules:**
- Product name must be unique within category
- Price must be > 0
- Cost must be > 0
- Barcode must be unique if provided (optional field)
- Cannot delete products with active sales history (soft delete only)

**Reorder Rules:**
- Each product has reorder_level threshold
- When stock_quantity ≤ reorder_level → Trigger low stock alert
- System recommends restock quantity

**Create diagram showing:**
- Stock update flow
- Low stock detection
- Stock transaction types

---

### **8. DATABASE TRIGGER RULES (CRITICAL)**

**Trigger: after_sale_update_customer**

**Activation:** AFTER INSERT ON sales table

**Logic:**
```
IF customer_id IS NOT NULL THEN
  1. Calculate new total_purchases = SUM(all completed sales)
  2. Calculate new loyalty_points = SUM(loyalty_points_earned)
  3. UPDATE customers table with new totals
  4. Update last_purchase_date = NOW()
  5. CALL auto_update_customer_segment(customer_id)
ELSE
  -- customer_id IS NULL (walk-in guest)
  -- Skip ALL customer updates
END IF
```

**NULL-Safe Design:**
- Walk-in guests (customer_id = NULL) do NOT trigger customer updates
- No errors occur when customer_id is NULL
- Trigger safely handles both registered customers and guests

**Create diagram showing:**
- Trigger activation flow
- NULL check decision
- Customer update process
- Stored procedure call

---

### **9. DISCOUNT & PRICING RULES**

**Discount Approval Hierarchy:**

| Discount % | Who Can Approve | Additional Requirements |
|------------|----------------|------------------------|
| 0-10% | Sales Associate | Immediate approval |
| 11-25% | Store Manager | Override code required |
| 26-50% | Admin | Approval + justification |
| 50%+ | Superadmin | Exceptional cases only |

**Tax Rules:**
- Tax rate: 8% (configurable)
- Applied to: (Subtotal - Discount)
- Formula: tax_amount = (subtotal - discount) × 0.08

**Pricing Rules:**
- Sale price must be > 0
- Cost must be ≤ sale price (profit margin check)
- Discounted price cannot be negative

**Create diagram showing:**
- Discount approval workflow
- Price calculation flow

---

### **10. REPORTING & ANALYTICS RULES**

**Access Rules:**
- Superadmin: All reports (company-wide)
- Admin: Department/location reports only
- Store Manager: Store-level reports only
- Sales Associate: No report access

**Date Range Rules:**
- Historical data: Available from Aug 2024 onwards
- Real-time reports: Today's data
- Custom range: User-specified start and end dates

**Export Rules:**
- Superadmin: Can export all data
- Admin: Can export department data only
- Store Manager: Can export store data only
- Sales Associate: Cannot export

---

### **11. AI FEATURES RULES**

**Product Recommendations:**
- Minimum data: 10 sales required for accurate recommendations
- Recommendation score: 0-100% (based on purchase patterns)
- Display top 10 recommendations

**Cross-Sell Rules:**
- Product affinity score ≥ 65% shown to users
- Based on "Frequently Bought Together" analysis
- Minimum 5 co-purchases required to establish affinity

**Sales Forecasting:**
- Minimum historical data: 3 months required
- Confidence level: 75-95% depending on data volume
- Prediction periods: 7 days, 30 days, 90 days

---

## DELIVERABLE FORMAT:

Please provide:

1. **Comprehensive Business Rules Document** in Markdown
2. **Decision Tree Diagrams** for key rules (use Mermaid syntax)
3. **Business Rule Categories:**
   - Security Rules
   - User Management Rules
   - Customer Management Rules
   - Segmentation Rules
   - Loyalty Points Rules
   - Sales & Checkout Rules
   - Inventory Rules
   - Database Automation Rules
   - Pricing & Discount Rules
   - Reporting Rules
   - AI Features Rules

4. **Rule Violation Consequences** (what happens if rule broken)
5. **Rule Priority Matrix** (which rules take precedence)

Make it professional and suitable for academic System Analysis & Design documentation.

---

## END OF PROMPT

Copy and paste into DeepSeek AI!
