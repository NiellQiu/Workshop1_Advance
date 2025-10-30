# QUESTION 1: USER ROLES & HIERARCHICAL PERMISSIONS
## Designer Retail Management System

**For:** Eraser.io AI Flowchart Generation  
**Question:** "Could you describe the primary user roles and their key responsibilities or restrictions beyond what was outlined, especially around any delegated or hierarchical permissions within the system?"

---

## ANSWER:

### Role Hierarchy (4 Levels):

```
Level 1: SUPERADMIN (Highest Authority)
   ↓ Can create/manage
Level 2: ADMIN (Department Head)
   ↓ Can create/manage
Level 3: STORE MANAGER (Operations Manager)
   ↓ Oversees (view only)
Level 4: SALES ASSOCIATE (Frontline Staff)
```

---

### Detailed Role Permissions:

#### **1. SUPERADMIN (System Administrator)**

**Key Responsibilities:**
- Complete system administration
- All database operations
- User account management (ALL roles including Admins)
- System configuration and security settings
- Access to ALL modules without restriction

**Unique Delegated Permissions:**
- ✅ Create/Delete ADMIN accounts (only Superadmin can do this)
- ✅ Unlock ANY locked account (including other Superadmins)
- ✅ Modify system settings (tax rates, loyalty point rates, session timeout)
- ✅ Access ALL activity logs (system-wide audit)
- ✅ Override business rules in exceptional cases
- ✅ Export ALL data without restriction

**Restrictions:**
- ❌ Cannot delete their own account (safety measure)
- ❌ Cannot bypass audit logging (all actions logged)

**Menu Access:** 8 options (User Mgmt, Customer, Inventory, Sales, Reports, Low Stock, AI, Change Password, Logout)

---

#### **2. ADMIN (Administrative Staff)**

**Key Responsibilities:**
- User management (Store Managers and Sales Associates ONLY)
- Customer management and loyalty program oversight
- Inventory control and stock management
- Generate reports (department-level)
- AI features access

**Delegated Permissions:**
- ✅ Create/Update/Delete Store Managers and Sales Associates
- ✅ Unlock accounts (Store Managers and Sales Associates only, NOT Admins/Superadmins)
- ✅ Approve refunds up to $5,000
- ✅ Generate department-level reports
- ✅ Access all AI features

**Restrictions:**
- ❌ Cannot manage Admin or Superadmin accounts
- ❌ Cannot modify system configuration
- ❌ Cannot access company-wide financial reports (only department)
- ❌ Cannot delete their own account

**Hierarchical Control:**
- Manages Store Managers in assigned location/department
- Location-based data separation (Admin A can't modify Admin B's staff)

**Example Users:** `faris_admin`, `qusyairi_admin`

---

#### **3. STORE MANAGER (Operations Manager)**

**Key Responsibilities:**
- Daily store operations
- Customer service and loyalty program
- Inventory monitoring
- Sales processing
- Operational reports (store-level only)

**Delegated Permissions:**
- ✅ VIEW all users (cannot modify)
- ✅ Full customer management (add, update, search)
- ✅ Update stock quantities (with transaction logging)
- ✅ Process sales and apply discounts up to 25%
- ✅ Generate store-level reports
- ✅ Access AI recommendations

**Restrictions:**
- ❌ NO user account management (cannot create/modify/delete users)
- ❌ Cannot unlock accounts (must escalate to Admin)
- ❌ Cannot delete products (only mark inactive)
- ❌ Discounts > 25% require Admin approval
- ❌ Refunds > $1,000 require Admin approval

**Hierarchical Control:**
- Oversees Sales Associates in their store
- Can view Sales Associate performance metrics
- Receives escalations from Sales Associates

**Example Users:** `danil_manager`, `john_manager`

---

#### **4. SALES ASSOCIATE (Frontline Staff)**

**Key Responsibilities:**
- Customer-facing sales transactions
- Process checkouts (all 4 customer types)
- Basic customer information lookup
- Provide product recommendations

**Delegated Permissions:**
- ✅ VIEW customers (search and display only)
- ✅ Process sales (all customer types: Existing, New, Walk-in Member, Walk-in Guest)
- ✅ Quick register Walk-in Members (ONLY during checkout)
- ✅ Apply discounts up to 10%
- ✅ VIEW product catalog and stock
- ✅ VIEW low stock alerts (cannot take action)
- ✅ Access AI product recommendations (view only)

**Restrictions:**
- ❌ NO user management access
- ❌ Cannot add/update/delete customers (except Walk-in Member during sale)
- ❌ Cannot modify products or stock
- ❌ NO access to reports or analytics
- ❌ Cannot view financial data
- ❌ Cannot process refunds (must escalate to Store Manager)
- ❌ Discounts > 10% require manager override

**Escalation Workflow:**
- Customer complaints → Store Manager
- Refund requests → Store Manager
- Price disputes → Store Manager
- Discounts > 10% → Manager override code required

**Example Users:** `bilqis_sales`, `jai_sales`, `zahin_sales`, `afif_sales`, `amirul_sales`, `zharif_sales`, `haiqal_sales`

---

### Approval Hierarchies:

#### **Discount Approval:**
- 0-10%: Sales Associate (immediate)
- 11-25%: Store Manager (override code)
- 26-50%: Admin (approval required)
- 50%+: Superadmin (exceptional cases)

#### **Refund Approval:**
- $0-$500: Store Manager (immediate)
- $501-$1,000: Store Manager (with documentation)
- $1,001-$5,000: Admin (approval required)
- $5,000+: Superadmin (review committee)

#### **Account Unlock:**
- Sales Associate locked → Admin unlocks
- Store Manager locked → Admin unlocks
- Admin locked → Superadmin unlocks
- Superadmin locked → Another Superadmin unlocks

---

### Permission Matrix (Quick Reference):

| Function | Superadmin | Admin | Store Mgr | Sales Assoc |
|----------|------------|-------|-----------|-------------|
| Manage Admins | ✅ | ❌ | ❌ | ❌ |
| Manage Managers | ✅ | ✅ | ❌ | ❌ |
| Manage Associates | ✅ | ✅ | ❌ | ❌ |
| Full Customer CRUD | ✅ | ✅ | ✅ | ❌ View only |
| Quick Register Walk-in | ✅ | ✅ | ✅ | ✅ During sale |
| Full Inventory CRUD | ✅ | ✅ | ✅ Limited | ❌ View only |
| Process Sales | ✅ | ✅ | ✅ | ✅ |
| Discounts (any %) | ✅ | ✅ | 25% max | 10% max |
| Process Refunds | ✅ Any | ✅ Any | $1k max | ❌ Escalate |
| All Reports | ✅ | ✅ Dept | ✅ Store | ❌ |
| All AI Features | ✅ | ✅ | ✅ | ✅ Limited |

---

**This hierarchical permission structure ensures proper delegation, accountability, and security throughout the system.**
