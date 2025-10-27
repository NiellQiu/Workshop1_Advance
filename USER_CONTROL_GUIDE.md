# 🎛️ USER CONTROL GUIDE - Managing Your System

**How YOU Control Customers, Products, and AI Behavior**

---

## 📋 TABLE OF CONTENTS

1. [Managing Customer Segments (VIP, Premium, etc.)](#1-managing-customer-segments)
2. [Managing Products & Categories](#2-managing-products--categories)
3. [How AI Uses Your Settings](#3-how-ai-uses-your-settings)
4. [Daily Management Workflows](#4-daily-management-workflows)
5. [Decision Making Guidelines](#5-decision-making-guidelines)

---

## 1. Managing Customer Segments

### **🎯 YOU Decide Who is VIP!**

**Where Customer Segments are Stored:**
```
Database: designer_retail_db
Table: customers
Field: customer_segment

Possible Values:
- 'VIP'      ← Best customers ($20,000+ lifetime)
- 'Premium'  ← Good customers ($5,000-$19,999 lifetime)
- 'Regular'  ← Normal customers ($500-$4,999 lifetime)
- 'New'      ← First-time buyers (< $500 lifetime)
- 'At-Risk'  ← Inactive customers (90+ days no purchase)
```

---

### **📊 HOW TO CHANGE CUSTOMER SEGMENT**

#### **Method 1: Using phpMyAdmin (Easiest!)**

```
Step 1: Open phpMyAdmin
========================================
URL: http://localhost/phpmyadmin
Login with your credentials

Step 2: Navigate to customers table
========================================
1. Click "designer_retail_db" in left sidebar
2. Click "customers" table
3. Click "Browse" tab

Step 3: Find the customer
========================================
Option A: Scroll through list
Option B: Use Search tab
   - Click "Search" tab
   - Enter customer name
   - Click "Go"

Step 4: Edit the customer
========================================
1. Click "Edit" (pencil icon) on customer's row
2. Find "customer_segment" field
3. Change value from dropdown:
   ┌─────────────────────┐
   │ customer_segment    │
   │ [VIP          ▼]    │ ← Click and select
   └─────────────────────┘
   
4. Click "Go" at bottom to save

Step 5: Done! ✓
========================================
Customer is now in the new segment!
AI will use this new classification immediately.
```

---

#### **Method 2: Using SQL Query (Bulk Updates)**

```sql
-- Example 1: Promote customer #25 to VIP
UPDATE customers
SET customer_segment = 'VIP'
WHERE customer_id = 25;

-- Example 2: Auto-promote all high spenders to VIP
UPDATE customers
SET customer_segment = 'VIP'
WHERE total_purchases >= 20000
  AND customer_segment != 'VIP';

-- Example 3: Auto-promote to Premium
UPDATE customers
SET customer_segment = 'Premium'
WHERE total_purchases >= 5000
  AND total_purchases < 20000
  AND customer_segment NOT IN ('VIP', 'Premium');

-- Example 4: Mark inactive customers as At-Risk
UPDATE customers
SET customer_segment = 'At-Risk'
WHERE DATEDIFF(NOW(), last_purchase_date) > 90
  AND customer_segment NOT IN ('VIP', 'New');

-- Example 5: Promote specific customer by name
UPDATE customers
SET customer_segment = 'VIP'
WHERE LOWER(name) LIKE '%sarah johnson%';
```

**How to run these:**
1. Open phpMyAdmin
2. Select database "designer_retail_db"
3. Click "SQL" tab
4. Paste query
5. Click "Go"

---

### **🔍 CHECKING CURRENT CUSTOMER SEGMENTS**

```sql
-- See all customers by segment
SELECT 
    customer_segment,
    COUNT(*) as customer_count,
    CONCAT('$', FORMAT(SUM(total_purchases), 2)) as total_revenue,
    CONCAT('$', FORMAT(AVG(total_purchases), 2)) as avg_per_customer
FROM customers
GROUP BY customer_segment
ORDER BY SUM(total_purchases) DESC;

Expected Output:
+------------------+----------------+---------------+------------------+
| customer_segment | customer_count | total_revenue | avg_per_customer |
+------------------+----------------+---------------+------------------+
| VIP              | 18             | $1,250,000    | $69,444          |
| Premium          | 30             | $450,000      | $15,000          |
| Regular          | 48             | $180,000      | $3,750           |
| New              | 24             | $35,000       | $1,458           |
+------------------+----------------+---------------+------------------+
```

---

### **📋 CUSTOMER SEGMENT DECISION GUIDE**

```
When to promote a customer:

NEW → REGULAR:
├─ Customer makes 2nd purchase
├─ Shows return behavior
└─ Action: Change segment to 'Regular'

REGULAR → PREMIUM:
├─ Total purchases reach $5,000+
├─ OR makes 5+ purchases
├─ Shops regularly (every 30-60 days)
└─ Action: Change to 'Premium', send thank you

PREMIUM → VIP:
├─ Total purchases reach $20,000+
├─ OR makes 10+ purchases  
├─ Shops frequently (every 10-30 days)
├─ High average order value
└─ Action: Change to 'VIP', assign personal shopper

ANY → AT-RISK:
├─ Was Premium or VIP
├─ No purchase in 90+ days
├─ Previously regular shopper
└─ Action: Change to 'At-Risk', send win-back offer
```

---

## 2. Managing Products & Categories

### **🏷️ YOU Control All Product Information!**

**Where Product Data is Stored:**
```
Database: designer_retail_db
Table: products

Fields YOU control:
- name            ← Product name
- description     ← Product details
- category_id     ← Which category (Handbags, Perfume, etc.)
- price           ← Selling price
- cost_price      ← What you paid
- stock_quantity  ← How many in stock
- reorder_level   ← When to reorder
- barcode         ← Product barcode
- supplier        ← Supplier name
- is_active       ← Is it for sale? (1=Yes, 0=No)
```

---

### **📦 HOW TO ADD A NEW PRODUCT**

```
Step 1: Open phpMyAdmin
========================================
Database: designer_retail_db
Table: products
Click: "Insert" tab

Step 2: Fill in Product Details
========================================
┌─────────────────────────────────────────────────────┐
│ Field             │ Value                           │
├───────────────────┼─────────────────────────────────┤
│ product_id        │ (Leave blank - auto-generated)  │
│ barcode           │ DIOR-LDB-2024-RED               │
│ name              │ Lady Dior Medium - Red          │
│ description       │ Classic red quilted leather     │
│ category_id       │ 1  ← (1=Handbags)              │
│ price             │ 6200.00                         │
│ cost_price        │ 3100.00                         │
│ stock_quantity    │ 3                               │
│ reorder_level     │ 1                               │
│ supplier          │ Dior Paris                      │
│ is_active         │ 1  ← (1=Yes, 0=No)             │
│ created_at        │ (Leave blank - auto)            │
│ updated_at        │ (Leave blank - auto)            │
└───────────────────┴─────────────────────────────────┘

Step 3: Click "Go" to save
========================================

Step 4: Verify it was added
========================================
1. Click "Browse" tab
2. Scroll to bottom
3. You should see your new product!
```

---

### **💰 HOW TO UPDATE PRODUCT PRICES**

```
Scenario: Black Friday Sale - 20% off all handbags!

Step 1: Find all handbags
========================================
SELECT product_id, name, price, category_id
FROM products
WHERE category_id = 1  -- Handbags
  AND is_active = 1;

Step 2: Calculate new prices
========================================
Original: $6,200
20% off: $6,200 × 0.80 = $4,960

Step 3: Update prices
========================================
-- Option A: Update one product
UPDATE products
SET price = 4960.00
WHERE product_id = 1;

-- Option B: Update entire category (20% off)
UPDATE products
SET price = price * 0.80
WHERE category_id = 1  -- Handbags
  AND is_active = 1;

-- Option C: Update specific products
UPDATE products
SET price = CASE product_id
    WHEN 1 THEN 4960.00
    WHEN 2 THEN 3960.00
    WHEN 5 THEN 1760.00
    ELSE price
END
WHERE product_id IN (1, 2, 5);

Step 4: Verify changes
========================================
SELECT name, price
FROM products
WHERE category_id = 1
ORDER BY price DESC;
```

---

### **📁 MANAGING CATEGORIES**

```
Categories Table Structure:
┌─────────────────────────────────────────────────┐
│ category_id │ category_name │ tax_rate │ active │
├─────────────┼───────────────┼──────────┼────────┤
│ 1           │ Handbags      │ 8.0      │ 1      │
│ 2           │ Fragrances    │ 8.0      │ 1      │
│ 3           │ Cosmetics     │ 8.0      │ 1      │
│ 4           │ Accessories   │ 8.0      │ 1      │
│ 5           │ Shoes         │ 8.0      │ 1      │
│ 6           │ Jewelry       │ 10.0     │ 1      │ ← Different tax!
│ 7           │ Clothing      │ 8.0      │ 1      │
│ 8           │ Eyewear       │ 8.0      │ 1      │
└─────────────┴───────────────┴──────────┴────────┘

YOU Control:
- Category names
- Tax rates per category  
- Which categories are active
```

#### **Adding a New Category:**

```sql
-- Example: Add "Watches" category
INSERT INTO categories (category_name, description, tax_rate, is_active)
VALUES ('Watches', 'Luxury timepieces', 10.0, 1);

-- Or use phpMyAdmin Insert tab
```

#### **Changing Tax Rates:**

```sql
-- Example: Change jewelry tax from 10% to 12%
UPDATE categories
SET tax_rate = 12.0
WHERE category_id = 6;
```

---

## 3. How AI Uses Your Settings

### **🤖 The Connection Between Your Settings and AI**

```
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│  YOUR ACTION              →  AI BEHAVIOR                    │
│  ═══════════════════════     ═══════════════════════        │
│                                                             │
│  Set Customer = VIP       →  Recommends premium products   │
│                           →  Groups with other VIPs        │
│                           →  Shows in VIP segment analysis │
│                                                             │
│  Set Product Price        →  Suggests similar price items  │
│  = $5,500                 →  Identifies high-value sales   │
│                           →  Calculates profit margins     │
│                                                             │
│  Set Category =           →  Recommends other handbags     │
│  Handbags                 →  Analyzes handbag trends       │
│                           →  Forecasts handbag demand      │
│                                                             │
│  Set Stock = 25 units     →  Calculates days until out     │
│                           →  Predicts reorder date         │
│                           →  Alerts if running low         │
│                                                             │
│  Sales Happen             →  Learns purchase patterns      │
│  Automatically            →  Identifies trends             │
│                           →  Predicts future sales         │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

### **🔍 REAL EXAMPLE: The Chain Reaction**

```
Day 1: You Add New Product
========================================
YOU do in phpMyAdmin:
- Add "Dior Wallet Black" to products
- Set category_id = 4 (Accessories)
- Set price = $850
- Set stock = 10 units

AI immediately knows:
✓ Product exists
✓ It's an accessory
✓ Price point = $850 (mid-range)
✓ Stock level = 10 units

---

Week 1: Sales Start Happening
========================================
Customer A buys: Handbag + Wallet
Customer B buys: Handbag + Wallet
Customer C buys: Wallet only

AI learns:
✓ Wallet often bought with handbags (affinity!)
✓ Wallet popular in first week
✓ Stock now at 7 units

---

Week 2: AI Makes Recommendations
========================================
Customer D adds handbag to cart

AI thinks:
"Handbag and Wallet bought together 67% of time!"

AI recommends:
🤖 "Customers who bought this handbag also bought Dior Wallet"

Result: Customer D adds wallet! ✓

---

Week 3: AI Predicts Demand
========================================
AI calculates:
- Week 1: Sold 3 wallets
- Week 2: Sold 4 wallets  
- Week 3: Sold 5 wallets

AI sees: INCREASING trend! 📈

AI predicts:
- Week 4: Will sell ~6 wallets
- Stock will run out in 10 days!

AI alerts YOU:
🔴 "Wallet stock low! Order 20 units"

---

Week 4: YOU Take Action
========================================
YOU decide:
1. Order 20 more wallets ✓
2. Update stock in phpMyAdmin: stock_quantity = 27
3. AI sees new stock level
4. AI recalculates: "Stock good for 4 weeks" ✓

The Cycle Continues! 🔄
```

---

## 4. Daily Management Workflows

### **📅 Monday Morning Routine**

```
9:00 AM - Check AI Stock Alerts
========================================
1. Login to system as Store Manager
2. Select "🤖 AI Features"
3. Select "Inventory Forecasting"
4. Select "Critical Stock Alerts"

AI Shows:
🔴 Sauvage Perfume: 15 units (12 days left)
🟠 Miss Dior: 30 units (20 days left)

YOUR ACTION:
→ Note items to order
→ Check with supplier
→ Place orders today

---

9:15 AM - Review Weekend Sales
========================================
1. Select "Reports"
2. Select "Daily Sales Report"
3. Enter Saturday & Sunday dates

Report Shows:
- Saturday: $28,500 (35 transactions)
- Sunday: $22,000 (28 transactions)
- Top seller: Muhammad Danil ($12,000)
- New customer: Emma Smith ($8,000!)

YOUR ACTION:
→ Congratulate Muhammad Danil
→ Look up Emma Smith in database
→ See she spent $8,000 in one visit
→ Promote her to Premium segment

---

9:30 AM - Check New Customers
========================================
Query in phpMyAdmin:
SELECT * FROM customers
WHERE created_at >= DATE_SUB(NOW(), INTERVAL 3 DAY)
ORDER BY created_at DESC;

Results: 5 new customers this weekend

YOUR ACTION:
→ Send welcome email to each
→ Attach 10% discount coupon
→ Set segment to 'New'

---

10:00 AM - Review At-Risk Customers
========================================
1. Select "🤖 AI Features"
2. Select "Sales Analytics"
3. Select "Customer Segment Analysis"

AI Flags:
⚠️ Lisa Martinez - Premium customer
   Last purchase: 92 days ago
   Lifetime value: $12,000
   Churn risk: 85%

YOUR ACTION:
→ Call Lisa personally
→ Offer exclusive 20% VIP preview sale
→ Send personalized email

---

10:30 AM - Plan Inventory Orders
========================================
1. Check AI forecasting recommendations
2. Review current stock levels
3. Check sales trends

Decision Matrix:
Product          | Stock | 30-day Demand | Action
-----------------|-------|---------------|--------
Sauvage         | 15    | 70            | ORDER 100
Miss Dior       | 30    | 55            | ORDER 50
Lady Dior Bag   | 2     | 8             | ORDER 10

YOUR ACTION:
→ Contact suppliers
→ Place orders
→ Update expected delivery dates
```

---

### **📊 Weekly Review (Every Friday)**

```
Review This Week's Performance
========================================

1. Sales Trend Analysis
   ├─ Run: "Sales Trend Analysis" in AI
   ├─ Compare to last week
   └─ Check: Growing? Stable? Declining?

2. Top Performers
   ├─ Run: Employee Performance Report
   ├─ Recognize top sellers
   └─ Coach underperformers

3. Product Performance
   ├─ Run: Product Performance Report
   ├─ Identify bestsellers
   └─ Mark slow-movers for promotion

4. Customer Updates
   ├─ Review new VIP candidates
   ├─ Update customer segments
   └─ Plan outreach campaigns

5. Inventory Planning
   ├─ Check AI reorder recommendations
   ├─ Plan next week's orders
   └─ Verify deliveries expected
```

---

## 5. Decision Making Guidelines

### **🎯 Customer Promotion Decision Tree**

```
Customer Lifetime Value?
│
├─ < $500
│  └─ Segment: NEW
│     Action: Welcome email, encourage return
│
├─ $500 - $4,999
│  └─ Segment: REGULAR
│     Action: Loyalty program, regular emails
│
├─ $5,000 - $19,999
│  └─ Segment: PREMIUM
│     Action: Personal shopping, exclusive previews
│
├─ $20,000+
│  └─ Segment: VIP
│     Action: VIP events, personal stylist, priority
│
└─ Inactive 90+ days?
   └─ Segment: AT-RISK
      Action: Win-back campaign, special offers
```

---

### **💰 Pricing Decision Guide**

```
When to Change Product Prices:

INCREASE PRICE:
├─ High demand (selling fast)
├─ Limited stock (create urgency)
├─ Supplier cost increased
├─ Competitor prices higher
└─ Premium positioning

DECREASE PRICE:
├─ Slow sales (moving stock)
├─ Seasonal clearance
├─ Damaged/display items
├─ Competitor promotion
└─ Volume discount strategy

PROMOTIONAL PRICING:
├─ Black Friday: 20-30% off
├─ New customer: 10% off first purchase
├─ VIP exclusive: 15% off
├─ Bundle deals: Buy 2 get 10% off
└─ Clearance: 40-60% off
```

---

### **📦 Inventory Reorder Decision Guide**

```
When to Reorder Stock:

AI Says "CRITICAL" (Red 🔴):
├─ Stock < 7 days supply
├─ Action: ORDER TODAY
└─ Quantity: 30-60 days supply

AI Says "HIGH" (Orange 🟠):
├─ Stock < 14 days supply
├─ Action: ORDER THIS WEEK
└─ Quantity: 30 days supply

AI Says "MEDIUM" (Yellow 🟡):
├─ Stock < 30 days supply
├─ Action: PLAN ORDER
└─ Quantity: Monitor for 1 week

AI Says "LOW" (Green 🟢):
├─ Stock > 30 days supply
├─ Action: NO ORDER NEEDED
└─ Quantity: Continue monitoring

Special Considerations:
├─ Seasonal items: Order 2x normal for peak season
├─ New releases: Order conservative first batch
├─ Bestsellers: Keep extra safety stock
└─ Slow movers: Order minimum quantities only
```

---

## 🎓 QUICK REFERENCE CARDS

### **Customer Segment Changes:**

```
┌────────────────────────────────────────────┐
│ phpMyAdmin Quick Steps:                    │
├────────────────────────────────────────────┤
│ 1. Open designer_retail_db                 │
│ 2. Click "customers" table                 │
│ 3. Find customer (Search or Browse)        │
│ 4. Click Edit (pencil icon)                │
│ 5. Change "customer_segment" dropdown      │
│ 6. Click "Go" to save                      │
│                                            │
│ Done! AI uses new segment immediately ✓    │
└────────────────────────────────────────────┘
```

### **Product Updates:**

```
┌────────────────────────────────────────────┐
│ Common Product Updates:                    │
├────────────────────────────────────────────┤
│ • Price change: Edit → price field         │
│ • Stock update: Edit → stock_quantity      │
│ • Reorder level: Edit → reorder_level      │
│ • Deactivate: Edit → is_active = 0         │
│ • Reactivate: Edit → is_active = 1         │
│                                            │
│ Changes take effect immediately ✓          │
└────────────────────────────────────────────┘
```

---

## 📞 SUPPORT & TROUBLESHOOTING

**Need Help?**

1. **Can't find customer?**
   - Use Search tab in phpMyAdmin
   - Search by name, email, or ID
   - Check spelling

2. **Price not updating?**
   - Verify you clicked "Go" to save
   - Check is_active = 1
   - Refresh browser

3. **AI not showing changes?**
   - Changes are immediate
   - Try logout/login
   - Check database was updated

4. **Stock quantity wrong?**
   - Check recent sales (auto-deduct)
   - Verify manual adjustments
   - Run inventory audit

---

**Remember: YOU are in complete control!**  
AI is your assistant, not your boss. It provides insights and recommendations, but YOU make all final decisions! ✓

---

**Last Updated:** October 27, 2025  
**Version:** 2.0 - Complete User Control Guide
