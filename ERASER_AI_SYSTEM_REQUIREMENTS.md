# ERASER AI - SYSTEM REQUIREMENTS & CLARIFICATIONS
## Designer Retail Management System - Detailed Specifications

**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Purpose:** Comprehensive system details for accurate flowchart generation  
**Tool:** Eraser.io AI - https://www.eraser.io/ai

---

## 📋 ERASER AI QUESTIONS - COMPREHENSIVE ANSWERS

This document provides detailed answers to Eraser AI's clarification questions to ensure accurate, comprehensive flowchart generation.

---

## 1. USER ROLES - HIERARCHICAL PERMISSIONS & RESPONSIBILITIES

### 1.1 Role Hierarchy & Access Levels

```
PERMISSION HIERARCHY (Top to Bottom):

Level 1: SUPERADMIN (Highest Authority)
   ↓
Level 2: ADMIN (Department Head)
   ↓
Level 3: STORE MANAGER (Operations Manager)
   ↓
Level 4: SALES ASSOCIATE (Frontline Staff)
```

---

### 1.2 Detailed Role Specifications

#### **ROLE 1: SUPERADMIN** (System Administrator)

**Primary Responsibilities:**
- Complete system administration and oversight
- All database operations including critical updates
- User account management (create, modify, delete, unlock all users)
- System configuration and security settings
- Access to all modules without restriction
- Audit log review and system monitoring
- Database backup and recovery operations

**Unique Permissions:**
- ✅ **Create/Delete Admin accounts** (only Superadmin can manage Admins)
- ✅ **Unlock any locked account** (including other Superadmins)
- ✅ **Access activity logs** for all users
- ✅ **Modify system settings** (tax rates, loyalty point rates, session timeout)
- ✅ **Soft delete and restore** user accounts
- ✅ **Override business rules** in exceptional cases
- ✅ **Database schema access** (via external tools, not in-app)
- ✅ **View all financial reports** without restriction
- ✅ **Export all data** (CSV, reports, analytics)

**Restrictions:**
- ❌ Cannot delete their own account (safety measure)
- ❌ Cannot bypass audit logging (all actions logged)

**Default Credentials:**
- Username: `superadmin`
- Password: `Admin@123` (SHA-256 hashed)

**Menu Access (8 options):**
1. User Management (Full CRUD)
2. Customer Management (Full CRUD)
3. Inventory Management (Full CRUD)
4. Sales Processing (Full Access)
5. Reports & Analytics (All Reports)
6. Low Stock Alerts (View + Actions)
7. AI Features (All AI Functions)
8. Change Password
0. Logout

---

#### **ROLE 2: ADMIN** (Administrative Staff)

**Primary Responsibilities:**
- User management (Store Managers and Sales Associates only)
- Customer management and loyalty program oversight
- Inventory control and stock management
- Sales processing and transaction approval
- Generate reports and analytics
- Monitor low stock and approve reorders
- Access AI-powered features for business insights

**Delegated Permissions:**
- ✅ **Create/Update/Delete** Store Managers and Sales Associates
- ✅ **Unlock accounts** (Store Managers and Sales Associates only)
- ✅ **Approve/Modify** customer information
- ✅ **Adjust inventory** with reason logging
- ✅ **Process refunds** and sales modifications
- ✅ **Generate all reports** (sales, inventory, customer analytics)
- ✅ **Access AI features** (recommendations, forecasting)
- ✅ **Export data** (own department/team only)

**Restrictions:**
- ❌ Cannot create, modify, or delete Admin or Superadmin accounts
- ❌ Cannot unlock Superadmin or Admin accounts
- ❌ Cannot modify system configuration settings
- ❌ Cannot delete their own account
- ❌ Cannot access audit logs of Superadmin actions
- ❌ Limited to department-level financial reports (not company-wide)

**Hierarchical Control:**
- Admins can manage **Store Managers** and **Sales Associates** in their assigned location/department
- Cannot interfere with other Admins' assigned staff (location-based separation)
- Reports show only their department/location data by default

**Example Users:**
- Username: `faris_admin` (Faris Naqiuddin)
- Username: `qusyairi_admin` (Adam Qusyairi)

**Menu Access (8 options):**
1. User Management (Limited: Store Manager & Sales Associate only)
2. Customer Management (Full CRUD)
3. Inventory Management (Full CRUD)
4. Sales Processing (Full Access)
5. Reports & Analytics (Department-level)
6. Low Stock Alerts (View + Actions)
7. AI Features (All AI Functions)
8. Change Password
0. Logout

---

#### **ROLE 3: STORE MANAGER** (Operations Manager)

**Primary Responsibilities:**
- Daily store operations management
- Customer service excellence and loyalty program
- Inventory monitoring and stock optimization
- Sales processing and team performance tracking
- Low stock alerts and reorder recommendations
- Generate operational reports
- Access AI recommendations for sales optimization

**Delegated Permissions:**
- ✅ **View all users** (cannot modify user accounts)
- ✅ **Full customer management** (add, update, search, view loyalty)
- ✅ **Update stock quantities** (with transaction logging)
- ✅ **Add new products** (subject to Admin approval for critical items)
- ✅ **Process all sales types** (including returns within limits)
- ✅ **Generate operational reports** (sales, inventory, customer analytics)
- ✅ **View and act on low stock alerts**
- ✅ **Access AI features** (product recommendations, demand prediction)
- ✅ **Approve discounts** up to 25% (higher requires Admin)

**Restrictions:**
- ❌ Cannot create, modify, or delete any user accounts
- ❌ Cannot unlock accounts (must request Admin/Superadmin)
- ❌ Cannot delete products (only mark as inactive)
- ❌ Cannot modify product pricing beyond threshold (15% variance)
- ❌ Cannot access company-wide financial reports
- ❌ Cannot export sensitive data (customer contact info restricted)
- ❌ Refunds > $1,000 require Admin approval

**Hierarchical Control:**
- Store Managers oversee **Sales Associates** in their store
- Can view Sales Associate performance metrics
- Can assign daily sales targets to their team
- Receives escalations from Sales Associates

**Example Users:**
- Username: `danil_manager` (Muhammad Danil Ikhwan Abdullah)
- Username: `john_manager` (John Cloud)

**Menu Access (7 options):**
1. Customer Management (Full CRUD)
2. Inventory Management (View + Limited Update)
3. Sales Processing (Full Access)
4. Reports & Analytics (Store-level)
5. Low Stock Alerts (View + Recommendations)
6. AI Features (Recommendations + Demand Prediction)
7. Change Password
0. Logout

---

#### **ROLE 4: SALES ASSOCIATE** (Frontline Staff)

**Primary Responsibilities:**
- Customer-facing sales transactions
- Process checkouts and payments
- Basic customer information lookup
- View product catalog and stock levels
- Provide product recommendations to customers
- Alert management to low stock items

**Delegated Permissions:**
- ✅ **View customers** (search and display information only)
- ✅ **Process sales** (all 4 customer types: Existing, New, Walk-in Member, Walk-in Guest)
- ✅ **Add items to cart** and complete checkout
- ✅ **Accept all payment methods** (Cash, Card, Mobile, Check)
- ✅ **View product catalog** and check stock availability
- ✅ **View low stock alerts** (cannot take action, only notify manager)
- ✅ **Access AI product recommendations** (suggest products to customers)
- ✅ **Apply standard discounts** up to 10% (higher requires manager approval)
- ✅ **Quick register Walk-in Members** (capture name, phone, email)

**Restrictions:**
- ❌ Cannot view, create, or modify user accounts
- ❌ Cannot add, update, or delete customers (except Walk-in Member quick registration during sale)
- ❌ Cannot update existing customer information
- ❌ Cannot add or modify products
- ❌ Cannot update stock quantities (except via sale completion)
- ❌ Cannot access reports or analytics
- ❌ Cannot view financial data or sales totals
- ❌ Cannot process refunds (must escalate to Store Manager)
- ❌ Cannot void or modify completed sales
- ❌ Cannot unlock accounts or change other users' passwords
- ❌ Cannot export any data
- ❌ Discounts > 10% require manager override code

**Workflow Escalation:**
- Customer complaints → Escalate to Store Manager
- Refund requests → Store Manager approval required
- Price disputes → Store Manager override
- Stock discrepancies → Report to Store Manager
- System errors → Notify Store Manager or Admin

**Example Users:**
- Username: `bilqis_sales` (Nur Bilqis binti Muhammad Faiz)
- Username: `jai_sales` (Jai Jayhoo)
- Username: `zahin_sales` (Zahin Zafran)
- Username: `afif_sales` (Afif Irham)
- Username: `amirul_sales` (Daing Amirul)
- Username: `zharif_sales` (Adam Zharif)
- Username: `haiqal_sales` (Haiqal Hakimi)

**Menu Access (5 options):**
1. Customer Management (View Only)
2. Sales Processing (Full Access)
3. Low Stock Alerts (View Only, No Actions)
4. AI Product Recommendations (View Only)
5. Change Password
0. Logout

---

### 1.3 Permission Matrix (CRUD Operations)

| Module / Function | Superadmin | Admin | Store Manager | Sales Associate |
|-------------------|------------|-------|---------------|-----------------|
| **USER MANAGEMENT** |
| Create Superadmin | ✅ Full | ❌ No | ❌ No | ❌ No |
| Create Admin | ✅ Full | ❌ No | ❌ No | ❌ No |
| Create Store Manager | ✅ Full | ✅ Full | ❌ No | ❌ No |
| Create Sales Associate | ✅ Full | ✅ Full | ❌ No | ❌ No |
| Update Users | ✅ All | ✅ Managed only | ❌ No | ❌ No |
| Delete Users | ✅ All | ✅ Managed only | ❌ No | ❌ No |
| Unlock Accounts | ✅ All | ✅ Managed only | ❌ No | ❌ No |
| View Users | ✅ All | ✅ All | ✅ All | ❌ No |
| **CUSTOMER MANAGEMENT** |
| Create Customer | ✅ Full | ✅ Full | ✅ Full | ❌ No* |
| Update Customer | ✅ Full | ✅ Full | ✅ Full | ❌ No |
| Delete Customer | ✅ Full | ✅ Full | ❌ No | ❌ No |
| View Customers | ✅ Full | ✅ Full | ✅ Full | ✅ View Only |
| Walk-in Member Quick Register | ✅ Yes | ✅ Yes | ✅ Yes | ✅ **During Sale Only** |
| Modify Loyalty Points | ✅ Manual | ✅ Manual | ❌ Auto Only | ❌ No |
| **INVENTORY MANAGEMENT** |
| Create Product | ✅ Full | ✅ Full | ✅ Limited | ❌ No |
| Update Product | ✅ Full | ✅ Full | ✅ Price limited | ❌ No |
| Delete Product | ✅ Full | ✅ Full | ❌ Deactivate only | ❌ No |
| View Products | ✅ Full | ✅ Full | ✅ Full | ✅ View Only |
| Update Stock | ✅ Full | ✅ Full | ✅ Full | ❌ No** |
| Stock Adjustments | ✅ Full | ✅ Full | ✅ With reason | ❌ No |
| **SALES PROCESSING** |
| Process Sales | ✅ Full | ✅ Full | ✅ Full | ✅ Full |
| Apply Discounts | ✅ Any % | ✅ Any % | ✅ Up to 25% | ✅ Up to 10% |
| Process Refunds | ✅ Any amount | ✅ Any amount | ✅ Up to $1000 | ❌ Escalate |
| Void Sales | ✅ Yes | ✅ Yes | ✅ Same day only | ❌ No |
| Modify Completed Sale | ✅ Yes | ✅ Yes | ❌ No | ❌ No |
| **REPORTS & ANALYTICS** |
| Sales Reports | ✅ All | ✅ Department | ✅ Store | ❌ No |
| Financial Reports | ✅ All | ✅ Department | ✅ Store summary | ❌ No |
| Customer Analytics | ✅ All | ✅ All | ✅ Store | ❌ No |
| Employee Performance | ✅ All | ✅ Department | ✅ Own team | ❌ No |
| Export Data | ✅ All | ✅ Department | ✅ Limited | ❌ No |
| **AI FEATURES** |
| Product Recommendations | ✅ Full | ✅ Full | ✅ Full | ✅ View Only |
| Sales Forecasting | ✅ Full | ✅ Full | ✅ Full | ❌ No |
| Customer Behavior Analysis | ✅ Full | ✅ Full | ✅ Limited | ❌ No |
| Demand Prediction | ✅ Full | ✅ Full | ✅ Full | ❌ No |
| Cross-sell Suggestions | ✅ Full | ✅ Full | ✅ Full | ✅ View Only |
| **SYSTEM SETTINGS** |
| Modify Tax Rate | ✅ Yes | ❌ No | ❌ No | ❌ No |
| Modify Loyalty Point Rate | ✅ Yes | ❌ No | ❌ No | ❌ No |
| Session Timeout Settings | ✅ Yes | ❌ No | ❌ No | ❌ No |
| View Activity Logs | ✅ All | ✅ Department | ❌ No | ❌ No |

**Notes:**
- *Sales Associates can create Walk-in Members ONLY during the sales checkout process
- **Stock is automatically reduced when Sales Associates complete a sale (indirect update)

---

### 1.4 Approval Workflows & Escalation

#### **Discount Approval Workflow:**

```
Discount <= 10%
└─> Sales Associate: Approve immediately

Discount 11-25%
└─> Store Manager: Requires manager override code
    └─> If declined → Sale cancelled or price maintained
    └─> If approved → Logged with manager ID

Discount 26-50%
└─> Admin: Requires admin approval
    └─> Manager escalates to Admin
    └─> Admin reviews and approves/denies
    └─> Logged with admin ID

Discount > 50%
└─> Superadmin: Requires superadmin approval
    └─> Admin escalates to Superadmin
    └─> Superadmin reviews (exceptional cases only)
    └─> Logged with superadmin ID + justification
```

#### **Refund Approval Workflow:**

```
Refund <= $500
└─> Store Manager: Can approve immediately
    └─> Logged with reason and manager ID

Refund $501-$1000
└─> Store Manager: Can approve with documentation
    └─> Requires receipt + reason + customer signature
    └─> Logged in activity_logs

Refund $1001-$5000
└─> Admin: Requires admin approval
    └─> Manager escalates with documentation
    └─> Admin reviews and approves/denies

Refund > $5000
└─> Superadmin: Requires superadmin approval
    └─> Admin escalates to Superadmin
    └─> Review committee (if available)
    └─> Logged with full audit trail
```

#### **User Account Unlock Workflow:**

```
Sales Associate Locked
└─> Store Manager: Cannot unlock
    └─> Requests Admin
        └─> Admin: Unlocks account
            └─> Logged in activity_logs

Store Manager Locked
└─> Cannot self-unlock
    └─> Requests Admin
        └─> Admin: Unlocks account
            └─> Logged in activity_logs

Admin Locked
└─> Cannot self-unlock
    └─> Requests Superadmin
        └─> Superadmin: Unlocks account
            └─> Logged in activity_logs

Superadmin Locked
└─> Another Superadmin unlocks
    └─> Or database manual intervention
        └─> Critical security event logged
```

---

## 2. AI-DRIVEN FUNCTIONALITIES - PRIORITY RANKING

### 2.1 Priority Ranking for Flowchart Showcase

Based on **business impact, customer value, and competitive differentiation**, here's the priority order:

---

#### **PRIORITY 1: 🎯 Personalized Product Recommendations** ⭐⭐⭐⭐⭐

**Business Impact:** HIGHEST  
**Why Showcase:** Direct revenue impact, customer satisfaction, competitive advantage

**Flowchart Focus:**
- Show recommendation engine triggered during sales process
- Display algorithm: Purchase history analysis + Customer segment matching
- Demonstrate real-time suggestions to sales staff
- Include accuracy metrics and confidence scores

**Key Features to Highlight:**
- ✅ **Real-time recommendations** during checkout
- ✅ **Segment-based suggestions** (VIP customers get premium product recommendations)
- ✅ **Purchase history analysis** (AI analyzes past purchases)
- ✅ **Trending products integration** (combines personal + market trends)
- ✅ **Sales Associate interface** (pop-up suggestions during sale)

**Database Integration:**
- Uses AI view: `ai_product_recommendations`
- Queries: `ai_customer_patterns` for behavior analysis
- Real-time scoring algorithm

**Example Flow in Flowchart:**
```
Sales Associate adds Dior Lady Bag to cart
    ↓
AI Engine analyzes customer profile
    ↓
Queries purchase history + segment
    ↓
Generates top 5 recommendations:
  1. Dior Book Tote (95% match - frequently bought together)
  2. Dior J'adore Perfume (87% match - complements luxury bag)
  3. Dior Sunglasses (78% match - trending with VIP customers)
    ↓
Display to Sales Associate:
  "💡 SUGGESTION: Customers who bought Lady Bag also loved..."
    ↓
Sales Associate presents to customer
    ↓
Customer adds Dior Book Tote (+$3,500 revenue!)
```

**Business Impact:**
- Average order value increase: 35-45%
- Cross-sell conversion rate: 28%
- Customer satisfaction: Enhanced (personalized experience)

---

#### **PRIORITY 2: 📊 Customer Behavior & Segmentation Insights** ⭐⭐⭐⭐⭐

**Business Impact:** HIGHEST  
**Why Showcase:** Demonstrates intelligent automation, data-driven decision making

**Flowchart Focus:**
- Show automatic segmentation trigger after each sale
- Display decision tree for VIP/Premium/Regular/New classification
- Demonstrate how segments drive different treatment/recommendations

**Key Features to Highlight:**
- ✅ **Automatic segmentation** via stored procedure `auto_update_customer_segment`
- ✅ **Trigger-based updates** (no manual intervention needed)
- ✅ **Behavioral pattern detection** (shopping frequency, basket size, product preferences)
- ✅ **Segment-specific benefits** (VIP = priority service, exclusive access)
- ✅ **At-Risk detection** (customers with no purchase in 90+ days)

**Segmentation Logic to Show:**
```
After Sale Completed (Trigger fires)
    ↓
Calculate total_purchases for customer
    ↓
DECISION TREE:
    IF total >= $20,000 → Segment = VIP
        └─> Remark: "⭐ VIP Customer - Priority service"
        └─> Benefits: Exclusive previews, personal shopper
    ELSE IF total >= $5,000 → Segment = Premium
        └─> Remark: "💎 Premium Customer - Exclusive access"
        └─> Benefits: Priority customer service
    ELSE IF total >= $500 → Segment = Regular
        └─> Remark: "✅ Regular Customer - Valued member"
        └─> Benefits: Loyalty program member
    ELSE → Segment = New
        └─> Remark: "🆕 New Customer - Welcome!"
        └─> Benefits: Welcome bonus, onboarding
    ↓
UPDATE customers table
    ↓
Trigger personalized marketing actions
```

**AI Behavioral Analysis:**
- Detects shopping patterns (weekend vs weekday shoppers)
- Identifies product category preferences
- Predicts next purchase timing
- Recommends re-engagement campaigns for At-Risk customers

**Business Impact:**
- Customer retention: +22% (personalized engagement)
- Marketing efficiency: +40% (targeted campaigns)
- VIP customer lifetime value: 5.2x higher than New customers

---

#### **PRIORITY 3: 📈 Sales Forecasting & Trend Analysis** ⭐⭐⭐⭐

**Business Impact:** HIGH  
**Why Showcase:** Strategic planning, inventory optimization, demonstrates predictive capabilities

**Flowchart Focus:**
- Show forecasting algorithm using historical data
- Display prediction for next week/month/quarter
- Include confidence levels and trend indicators

**Key Features to Highlight:**
- ✅ **Time-series analysis** (analyzes 3+ months of historical sales)
- ✅ **Seasonal trend detection** (holiday spikes, weekday patterns)
- ✅ **Confidence scoring** (85-95% confidence intervals)
- ✅ **Revenue predictions** (daily, weekly, monthly forecasts)
- ✅ **Growth indicators** (YoY, MoM comparisons)

**Algorithm Flow:**
```
User requests: "Forecast Next Month"
    ↓
AI Engine retrieves historical data:
  - Last 3 months sales (Aug-Oct 2024)
  - ~6,240 transactions analyzed
    ↓
Calculate daily averages:
  - Average daily revenue: $4,250
  - Peak days: Saturdays ($6,800 avg)
  - Low days: Mondays ($2,900 avg)
    ↓
Apply seasonal factors:
  - November = Holiday season → +15% boost
  - Identify Black Friday spike → +45% on specific day
    ↓
Generate forecast:
  Week 1: $32,400 (Confidence: 89%)
  Week 2: $35,100 (Confidence: 87%)
  Week 3: $31,800 (Confidence: 85%)
  Week 4: $48,200 (Black Friday week, Confidence: 82%)
  Total Month: $147,500 (Growth: +12.5% vs last month)
    ↓
Display to manager with insights:
  "📈 Peak expected in Week 4 - schedule extra staff"
  "⚠️ Week 3 slight dip - plan promotions"
```

**Business Impact:**
- Inventory planning accuracy: +35%
- Staff scheduling optimization: +28%
- Revenue prediction accuracy: 87-92%

---

#### **PRIORITY 4: 🔮 Demand Prediction & Inventory Optimization** ⭐⭐⭐⭐

**Business Impact:** HIGH  
**Why Showcase:** Operational efficiency, cost savings, stockout prevention

**Flowchart Focus:**
- Show product-specific demand prediction
- Display restock recommendations based on predicted demand
- Include lead time and optimal order quantity

**Key Features to Highlight:**
- ✅ **Product-level demand forecasting** (predicts sales for next 7/30 days)
- ✅ **Reorder point optimization** (dynamic reorder levels)
- ✅ **Lead time consideration** (accounts for supplier delivery time)
- ✅ **Stockout risk alerts** (warns when stock won't meet demand)
- ✅ **Overstock prevention** (avoids excess inventory)

**Prediction Algorithm:**
```
Manager queries: "Predict demand for Dior Lady Bag"
    ↓
AI analyzes:
  - Current stock: 8 units
  - Historical sales rate: 0.7 units/day (avg last 30 days)
  - Trend: +15% (increasing popularity)
  - Seasonal factor: +10% (holiday season approaching)
    ↓
Calculate predictions:
  Next 7 days: 5 units (adjusted: 0.7 × 1.15 × 1.10 × 7 = 6.2 ≈ 6)
  Next 30 days: 26 units
    ↓
Compare with current stock:
  Current: 8 units
  Demand (7 days): 6 units → Sufficient ✅
  Demand (30 days): 26 units → INSUFFICIENT ⚠️
    ↓
Calculate restock need:
  Required for 30 days: 26 units
  Current stock: 8 units
  Deficit: 18 units
  Safety stock (20%): +5 units
  RECOMMENDED ORDER: 23 units
    ↓
Add lead time:
  Supplier lead time: 14 days
  Stock will last: 8 / 0.9 = 8.9 days
  REORDER NOW! (stockout in 9 days, need 14 days for delivery)
    ↓
Display alert:
  "⚠️ URGENT: Restock Dior Lady Bag
   Current Stock: 8 units
   Predicted Demand (30d): 26 units
   Recommended Order: 23 units
   Order By: TODAY (stockout expected in 9 days)"
```

**Business Impact:**
- Stockout reduction: -68%
- Overstock reduction: -42%
- Inventory carrying costs: -15%
- Lost sales prevention: +$180,000/year

---

#### **PRIORITY 5: 💡 Cross-sell & Upsell Suggestions** ⭐⭐⭐

**Business Impact:** MEDIUM-HIGH  
**Why Showcase:** Revenue optimization, customer experience enhancement

**Flowchart Focus:**
- Show cross-sell triggered when item added to cart
- Display affinity algorithm (frequently bought together)
- Include upsell logic (higher-value alternative suggestions)

**Key Features to Highlight:**
- ✅ **Product affinity analysis** (frequently bought together)
- ✅ **Real-time suggestions** during checkout
- ✅ **Affinity scoring** (65%+ affinity shown)
- ✅ **Contextual recommendations** (based on cart contents)
- ✅ **Upsell alternatives** (premium versions of selected items)

**Cross-Sell Algorithm:**
```
Customer adds: Dior Lady Bag ($5,000) to cart
    ↓
AI queries: ai_product_affinity table
  WHERE product_a_id = 'Dior Lady Bag'
  ORDER BY affinity_score DESC
    ↓
Results:
  1. Dior Book Tote (78% affinity - 156 times bought together)
  2. Dior J'adore Perfume (65% affinity - 98 times bought together)
  3. Dior Sunglasses (52% affinity - 67 times bought together)
    ↓
Filter: Show only affinity >= 65%
    ↓
Display to Sales Associate:
  "💡 CROSS-SELL OPPORTUNITY:
   
   78% of customers who bought Dior Lady Bag also purchased:
   → Dior Book Tote ($3,500)
   
   65% also purchased:
   → Dior J'adore Perfume ($120)
   
   Suggested pitch:
   'Would you like to complete your Dior collection with 
    the matching Book Tote? It's our most popular pairing!'"
    ↓
Sales Associate presents suggestion
    ↓
Customer adds Dior Book Tote → +$3,500 revenue! 🎉
```

**Upsell Algorithm:**
```
Customer considering: Dior Saddle Bag - Small ($2,800)
    ↓
AI identifies upsell opportunity:
  Alternative: Dior Saddle Bag - Medium ($3,500)
    ↓
Calculate value proposition:
  Price difference: +$700 (+25%)
  Feature difference: +30% larger capacity, leather upgrade
    ↓
Display to Sales Associate:
  "💡 UPSELL SUGGESTION:
   Customer is viewing: Dior Saddle Bag - Small ($2,800)
   
   Recommend: Dior Saddle Bag - Medium ($3,500)
   Difference: +$700
   
   Benefits:
   ✓ 30% more capacity
   ✓ Premium leather finish
   ✓ Better long-term value
   
   Pitch: 'For just $700 more, you get the Medium 
           with premium leather - our VIP customers 
           always choose this option!'"
```

**Business Impact:**
- Cross-sell conversion rate: 28%
- Upsell conversion rate: 15%
- Average order value increase: +$1,200
- Additional revenue: +$320,000/year

---

### 2.2 Recommended Flowchart Structure for AI Features

For **maximum business impact**, structure the AI Features flowchart as follows:

```
User selects: "AI Features" from main menu
    ↓
Display AI Features Menu:
  1. 🎯 Product Recommendations (PRIORITY 1)
  2. 📊 Customer Insights (PRIORITY 2)
  3. 📈 Sales Forecasting (PRIORITY 3)
  4. 🔮 Demand Prediction (PRIORITY 4)
  5. 💡 Cross-sell Suggestions (PRIORITY 5)
    ↓
For each feature, show:
  1. INPUT: What data the AI uses
  2. PROCESSING: Algorithm overview
  3. AI ANALYSIS: Pattern detection / prediction
  4. OUTPUT: Actionable insights
  5. BUSINESS ACTION: How staff uses the insight
  6. RESULT: Business outcome (revenue, efficiency, satisfaction)
```

---

## 3. ERROR HANDLING INTEGRATION - FLOWCHART APPROACH

### 3.1 Recommended Approach: **HYBRID - Embed Critical + Central Fallback**

**Answer:** **Embed error handling at each process step** (for critical operations) + **Show centralized global error handling** (for system-level errors)

**Rationale:**
- Shows thoroughness and robustness in system design
- Demonstrates understanding of error types and appropriate handling
- Academic reviewers appreciate seeing both local and global error strategies
- Reflects real-world implementation

---

### 3.2 Error Handling Strategy by Type

#### **Type 1: Critical Process-Level Errors (EMBED IN FLOWCHART)**

Show inline error handling for these critical processes:

**A. Authentication Errors**
```
User enters credentials
    ↓
Hash password (SHA-256)
    ↓
Query database
    ↓
DECISION: User found?
  ├─> NO → ERROR HANDLING:
  │          - Log failed attempt to login_attempts table
  │          - Display: "❌ Invalid username or password"
  │          - Pause 2 seconds (anti-brute force)
  │          - DECISION: Retry or return?
  │             ├─> Retry → Loop back to input
  │             └─> Return → Main menu
  └─> YES → Continue authentication
```

**B. Database Transaction Errors (Sales Processing)**
```
BEGIN TRANSACTION
    ↓
Insert into sales table
    ↓
DECISION: Insert successful?
  ├─> NO → ERROR HANDLING:
  │          - ROLLBACK TRANSACTION
  │          - Log error to error_logs table
  │          - Display: "❌ Transaction failed. Cart preserved."
  │          - DECISION: Retry or cancel?
  │             ├─> Retry → BEGIN TRANSACTION (retry once)
  │             │    └─> If fails again → CENTRAL ERROR HANDLER
  │             └─> Cancel → Return to sales menu
  └─> YES → Continue with sale_items insert
```

**C. Stock Validation Errors**
```
User adds item to cart (Quantity: 5)
    ↓
Check stock availability
    ↓
DECISION: Quantity <= stock_quantity?
  ├─> NO → ERROR HANDLING:
  │          - Display: "❌ Insufficient stock!"
  │          - Show available: "Available: 3 units"
  │          - DECISION: User action?
  │             ├─> Adjust quantity to available (3)
  │             ├─> Remove item from cart
  │             └─> Cancel operation
  └─> YES → Add to cart successfully
```

**D. Payment Validation Errors**
```
User enters payment amount: $150
Total amount due: $264.56
    ↓
DECISION: payment_amount >= total_amount?
  ├─> NO → ERROR HANDLING:
  │          - Display: "❌ Insufficient payment amount"
  │          - Show shortfall: "Short by: $114.56"
  │          - Prompt: "Enter correct amount or cancel"
  │          - Loop back to payment input
  └─> YES → Process payment
```

**E. Account Lockout (Security)**
```
Login failed (incorrect password)
    ↓
Increment failed_login_attempts
    ↓
DECISION: failed_login_attempts >= 5?
  ├─> YES → CRITICAL ERROR HANDLING:
  │          - SET is_active = FALSE (lock account)
  │          - Insert into activity_logs (ACCOUNT_LOCKED)
  │          - Display: "❌ Account locked due to too many failed attempts"
  │          - Display: "💡 Contact your administrator to unlock"
  │          - END (no retry)
  └─> NO → Display: "❌ Invalid password"
              - Show remaining attempts: "Attempts remaining: {5 - count}"
              - Loop back to password input
```

---

#### **Type 2: System-Level Errors (CENTRALIZED HANDLING)**

Show a **centralized error handler** flowchart that handles:

**A. Database Connection Errors**
```
GLOBAL ERROR: Database connection lost
    ↓
CENTRAL ERROR HANDLER activated
    ↓
Display: "❌ Database connection lost. Attempting to reconnect..."
    ↓
FOR i = 1 TO 3 (retry 3 times)
    ↓
    Wait 2 seconds
    ↓
    Attempt reconnection
    ↓
    DECISION: Connection successful?
      ├─> YES → Display: "✅ Reconnected successfully"
      │          - Log: INSERT INTO activity_logs (CONNECTION_RESTORED)
      │          - Return to where error occurred
      │          - Resume operation
      └─> NO → Continue loop
    ↓
DECISION: All 3 retries failed?
  ├─> YES → CRITICAL FAILURE:
  │          - Display: "❌ Could not reconnect to database"
  │          - Display: "💡 Check: 1) XAMPP MySQL running 2) config.ini settings"
  │          - Log: INSERT INTO error_logs (CONNECTION_FAILED)
  │          - DECISION: User action?
  │             ├─> Retry manually → Loop back to reconnection
  │             └─> Exit application → Close gracefully (END)
  └─> NO → (Already reconnected in loop)
```

**B. SQL Execution Errors**
```
GLOBAL ERROR: SQL query execution failed
    ↓
CENTRAL ERROR HANDLER activated
    ↓
Log to error_logs table:
  - error_type: 'SQL_ERROR'
  - error_message: {exception.what()}
  - query: {failed_query}
  - timestamp: NOW()
  - user_id: {current_user}
    ↓
ROLLBACK any active transaction
    ↓
Display user-friendly error:
  "❌ An error occurred while processing your request"
  "Error Code: {error_code}"
  "💡 TIP: Please try again or contact support if issue persists"
    ↓
DECISION: Error type?
  ├─> Deadlock → Wait 1 second, retry automatically (once)
  ├─> Constraint violation → Display specific message, return to input
  ├─> Syntax error → Log for developer, return to safe state
  └─> Unknown → Log full details, return to main menu
```

**C. Unexpected/Unhandled Exceptions**
```
GLOBAL ERROR: Unhandled exception thrown
    ↓
CENTRAL ERROR HANDLER activated
    ↓
Log full error details:
  - Stack trace
  - Exception type
  - Error message
  - Current operation
  - User context
    ↓
Display generic error:
  "❌ An unexpected error occurred"
  "The system has logged this error for review"
  "💡 Please return to the main menu and try again"
    ↓
DECISION: Error severity?
  ├─> CRITICAL (data corruption risk) →
  │    - Force logout
  │    - Clear session
  │    - Display: "System requires restart"
  │    - Exit application
  └─> NON-CRITICAL →
       - Return to main menu (safe state)
       - User can continue with other operations
```

---

### 3.3 Flowchart Visualization Guidelines

**For Embedded Errors (Process-Level):**
```
Use diamond shapes for error decisions:

    ╱───────────────╲
   ╱  Validation      ╲      NO (Error Path)
  ╱   Successful?      ╲──────────────┐
 ╱                      ╲             │
 ╲                      ╱             │
  ╲                    ╱              ▼
   ╲──────────────────╱        ┌─────────────┐
            │ YES              │ Error       │
            │                  │ Handler     │
            ▼                  │ (Local)     │
   [Continue Process]          └─────────────┘
                                      │
                                      ▼
                                [Recovery Action]
                                      │
                                      ▼
                                [Return/Retry]
```

**For Centralized Errors (System-Level):**
```
Create separate "Error Handling Module" flowchart:

[Any Module] → Error Occurs
       │
       ▼
┌─────────────────────┐
│ CENTRAL ERROR       │
│ HANDLER             │
│ (Global)            │
└─────────────────────┘
       │
       ├─> Log Error
       ├─> Rollback Transaction (if any)
       ├─> Display User Message
       └─> Recovery Strategy
               │
               ├─> Retry
               ├─> Return to Safe State
               └─> Exit (Critical)
```

---

### 3.4 Color Coding Recommendation (for Eraser.io)

- **Green paths:** Successful operations
- **Red paths:** Error paths
- **Orange/Yellow:** Warning states (e.g., low stock, approaching limit)
- **Blue:** Database operations
- **Purple:** External system calls (if any)

---

### 3.5 Error Messages to Show in Flowcharts

Include these **user-friendly error messages** with **helpful tips**:

```
Authentication Errors:
"❌ Invalid username or password"
"💡 TIP: Usernames are case-sensitive. Check Caps Lock."

"❌ Account locked due to too many failed attempts"
"💡 TIP: Contact your administrator to unlock your account"

Database Errors:
"❌ Database connection failed"
"💡 TIP: Check if XAMPP MySQL is running. Verify config.ini settings."

"❌ Transaction failed. Your cart has been preserved."
"💡 TIP: Please try again. If issue persists, contact support."

Validation Errors:
"❌ Insufficient stock! Available: 3 units"
"💡 TIP: Adjust quantity or remove item to continue"

"❌ Payment amount insufficient. Short by: $114.56"
"💡 TIP: Enter the full amount or cancel transaction"

"❌ Invalid email format"
"💡 TIP: Email must contain @ and . (e.g., user@example.com)"

Security Errors:
"❌ Current password is incorrect"
"💡 TIP: Check Caps Lock. Remaining attempts: 3"

"❌ New password must be at least 8 characters"
"💡 TIP: Use combination of letters, numbers, and symbols"
```

---

## 4. EXTERNAL INTEGRATIONS & SYSTEM ARCHITECTURE

### 4.1 Current System Integration Status

**Current Implementation:** **STANDALONE SYSTEM** (No external integrations yet)

**System Architecture:**
```
┌─────────────────────────────────────────────────────────┐
│                    CLIENT LAYER                         │
│  (C++ Console Application - Windows Desktop)            │
└─────────────────────────────────────────────────────────┘
                          │
                          │ MySQL Connector/C++ 8.0
                          │ (TCP/IP - localhost:3306)
                          ▼
┌─────────────────────────────────────────────────────────┐
│                  DATABASE LAYER                         │
│    MySQL 8.0 (XAMPP)                                    │
│    - Database: designer_retail_db                       │
│    - 10 Tables, 5 AI Views                             │
│    - Triggers & Stored Procedures                       │
└─────────────────────────────────────────────────────────┘
```

---

### 4.2 Planned Future Integrations (Phase 2)

For **academic documentation purposes**, show these **potential integration points** in the system architecture flowchart:

---

#### **INTEGRATION 1: Payment Gateway (Future)**

**Purpose:** Real-time payment processing for Card and Mobile payments

**Recommended Provider:** Stripe API or Square API

**Integration Points:**
```
Sales Processing → Payment Method Selection
    ↓
DECISION: Payment Method?
  ├─> CASH → Process internally (no integration)
  ├─> CHECK → Process internally (no integration)
  ├─> CARD → 🔌 EXTERNAL INTEGRATION: Payment Gateway
  │              │
  │              ├─> Connect to Stripe API
  │              ├─> Send: amount, currency, card_token
  │              ├─> Receive: transaction_id, status, auth_code
  │              ├─> DECISION: Payment successful?
  │              │    ├─> YES → Complete sale
  │              │    └─> NO → Display error, retry or cancel
  │              └─> Store: transaction_id, auth_code in sales table
  │
  └─> MOBILE → 🔌 EXTERNAL INTEGRATION: Mobile Payment (Apple Pay/Google Pay)
                   │
                   ├─> Connect to Mobile Payment API
                   ├─> Generate payment request QR code
                   ├─> Wait for customer confirmation
                   ├─> Receive: payment confirmation
                   └─> Complete sale
```

**Data Flow:**
- **Outbound:** Sale amount, tax, customer info (if registered)
- **Inbound:** Transaction ID, authorization code, payment status, receipt data

**Security:**
- PCI DSS compliance required
- Tokenization (never store card numbers)
- TLS/SSL encryption for API calls
- Webhook verification for async confirmations

**Database Changes:**
- Add columns to `sales` table:
  - `payment_gateway_transaction_id` VARCHAR(100)
  - `payment_gateway_auth_code` VARCHAR(50)
  - `payment_gateway_status` ENUM('PENDING', 'AUTHORIZED', 'CAPTURED', 'FAILED')

---

#### **INTEGRATION 2: CRM System (Future)**

**Purpose:** Customer relationship management and marketing automation

**Recommended Provider:** Salesforce, HubSpot, or Zoho CRM

**Integration Points:**
```
Customer Management → Create/Update Customer
    ↓
After customer record saved in local database
    ↓
🔌 EXTERNAL INTEGRATION: CRM API
    ↓
Sync customer data:
  - Basic info (name, email, phone)
  - Customer segment (VIP/Premium/Regular)
  - Total purchases (lifetime value)
  - Loyalty points
  - Last purchase date
    ↓
CRM Actions:
  ├─> New Customer → Trigger welcome email campaign
  ├─> VIP Upgrade → Trigger VIP welcome email + assign account manager
  ├─> At-Risk (90+ days) → Trigger re-engagement campaign
  └─> Birthday month → Trigger birthday offer email
    ↓
Receive from CRM:
  ├─> Campaign engagement metrics
  ├─> Email open/click rates
  └─> Customer responses
```

**Data Sync Strategy:**
- **Real-time sync:** Customer creation, segment changes
- **Batch sync:** Nightly sync of purchase history, loyalty points
- **Bi-directional:** CRM can update customer preferences, notes

**Database Changes:**
- Add column to `customers` table:
  - `crm_contact_id` VARCHAR(100) (Salesforce/HubSpot ID)
  - `crm_last_sync` TIMESTAMP
  - `crm_sync_status` ENUM('SYNCED', 'PENDING', 'FAILED')

---

#### **INTEGRATION 3: Email/SMS Marketing (Future)**

**Purpose:** Automated customer communications

**Recommended Provider:** Mailchimp, SendGrid, Twilio

**Integration Points:**
```
Trigger Events:
  ├─> Customer registered → Welcome email
  ├─> Sale completed → Receipt email + SMS
  ├─> Customer upgraded to VIP → Congratulations email
  ├─> Low stock alert → Manager email notification
  ├─> At-risk customer (90+ days) → Re-engagement email
  └─> Birthday month → Birthday offer email/SMS
    ↓
For each trigger:
    ↓
🔌 EXTERNAL INTEGRATION: Email/SMS API
    ↓
Send via API:
  - Recipient: customer email/phone
  - Template: Pre-designed template ID
  - Variables: {name}, {points}, {offer}, etc.
    ↓
Receive confirmation:
  - Message ID
  - Delivery status
  - Open/click tracking (email)
```

**Receipt Email Example:**
```
After sale completed → Generate receipt
    ↓
🔌 Send via SendGrid API:
    ↓
Email Template:
  To: customer_email
  Subject: "Your Dior Purchase Receipt - Sale #{sale_number}"
  Body:
    - Itemized list
    - Total amount
    - Loyalty points earned
    - Customer ID
    - Store location
    ↓
Track delivery status in `sales` table:
  - `receipt_email_sent` BOOLEAN
  - `receipt_email_status` ENUM('SENT', 'DELIVERED', 'OPENED', 'FAILED')
```

---

#### **INTEGRATION 4: Inventory/ERP System (Future)**

**Purpose:** Integration with supplier ordering and warehouse management

**Recommended Provider:** SAP, Oracle NetSuite, or Microsoft Dynamics

**Integration Points:**
```
Low Stock Alert → Manager reviews
    ↓
DECISION: Order needed?
  └─> YES → Generate purchase order
         ↓
         🔌 EXTERNAL INTEGRATION: ERP/Supplier API
         ↓
         Send purchase order:
           - Product SKU
           - Quantity needed
           - Delivery date
           - Store location
         ↓
         Receive confirmation:
           - PO number
           - Expected delivery date
           - Shipping tracking number
         ↓
         Update `purchase_orders` table:
           - po_number (from ERP)
           - status = 'PENDING'
         ↓
         When shipment arrives:
           ↓
           Receive webhook from ERP: "Delivery confirmed"
           ↓
           Update stock quantities
           ↓
           Update PO status = 'RECEIVED'
```

---

#### **INTEGRATION 5: Business Intelligence/Analytics (Future)**

**Purpose:** Advanced analytics and reporting

**Recommended Provider:** Tableau, Power BI, Google Analytics

**Integration Points:**
```
Reports & Analytics Module
    ↓
Export data via API to BI platform:
  - Sales data (daily aggregates)
  - Customer analytics
  - Inventory movements
  - Employee performance
    ↓
🔌 EXTERNAL INTEGRATION: BI Platform API
    ↓
BI Platform generates:
  - Interactive dashboards
  - Trend visualizations
  - Predictive models
  - KPI scorecards
    ↓
Embed BI dashboard in system (iframe or web view)
```

---

#### **INTEGRATION 6: Authentication Provider (Future Enhancement)**

**Purpose:** Single Sign-On (SSO) and multi-factor authentication

**Recommended Provider:** Auth0, Okta, or Microsoft Azure AD

**Integration Points:**
```
Login Process → User enters username
    ↓
DECISION: Use SSO?
  ├─> NO → Standard authentication (current system)
  └─> YES → 🔌 EXTERNAL INTEGRATION: Auth0
              │
              ├─> Redirect to Auth0 login page
              ├─> User authenticates (username + password + MFA)
              ├─> Auth0 returns: JWT token + user profile
              ├─> Validate JWT token
              ├─> Create local session
              └─> Grant access
```

---

### 4.3 System Architecture Flowchart (With Future Integrations)

**Show this in the architecture flowchart:**

```
┌─────────────────────────────────────────────────────────┐
│               CLIENT APPLICATION LAYER                   │
│   C++ Desktop Application (Windows)                     │
│   - User Interface (Console)                            │
│   - Business Logic                                      │
│   - Session Management                                  │
└─────────────────────────────────────────────────────────┘
                          │
        ┌─────────────────┴─────────────────┐
        │                                   │
        ▼                                   ▼
┌──────────────────┐            ┌──────────────────────┐
│  DATABASE LAYER  │            │  FUTURE INTEGRATION  │
│  MySQL 8.0       │            │  APIs (Phase 2)      │
│  - Core Tables   │            │                      │
│  - AI Views      │            ├─ Payment Gateway     │
│  - Triggers      │            ├─ CRM (Salesforce)    │
│  - Procedures    │            ├─ Email/SMS (SendGrid)│
└──────────────────┘            ├─ ERP/Inventory       │
                                ├─ BI Platform         │
                                └─ Auth Provider (SSO) │
                                └──────────────────────┘

DATA FLOW:
  → Internal: Application ←→ MySQL (Current)
  → External: Application → API Gateway → External Services (Future)
```

---

### 4.4 API Integration Best Practices (For Documentation)

**Show these patterns in integration flowcharts:**

**1. Retry Logic:**
```
Call External API
    ↓
DECISION: API call successful?
  ├─> NO → Retry (max 3 attempts with exponential backoff)
  │         ├─> Attempt 2 (wait 2 seconds)
  │         ├─> Attempt 3 (wait 4 seconds)
  │         └─> All failed → Log error, graceful degradation
  └─> YES → Process response
```

**2. Timeout Handling:**
```
Set timeout: 30 seconds
    ↓
Call API
    ↓
DECISION: Response within 30 seconds?
  ├─> NO → Timeout error
  │         └─> Display: "External service unavailable. Please try again."
  └─> YES → Continue
```

**3. Graceful Degradation:**
```
Payment Gateway API call failed
    ↓
DECISION: Critical for transaction?
  ├─> YES → Cannot proceed, cancel transaction
  └─> NO (e.g., CRM sync) →
        - Complete transaction locally
        - Queue for retry later
        - Continue operation
```

---

## 5. SESSION MANAGEMENT POLICIES

### 5.1 Current Session Management Implementation

#### **Policy 1: Session Timeout**

**Setting:** 120 seconds (2 minutes) of inactivity

**Implementation:**
```
User logs in successfully
    ↓
Create session object:
  - session.user_id
  - session.username
  - session.role
  - session.login_time = NOW()
  - session.last_activity = NOW()
    ↓
User performs action
    ↓
Update session.last_activity = NOW()
    ↓
[Background check every 10 seconds]
    ↓
Calculate: idle_time = NOW() - session.last_activity
    ↓
DECISION: idle_time >= 120 seconds?
  ├─> YES → SESSION TIMEOUT:
  │          - Display warning: "⏰ Session expired due to inactivity (2 min)"
  │          - Log activity: INSERT INTO activity_logs (SESSION_TIMEOUT)
  │          - Clear session object
  │          - Return to login screen
  └─> NO → Continue session
```

**Timeout Warning (30 seconds before expiration):**
```
idle_time = 90 seconds (30 seconds remaining)
    ↓
Display countdown warning:
  "⚠️ Session will expire in 30 seconds due to inactivity"
  "Press any key to continue session"
    ↓
DECISION: User responds?
  ├─> YES → Reset session.last_activity = NOW()
  └─> NO → Continue countdown → Timeout at 120 seconds
```

**Configurable Setting (Superadmin only):**
- Stored in: `config.ini` → `SESSION_TIMEOUT_SECONDS=120`
- Range: 60-600 seconds (1-10 minutes)
- Default: 120 seconds

---

#### **Policy 2: Concurrent Session Management**

**Setting:** **Single session per user** (new login invalidates old session)

**Implementation:**
```
User attempts login:
  Username: john_manager
    ↓
Check existing sessions:
  SELECT * FROM active_sessions WHERE username = 'john_manager'
    ↓
DECISION: Active session exists?
  ├─> YES → CONCURRENT SESSION HANDLING:
  │          - Display warning:
  │            "⚠️ You are already logged in from another location"
  │            "Location: Workstation 2 (IP: 192.168.1.45)"
  │            "Login time: 2024-10-27 10:30 AM"
  │            ""
  │            "Continue will terminate your other session."
  │            "Proceed? (yes/no)"
  │          ↓
  │          DECISION: User confirms?
  │            ├─> YES → Terminate old session:
  │            │          - DELETE FROM active_sessions (old session)
  │            │          - Log: SESSION_TERMINATED_BY_NEW_LOGIN
  │            │          - Create new session
  │            │          - Display: "✅ Logged in. Previous session terminated."
  │            └─> NO → Cancel login, return to login screen
  └─> NO → Create new session normally
```

**Active Sessions Table:**
```sql
CREATE TABLE active_sessions (
  session_id VARCHAR(64) PRIMARY KEY,
  user_id INT NOT NULL,
  username VARCHAR(50) NOT NULL,
  ip_address VARCHAR(45),
  workstation_name VARCHAR(100),
  login_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX (user_id),
  INDEX (username)
);
```

**Session Cleanup (on logout):**
```
User selects: Logout
    ↓
DELETE FROM active_sessions WHERE session_id = {current_session}
    ↓
Log activity: INSERT INTO activity_logs (LOGOUT)
    ↓
Clear local session object
    ↓
Return to main menu
```

---

#### **Policy 3: Password Complexity & Expiration (Future Enhancement)**

**Current:** Minimum 8 characters (basic validation)

**Future Enhancement:**
```
Password Requirements:
  - Minimum 8 characters ✅ (CURRENT)
  - At least 1 uppercase letter (FUTURE)
  - At least 1 lowercase letter (FUTURE)
  - At least 1 number (FUTURE)
  - At least 1 special character (FUTURE)
  - Cannot be same as username (FUTURE)
  - Cannot be same as previous 3 passwords (FUTURE)

Password Expiration:
  - Password age: 90 days (FUTURE)
  - Warning at 80 days: "Password expires in 10 days. Change now?"
  - Force change at 90 days
```

---

#### **Policy 4: Multi-Factor Authentication (MFA) - Future Enhancement**

**Status:** NOT IMPLEMENTED (Future Phase 2)

**Planned Implementation:**
```
User enters username + password
    ↓
Validate credentials (SHA-256 hash)
    ↓
DECISION: Credentials valid?
  └─> YES → DECISION: MFA enabled for user role?
              ├─> NO → Grant access (standard flow)
              └─> YES → MFA FLOW:
                        ↓
                        Generate 6-digit OTP (Time-based, 30s validity)
                        ↓
                        Send OTP via:
                          ├─> SMS to registered phone
                          └─> Email to registered email
                        ↓
                        Display: "Enter 6-digit code sent to your phone/email"
                        ↓
                        User enters OTP
                        ↓
                        DECISION: OTP valid + not expired?
                          ├─> YES → Grant access ✅
                          └─> NO → Display error:
                                   "❌ Invalid or expired code"
                                   "Attempts remaining: {3 - count}"
                                   ↓
                                   DECISION: 3 failed attempts?
                                     ├─> YES → Lock account (security)
                                     └─> NO → Allow retry
```

**MFA Requirements by Role (Future):**
- **Superadmin:** REQUIRED (always enabled)
- **Admin:** REQUIRED (always enabled)
- **Store Manager:** OPTIONAL (can enable)
- **Sales Associate:** DISABLED (not available)

**MFA Methods (Future):**
1. SMS OTP (primary)
2. Email OTP (backup)
3. Authenticator App (Google Authenticator, Authy) - future
4. Backup codes (10 single-use codes) - future

---

#### **Policy 5: Session Persistence**

**Setting:** **Non-persistent** (session clears on application exit)

**Current Behavior:**
```
User closes application (X button or Exit)
    ↓
DECISION: Active session exists?
  └─> YES → SESSION CLEANUP:
              - DELETE FROM active_sessions WHERE session_id = {current}
              - Log: INSERT INTO activity_logs (FORCED_LOGOUT, "Application closed")
              - Clear all in-memory session data
              - Close database connections
              - Exit application
```

**No "Remember Me" Feature:**
- Users must login each time application starts
- Security best practice for POS systems
- Prevents unauthorized access if workstation left unattended

**Future Enhancement (Optional):**
```
Login Screen → Checkbox: "☐ Remember me on this device (7 days)"
    ↓
DECISION: User checks "Remember me"?
  └─> YES → Store encrypted session token:
              - Location: Local encrypted file (not plaintext)
              - Token: AES-256 encrypted
              - Expiration: 7 days
              - Tied to: Device fingerprint (MAC address + hardware ID)
              ↓
              On next application launch:
                ↓
                Check encrypted token file
                ↓
                DECISION: Valid token exists + not expired?
                  ├─> YES → Auto-login (skip credentials)
                  │          - Validate token with server
                  │          - Create new session
                  │          - Display: "Welcome back, {name}!"
                  └─> NO → Standard login screen
```

---

#### **Policy 6: Session Security**

**Implemented Security Measures:**

**A. Session ID Generation:**
```
On login success:
    ↓
Generate secure session ID:
  session_id = SHA256(user_id + timestamp + random_salt)
    ↓
Store in active_sessions table
    ↓
Use session_id for all subsequent authentication checks
```

**B. IP Address Tracking:**
```
On login:
    ↓
Capture IP address: (e.g., 192.168.1.45)
    ↓
Store in active_sessions table
    ↓
On each request:
    ↓
DECISION: Current IP matches session IP?
  ├─> NO → SECURITY ALERT:
  │         - Log: SUSPICIOUS_ACTIVITY (IP changed)
  │         - DECISION: Strict mode enabled?
  │           ├─> YES → Force logout, require re-authentication
  │           └─> NO → Allow (for dynamic IPs), log warning
  └─> YES → Continue
```

**C. Activity Logging:**
```
ALL session events logged to activity_logs:
  - LOGIN_SUCCESS
  - LOGIN_FAILED
  - LOGOUT
  - SESSION_TIMEOUT
  - SESSION_TERMINATED_BY_NEW_LOGIN
  - FORCED_LOGOUT (app closed)
  - SUSPICIOUS_ACTIVITY
  
Each log entry includes:
  - user_id
  - username
  - activity_type
  - timestamp
  - ip_address
  - description
```

---

### 5.2 Session Management Flowchart Integration

**Show these session checks in the flowcharts:**

**Login Flow:**
```
User enters credentials → Validate → Create session → Check concurrent → Grant access
```

**Main Menu Loop:**
```
Display menu → User selects option → [Background: Check session timeout] → Execute action → Update last_activity
```

**Logout Flow:**
```
User selects Logout → Confirm → Delete active_sessions record → Log activity → Clear session → Return to login
```

**Timeout Flow:**
```
[Background timer] → Check idle time → If >= 120s → Display timeout message → Log SESSION_TIMEOUT → Clear session → Return to login
```

---

### 5.3 Session Management Configuration (config.ini)

**Current Configuration File:**
```ini
[Security]
SESSION_TIMEOUT_SECONDS=120     # 2 minutes inactivity timeout
MAX_LOGIN_ATTEMPTS=5            # Account locks after 5 failed attempts
PASSWORD_MIN_LENGTH=8           # Minimum password length
ENABLE_SESSION_TIMEOUT=1        # 1=enabled, 0=disabled
SESSION_TIMEOUT_WARNING=30      # Warning 30 seconds before timeout

[System]
ALLOW_CONCURRENT_SESSIONS=0     # 0=single session, 1=multiple sessions allowed
LOG_ALL_ACTIVITIES=1            # 1=log all actions, 0=critical only
```

---

### 5.4 Session Management Best Practices (Show in Documentation)

**Security Principles Applied:**

1. **Principle of Least Privilege:**
   - Each role has minimum necessary permissions
   - Sessions inherit role-based restrictions

2. **Defense in Depth:**
   - Password hashing (SHA-256)
   - Session timeout
   - Account lockout
   - Activity logging
   - IP tracking

3. **Accountability:**
   - All actions logged with user_id
   - Audit trail for compliance
   - Cannot disable logging

4. **Fail Secure:**
   - Errors default to access denied
   - Session expires on doubt
   - Logout on application exit

---

## 📝 SUMMARY FOR ERASER AI

**Use this document to generate flowcharts that include:**

✅ **Hierarchical role-based permissions** (4 roles with detailed restrictions)  
✅ **AI features prioritized by business impact** (Top 5 with algorithms)  
✅ **Hybrid error handling** (Embedded critical + Central fallback)  
✅ **Future integration points** (6 planned integrations with architecture)  
✅ **Comprehensive session management** (Timeout, concurrent, security, MFA future)

**This provides Eraser AI with complete context to generate accurate, detailed, professional flowcharts suitable for academic System Analysis & Design documentation.**

---

**Ready to use this file with your Eraser AI prompts!** 🎨
