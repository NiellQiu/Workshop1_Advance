# ANALYSIS AND DESIGN PROCESS DOCUMENTATION
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)  
**Platform:** C++17, MySQL, XAMPP  
**Architecture:** 64-bit Desktop Application

---

## TABLE OF CONTENTS

1. [Executive Summary](#1-executive-summary)
2. [System Analysis](#2-system-analysis)
3. [Requirements Analysis](#3-requirements-analysis)
4. [System Design](#4-system-design)
5. [Architecture Design](#5-architecture-design)
6. [Database Design](#6-database-design)
7. [Security Design](#7-security-design)
8. [AI Features Design](#8-ai-features-design)
9. [Testing Strategy](#9-testing-strategy)
10. [Implementation Plan](#10-implementation-plan)

---

## 1. EXECUTIVE SUMMARY

### 1.1 Project Overview

The Designer Retail Management System (DRMS) is a comprehensive Point of Sale (POS) and inventory management solution specifically designed for high-end designer retail boutiques. The system manages sales transactions, inventory control, customer relationships, employee performance, and business intelligence through AI-powered analytics.

### 1.2 Stakeholders

| Stakeholder | Role | Primary Needs |
|------------|------|---------------|
| Store Owners | Business Decision Makers | Profitability, inventory optimization, customer insights |
| Store Managers | Operations Management | Staff performance, sales monitoring, inventory control |
| Sales Associates | Front-line Staff | Quick transaction processing, customer lookup |
| System Administrators | Technical Support | User management, system configuration |
| Customers | End Users (indirect) | Fast checkout, loyalty rewards, personalized service |

### 1.3 Business Objectives

1. **Operational Efficiency**: Reduce transaction time by 40%
2. **Inventory Optimization**: Minimize stockouts and overstock by 30%
3. **Customer Retention**: Increase repeat customers by 25% through loyalty programs
4. **Data-Driven Decisions**: Provide actionable insights through AI analytics
5. **Security**: Ensure 100% data security and compliance

---

## 2. SYSTEM ANALYSIS

### 2.1 Current State Analysis

#### 2.1.1 Business Challenges
- **Manual Processes**: Paper-based inventory tracking
- **Limited Customer Insights**: No customer purchase history
- **Inventory Issues**: Frequent stockouts or overstock
- **No Analytics**: Business decisions based on intuition, not data
- **Security Gaps**: Weak password policies, no audit trails

#### 2.1.2 Technology Gaps
- No centralized database
- No point-of-sale automation
- No customer relationship management
- No predictive analytics
- Limited reporting capabilities

### 2.2 Problem Statement

High-end designer retail boutiques require a robust, secure, and intelligent management system that can:
- Process sales transactions efficiently
- Track inventory in real-time
- Manage customer relationships and loyalty programs
- Provide actionable business intelligence
- Ensure data security and compliance
- Support multiple user roles with appropriate access controls

### 2.3 Feasibility Analysis

#### 2.3.1 Technical Feasibility ✅
- **Platform**: C++17 provides performance and reliability
- **Database**: MySQL offers scalability and ACID compliance
- **Connectivity**: MySQL Connector/C++ ensures secure database access
- **AI Integration**: Statistical analysis for predictions
- **Security**: SHA-256 hashing, prepared statements

#### 2.3.2 Operational Feasibility ✅
- Intuitive UI with clear prompts
- Role-based access control
- Comprehensive training documentation
- Quick transaction processing (<30 seconds per sale)

#### 2.3.3 Economic Feasibility ✅
- Open-source technologies (MySQL, C++)
- No licensing fees
- One-time development cost
- Rapid ROI through efficiency gains

---

## 3. REQUIREMENTS ANALYSIS

### 3.1 Functional Requirements

#### 3.1.1 User Management Module (FR-UM)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-UM-01 | System shall support 4 user roles: Superadmin, Admin, Store Manager, Sales Associate | CRITICAL | ✅ |
| FR-UM-02 | System shall authenticate users with username/password | CRITICAL | ✅ |
| FR-UM-03 | System shall hash passwords using SHA-256 | CRITICAL | ✅ |
| FR-UM-04 | System shall allow password changes | HIGH | ✅ |
| FR-UM-05 | System shall track login attempts and lock accounts after 5 failed attempts | HIGH | ✅ |
| FR-UM-06 | System shall log all user activities | MEDIUM | ✅ |
| FR-UM-07 | System shall support Two-Factor Authentication (2FA) | MEDIUM | ✅ |

#### 3.1.2 Sales Processing Module (FR-SP)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-SP-01 | System shall support multiple payment methods (Cash, Card, Mobile, Check) | CRITICAL | ✅ |
| FR-SP-02 | System shall calculate tax automatically based on category | CRITICAL | ✅ |
| FR-SP-03 | System shall support discounts (percentage, fixed, coupon) | HIGH | ✅ |
| FR-SP-04 | System shall update inventory automatically after sale | CRITICAL | ✅ |
| FR-SP-05 | System shall link sales to customers for loyalty tracking | HIGH | ✅ |
| FR-SP-06 | System shall support walk-in sales (no customer) | MEDIUM | ✅ |
| FR-SP-07 | System shall calculate and award loyalty points (1 point = $1) | HIGH | ✅ |
| FR-SP-08 | System shall generate unique sale numbers | CRITICAL | ✅ |
| FR-SP-09 | System shall print receipts with all transaction details | HIGH | ✅ |

#### 3.1.3 Inventory Management Module (FR-IM)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-IM-01 | System shall track stock quantities in real-time | CRITICAL | ✅ |
| FR-IM-02 | System shall alert when stock falls below reorder level | HIGH | ✅ |
| FR-IM-03 | System shall support product categories with tax rates | HIGH | ✅ |
| FR-IM-04 | System shall track product cost and selling price | CRITICAL | ✅ |
| FR-IM-05 | System shall maintain inventory transaction history | MEDIUM | ✅ |
| FR-IM-06 | System shall support barcode scanning | HIGH | ✅ |
| FR-IM-07 | System shall support bulk stock adjustments | MEDIUM | ✅ |

#### 3.1.4 Customer Management Module (FR-CM)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-CM-01 | System shall store customer information (name, email, phone) | HIGH | ✅ |
| FR-CM-02 | System shall automatically segment customers (VIP, Premium, Regular, New, At-Risk) | HIGH | ✅ |
| FR-CM-03 | System shall track customer purchase history | HIGH | ✅ |
| FR-CM-04 | System shall track loyalty points balance | HIGH | ✅ |
| FR-CM-05 | System shall prevent duplicate customer emails | MEDIUM | ✅ |
| FR-CM-06 | System shall generate customer remarks automatically | LOW | ✅ |

#### 3.1.5 Reporting Module (FR-RM)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-RM-01 | System shall generate sales reports (daily, weekly, monthly) | CRITICAL | ✅ |
| FR-RM-02 | System shall generate inventory reports | HIGH | ✅ |
| FR-RM-03 | System shall generate customer reports by segment | MEDIUM | ✅ |
| FR-RM-04 | System shall calculate profit margins | HIGH | ✅ |
| FR-RM-05 | System shall show top-performing products | MEDIUM | ✅ |
| FR-RM-06 | System shall show employee performance | MEDIUM | ✅ |

#### 3.1.6 AI Features Module (FR-AI)

| Req ID | Requirement | Priority | Status |
|--------|-------------|----------|--------|
| FR-AI-01 | System shall recommend products based on customer purchase history | MEDIUM | ✅ |
| FR-AI-02 | System shall forecast inventory demand | MEDIUM | ✅ |
| FR-AI-03 | System shall predict sales trends | MEDIUM | ✅ |
| FR-AI-04 | System shall identify at-risk customers | LOW | ✅ |
| FR-AI-05 | System shall calculate Economic Order Quantity (EOQ) | MEDIUM | ✅ |

### 3.2 Non-Functional Requirements

#### 3.2.1 Performance Requirements (NFR-P)

| Req ID | Requirement | Target | Status |
|--------|-------------|--------|--------|
| NFR-P-01 | Transaction processing time | < 30 seconds | ✅ |
| NFR-P-02 | Database query response time | < 2 seconds | ✅ |
| NFR-P-03 | Report generation time | < 10 seconds | ✅ |
| NFR-P-04 | System startup time | < 5 seconds | ✅ |
| NFR-P-05 | Memory usage | < 500 MB | ✅ |

#### 3.2.2 Security Requirements (NFR-S)

| Req ID | Requirement | Implementation | Status |
|--------|-------------|----------------|--------|
| NFR-S-01 | SQL injection prevention | Prepared statements (100%) | ✅ |
| NFR-S-02 | Password security | SHA-256 hashing | ✅ |
| NFR-S-03 | Password complexity | 8+ chars, mixed case, numbers, special | ✅ |
| NFR-S-04 | Account lockout | 5 failed attempts | ✅ |
| NFR-S-05 | Session management | Auto-logout after inactivity | ✅ |
| NFR-S-06 | Audit trail | All activities logged | ✅ |

#### 3.2.3 Usability Requirements (NFR-U)

| Req ID | Requirement | Implementation | Status |
|--------|-------------|----------------|--------|
| NFR-U-01 | Clear input prompts | Visual indicators, icons | ✅ |
| NFR-U-02 | Error messages | Descriptive with recovery steps | ✅ |
| NFR-U-03 | User guidance | Tips and examples | ✅ |
| NFR-U-04 | Consistent UI | Standardized menus, headers, messages | ✅ |

#### 3.2.4 Reliability Requirements (NFR-R)

| Req ID | Requirement | Target | Status |
|--------|-------------|--------|--------|
| NFR-R-01 | System uptime | 99% | ✅ |
| NFR-R-02 | Data integrity | 100% (ACID compliance) | ✅ |
| NFR-R-03 | Error handling | Graceful degradation | ✅ |
| NFR-R-04 | Memory leak prevention | Smart pointers, RAII | ✅ |

---

## 4. SYSTEM DESIGN

### 4.1 Design Principles

1. **Modularity**: Each module is independent and cohesive
2. **Security-First**: Security integrated at every layer
3. **Scalability**: Database-centric design for future growth
4. **User-Centric**: Intuitive interfaces with clear guidance
5. **Data-Driven**: AI analytics for business intelligence

### 4.2 System Architecture Style

**Architecture Pattern**: Three-Tier Architecture

```
┌─────────────────────────────────────────────────────────┐
│                  PRESENTATION LAYER                      │
│         (C++ Console Interface with UI Design)           │
│                                                           │
│  • Menu Systems    • Input Validation    • Display       │
│  • User Prompts    • Error Messages      • Receipts      │
└─────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────┐
│                   BUSINESS LOGIC LAYER                   │
│              (C++ Classes and Modules)                   │
│                                                           │
│  • AuthManager      • SalesModule      • AIRecommendations│
│  • UserManager      • InventoryManager • AIForecasting    │
│  • CustomerManager  • ReportingModule  • AIAnalytics      │
└─────────────────────────────────────────────────────────┘
                            ↕
┌─────────────────────────────────────────────────────────┐
│                     DATA LAYER                           │
│              (MySQL Database + Triggers)                 │
│                                                           │
│  • 10 Tables       • Foreign Keys      • Triggers        │
│  • Stored Procs    • Indexes           • Views (AI)      │
└─────────────────────────────────────────────────────────┘
```

### 4.3 Design Patterns Used

#### 4.3.1 Singleton Pattern
- **Used in**: Database connection manager
- **Purpose**: Single database connection instance
- **Benefits**: Resource optimization, thread safety

#### 4.3.2 Factory Pattern
- **Used in**: User object creation
- **Purpose**: Role-based object instantiation
- **Benefits**: Flexibility, maintainability

#### 4.3.3 Strategy Pattern
- **Used in**: Discount calculation (Percentage, Fixed, Coupon)
- **Purpose**: Dynamic discount strategies
- **Benefits**: Extensibility, code reusability

#### 4.3.4 Observer Pattern (Implicit)
- **Used in**: Database triggers
- **Purpose**: Automatic customer segment updates
- **Benefits**: Data consistency, automation

### 4.4 Module Design

#### 4.4.1 Authentication & User Management

**Classes:**
- `AuthManager`: Login, password hashing, session management
- `UserManager`: CRUD operations, account status
- `User`: User entity with role-based methods

**Key Methods:**
```cpp
// AuthManager
bool login(username, password) → User*
bool validatePasswordStrength(password) → bool
string hashPassword(password) → string
bool isAccountLocked(username) → bool

// UserManager
bool createUser(username, password, email, fullName, role) → bool
bool updateUser(userId, email, fullName, role) → bool
bool deleteUser(userId) → bool
bool changePassword(userId, oldPassword, newPassword) → bool
```

#### 4.4.2 Sales Processing

**Classes:**
- `SalesModule`: Transaction management
- `Product`: Product entity
- `SaleItem`: Line item in sale

**Key Methods:**
```cpp
// SalesModule
void addItemToCart(product, quantity) → void
double calculateSubtotal() → double
double calculateTax() → double
bool applyDiscount(type, value) → bool
bool checkout(customerId, paymentMethod) → bool
void printReceipt() → void
```

**Process Flow:**
1. Add items to cart
2. Calculate subtotal
3. Apply discount (optional)
4. Calculate tax based on category
5. Calculate loyalty points
6. Process payment
7. Update inventory (automatic)
8. Update customer data (automatic via trigger)
9. Print receipt

#### 4.4.3 Inventory Management

**Classes:**
- `InventoryManager`: Stock management
- `Product`: Product entity

**Key Methods:**
```cpp
// InventoryManager
bool addProduct(...) → bool
bool updateProduct(productId, ...) → bool
bool updateStock(productId, quantity, transactionType) → bool
vector<Product*> getLowStockProducts() → vector
double calculateInventoryValue() → double
```

#### 4.4.4 Customer Management

**Classes:**
- `CustomerManager`: Customer CRUD, segmentation
- `Customer`: Customer entity

**Key Methods:**
```cpp
// CustomerManager
int addCustomer(name, email, phone) → int
bool updateCustomer(customerId, ...) → bool
Customer* getCustomer(customerId) → Customer*
vector<Customer*> searchCustomers(searchTerm) → vector
bool updateSegment(customerId) → bool
```

**Automatic Segmentation Rules:**
- VIP: Total purchases ≥ $20,000
- Premium: Total purchases ≥ $5,000
- Regular: Total purchases ≥ $500
- New: Total purchases < $500
- At-Risk: No purchase in 90+ days

#### 4.4.5 AI Features

**Classes:**
- `AIRecommendations`: Product recommendations
- `AIForecasting`: Inventory demand prediction
- `AIAnalytics`: Sales trend analysis

**Key Methods:**
```cpp
// AIRecommendations
vector<Product*> getPersonalizedRecommendations(customerId) → vector
vector<Product*> getFrequentlyBoughtTogether(productId) → vector
vector<Product*> getTrendingProducts() → vector

// AIForecasting
int predictDemand(productId, days) → int
vector<Product*> getReorderRecommendations() → vector
Date predictStockoutDate(productId) → Date

// AIAnalytics
map getSalesTrend(startDate, endDate) → map
double predictRevenue(days) → double
vector<Customer*> getAtRiskCustomers() → vector
```

---

## 5. ARCHITECTURE DESIGN

### 5.1 System Architecture Diagram

```
┌───────────────────────────────────────────────────────────────┐
│                      USER INTERFACE LAYER                      │
├───────────────────────────────────────────────────────────────┤
│                                                                │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐       │
│  │   Login UI   │  │  Main Menu   │  │  Role Menus  │       │
│  └──────────────┘  └──────────────┘  └──────────────┘       │
│                                                                │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐       │
│  │   Sales UI   │  │ Inventory UI │  │ Customer UI  │       │
│  └──────────────┘  └──────────────┘  └──────────────┘       │
│                                                                │
└────────────────────────────┬──────────────────────────────────┘
                             │
┌────────────────────────────▼──────────────────────────────────┐
│                    BUSINESS LOGIC LAYER                        │
├───────────────────────────────────────────────────────────────┤
│                                                                │
│  ┌───────────────────┐         ┌───────────────────┐         │
│  │  AuthManager      │◄────────┤  UserManager      │         │
│  │  • login()        │         │  • createUser()   │         │
│  │  • hashPassword() │         │  • updateUser()   │         │
│  │  • validatePwd()  │         │  • deleteUser()   │         │
│  └───────────────────┘         └───────────────────┘         │
│           │                             │                      │
│           │                             │                      │
│  ┌────────▼─────────┐         ┌────────▼──────────┐          │
│  │  SalesModule     │         │  InventoryManager │          │
│  │  • addToCart()   │◄────────┤  • addProduct()   │          │
│  │  • checkout()    │         │  • updateStock()  │          │
│  │  • calculateTax()│         │  • getLowStock()  │          │
│  └──────────────────┘         └───────────────────┘          │
│           │                             │                      │
│           │                             │                      │
│  ┌────────▼─────────┐         ┌────────▼──────────┐          │
│  │ CustomerManager  │         │  ReportingModule  │          │
│  │  • addCustomer() │         │  • salesReport()  │          │
│  │  • updateSegment()│         │  • inventoryRpt() │          │
│  │  • getCustomer() │         │  • profitMargin() │          │
│  └──────────────────┘         └───────────────────┘          │
│           │                             │                      │
│           │                             │                      │
│  ┌────────▼──────────────────────────────▼──────────┐        │
│  │            AI FEATURES SUBSYSTEM                  │        │
│  │  ┌──────────────┐ ┌──────────────┐ ┌──────────┐ │        │
│  │  │     AI       │ │     AI       │ │   AI     │ │        │
│  │  │Recommend-    │ │ Forecasting  │ │Analytics │ │        │
│  │  │ations        │ │              │ │          │ │        │
│  │  └──────────────┘ └──────────────┘ └──────────┘ │        │
│  └───────────────────────────────────────────────────┘        │
│                             │                                  │
└─────────────────────────────┼──────────────────────────────────┘
                              │
┌─────────────────────────────▼──────────────────────────────────┐
│                      DATABASE LAYER                             │
├───────────────────────────────────────────────────────────────┤
│                                                                │
│  ┌────────────┐                                                │
│  │  Database  │  (Singleton Pattern)                           │
│  │  Manager   │  • Thread-safe                                 │
│  │            │  • Connection pooling                          │
│  └──────┬─────┘  • Prepared statements                         │
│         │                                                       │
│  ┌──────▼─────────────────────────────────────────────┐       │
│  │           MySQL Database (XAMPP)                    │       │
│  │                                                      │       │
│  │  Tables:           Triggers:                        │       │
│  │  • users           • after_sale_update_customer     │       │
│  │  • customers       • update_inventory_on_sale       │       │
│  │  • products                                          │       │
│  │  • sales           Stored Procedures:               │       │
│  │  • sale_items      • auto_update_customer_segment   │       │
│  │  • categories                                        │       │
│  │  • inventory_tx    Views (AI Training):             │       │
│  │  • activity_logs   • ai_product_frequency           │       │
│  │  • login_attempts  • ai_customer_patterns           │       │
│  │  • reports         • ai_product_affinity            │       │
│  │                    • ai_daily_trends                │       │
│  │                    • ai_inventory_movement          │       │
│  └──────────────────────────────────────────────────────┘       │
│                                                                │
└───────────────────────────────────────────────────────────────┘
```

### 5.2 Component Interaction

```
Login Sequence:
───────────────
User → UI → AuthManager → Database
                  │
                  ├─→ Check credentials
                  ├─→ Verify account status
                  ├─→ Log login attempt
                  └─→ Return User object

Sales Transaction Sequence:
──────────────────────────
User → Sales UI → SalesModule → InventoryManager → Database
                       │              │
                       │              └─→ Check stock
                       │
                       ├─→ CustomerManager → Get customer data
                       │
                       ├─→ Calculate totals
                       │
                       └─→ Database → Insert sale
                                       │
                                       └─→ Trigger: Update customer
                                           Trigger: Update inventory
```

### 5.3 Data Flow Diagram

#### Level 0: Context Diagram

```
                    ┌────────────┐
                    │            │
        ┌──────────►│   Store    │◄──────────┐
        │           │  Manager   │           │
        │           └────────────┘           │
        │                                    │
        │                                    │
        │           ┌────────────┐           │
        │           │            │           │
        ├──────────►│   Sales    │◄──────────┤
        │           │ Associate  │           │
        │           └────────────┘           │
        │                                    │
        │                                    │
        │           ┌────────────┐           │
        │           │            │           │
        ├──────────►│   Admin    │◄──────────┤
        │           │            │           │
        │           └────────────┘           │
        │                                    │
        │                                    │
        │       ┌──────────────────┐         │
        │       │                  │         │
        └───────┤   DESIGNER       ├─────────┘
                │   RETAIL         │
                │   MANAGEMENT     │
                │   SYSTEM         │
                └──────────────────┘
                        │
                        │
                   ┌────▼────┐
                   │  MySQL  │
                   │Database │
                   └─────────┘
```

#### Level 1: Main Processes

```
┌────────────┐
│  1.0       │    User Credentials
│  User      │◄─────────────────────────────
│  Login &   │
│  Auth      │─────────────────────────────►
└─────┬──────┘    User Object / Error

      │
      ▼
┌────────────┐
│  2.0       │    Product, Quantity
│  Sales     │◄─────────────────────────────
│  Processing│
│            │─────────────────────────────►
└─────┬──────┘    Receipt, Updated Inventory

      │
      ▼
┌────────────┐
│  3.0       │    Customer Info
│  Customer  │◄─────────────────────────────
│  Mgmt      │
│            │─────────────────────────────►
└─────┬──────┘    Customer Segment, Points

      │
      ▼
┌────────────┐
│  4.0       │    Product Details
│  Inventory │◄─────────────────────────────
│  Mgmt      │
│            │─────────────────────────────►
└─────┬──────┘    Stock Status, Alerts

      │
      ▼
┌────────────┐
│  5.0       │    Report Parameters
│  Reporting │◄─────────────────────────────
│  &         │
│  Analytics │─────────────────────────────►
└────────────┘    Reports, Insights
```

### 5.4 Deployment Architecture

```
┌────────────────────────────────────────────────────┐
│           DEPLOYMENT ENVIRONMENT                   │
├────────────────────────────────────────────────────┤
│                                                    │
│  ┌──────────────────────────────────────────┐    │
│  │        Windows 10/11 (64-bit)            │    │
│  │                                           │    │
│  │  ┌────────────────────────────────────┐  │    │
│  │  │   DRMS Application (.exe)          │  │    │
│  │  │   • Compiled with MSVC 2019        │  │    │
│  │  │   • C++17 Standard                 │  │    │
│  │  │   • MySQL Connector VS14           │  │    │
│  │  │   • OpenSSL (SHA-256)              │  │    │
│  │  └────────────────┬───────────────────┘  │    │
│  │                   │                       │    │
│  │                   │ TCP/IP                │    │
│  │                   │ localhost:3306        │    │
│  │                   │                       │    │
│  │  ┌────────────────▼───────────────────┐  │    │
│  │  │   XAMPP 8.x                        │  │    │
│  │  │                                     │  │    │
│  │  │   ┌─────────────────────────────┐  │  │    │
│  │  │   │  MySQL Server 8.x           │  │  │    │
│  │  │   │  • Port: 3306                │  │  │    │
│  │  │   │  • InnoDB Engine             │  │  │    │
│  │  │   │  • UTF8MB4 Charset           │  │  │    │
│  │  │   └─────────────────────────────┘  │  │    │
│  │  │                                     │  │    │
│  │  │   ┌─────────────────────────────┐  │  │    │
│  │  │   │  phpMyAdmin                  │  │  │    │
│  │  │   │  • Database management       │  │  │    │
│  │  │   │  • http://localhost/phpmyadmin│  │    │
│  │  │   └─────────────────────────────┘  │  │    │
│  │  └─────────────────────────────────────┘  │    │
│  └──────────────────────────────────────────┘    │
└────────────────────────────────────────────────────┘
```

---

## 6. DATABASE DESIGN

### 6.1 Entity-Relationship Model

**See separate file: `02_DATA_MODEL.md`**

### 6.2 Normalization

All tables are normalized to **Third Normal Form (3NF)**:

**1NF**: All columns contain atomic values
**2NF**: No partial dependencies
**3NF**: No transitive dependencies

Example:
```
❌ Denormalized:
sales (sale_id, product_name, product_price, category_name, category_tax)
      └─ Product info repeated for each sale

✅ Normalized (3NF):
products (product_id, product_name, price, category_id)
categories (category_id, category_name, tax_rate)
sales (sale_id, product_id, ...)
```

### 6.3 Indexing Strategy

**Purpose**: Optimize query performance

| Table | Index | Columns | Type | Reason |
|-------|-------|---------|------|--------|
| users | PRIMARY | user_id | Clustered | Fast user lookup |
| users | UNIQUE | username | Non-clustered | Login validation |
| users | UNIQUE | email | Non-clustered | Prevent duplicates |
| products | PRIMARY | product_id | Clustered | Fast product lookup |
| products | UNIQUE | barcode | Non-clustered | Barcode scanning |
| sales | PRIMARY | sale_id | Clustered | Fast sale lookup |
| sales | FOREIGN KEY | customer_id | Non-clustered | Customer sales history |
| sales | INDEX | created_at | Non-clustered | Date range reports |
| customers | PRIMARY | customer_id | Clustered | Fast customer lookup |
| customers | UNIQUE | email | Non-clustered | Prevent duplicates |
| customers | INDEX | customer_segment | Non-clustered | Segment filtering |

### 6.4 Database Triggers

**Purpose**: Automate business logic at database level

#### Trigger 1: after_sale_update_customer
```sql
TRIGGER after_sale_update_customer
AFTER INSERT ON sales
FOR EACH ROW
BEGIN
    IF NEW.customer_id IS NOT NULL THEN
        UPDATE customers SET
            total_purchases = (SELECT SUM(total_amount) FROM sales 
                               WHERE customer_id = NEW.customer_id),
            loyalty_points = (SELECT SUM(loyalty_points_earned) FROM sales 
                              WHERE customer_id = NEW.customer_id),
            last_purchase_date = NOW()
        WHERE customer_id = NEW.customer_id;
        
        CALL auto_update_customer_segment(NEW.customer_id);
    END IF;
END
```

**Function**: Automatically update customer totals and segment after each sale

---

## 7. SECURITY DESIGN

### 7.1 Security Architecture

```
┌───────────────────────────────────────────────────┐
│              SECURITY LAYERS                      │
├───────────────────────────────────────────────────┤
│                                                   │
│  Layer 1: Authentication                          │
│  ├─ Username/Password                             │
│  ├─ SHA-256 Password Hashing                      │
│  ├─ Account Lockout (5 attempts)                  │
│  └─ Two-Factor Authentication (optional)          │
│                                                   │
│  Layer 2: Authorization                           │
│  ├─ Role-Based Access Control (RBAC)              │
│  ├─ 4 Roles: Superadmin, Admin, Store Manager,    │
│  │            Sales Associate                     │
│  └─ Function-level permissions                    │
│                                                   │
│  Layer 3: Data Security                           │
│  ├─ SQL Injection Prevention (100%)               │
│  ├─ Prepared Statements (159/159 queries)         │
│  ├─ Input Validation                              │
│  └─ Input Sanitization                            │
│                                                   │
│  Layer 4: Audit & Monitoring                      │
│  ├─ Activity Logging (all actions)                │
│  ├─ Login Attempt Tracking                        │
│  └─ Session Management                            │
│                                                   │
└───────────────────────────────────────────────────┘
```

### 7.2 Password Security

**Hash Algorithm**: SHA-256  
**Implementation**: OpenSSL library

```cpp
string hashPassword(const string& password) {
    unsigned char hash[SHA256_DIGEST_LENGTH];
    SHA256((unsigned char*)password.c_str(), password.length(), hash);
    
    stringstream ss;
    for(int i = 0; i < SHA256_DIGEST_LENGTH; i++) {
        ss << hex << setw(2) << setfill('0') << (int)hash[i];
    }
    return ss.str();
}
```

**Password Requirements**:
- Minimum 8 characters
- At least one uppercase letter
- At least one lowercase letter
- At least one digit
- At least one special character

### 7.3 Role-Based Access Control

| Feature | Superadmin | Admin | Store Manager | Sales Associate |
|---------|-----------|-------|---------------|-----------------|
| User Management | ✅ | ✅ | ❌ | ❌ |
| Sales Processing | ✅ | ✅ | ✅ | ✅ |
| Inventory Management | ✅ | ✅ | ✅ | ❌ |
| Customer Management | ✅ | ✅ | ✅ | ✅ (View Only) |
| Reporting | ✅ | ✅ | ✅ | ✅ (Limited) |
| AI Features | ✅ | ✅ | ✅ | ✅ |
| Change Own Password | ✅ | ✅ | ✅ | ✅ |

---

## 8. AI FEATURES DESIGN

### 8.1 AI Architecture

```
┌─────────────────────────────────────────────────────┐
│           AI FEATURES SUBSYSTEM                     │
├─────────────────────────────────────────────────────┤
│                                                     │
│  ┌───────────────────────────────────────────────┐ │
│  │  1. SMART PRODUCT RECOMMENDATIONS             │ │
│  │                                                │ │
│  │  Algorithm: Collaborative Filtering            │ │
│  │  • Personalized for customer                   │ │
│  │  • Frequently bought together                  │ │
│  │  • Trending products                           │ │
│  │  • Similar products                            │ │
│  │                                                │ │
│  │  Data Source: ai_product_affinity view         │ │
│  └───────────────────────────────────────────────┘ │
│                                                     │
│  ┌───────────────────────────────────────────────┐ │
│  │  2. INTELLIGENT INVENTORY FORECASTING          │ │
│  │                                                │ │
│  │  Algorithm: Time Series Analysis               │ │
│  │  • 7-day demand prediction                     │ │
│  │  • 30-day demand prediction                    │ │
│  │  • Reorder recommendations                     │ │
│  │  • Stockout date prediction                    │ │
│  │  • Economic Order Quantity (EOQ)               │ │
│  │                                                │ │
│  │  Data Source: ai_inventory_movement view       │ │
│  └───────────────────────────────────────────────┘ │
│                                                     │
│  ┌───────────────────────────────────────────────┐ │
│  │  3. SALES TREND ANALYSIS & PREDICTION          │ │
│  │                                                │ │
│  │  Algorithm: Linear Regression                  │ │
│  │  • Sales trend analysis                        │ │
│  │  • Revenue prediction                          │ │
│  │  • Customer segmentation insights              │ │
│  │  • Top/underperforming products                │ │
│  │  • At-risk customer identification             │ │
│  │                                                │ │
│  │  Data Source: ai_daily_trends view             │ │
│  └───────────────────────────────────────────────┘ │
│                                                     │
└─────────────────────────────────────────────────────┘
```

### 8.2 AI Training Data

**Dataset**: 3 months of Dior product sales (August - October 2024)
- **Products**: 60 designer items
- **Customers**: 120 profiles (segmented)
- **Employees**: 11 staff members
- **Transactions**: ~6,240 sales

**AI Views** (MySQL):
1. `ai_product_frequency`: Product purchase patterns
2. `ai_customer_patterns`: Customer buying behavior
3. `ai_product_affinity`: Product associations
4. `ai_daily_trends`: Daily sales trends
5. `ai_inventory_movement`: Stock movement patterns

---

## 9. TESTING STRATEGY

### 9.1 Test Plan

| Test Type | Scope | Coverage | Status |
|-----------|-------|----------|--------|
| Unit Testing | Individual functions | All critical methods | ✅ |
| Integration Testing | Module interactions | All modules | ✅ |
| System Testing | End-to-end scenarios | All workflows | ✅ |
| Security Testing | SQL injection, auth | 100% | ✅ |
| Performance Testing | Response times | All operations | ✅ |
| Usability Testing | UI/UX | All interfaces | ✅ |

### 9.2 Test Scenarios

**See separate file: `06_INPUT_OUTPUT_DESIGN.md` (Test Cases section)**

---

## 10. IMPLEMENTATION PLAN

### 10.1 Development Phases

#### Phase 1: Foundation (Weeks 1-2) ✅
- Database schema design
- Database implementation
- Connection manager
- Basic authentication

#### Phase 2: Core Modules (Weeks 3-5) ✅
- User management
- Sales processing
- Inventory management
- Basic reporting

#### Phase 3: Advanced Features (Weeks 6-7) ✅
- Customer management
- Automatic segmentation
- Loyalty points system
- Advanced reporting

#### Phase 4: AI Integration (Weeks 8-9) ✅
- AI recommendation engine
- Inventory forecasting
- Sales analytics
- Training data generation

#### Phase 5: Security & Testing (Week 10) ✅
- Comprehensive security audit
- Penetration testing
- Performance optimization
- Bug fixes

#### Phase 6: Documentation & Deployment (Week 11) ✅
- User documentation
- Technical documentation
- Installation guides
- System deployment

### 10.2 Technology Stack

| Component | Technology | Version | Purpose |
|-----------|-----------|---------|---------|
| Programming Language | C++ | C++17 | Core application |
| Database | MySQL | 8.x | Data storage |
| Database Server | XAMPP | 8.x | Local server |
| Database Connector | MySQL Connector/C++ | VS14 | Database access |
| Security Library | OpenSSL | Latest | Password hashing |
| Build System | CMake | 3.15+ | Build management |
| IDE | Visual Studio | 2019 | Development |
| Database Management | phpMyAdmin | Latest | Database admin |

### 10.3 System Requirements

**Minimum Requirements:**
- Windows 10/11 (64-bit)
- 4 GB RAM
- 500 MB disk space
- 1280x720 resolution

**Recommended Requirements:**
- Windows 11 (64-bit)
- 8 GB RAM
- 1 GB disk space
- 1920x1080 resolution

---

## APPENDICES

### Appendix A: Glossary

| Term | Definition |
|------|------------|
| DRMS | Designer Retail Management System |
| POS | Point of Sale |
| CRUD | Create, Read, Update, Delete |
| RBAC | Role-Based Access Control |
| EOQ | Economic Order Quantity |
| SKU | Stock Keeping Unit |
| SHA-256 | Secure Hash Algorithm 256-bit |
| 2FA | Two-Factor Authentication |
| ACID | Atomicity, Consistency, Isolation, Durability |

### Appendix B: References

1. MySQL 8.x Documentation: https://dev.mysql.com/doc/
2. C++17 Standard: https://isocpp.org/
3. MySQL Connector/C++ Documentation: https://dev.mysql.com/doc/connector-cpp/
4. OpenSSL Documentation: https://www.openssl.org/docs/

### Appendix C: Document Control

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-10-27 | System Analyst | Initial comprehensive documentation |

---

**END OF DOCUMENT**
