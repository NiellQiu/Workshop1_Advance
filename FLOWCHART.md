# 📊 System Flow Charts - Designer Retail Management System

## Table of Contents
- [1. System Overview Flow](#1-system-overview-flow)
- [2. Authentication Flow](#2-authentication-flow)
- [3. Sales Processing Flow](#3-sales-processing-flow)
- [4. Customer Management Flow](#4-customer-management-flow)
- [5. Inventory Management Flow](#5-inventory-management-flow)
- [6. AI Analytics Flow](#6-ai-analytics-flow)

---

## 1. System Overview Flow

```mermaid
flowchart TD
    A[System Start] --> B[Load Configuration]
    B --> C[Connect to MySQL Database]
    C --> D{Connection Success?}
    D -->|No| E[Show Error & Exit]
    D -->|Yes| F[Initialize Logger]
    F --> G[Show Login Screen]
    G --> H[User Login]
    H --> I{Authentication Valid?}
    I -->|No| J{Attempts < 3?}
    J -->|Yes| G
    J -->|No| K[Account Locked]
    I -->|Yes| L[Determine User Role]
    L --> M{User Role?}
    M -->|Superadmin| N[Superadmin Menu]
    M -->|Admin| O[Admin Menu]
    M -->|Store Manager| P[Store Manager Menu]
    M -->|Sales Associate| Q[Sales Associate Menu]
    N --> R[Process User Selection]
    O --> R
    P --> R
    Q --> R
    R --> S{Logout?}
    S -->|No| R
    S -->|Yes| T[Log Activity & Exit]
```

---

## 2. Authentication Flow

```mermaid
flowchart TD
    A[Login Screen] --> B[Enter Username]
    B --> C[Enter Password]
    C --> D[Hash Password SHA-256]
    D --> E{Check Account Locked?}
    E -->|Yes| F[Show Error: Account Locked]
    F --> G[Display Unlock Time]
    E -->|No| H[Query Database]
    H --> I{User Exists?}
    I -->|No| J[Log Failed Attempt]
    J --> K[Increment Failed Count]
    K --> L{Failed >= 3?}
    L -->|Yes| M[Lock Account for 15 min]
    L -->|No| N[Show Error: Invalid Credentials]
    I -->|Yes| O{Password Match?}
    O -->|No| J
    O -->|Yes| P[Reset Failed Attempts]
    P --> Q[Update Last Login]
    Q --> R[Create Session]
    R --> S[Log Login Success]
    S --> T[Load User Profile]
    T --> U[Show Main Menu]
```

---

## 3. Sales Processing Flow

```mermaid
flowchart TD
    A[Sales Menu] --> B{Select Action}
    B -->|1| C[Add Item to Cart]
    B -->|2| D[View Cart]
    B -->|3| E[Apply Discount]
    B -->|9| F[Checkout]
    
    C --> C1[Enter Product ID/Barcode]
    C1 --> C2{Product Exists?}
    C2 -->|No| C3[Show Error]
    C2 -->|Yes| C4{Stock Available?}
    C4 -->|No| C5[Show Out of Stock]
    C4 -->|Yes| C6[Enter Quantity]
    C6 --> C7{Quantity <= Stock?}
    C7 -->|No| C8[Show Insufficient Stock]
    C7 -->|Yes| C9[Add to Cart]
    C9 --> C10[Calculate Totals]
    C10 --> B
    
    E --> E1{Discount Type?}
    E1 -->|Percentage| E2[Enter Percentage]
    E1 -->|Fixed| E3[Enter Amount]
    E1 -->|Coupon| E4[Enter Coupon Code]
    E2 --> E5[Validate Discount]
    E3 --> E5
    E4 --> E6{Coupon Valid?}
    E6 -->|No| E7[Show Error]
    E6 -->|Yes| E5
    E5 --> E8[Apply Discount]
    E8 --> E9[Recalculate Totals]
    E9 --> B
    
    F --> F1{Cart Empty?}
    F1 -->|Yes| F2[Show Error]
    F1 -->|No| F3[Select Customer Type]
    F3 --> F4{Customer Type?}
    F4 -->|Existing| F5[Select Customer ID]
    F4 -->|New| F6[Quick Registration]
    F4 -->|Walk-in Member| F7[Enter Basic Info]
    F4 -->|Guest| F8[No Customer Data]
    F5 --> F9[Select Payment Method]
    F6 --> F9
    F7 --> F9
    F8 --> F9
    F9 --> F10[Enter Payment Amount]
    F10 --> F11{Amount >= Total?}
    F11 -->|No| F12[Show Insufficient Payment]
    F11 -->|Yes| F13[Begin Transaction]
    F13 --> F14[Create Sale Record]
    F14 --> F15[Insert Sale Items]
    F15 --> F16[Update Stock Quantities]
    F16 --> F17[Calculate Loyalty Points]
    F17 --> F18{Customer Registered?}
    F18 -->|Yes| F19[Update Customer Total]
    F18 -->|No| F20[Skip Customer Update]
    F19 --> F21[Update Customer Segment]
    F20 --> F22[Commit Transaction]
    F21 --> F22
    F22 --> F23[Generate Receipt]
    F23 --> F24[Clear Cart]
    F24 --> F25[Show Success Message]
```

---

## 4. Customer Management Flow

```mermaid
flowchart TD
    A[Customer Menu] --> B{Select Action}
    B -->|1| C[View All Customers]
    B -->|2| D[Add New Customer]
    B -->|3| E[Update Customer]
    B -->|4| F[Search Customer]
    B -->|5| G[View Purchase History]
    B -->|6| H[Update Segments]
    
    C --> C1[Query All Customers]
    C1 --> C2[Display with Segments]
    C2 --> C3{Show Colors?}
    C3 -->|VIP| C4[Bright Magenta]
    C3 -->|Premium| C5[Bright Cyan]
    C3 -->|Regular| C6[Bright Green]
    C3 -->|New| C7[Bright Yellow]
    C3 -->|At-Risk| C8[Bright Red]
    
    D --> D1[Enter Customer Name]
    D1 --> D2[Enter Email]
    D2 --> D3{Email Valid?}
    D3 -->|No| D4[Show Error]
    D3 -->|Yes| D5{Email Exists?}
    D5 -->|Yes| D6[Show Duplicate Error]
    D5 -->|No| D7[Enter Phone]
    D7 --> D8[Enter Address]
    D8 --> D9[Insert to Database]
    D9 --> D10[Set Segment = New]
    D10 --> D11[Log Activity]
    D11 --> D12[Show Success]
    
    H --> H1[Query All Customers]
    H1 --> H2[For Each Customer]
    H2 --> H3{Calculate Total Purchases}
    H3 --> H4{Total >= $20,000?}
    H4 -->|Yes| H5[Set Segment = VIP]
    H4 -->|No| H6{Total >= $5,000?}
    H6 -->|Yes| H7[Set Segment = Premium]
    H6 -->|No| H8{Total >= $500?}
    H8 -->|Yes| H9[Set Segment = Regular]
    H8 -->|No| H10{Days Since Purchase > 90?}
    H10 -->|Yes| H11[Set Segment = At-Risk]
    H10 -->|No| H12[Set Segment = New]
    H5 --> H13[Update Database]
    H7 --> H13
    H9 --> H13
    H11 --> H13
    H12 --> H13
    H13 --> H14[Next Customer]
    H14 --> H2
```

---

## 5. Inventory Management Flow

```mermaid
flowchart TD
    A[Inventory Menu] --> B{Select Action}
    B -->|1| C[View All Products]
    B -->|2| D[Add Product]
    B -->|3| E[Update Product]
    B -->|4| F[Restock Product]
    B -->|5| G[Low Stock Alert]
    B -->|6| H[Search Product]
    
    D --> D1[Enter Barcode]
    D1 --> D2{Barcode Exists?}
    D2 -->|Yes| D3[Show Duplicate Error]
    D2 -->|No| D4[Enter Product Name]
    D4 --> D5[Select Category]
    D5 --> D6[Enter Price]
    D6 --> D7{Price Valid?}
    D7 -->|No| D8[Show Error]
    D7 -->|Yes| D9[Enter Cost]
    D9 --> D10{Cost <= Price?}
    D10 -->|No| D11[Show Warning]
    D10 -->|Yes| D12[Enter Initial Stock]
    D12 --> D13{Stock >= 0?}
    D13 -->|No| D14[Show Error]
    D13 -->|Yes| D15[Enter Reorder Level]
    D15 --> D16[Select Supplier]
    D16 --> D17[Insert Product]
    D17 --> D18[Log Transaction]
    D18 --> D19[Show Success]
    
    F --> F1[Select Product]
    F1 --> F2[Enter Quantity to Add]
    F2 --> F3{Quantity > 0?}
    F3 -->|No| F4[Show Error]
    F3 -->|Yes| F5[Calculate New Stock]
    F5 --> F6[Update Product Stock]
    F6 --> F7[Insert Inventory Transaction]
    F7 --> F8[Log Activity]
    F8 --> F9[Show Success]
    
    G --> G1[Query Low Stock View]
    G1 --> G2{Stock <= Reorder Level?}
    G2 -->|Yes| G3[Add to Alert List]
    G2 -->|No| G4[Skip Product]
    G3 --> G5{Stock = 0?}
    G5 -->|Yes| G6[Show OUT in Red]
    G5 -->|No| G7[Show LOW in Yellow]
    G6 --> G8[Display Product Info]
    G7 --> G8
    G8 --> G9[Calculate Units Needed]
    G9 --> G10[Show Reorder Recommendation]
```

---

## 6. AI Analytics Flow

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
    
    C2 --> C6[Query Customer Patterns View]
    C6 --> C7[Get Purchase History]
    C7 --> C8[Find Similar Customers]
    C8 --> C9[Get Their Purchases]
    C9 --> C10[Filter Already Bought]
    C10 --> C11[Rank by Frequency]
    C11 --> C12[Display Top 5]
    
    C3 --> C13[Set Time Window 7-90 days]
    C13 --> C14[Calculate Sales Velocity]
    C14 --> C15[Rank by Units Sold]
    C15 --> C16[Display Trending Products]
    
    D --> D1{Forecast Type?}
    D1 -->|Single Product| D2[Select Product]
    D1 -->|All Products| D3[Scan All Active Products]
    D1 -->|Critical Alerts| D4[Filter Critical Only]
    
    D2 --> D5[Load 90 Days Sales History]
    D5 --> D6[Calculate Moving Average]
    D6 --> D7[Calculate EMA]
    D7 --> D8[Predict 7-Day Demand]
    D8 --> D9[Predict 30-Day Demand]
    D9 --> D10{Current Stock < 7-Day Demand?}
    D10 -->|Yes| D11[Urgency = CRITICAL]
    D10 -->|No| D12{Current Stock < 30-Day Demand?}
    D12 -->|Yes| D13[Urgency = HIGH]
    D12 -->|No| D14[Urgency = MEDIUM/LOW]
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
```

---

## 7. Reporting Flow

```mermaid
flowchart TD
    A[Reporting Menu] --> B{Select Report Type}
    B -->|1| C[Sales Summary]
    B -->|2| D[Inventory Status]
    B -->|3| E[Low Stock Report]
    B -->|4| F[Employee Performance]
    B -->|5| G[Daily Sales]
    B -->|6| H[Monthly Sales]
    
    C --> C1[Enter Start Date]
    C1 --> C2[Enter End Date]
    C2 --> C3{Date Valid?}
    C3 -->|No| C4[Show Error]
    C3 -->|Yes| C5[Query Sales in Range]
    C5 --> C6[Calculate Total Revenue]
    C6 --> C7[Calculate Total Discounts]
    C7 --> C8[Calculate Total Tax]
    C8 --> C9[Count Transactions]
    C9 --> C10[Group by Payment Method]
    C10 --> C11[Format Currency]
    C11 --> C12[Display Report]
    C12 --> C13{Export to CSV?}
    C13 -->|Yes| C14[Generate CSV File]
    C13 -->|No| C15[Return to Menu]
    
    H --> H1[Select Month 1-12]
    H1 --> H2[Select Year]
    H2 --> H3{Valid Month/Year?}
    H3 -->|No| H4[Show Error]
    H3 -->|Yes| H5[Calculate Date Range]
    H5 --> H6[Query Monthly Sales]
    H6 --> H7[Group by Day]
    H7 --> H8[Calculate Daily Totals]
    H8 --> H9[Calculate Month Summary]
    H9 --> H10[Calculate Growth vs Previous]
    H10 --> H11[Display Monthly Report]
```

---

## 8. User Management Flow (Admin Only)

```mermaid
flowchart TD
    A[User Management Menu] --> B{Check Permission}
    B -->|Not Admin| C[Access Denied]
    B -->|Admin/Superadmin| D{Select Action}
    D -->|1| E[Create User]
    D -->|2| F[Update User]
    D -->|3| G[Delete User]
    D -->|4| H[Reset Password]
    
    E --> E1[Enter Username]
    E1 --> E2{Username Valid Format?}
    E2 -->|No| E3[Show Error]
    E2 -->|Yes| E4{Username Exists?}
    E4 -->|Yes| E5[Show Duplicate Error]
    E4 -->|No| E6[Enter Password]
    E6 --> E7{Password Strong?}
    E7 -->|No| E8[Show Requirements]
    E7 -->|Yes| E9[Hash Password SHA-256]
    E9 --> E10[Enter Email]
    E10 --> E11[Enter Full Name]
    E11 --> E12[Select Role]
    E12 --> E13{Check Permission Level}
    E13 -->|Cannot Create Higher Role| E14[Show Error]
    E13 -->|Allowed| E15[Insert User]
    E15 --> E16[Log Activity]
    E16 --> E17[Show Success]
    
    H --> H1[Select User]
    H1 --> H2[Generate New Password]
    H2 --> H3[Hash Password]
    H3 --> H4[Update Database]
    H4 --> H5[Reset Failed Attempts]
    H5 --> H6[Unlock Account]
    H6 --> H7[Send New Password to Admin]
    H7 --> H8[Log Password Reset]
```

---

## Data Flow Summary

### Input Sources
- 👤 **User Input** → Manual data entry via console
- 🗄️ **Database Queries** → MySQL result sets
- ⚙️ **Configuration Files** → config.ini
- 📊 **AI Calculations** → Historical data analysis

### Processing
- 🔐 **Authentication Layer** → SHA-256 hashing, session management
- 💼 **Business Logic Layer** → Validation, calculations, rules
- 🧠 **AI Engine** → Forecasting, recommendations, analytics
- 🗃️ **Data Access Layer** → Prepared statements, transactions

### Output Destinations
- 🖥️ **Console Display** → Colored, centered UI
- 🗄️ **Database Storage** → Persistent data
- 📄 **Log Files** → System logs, activity logs
- 📊 **Reports** → CSV exports, console reports
- 🧾 **Receipts** → Transaction receipts

---

## Error Handling Flow

```mermaid
flowchart TD
    A[Operation Start] --> B{Try Operation}
    B -->|Success| C[Commit Changes]
    B -->|Exception| D{Exception Type?}
    D -->|SQL Error| E[Rollback Transaction]
    D -->|Validation Error| F[Show User-Friendly Error]
    D -->|Permission Error| G[Show Access Denied]
    D -->|System Error| H[Log to File]
    E --> I[Log Detailed Error]
    F --> J[Return to Previous Menu]
    G --> J
    H --> K[Show Generic Error Message]
    K --> J
    C --> L[Log Success]
    L --> M[Show Success Message]
```

---

**Legend:**
- 🟢 Green paths = Success flow
- 🔴 Red paths = Error flow
- 🟡 Yellow paths = Validation checks
- 🔵 Blue paths = Data flow

**Note:** All flows include:
- ✅ Input validation
- ✅ Error handling
- ✅ Activity logging
- ✅ Transaction management (where applicable)
- ✅ User feedback (colored messages)
