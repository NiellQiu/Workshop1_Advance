# 📊 System Flow Charts - Designer Retail Management System
## Simple & Complete Visual Guide

## Table of Contents
- [1. System Overview](#1-system-overview)
- [2. User Login](#2-user-login)
- [3. Sales Process (POS)](#3-sales-process-pos)
- [4. Customer Management](#4-customer-management)
- [5. Inventory Management](#5-inventory-management)
- [6. AI Features](#6-ai-features)

---

## 1. System Overview

**Main Application Flow**

```mermaid
flowchart TD
    A[Start System] --> B[Load Config & Connect Database]
    B --> C{Connection OK?}
    C -->|No| D[Show Error & Exit]
    C -->|Yes| E[Login Screen]
    E --> F[User Authentication]
    F --> G{Login Success?}
    G -->|No| E
    G -->|Yes| H[Show Main Menu by Role]
    H --> I[User Performs Tasks]
    I --> J{Logout?}
    J -->|No| I
    J -->|Yes| K[End]
    
    style A fill:#e1f5ff
    style K fill:#ffe1e1
    style H fill:#e1ffe1
```

**User Roles & Access:**
- 🔴 **Superadmin** → Full System Access
- 🟠 **Admin** → User + Customer + Inventory + Sales + Reports
- 🟡 **Store Manager** → Customer + Inventory + Sales + Reports  
- 🟢 **Sales Associate** → Sales + View Products

---

## 2. User Login

**Authentication Process**

```mermaid
flowchart TD
    A[Login Screen] --> B[Enter Username & Password]
    B --> C[Hash Password SHA-256]
    C --> D{Account Locked?}
    D -->|Yes| E[Show Locked Message]
    D -->|No| F{Valid Credentials?}
    F -->|No| G[Increment Failed Count]
    G --> H{Failed >= 5?}
    H -->|Yes| I[Lock Account 15min]
    H -->|No| J[Show Error]
    J --> A
    F -->|Yes| K[Reset Failed Count]
    K --> L[Update Last Login]
    L --> M[Create Session]
    M --> N[Load Main Menu]
    
    style A fill:#e1f5ff
    style N fill:#e1ffe1
    style E fill:#ffe1e1
    style I fill:#ffe1e1
```

**Security Features:**
- 🔐 SHA-256 password hashing
- 🚫 Account locks after 5 failed attempts
- ⏱️ Session timeout: 120 seconds
- 📝 All attempts logged

---

## 3. Sales Process (POS)

**Complete Sales Transaction Flow**

```mermaid
flowchart TD
    A[Sales Menu] --> B[Add Items to Cart]
    B --> C[Scan/Enter Product ID]
    C --> D{Product Found & Stock OK?}
    D -->|No| E[Show Error]
    E --> B
    D -->|Yes| F[Add to Cart with Quantity]
    F --> G{Add More Items?}
    G -->|Yes| B
    G -->|No| H{Apply Discount?}
    H -->|Yes| I[Enter Discount/Coupon]
    I --> J[Recalculate Total]
    H -->|No| J
    J --> K[Review Cart & Total]
    K --> L[Select Customer Type]
    L --> M{Which Type?}
    M -->|Existing| N[Select from Database]
    M -->|New| O[Quick Register]
    M -->|Guest| P[No Customer Info]
    N --> Q[Select Payment Method]
    O --> Q
    P --> Q
    Q --> R[Enter Payment Amount]
    R --> S{Payment Sufficient?}
    S -->|No| T[Show Error]
    T --> R
    S -->|Yes| U[Process Transaction]
    U --> V[Update Stock]
    V --> W[Calculate Loyalty Points]
    W --> X[Generate Receipt]
    X --> Y[Clear Cart]
    Y --> Z[Sale Complete]
    
    style A fill:#e1f5ff
    style Z fill:#e1ffe1
    style U fill:#fff4e1
```

**Key Steps:**
1. **Add Items** → Scan/enter products, validate stock
2. **Apply Discounts** → % off, fixed amount, or coupon (optional)
3. **Calculate Total** → Subtotal - Discount + Tax (6%)
4. **Select Customer** → Existing/New/Walk-in/Guest
5. **Payment** → Cash, Card, Mobile, Bank Transfer
6. **Complete** → Update stock, points, print receipt

**Loyalty Points:** 1 point per $10 spent (registered customers only)

---

## 4. Customer Management

**Customer Operations Flow**

```mermaid
flowchart TD
    A[Customer Menu] --> B{Choose Action}
    B -->|View All| C[Display Customers with Segments]
    B -->|Add New| D[Enter Customer Details]
    B -->|Update| E[Select Customer & Edit]
    B -->|Search| F[Search by Name/Email/Phone]
    B -->|View History| G[Show Purchase History]
    B -->|Update Segments| H[Auto-Recalculate All Segments]
    
    D --> D1[Validate Email & Phone]
    D1 --> D2{Valid & Unique?}
    D2 -->|No| D3[Show Error]
    D3 --> D
    D2 -->|Yes| D4[Save as 'New' Customer]
    D4 --> I[Success]
    
    H --> H1[For Each Customer]
    H1 --> H2[Calculate Total Purchases]
    H2 --> H3{Assign Segment}
    H3 -->|≥$20k| H4[VIP 💜]
    H3 -->|≥$5k| H5[Premium 🔵]
    H3 -->|≥$500| H6[Regular 🟢]
    H3 -->|<$500| H7[New 🟡]
    H3 -->|90+ days| H8[At-Risk 🔴]
    H4 --> H9[Update Database]
    H5 --> H9
    H6 --> H9
    H7 --> H9
    H8 --> H9
    H9 --> I
    
    C --> I[Return to Menu]
    E --> I
    F --> I
    G --> I
    
    style A fill:#e1f5ff
    style I fill:#e1ffe1
```

**Customer Segments (Automatic):**
- 💜 **VIP:** ≥ $20,000 total purchases
- 🔵 **Premium:** ≥ $5,000 total purchases
- 🟢 **Regular:** ≥ $500 total purchases
- 🟡 **New:** < $500 total purchases
- 🔴 **At-Risk:** No purchase in 90+ days

**Auto-Updates:** Segment recalculated after every sale

---

## 5. Inventory Management

**Inventory Operations Flow**

```mermaid
flowchart TD
    A[Inventory Menu] --> B{Choose Action}
    B -->|View All| C[Display All Products]
    B -->|Add Product| D[Enter Product Details]
    B -->|Update Product| E[Select & Edit Product]
    B -->|Restock| F[Add Stock Quantity]
    B -->|Low Stock Alert| G[Show Products ≤ Reorder Level]
    B -->|Search| H[Search by Name/Barcode]
    
    D --> D1[Enter Barcode, Name, Price, Cost, Stock]
    D1 --> D2{Validate Data}
    D2 -->|Invalid| D3[Show Error]
    D3 --> D
    D2 -->|Valid| D4{Barcode Unique?}
    D4 -->|No| D5[Show Duplicate Error]
    D5 --> D
    D4 -->|Yes| D6[Save Product]
    D6 --> D7[Log Transaction]
    D7 --> I[Success]
    
    F --> F1[Select Product]
    F1 --> F2[Enter Quantity to Add]
    F2 --> F3[Calculate New Stock]
    F3 --> F4[Update Product Stock]
    F4 --> F5[Log Inventory Transaction]
    F5 --> I
    
    G --> G1{Stock ≤ Reorder Level?}
    G1 -->|Yes| G2[Show Alert with Colors]
    G2 --> G3[Stock = 0: 🔴 OUT]
    G3 --> G4[Stock ≤ Reorder: 🟡 LOW]
    G4 --> I
    
    C --> I[Return to Menu]
    E --> I
    H --> I
    
    style A fill:#e1f5ff
    style I fill:#e1ffe1
```

**Key Constraints:**
- ✅ Stock cannot be negative (CHECK constraint)
- ✅ Unique barcode required
- ✅ All stock changes logged
- ✅ Low stock alerts automatic

**Stock Status:**
- 🔴 **[OUT]** → Stock = 0
- 🟡 **[LOW]** → Stock ≤ Reorder Level  
- 🟢 **[OK]** → Stock > Reorder Level

---

## 6. AI Features

**AI Analytics & Forecasting Flow**

```mermaid
flowchart TD
    A[AI Features Menu] --> B{Select Feature}
    B -->|1| C[Product Recommendations]
    B -->|2| D[Inventory Forecasting]
    B -->|3| E[Analytics Dashboard]
    
    C --> C1{Recommendation Type?}
    C1 -->|Personalized| C2[Select Customer]
    C1 -->|Trending| C3[Analyze Recent Sales]
    C1 -->|Bought Together| C4[Select Product]
    C1 -->|Similar| C5[Select Product]
    
    C2 --> C6[Query Customer Purchase History]
    C6 --> C7[Find Similar Customers]
    C7 --> C8[Get Their Purchases]
    C8 --> C9[Filter Already Bought Items]
    C9 --> C10[Rank by Frequency]
    C10 --> C11[Display Top 5 Recommendations]
    
    C3 --> C12[Set Time Window 7-90 days]
    C12 --> C13[Calculate Sales Velocity]
    C13 --> C14[Rank by Units Sold]
    C14 --> C15[Display Trending Products]
    
    C4 --> C16[Query Product Affinity Data]
    C16 --> C17[Find Co-Purchased Items]
    C17 --> C18[Rank by Frequency]
    C18 --> C19[Display Bought Together Items]
    
    C5 --> C20[Get Product Category & Price]
    C20 --> C21[Find Same Category Products]
    C21 --> C22[Filter by Price Range ±20%]
    C22 --> C23[Display Similar Products]
    
    D --> D1{Forecast Type?}
    D1 -->|Single Product| D2[Select Product]
    D1 -->|All Products| D3[Scan All Active Products]
    D1 -->|Critical Alerts| D4[Filter Critical Only]
    
    D2 --> D5[Load 90 Days Sales History]
    D3 --> D5
    D4 --> D5
    D5 --> D6[Calculate Moving Average]
    D6 --> D7[Calculate EMA]
    D7 --> D8[Predict 7-Day Demand]
    D8 --> D9[Predict 30-Day Demand]
    D9 --> D10{Current Stock < 7-Day Demand?}
    D10 -->|Yes| D11[Urgency = CRITICAL Red]
    D10 -->|No| D12{Current Stock < 30-Day Demand?}
    D12 -->|Yes| D13[Urgency = HIGH Orange]
    D12 -->|No| D14[Urgency = MEDIUM/LOW Yellow]
    D11 --> D15[Calculate Order Quantity]
    D13 --> D15
    D14 --> D15
    D15 --> D16[Display Forecast with Colors]
    
    E --> E1[Calculate Business Health Score]
    E1 --> E2[Analyze Sales Growth Rate]
    E2 --> E3[Calculate Customer Retention]
    E3 --> E4[Inventory Turnover Rate]
    E4 --> E5[Profit Margin Analysis]
    E5 --> E6[Combine Metrics 0-100]
    E6 --> E7{Score >= 80?}
    E7 -->|Yes| E8[Rating = EXCELLENT Green]
    E7 -->|No| E9{Score >= 60?}
    E9 -->|Yes| E10[Rating = GOOD Cyan]
    E9 -->|No| E11{Score >= 40?}
    E11 -->|Yes| E12[Rating = AVERAGE Yellow]
    E11 -->|No| E13[Rating = POOR/CRITICAL Red]
    E8 --> E14[Get Top 5 Products]
    E10 --> E14
    E12 --> E14
    E13 --> E14
    E14 --> E15[Analyze Customer Segments]
    E15 --> E16[Detect Sales Trends]
    E16 --> E17[Display Dashboard Centered]
    
    style A fill:#e1f5ff
    style C11 fill:#e1ffe1
    style C15 fill:#e1ffe1
    style C19 fill:#e1ffe1
    style C23 fill:#e1ffe1
    style D16 fill:#e1ffe1
    style E17 fill:#e1ffe1
```

**AI Capabilities:**

**1. Product Recommendations:**
- 🎯 Personalized (collaborative filtering)
- 🔥 Trending (sales velocity)
- 🛒 Bought together (affinity analysis)
- 🔍 Similar products (category + price)

**2. Inventory Forecasting:**
- 📊 Moving averages (7-day, 30-day)
- 📈 Exponential smoothing (EMA)
- ⚠️ Urgency levels (Critical to Low)
- 📅 Stockout date prediction

**3. Analytics Dashboard:**
- 💯 Business health score (0-100)
- 📊 Sales trend analysis
- 👥 Customer segment breakdown
- 🏆 Top/underperforming products

---

## Data Flow Summary

```mermaid
flowchart LR
    A[User Input] --> B[Validation Layer]
    B --> C[Business Logic]
    C --> D{Transaction?}
    D -->|Yes| E[Begin Transaction]
    D -->|No| F[Direct Execute]
    E --> G[Database Operations]
    F --> G
    G --> H{Success?}
    H -->|No| I[Rollback & Log Error]
    H -->|Yes| J[Commit & Log Success]
    I --> K[Show Error Message]
    J --> L[Show Success Message]
    K --> M[Return to Menu]
    L --> M
    
    style A fill:#e1f5ff
    style M fill:#e1ffe1
    style I fill:#ffe1e1
    style J fill:#e1ffe1
```

---

## Error Handling

**All operations follow this pattern:**

```mermaid
flowchart TD
    A[Operation Start] --> B{Try Execute}
    B -->|Success| C[Commit Changes]
    B -->|Error| D[Rollback Transaction]
    C --> E[Log Success]
    D --> F[Log Detailed Error]
    E --> G[Show User-Friendly Success]
    F --> H[Show User-Friendly Error]
    G --> I[Return to Menu]
    H --> I
    
    style A fill:#e1f5ff
    style I fill:#e1ffe1
    style C fill:#e1ffe1
    style D fill:#ffe1e1
```

**Error Types:**
- 🔴 **Validation Error** → Show what's wrong + how to fix
- 🟠 **Database Error** → Rollback + log details + generic message
- 🟡 **Permission Error** → Access denied message
- 🔵 **System Error** → Log to file + support message

---

## Key System Rules

### Transaction Safety
✅ **ACID Compliance** - All multi-step operations use transactions  
✅ **Rollback on Error** - Automatic rollback if any step fails  
✅ **Activity Logging** - All operations logged for audit

### Data Integrity  
✅ **No Negative Stock** - Database constraint enforced  
✅ **Unique Constraints** - Username, email, barcode must be unique  
✅ **Foreign Keys** - Referential integrity maintained  
✅ **Input Validation** - All inputs validated before processing

### Security
✅ **Password Hashing** - SHA-256 (never plain text)  
✅ **Account Lockout** - 5 failed attempts = 15 min lock  
✅ **Session Management** - 120 second timeout  
✅ **Role-Based Access** - Strict permission checks

---

## Flowchart Legend

**Colors:**
- 🔵 **Blue** = Start/Input
- 🟢 **Green** = Success/End
- 🔴 **Red** = Error/Failure
- 🟡 **Yellow** = Processing/Transaction

**Symbols:**
- `Rectangle` = Process/Action
- `Diamond` = Decision/Condition
- `Oval` = Start/End
- `Arrow` = Flow Direction

---

**Document Version:** 2.0 (Simplified)  
**Last Updated:** 2025-11-08  
**Status:** ✅ Complete & Verified

**Note:** These flowcharts show the essential flows without excessive detail. Each flow represents the actual system behavior verified against the codebase.
