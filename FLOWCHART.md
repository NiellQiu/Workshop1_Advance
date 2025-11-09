# 📊 System Flow Charts - Designer Retail Management System
## Simple & Complete Visual Guide

## Table of Contents
- [1. System Overview](#1-system-overview)
- [2. User Login](#2-user-login)
- [3. Sales Process (POS)](#3-sales-process-pos)
- [4. Customer Management](#4-customer-management)
- [5. Inventory Management](#5-inventory-management)
- [6. AI Features](#6-ai-features)
- [7. User Management](#7-user-management)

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
    M -->|1. Existing| N[Browse & Select from List]
    M -->|2. New| O[Quick Add with Full Info]
    M -->|3. Walk-in Member| P[Quick Register for Points]
    M -->|4. Walk-in Guest| Q[Anonymous No Points]
    N --> R[Verify Customer ID]
    O --> S[Create Customer Record]
    P --> T[Generate Temp Email & Create]
    Q --> U[Set Customer ID = 0]
    R --> V[Select Payment Method]
    S --> V
    T --> V
    U --> V
    V --> W[Enter Payment Amount]
    W --> X{Payment Sufficient?}
    X -->|No| Y[Show Error]
    Y --> W
    X -->|Yes| Z1[Begin Transaction]
    Z1 --> Z2[Create Sale Record]
    Z2 --> Z3[Insert Sale Items]
    Z3 --> Z4[Update Stock]
    Z4 --> Z5{Customer Registered?}
    Z5 -->|Yes| Z6[Calculate Loyalty Points]
    Z5 -->|No| Z7[Skip Points]
    Z6 --> Z8[Update Customer Segment]
    Z7 --> Z9[Commit Transaction]
    Z8 --> Z9
    Z9 --> Z10[Generate Receipt]
    Z10 --> Z11[Clear Cart]
    Z11 --> Z[Sale Complete]
    
    style A fill:#e1f5ff
    style Z fill:#e1ffe1
    style U fill:#fff4e1
```

**Key Steps:**
1. **Add Items** → Scan/enter products, validate stock
2. **Apply Discounts** → % off, fixed amount, or coupon (optional)
3. **Calculate Total** → Subtotal - Discount + Tax (10%)
4. **Select Customer** → Existing/New/Walk-in Member/Walk-in Guest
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
    B -->|1| C[Inventory Forecasting & Demand Prediction]
    B -->|2| D[Sales Analytics & Trends]
    B -->|0| Z[Back to Main Menu]
    
    C --> C1{Choose Option}
    C1 -->|1| C2[Forecast Single Product]
    C1 -->|2| C3[Reorder Recommendations]
    C1 -->|3| C4[Critical Stock Alerts]
    C1 -->|4| C5[Predict Stockout Date]
    C1 -->|0| A
    
    C2 --> C6[Enter Product ID]
    C6 --> C7[Load 90 Days Sales History]
    C7 --> C8[Calculate Moving Average & EMA]
    C8 --> C9[Predict 7-Day & 30-Day Demand]
    C9 --> C10[Calculate Urgency Level]
    C10 --> C11[Calculate Order Quantity]
    C11 --> C12[Display Forecast]
    
    C3 --> C13[Scan All Active Products]
    C13 --> C14[Calculate Forecasts for Each]
    C14 --> C15[Filter Products Needing Reorder]
    C15 --> C16[Display Recommendations]
    
    C4 --> C17[Get Reorder Recommendations]
    C17 --> C18[Filter CRITICAL & HIGH Only]
    C18 --> C19[Display Critical Alerts]
    
    C5 --> C20[Enter Product ID]
    C20 --> C21[Load Sales History]
    C21 --> C22[Calculate Daily Sales Rate]
    C22 --> C23[Divide Stock by Rate]
    C23 --> C24[Display Stockout Date]
    
    D --> D1{Choose Option}
    D1 -->|1| D2[Sales Trend Analysis]
    D1 -->|2| D3[Predict Next Period Sales]
    D1 -->|3| D4[Customer Segment Analysis]
    D1 -->|4| D5[Top Products]
    D1 -->|5| D6[Underperforming Products]
    D1 -->|0| A
    
    D2 --> D7[Enter Start & End Date]
    D7 --> D8[Query Sales Data]
    D8 --> D9[Calculate Growth Rate]
    D9 --> D10[Detect Pattern]
    D10 --> D11[Display Trend Analysis]
    
    D3 --> D12[Enter Days Back 7-90]
    D12 --> D13[Load Historical Data]
    D13 --> D14[Apply Linear Regression]
    D14 --> D15[Predict Next Period]
    D15 --> D16[Display Prediction]
    
    D4 --> D17[Query All Customer Segments]
    D17 --> D18[Calculate Metrics per Segment]
    D18 --> D19[Calculate Revenue %]
    D19 --> D20[Display Segment Analysis]
    
    D5 --> D21[Query Product Performance]
    D21 --> D22[Rank by Revenue]
    D22 --> D23[Get Top 10]
    D23 --> D24[Display Top Products]
    
    D6 --> D25[Query Product Performance]
    D25 --> D26[Find Low Sales or Declining]
    D26 --> D27[Rank by Performance]
    D27 --> D28[Display Underperforming]
    
    style A fill:#e1f5ff
    style Z fill:#ffe1e1
    style C12 fill:#e1ffe1
    style C16 fill:#e1ffe1
    style C19 fill:#e1ffe1
    style C24 fill:#e1ffe1
    style D11 fill:#e1ffe1
    style D16 fill:#e1ffe1
    style D20 fill:#e1ffe1
    style D24 fill:#e1ffe1
    style D28 fill:#e1ffe1
```

**AI Features (From Your Actual Code):**

**1. Inventory Forecasting & Demand Prediction:**
- 📊 Forecast Single Product (Moving Average + EMA)
- 📦 Reorder Recommendations (All products needing restock)
- 🔴 Critical Stock Alerts (CRITICAL & HIGH urgency only)
- 📅 Predict Stockout Date (When product will run out)

**2. Sales Analytics & Trends:**
- 📈 Sales Trend Analysis (Growth rate, pattern detection)
- 🔮 Predict Next Period Sales (Linear regression)
- 👥 Customer Segment Analysis (Revenue per segment)
- 🏆 Top Products (Best performers by revenue)
- 📉 Underperforming Products (Low sales/declining)

---

## 7. User Management

**User Management Operations (Admin/Superadmin Only)**

```mermaid
flowchart TD
    A[User Management Menu] --> B{Check Permission}
    B -->|Not Admin/Superadmin| C[Access Denied]
    B -->|Admin/Superadmin| D{Select Action}
    
    D -->|1| E[View All Users]
    D -->|2| F[Create New User]
    D -->|3| G[Update User]
    D -->|4| H[Delete User]
    D -->|5| I[Reset Password]
    D -->|6| J[Activate/Deactivate Account]
    D -->|7| K[Unlock Account]
    D -->|0| L[Back to Main Menu]
    
    F --> F1[Enter Username]
    F1 --> F2{Username Valid Format?}
    F2 -->|No| F3[Show Error: 3-20 chars alphanumeric]
    F3 --> F1
    F2 -->|Yes| F4{Username Exists?}
    F4 -->|Yes| F5[Show Duplicate Error]
    F5 --> F1
    F4 -->|No| F6[Enter Password]
    F6 --> F7{Password Strong?}
    F7 -->|No| F8[Show Requirements: 8+ chars, uppercase, number, special]
    F8 --> F6
    F7 -->|Yes| F9[Hash Password SHA-256]
    F9 --> F10[Enter Email]
    F10 --> F11{Email Valid?}
    F11 -->|No| F12[Show Error]
    F12 --> F10
    F11 -->|Yes| F13[Enter Full Name]
    F13 --> F14[Select Role: 1-4]
    F14 --> F15{Check Permission Level}
    F15 -->|Cannot Create Higher/Equal Role| F16[Show Error]
    F16 --> F14
    F15 -->|Allowed| F17[Insert User to Database]
    F17 --> F18[Set is_active = TRUE]
    F18 --> F19[Log Activity]
    F19 --> F20[Show Success]
    F20 --> M[Return to Menu]
    
    I --> I1[View All Users List]
    I1 --> I2[Select User ID]
    I2 --> I3{User Exists?}
    I3 -->|No| I4[Show Error]
    I4 --> M
    I3 -->|Yes| I5{Permission to Reset?}
    I5 -->|No| I6[Show Permission Denied]
    I6 --> M
    I5 -->|Yes| I7[Generate New Random Password]
    I7 --> I8[Hash Password SHA-256]
    I8 --> I9[Update Database]
    I9 --> I10[Reset failed_login_attempts = 0]
    I10 --> I11[Unlock Account if Locked]
    I11 --> I12[Display New Password to Admin]
    I12 --> I13[Log Password Reset]
    I13 --> I14[Show Success]
    I14 --> M
    
    J --> J1[View All Users]
    J1 --> J2[Select User ID]
    J2 --> J3{User Exists?}
    J3 -->|No| J4[Show Error]
    J4 --> M
    J3 -->|Yes| J5{Current Status?}
    J5 -->|Active| J6[Confirm Deactivation]
    J5 -->|Inactive| J7[Confirm Activation]
    J6 --> J8{Confirmed?}
    J7 --> J8
    J8 -->|No| M
    J8 -->|Yes| J9[Toggle is_active Field]
    J9 --> J10[Update Database]
    J10 --> J11[Log Activity]
    J11 --> J12[Show Success]
    J12 --> M
    
    K --> K1[View All Users]
    K1 --> K2[Select User ID]
    K2 --> K3{User Locked?}
    K3 -->|No| K4[Show Not Locked]
    K4 --> M
    K3 -->|Yes| K5[Reset failed_login_attempts = 0]
    K5 --> K6[Clear account_locked_until]
    K6 --> K7[Update Database]
    K7 --> K8[Log Activity]
    K8 --> K9[Show Success: Account Unlocked]
    K9 --> M
    
    H --> H1[View All Users]
    H1 --> H2[Select User ID]
    H2 --> H3{Cannot Delete Self?}
    H3 -->|Yes| H4[Show Error]
    H4 --> M
    H3 -->|No| H5{Permission to Delete?}
    H5 -->|No| H6[Show Permission Denied]
    H6 --> M
    H5 -->|Yes| H7[Confirm Deletion]
    H7 --> H8{Confirmed?}
    H8 -->|No| M
    H8 -->|Yes| H9[Set is_active = FALSE]
    H9 --> H10[Update Database Soft Delete]
    H10 --> H11[Log Activity]
    H11 --> H12[Show Success]
    H12 --> M
    
    E --> E1[Query All Users]
    E1 --> E2[Display Table with Colors]
    E2 --> E3{Show Role Colors?}
    E3 -->|Superadmin| E4[Bright Magenta]
    E3 -->|Admin| E5[Bright Cyan]
    E3 -->|Store Manager| E6[Bright Yellow]
    E3 -->|Sales Associate| E7[Bright Green]
    E4 --> M
    E5 --> M
    E6 --> M
    E7 --> M
    
    C --> M
    L --> M
    
    style A fill:#e1f5ff
    style M fill:#e1ffe1
    style C fill:#ffe1e1
    style F20 fill:#e1ffe1
    style I14 fill:#e1ffe1
    style J12 fill:#e1ffe1
    style K9 fill:#e1ffe1
    style H12 fill:#e1ffe1
```

**User Management Features (From Your Actual Code):**

**Menu Options (7 total):**
1. 👥 **View All Users** - Display all users with role colors
2. ➕ **Create New User** - Add new system user (permission checked)
3. ✏️ **Update User** - Modify email, name, role (permission checked)
4. 🗑️ **Delete User** - Soft delete (set is_active = FALSE)
5. 🔑 **Reset Password** - Generate new password, clear failed attempts
6. 🔓 **Activate/Deactivate Account** - Toggle is_active status
7. 🔑 **Unlock Account** - Clear failed logins and unlock

**Permission Checks:**
- ✅ Only **Admin** and **Superadmin** can access User Management
- ✅ Cannot create/manage users with higher or equal role
- ✅ Cannot delete yourself
- ✅ All actions logged to activity_logs

**Password Requirements:**
- ✅ Minimum 8 characters
- ✅ At least 1 uppercase letter
- ✅ At least 1 number
- ✅ At least 1 special character (!@#$%^&*)
- ✅ SHA-256 hashing (never plain text)

**User Roles:**
1. **Superadmin** (Highest) - Full system access
2. **Admin** - User + Customer + Inventory + Sales + Reports
3. **Store Manager** - Customer + Inventory + Sales + Reports
4. **Sales Associate** (Lowest) - Sales + View Products

**Account States:**
- 🟢 **Active** (`is_active = TRUE`) - Can login
- 🔴 **Inactive** (`is_active = FALSE`) - Cannot login
- 🔒 **Locked** (`account_locked_until` set) - Temporarily locked after 5 failed attempts
- 🔓 **Unlocked** - Manual unlock clears failed attempts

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
