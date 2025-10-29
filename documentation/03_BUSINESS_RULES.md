# BUSINESS RULES DOCUMENTATION
## Designer Retail Management System

**Document Version:** 1.0  
**Date:** October 27, 2024  
**System:** Designer Retail Management System (DRMS)

---

## TABLE OF CONTENTS

1. [Introduction](#1-introduction)
2. [User Management Rules](#2-user-management-rules)
3. [Sales Processing Rules](#3-sales-processing-rules)
4. [Customer Management Rules](#4-customer-management-rules)
5. [Inventory Management Rules](#5-inventory-management-rules)
6. [Pricing and Discount Rules](#6-pricing-and-discount-rules)
7. [Loyalty Program Rules](#7-loyalty-program-rules)
8. [Security Rules](#8-security-rules)
9. [Data Validation Rules](#9-data-validation-rules)
10. [Business Logic Rules](#10-business-logic-rules)

---

## 1. INTRODUCTION

### 1.1 Purpose

This document defines all business rules implemented in the Designer Retail Management System. These rules govern system behavior, data validation, and business logic enforcement.

### 1.2 Rule Format

Each business rule follows this format:

**Rule ID**: Unique identifier  
**Rule Name**: Descriptive name  
**Rule Type**: Constraint, Derivation, Calculation, etc.  
**Priority**: Critical, High, Medium, Low  
**Description**: Detailed explanation  
**Implementation**: Where/how it's enforced  
**Example**: Practical example

---

## 2. USER MANAGEMENT RULES

### BR-UM-001: User Role Assignment
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Every user MUST be assigned exactly ONE role from: Superadmin, Admin, Store Manager, or Sales Associate.  
**Implementation**: Database ENUM constraint + Application validation  
**Example**: User "john_doe" → Role = "Sales Associate" (valid), Role = "Manager" (invalid)

---

### BR-UM-002: Username Uniqueness
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Username MUST be unique across all users in the system.  
**Implementation**: Database UNIQUE constraint + Pre-insertion check  
**Example**: Username "john123" already exists → Cannot create another "john123"

---

### BR-UM-003: Email Uniqueness
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Email address MUST be unique across all users.  
**Implementation**: Database UNIQUE constraint + Validation check  
**Example**: Email "admin@store.com" already exists → Rejected

---

### BR-UM-004: Password Strength Requirements
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Password MUST meet ALL criteria:
- Minimum 8 characters
- At least 1 uppercase letter (A-Z)
- At least 1 lowercase letter (a-z)
- At least 1 digit (0-9)
- At least 1 special character (!@#$%^&*)

**Implementation**: `AuthManager::validatePasswordStrength()`  
**Example**:
- "Pass123!" → Valid ✅
- "password" → Invalid (no uppercase, no digit, no special) ❌
- "PASS123!" → Invalid (no lowercase) ❌
- "Pass1" → Invalid (< 8 chars) ❌

---

### BR-UM-005: Password Hashing
**Type**: Security  
**Priority**: CRITICAL  
**Description**: All passwords MUST be hashed using SHA-256 before storage. Plain text passwords MUST NEVER be stored.  
**Implementation**: `AuthManager::hashPassword()` using OpenSSL  
**Example**: Input "MyPass123!" → Stored as "5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8"

---

### BR-UM-006: Account Lockout
**Type**: Security  
**Priority**: HIGH  
**Description**: User account MUST be automatically locked after 5 consecutive failed login attempts.  
**Implementation**: `login_attempts` table tracking + `AuthManager::isAccountLocked()`  
**Example**:
- Attempt 1-4: Failed → Show error
- Attempt 5: Failed → Lock account, require admin unlock

---

### BR-UM-007: Inactive Account Login Prevention
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Users with `is_active = FALSE` MUST NOT be able to log in.  
**Implementation**: Login process checks `is_active` status  
**Example**: User "john_doe" deactivated → Login attempt rejected with "Account inactive" message

---

### BR-UM-008: Role-Based Access Control
**Type**: Authorization  
**Priority**: CRITICAL  
**Description**: Users can ONLY access features authorized for their role.

| Feature | Superadmin | Admin | Store Mgr | Sales Assoc |
|---------|-----------|-------|-----------|-------------|
| User Management | ✅ | ✅ | ❌ | ❌ |
| Sales Processing | ✅ | ✅ | ✅ | ✅ |
| Inventory Management | ✅ | ✅ | ✅ | ❌ |
| View Customers | ✅ | ✅ | ✅ | ✅ |
| Edit Customers | ✅ | ✅ | ✅ | ❌ |
| Reports | ✅ | ✅ | ✅ | ✅ (Limited) |
| AI Features | ✅ | ✅ | ✅ | ✅ |

**Implementation**: Role checks in each module  
**Example**: Sales Associate tries to add product → "Access Denied"

---

## 3. SALES PROCESSING RULES

### BR-SP-001: Positive Quantity Requirement
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Product quantity in a sale MUST be a positive integer (> 0).  
**Implementation**: Input validation in `SalesModule::addItemToCart()`  
**Example**: Quantity = 5 ✅, Quantity = -2 ❌, Quantity = 0 ❌

---

### BR-SP-002: Stock Availability Check
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Product quantity requested MUST NOT exceed available stock.  
**Implementation**: Stock check before adding to cart  
**Example**:
- Product A: Stock = 10, Request = 5 → Allowed ✅
- Product A: Stock = 10, Request = 15 → Rejected ❌

---

### BR-SP-003: Tax Calculation
**Type**: Calculation  
**Priority**: CRITICAL  
**Description**: Tax MUST be calculated based on product category's tax rate.  
**Formula**: `tax_amount = subtotal × category.tax_rate`  
**Implementation**: `SalesModule::calculateTax()`  
**Example**:
- Category "Luxury" → tax_rate = 0.08 (8%)
- Subtotal = $100.00 → Tax = $100.00 × 0.08 = $8.00

---

### BR-SP-004: Sale Number Generation
**Type**: Derivation  
**Priority**: CRITICAL  
**Description**: Sale number MUST be unique and follow format: `S[YYYYMMDD][SequenceNumber]`  
**Implementation**: Auto-generated in `SalesModule::checkout()`  
**Example**:
- Date: 2024-10-27, Sequence: 1 → Sale Number: "S20241027001"
- Date: 2024-10-27, Sequence: 153 → Sale Number: "S20241027153"

---

### BR-SP-005: Minimum Sale Requirement
**Type**: Constraint  
**Priority**: HIGH  
**Description**: A sale MUST contain at least 1 product item.  
**Implementation**: Checkout button disabled if cart is empty  
**Example**: Empty cart → Cannot proceed to checkout ❌

---

### BR-SP-006: Payment Amount Validation
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: For CASH payments, payment amount MUST be >= total amount. For non-cash payments, payment amount = total amount.  
**Implementation**: `SalesModule::checkout()` validation  
**Example**:
- Total = $100.00, Cash payment = $120.00 → Valid, Change = $20.00 ✅
- Total = $100.00, Cash payment = $90.00 → Invalid ❌
- Total = $100.00, Card payment → Amount = $100.00 (exact) ✅

---

### BR-SP-007: Automatic Inventory Deduction
**Type**: Action  
**Priority**: CRITICAL  
**Description**: Product stock MUST be automatically reduced when a sale is completed.  
**Formula**: `new_stock = current_stock - quantity_sold`  
**Implementation**: Database-level update in `SalesModule::checkout()`  
**Example**:
- Product X: Current stock = 50, Sold = 3 → New stock = 47

---

### BR-SP-008: Customer Association
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Sale MAY be linked to a customer (for loyalty tracking) OR left as walk-in (customer_id = NULL).  
**Implementation**: Customer selection in sales process  
**Example**:
- Customer Sarah (ID=10) → Sale linked to customer ✅
- Walk-in customer → customer_id = NULL ✅

---

### BR-SP-009: Discount Validation
**Type**: Validation  
**Priority**: HIGH  
**Description**: Discount percentage MUST be between 0% and 100%. Fixed discount MUST NOT exceed subtotal.  
**Implementation**: `SalesModule::applyDiscount()` validation  
**Example**:
- Subtotal = $200, Discount = 10% → Valid ✅
- Subtotal = $200, Discount = 150% → Invalid ❌
- Subtotal = $200, Fixed discount = $250 → Invalid ❌

---

## 4. CUSTOMER MANAGEMENT RULES

### BR-CM-001: Customer Email Uniqueness
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Customer email MUST be unique across all customers.  
**Implementation**: Database UNIQUE constraint + Pre-insertion check  
**Example**: Email "sarah@email.com" exists → Cannot add another customer with same email

---

### BR-CM-002: Email Format Validation
**Type**: Validation  
**Priority**: MEDIUM  
**Description**: Customer email MUST follow valid email format: `local@domain.extension`  
**Implementation**: Regex validation in `CustomerManager::addCustomer()`  
**Example**:
- "john@email.com" → Valid ✅
- "john@email" → Invalid (no extension) ❌
- "john.email.com" → Invalid (no @) ❌

---

### BR-CM-003: Automatic Customer Segmentation
**Type**: Derivation  
**Priority**: HIGH  
**Description**: Customer segment MUST be automatically determined based on total purchases:

| Segment | Condition |
|---------|-----------|
| VIP | total_purchases >= $20,000 |
| Premium | total_purchases >= $5,000 AND < $20,000 |
| Regular | total_purchases >= $500 AND < $5,000 |
| New | total_purchases < $500 |
| At-Risk | No purchase in last 90 days (any segment) |

**Implementation**: Database trigger `after_sale_update_customer` + stored procedure `auto_update_customer_segment`  
**Example**:
- Customer A: Total spent = $25,000 → Segment = VIP
- Customer B: Total spent = $8,500 → Segment = Premium
- Customer C: Total spent = $1,200 → Segment = Regular
- Customer D: Total spent = $100 → Segment = New
- Customer E: Last purchase = 95 days ago → Segment = At-Risk

---

### BR-CM-004: Loyalty Points Accumulation
**Type**: Calculation  
**Priority**: HIGH  
**Description**: Customer loyalty points MUST be calculated and accumulated automatically.  
**Formula**: `loyalty_points = SUM(loyalty_points_earned from all sales)`  
**Implementation**: Database trigger updates after each sale  
**Example**:
- Sale 1: $100 → +100 points → Total: 100
- Sale 2: $250 → +250 points → Total: 350
- Sale 3: $50 → +50 points → Total: 400

---

### BR-CM-005: Total Purchases Calculation
**Type**: Derivation  
**Priority**: CRITICAL  
**Description**: Customer total purchases MUST be sum of all completed sales.  
**Formula**: `total_purchases = SUM(total_amount WHERE sale_status = 'COMPLETED')`  
**Implementation**: Database trigger `after_sale_update_customer`  
**Example**:
- Sale 1: $500 (Completed) → total_purchases = $500
- Sale 2: $300 (Completed) → total_purchases = $800
- Sale 3: $200 (Refunded) → total_purchases = $800 (no change)

---

### BR-CM-006: Customer Name Requirement
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Customer name MUST NOT be empty and MUST be between 2-150 characters.  
**Implementation**: Input validation in `CustomerManager::addCustomer()`  
**Example**:
- "Sarah Lee" → Valid ✅
- "A" → Invalid (too short) ❌
- "" → Invalid (empty) ❌

---

### BR-CM-007: Auto-Generated Customer Remarks
**Type**: Derivation  
**Priority**: LOW  
**Description**: System SHOULD automatically generate remarks based on customer segment.

| Segment | Auto-Generated Remark |
|---------|-----------------------|
| VIP | "VIP Customer - Priority service, Personal shopper available" |
| Premium | "Premium Customer - Exclusive previews, Special discounts" |
| Regular | "Regular Customer - Loyalty program member" |
| New | "New Customer - Welcome bonus eligible" |
| At-Risk | "At-Risk Customer - Needs engagement, Send promotions" |

**Implementation**: Stored procedure `auto_update_customer_segment`  
**Example**: Customer becomes VIP → Remark updated to "VIP Customer - Priority service..."

---

## 5. INVENTORY MANAGEMENT RULES

### BR-IM-001: Unique Barcode Requirement
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Product barcode MUST be unique across all products.  
**Implementation**: Database UNIQUE constraint + Validation check  
**Example**: Barcode "DIOR123456" exists → Cannot add another product with same barcode

---

### BR-IM-002: Non-Negative Stock Quantity
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: Product stock quantity MUST NOT be negative.  
**Implementation**: Database constraint + Application validation  
**Example**: Stock = 10, Sell 5 → New stock = 5 ✅, Stock = 3, Sell 5 → Rejected ❌

---

### BR-IM-003: Cost Less Than Price
**Type**: Validation  
**Priority**: HIGH  
**Description**: Product cost SHOULD be less than selling price (to ensure profitability).  
**Implementation**: Warning in `InventoryManager::addProduct()`  
**Example**:
- Cost = $50, Price = $100 → Valid ✅
- Cost = $100, Price = $50 → Warning (negative margin) ⚠️

---

### BR-IM-004: Positive Price Requirement
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Product price MUST be greater than 0.  
**Implementation**: Input validation  
**Example**: Price = $99.99 ✅, Price = $0 ❌, Price = -$10 ❌

---

### BR-IM-005: Reorder Level Alert
**Type**: Business Logic  
**Priority**: MEDIUM  
**Description**: System MUST alert when stock quantity falls below reorder level.  
**Condition**: `stock_quantity < reorder_level`  
**Implementation**: `InventoryManager::getLowStockProducts()`  
**Example**:
- Product A: Stock = 5, Reorder level = 10 → ALERT ⚠️
- Product B: Stock = 15, Reorder level = 10 → No alert ✅

---

### BR-IM-006: Product Name Requirement
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Product name MUST NOT be empty and MUST be between 3-200 characters.  
**Implementation**: Input validation  
**Example**:
- "Lady Dior Medium Bag" → Valid ✅
- "AB" → Invalid (too short) ❌
- "" → Invalid (empty) ❌

---

### BR-IM-007: Category Association
**Type**: Constraint  
**Priority**: MEDIUM  
**Description**: Product MAY be associated with a category. If category is deleted, product category_id becomes NULL.  
**Implementation**: Database FOREIGN KEY with ON DELETE SET NULL  
**Example**: Category "Handbags" deleted → All products in that category have category_id = NULL

---

### BR-IM-008: Inventory Transaction Logging
**Type**: Audit  
**Priority**: HIGH  
**Description**: All inventory changes MUST be logged with transaction type, quantity, and user.  
**Implementation**: `inventory_transactions` table, updated automatically  
**Example**: User "john" restocks Product X by 50 → Logged as (product_id, RESTOCK, 50, user_id, timestamp)

---

## 6. PRICING AND DISCOUNT RULES

### BR-PD-001: Discount Type Validation
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Discount type MUST be one of: PERCENTAGE, FIXED, or COUPON.  
**Implementation**: Database ENUM + Application validation  
**Example**: Discount type "HALF_OFF" → Invalid ❌

---

### BR-PD-002: Percentage Discount Range
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Percentage discount MUST be between 0 and 100 (inclusive).  
**Implementation**: `SalesModule::applyDiscount()` validation  
**Example**:
- 10% → Valid ✅
- 50% → Valid ✅
- 150% → Invalid ❌
- -5% → Invalid ❌

---

### BR-PD-003: Fixed Discount Limit
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Fixed discount amount MUST NOT exceed subtotal.  
**Implementation**: Validation in discount application  
**Example**:
- Subtotal = $200, Fixed discount = $50 → Valid ✅
- Subtotal = $200, Fixed discount = $250 → Invalid ❌

---

### BR-PD-004: Price Precision
**Type**: Data Format  
**Priority**: MEDIUM  
**Description**: All prices and amounts MUST be stored with 2 decimal places.  
**Implementation**: Database DECIMAL(10,2) for all monetary fields  
**Example**: $99.99 ✅, $99.999 → Rounded to $100.00

---

### BR-PD-005: Tax-Inclusive Total Calculation
**Type**: Calculation  
**Priority**: CRITICAL  
**Description**: Final total MUST include tax.  
**Formula**: `total_amount = (subtotal - discount_amount) × (1 + tax_rate)`  
**Implementation**: `SalesModule::calculateTotal()`  
**Example**:
- Subtotal = $100, Discount = $10, Tax rate = 8%
- Total = ($100 - $10) × 1.08 = $90 × 1.08 = $97.20

---

## 7. LOYALTY PROGRAM RULES

### BR-LP-001: Loyalty Points Earning Rate
**Type**: Calculation  
**Priority**: HIGH  
**Description**: Loyalty points MUST be earned at rate of 1 point per $1 spent (after discounts, before tax).  
**Formula**: `loyalty_points_earned = FLOOR(total_amount)`  
**Implementation**: `SalesModule::checkout()` calculation  
**Example**:
- Total = $125.50 → Points earned = 125
- Total = $99.99 → Points earned = 99

---

### BR-LP-002: Points for Registered Customers Only
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Loyalty points MUST only be awarded to sales linked to registered customers (customer_id NOT NULL).  
**Implementation**: Points calculation only if customer_id exists  
**Example**:
- Sale with customer_id = 10 → Points awarded ✅
- Walk-in sale (customer_id = NULL) → No points awarded ❌

---

### BR-LP-003: Points Accumulation
**Type**: Action  
**Priority**: HIGH  
**Description**: Loyalty points MUST accumulate in customer's account automatically after each sale.  
**Implementation**: Database trigger `after_sale_update_customer`  
**Example**:
- Current balance: 500 points
- New sale: +100 points
- New balance: 600 points

---

### BR-LP-004: Points Display Requirement
**Type**: UI/UX  
**Priority**: MEDIUM  
**Description**: Customer's loyalty points balance MUST be displayed on receipt and in customer lookup.  
**Implementation**: Receipt printing + Customer display functions  
**Example**: Receipt shows "Loyalty Points Earned: 125 | Total Balance: 600"

---

## 8. SECURITY RULES

### BR-SEC-001: SQL Injection Prevention
**Type**: Security  
**Priority**: CRITICAL  
**Description**: ALL database queries MUST use prepared statements. NO string concatenation for SQL queries.  
**Implementation**: 100% use of `sql::PreparedStatement`  
**Example**:
- ❌ BAD: `"SELECT * FROM users WHERE username = '" + username + "'"`
- ✅ GOOD: `pstmt->setString(1, username)`

---

### BR-SEC-002: Session Timeout
**Type**: Security  
**Priority**: MEDIUM  
**Description**: User session SHOULD timeout after 30 minutes of inactivity.  
**Implementation**: Session manager tracks last activity  
**Example**: User idle for 31 minutes → Auto-logout

---

### BR-SEC-003: Activity Logging
**Type**: Audit  
**Priority**: HIGH  
**Description**: All critical user actions MUST be logged (login, logout, sales, user management).  
**Implementation**: `activity_logs` table, automatic insertion  
**Example**: User "admin" creates new user → Logged with timestamp, IP, action details

---

### BR-SEC-004: Password Change Frequency
**Type**: Security Policy  
**Priority**: LOW  
**Description**: Users SHOULD be prompted to change password every 90 days.  
**Implementation**: Password age tracking (optional feature)  
**Example**: Password last changed 91 days ago → Show reminder

---

### BR-SEC-005: Admin Account Deletion Prevention
**Type**: Constraint  
**Priority**: CRITICAL  
**Description**: System MUST prevent deletion of last Superadmin account.  
**Implementation**: Check count of active Superadmins before deletion  
**Example**: Only 1 Superadmin exists → Cannot delete ❌

---

## 9. DATA VALIDATION RULES

### BR-DV-001: Numeric Input Validation
**Type**: Validation  
**Priority**: CRITICAL  
**Description**: Numeric fields MUST only accept valid numbers.  
**Implementation**: `Utils::getIntInput()`, `Utils::getDoubleInput()`  
**Example**:
- Input "123" → Valid ✅
- Input "abc" → Invalid, show error ❌

---

### BR-DV-002: Date Format Validation
**Type**: Validation  
**Priority**: MEDIUM  
**Description**: Dates MUST be in valid format (YYYY-MM-DD or system default).  
**Implementation**: Date parsing with error handling  
**Example**: "2024-10-27" ✅, "27/10/2024" (depends on locale), "abc" ❌

---

### BR-DV-003: Phone Number Format (Optional)
**Type**: Validation  
**Priority**: LOW  
**Description**: Phone number SHOULD follow format validation if provided.  
**Implementation**: Regex validation (optional)  
**Example**: "+1-555-1234" ✅, "555-1234" ✅, "abc" ❌

---

### BR-DV-004: Input Sanitization
**Type**: Security  
**Priority**: HIGH  
**Description**: All user inputs MUST be sanitized to remove potentially harmful characters.  
**Implementation**: `Utils::sanitizeInput()` for all text inputs  
**Example**: Input "John<script>" → Sanitized to "Johnscript"

---

### BR-DV-005: String Length Limits
**Type**: Validation  
**Priority**: MEDIUM  
**Description**: All string inputs MUST respect database column length limits.

| Field | Max Length |
|-------|-----------|
| username | 50 |
| email | 100 |
| full_name | 100 |
| product_name | 200 |
| customer_name | 150 |

**Implementation**: Input validation before database insertion  
**Example**: Username with 51 characters → Truncated or rejected

---

## 10. BUSINESS LOGIC RULES

### BR-BL-001: Profit Margin Calculation
**Type**: Calculation  
**Priority**: MEDIUM  
**Description**: Profit margin MUST be calculated as: `(selling_price - cost) / selling_price × 100%`  
**Implementation**: `ReportingModule::calculateProfitMargin()`  
**Example**:
- Selling price = $100, Cost = $60
- Profit margin = ($100 - $60) / $100 × 100% = 40%

---

### BR-BL-002: Top Product Identification
**Type**: Derivation  
**Priority**: LOW  
**Description**: Top products MUST be identified by highest sales volume or revenue.  
**Implementation**: SQL query with ORDER BY and LIMIT  
**Example**: Product A sold 100 units → Ranked #1 if highest

---

### BR-BL-003: At-Risk Customer Identification
**Type**: Derivation  
**Priority**: MEDIUM  
**Description**: Customer is "At-Risk" if no purchase in last 90 days.  
**Condition**: `DATEDIFF(NOW(), last_purchase_date) > 90`  
**Implementation**: AI Analytics module  
**Example**: Last purchase = 95 days ago → At-Risk ⚠️

---

### BR-BL-004: Economic Order Quantity (EOQ)
**Type**: Calculation  
**Priority**: MEDIUM  
**Description**: EOQ for inventory restocking SHOULD be calculated using formula:  
`EOQ = √((2 × Demand × Order Cost) / Holding Cost)`  
**Implementation**: `AIForecasting::calculateEOQ()`  
**Example**: Demand = 1000, Order cost = $50, Holding cost = $2 → EOQ = 224 units

---

### BR-BL-005: Sale Status Management
**Type**: Constraint  
**Priority**: HIGH  
**Description**: Sale status MUST be one of: COMPLETED, REFUNDED, PARTIAL_REFUND.  
**Default**: COMPLETED  
**Implementation**: Database ENUM constraint  
**Example**: New sale → Status = COMPLETED (default)

---

### BR-BL-006: Refund Impact on Customer Totals
**Type**: Business Logic  
**Priority**: HIGH  
**Description**: When sale is refunded, customer total_purchases MUST be recalculated excluding refunded amount.  
**Implementation**: Manual or automatic recalculation trigger  
**Example**:
- Original: total_purchases = $1000
- Refund $200 sale
- New: total_purchases = $800

---

### BR-BL-007: Category Tax Rate Application
**Type**: Derivation  
**Priority**: CRITICAL  
**Description**: Product tax rate MUST be inherited from its category.  
**Implementation**: JOIN with categories table to get tax_rate  
**Example**: Product in "Luxury" category (tax_rate = 8%) → Tax rate = 8%

---

### BR-BL-008: Walk-In Sale Processing
**Type**: Business Logic  
**Priority**: MEDIUM  
**Description**: Sales without customer association (walk-in) MUST be allowed with customer_id = NULL.  
**Implementation**: Nullable customer_id in sales table  
**Example**: Customer doesn't want to provide info → Process as walk-in (customer_id = NULL)

---

### BR-BL-009: AI Recommendation Filtering
**Type**: Business Logic  
**Priority**: LOW  
**Description**: AI product recommendations MUST exclude out-of-stock products.  
**Implementation**: `AIRecommendations` with stock check  
**Example**: Product X recommended but stock = 0 → Excluded from recommendations

---

### BR-BL-010: Multi-Item Discount Application
**Type**: Business Logic  
**Priority**: MEDIUM  
**Description**: Discount MUST be applied to entire sale subtotal, not individual items.  
**Implementation**: Discount calculation on cart total  
**Example**: Item A ($50) + Item B ($50) = $100, 10% discount → Total discount = $10

---

## APPENDICES

### Appendix A: Rule Priority Definitions

| Priority | Definition | Action Required |
|----------|------------|-----------------|
| CRITICAL | System security or data integrity | MUST implement, cannot be overridden |
| HIGH | Business requirement or data quality | MUST implement, exceptions require approval |
| MEDIUM | Best practice or efficiency | SHOULD implement, exceptions allowed |
| LOW | Enhancement or convenience | MAY implement, optional |

### Appendix B: Rule Change Management

All business rule changes MUST follow this process:
1. Document proposed change
2. Impact analysis (affected modules, data)
3. Stakeholder approval
4. Implementation and testing
5. Documentation update
6. User notification (if applicable)

### Appendix C: Rule Violation Handling

| Violation Type | System Action | User Notification |
|----------------|---------------|-------------------|
| Critical Constraint | Block action, reject data | Error message with reason |
| Validation Error | Reject input, request correction | Clear error message with example |
| Warning (non-blocking) | Log warning, allow action | Warning message, user can proceed |
| Security Rule | Block action, log attempt | Error message, possible account lock |

---

**END OF DOCUMENT**
